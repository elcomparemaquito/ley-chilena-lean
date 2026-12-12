"""Casos de frontera confirmados y paridad del evaluador presencial con Lean."""
from itertools import product
import json
from pathlib import Path
import subprocess

from test_differential import get_exe


def cli(*args, error=False):
    result = subprocess.run([*get_exe(), *args, "--json"], encoding="utf-8", capture_output=True)
    if error:
        assert result.returncode != 0 and not result.stdout, (args, result)
        return
    assert result.returncode == 0, (args, result.stderr)
    return json.loads(result.stdout)


def evidencia(texto):
    if not texto:
        return {"tipo": "desconocida"}
    tipo, fecha = texto.split("/")
    return {"tipo": tipo, "fecha": fecha}


def main():
    assert Path("web/engine/plazo177.js").is_file()
    muestra = "2025-04-30"
    oportunidad = ["", "consta/2025-05-09", "consta/2025-05-13",
                   "ausente/2025-05-12", "ausente/2025-05-13"]
    casos = []
    esperados = []

    def agregar(sep, corte, otorgamiento="", disponibilidad="", region="nacional",
                vence="2025-05-13", fase=None):
        args = ["plazo177", "--presencial-ordinario", "--region", region,
                "--separacion", sep, "--corte", corte]
        if otorgamiento:
            args.extend(["--otorgamiento", otorgamiento])
        if disponibilidad:
            args.extend(["--disponibilidad", disponibilidad])
        resultado = cli(*args)
        assert resultado["vence"] == vence, (args, resultado)
        if fase:
            assert resultado["fase"] == fase, (args, resultado)
        casos.append(dict(presencial=True, region=region, separacion=sep, corte=corte,
                          otorgamiento=evidencia(otorgamiento), disponibilidad=evidencia(disponibilidad)))
        esperados.append(resultado)

    for corte, valores in [("2025-05-13", oportunidad),
                           ("2025-05-14", oportunidad + ["consta/2025-05-14", "ausente/2025-05-14"])]:
        for a, b in product(valores, repeat=2):
            agregar(muestra, corte, a, b)
    agregar(muestra, "2025-05-14", "consta/2025-05-09", fase="faltaEvidencia")
    agregar(muestra, "2025-05-13", "consta/2025-05-09", "ausente/2025-05-13", fase="pendiente")
    agregar(muestra, "2025-05-14", "consta/2025-05-09", "ausente/2025-05-13", fase="omisionAcreditada")
    agregar(muestra, "2025-05-14", "consta/2025-05-09", "consta/2025-05-13", fase="acreditado")
    agregar(muestra, "2025-05-14", "consta/2025-05-09", "consta/2025-05-14", fase="faltaEvidencia")
    # El 15 de agosto es festivo nacional. El 20 solo en las dos comunas.
    for zona, fin in [("nacional", "24"), ("resto-nuble", "24"), ("chillan", "25"), ("chillan-viejo", "25")]:
        agregar("2026-08-11", "2026-08-26", region=zona, vence="2026-08-" + fin)
    invalidos = [
        dict(casos[0], presencial=False), dict(casos[0], corte="2025-04-29"),
        dict(casos[0], region="bancario"), dict(casos[0], separacion="2025-02-29"),
        dict(casos[0], separacion="2030-12-31", corte="2031-01-01"),
        dict(casos[0], disponibilidad=evidencia("consta/2025-05-14")),
    ]
    for c in invalidos:
        args = ["plazo177", "--separacion", c["separacion"], "--corte", c["corte"], "--region", c["region"]]
        if c["presencial"]:
            args.append("--presencial-ordinario")
        if "fecha" in c["disponibilidad"]:
            args.extend(["--disponibilidad", "consta/" + c["disponibilidad"]["fecha"]])
        cli(*args, error=True)
    result = subprocess.run(["node", "-e", """
        const {revisar} = require('./web/engine/plazo177.js');
        const casos = JSON.parse(require('node:fs').readFileSync(0, 'utf8'));
        console.log(JSON.stringify(casos.map(c => {
          try {
            const {habiles, excluidos, ...res} = revisar(c);
            return res;
          } catch { return null; }
        })));
    """], input=json.dumps(casos + invalidos), encoding="utf-8", capture_output=True, check=True)
    assert json.loads(result.stdout) == esperados + [None] * len(invalidos)
    print(f"Art. 177: {len(casos)} escenarios y {len(invalidos)} rechazos coinciden en Lean y JS.")

    base = ["finiquito", "--causal", "art161", "--anios", "5", "--sueldo-uf", "60"]
    assert cli(*base)["subtotal_indemnizaciones_uf"] == 300
    assert cli(*base, "--simular-art168")["subtotal_indemnizaciones_uf"] == 390
    assert cli(*base, "--meses", "6", "--dias-adicionales")["anios_computables"] == 6
    cli(*base, "--meses", "12", error=True)
    cli("finiquito", "--causal", "art159", "--sueldo-uf", "60", error=True)
    r = cli("finiquito", "--sueldo-cent-uf", "6001", "--anios", "1", "--simular-art168")
    assert r["subtotal_diezmilesimas_uf"] == 780130 and r["total_uf"] == 78.013
    for inicio, dias, extra in [
        ("2019-12-31", "1", []), ("2030-12-31", "1", []),
        ("2030-12-30", "0", ["--notificacion", "carta-admin"]),
        ("2030-12-30", "1", ["--regimen", "cpp", "--region", "bancario"]),
    ]:
        cli("plazo", "--desde", inicio, "--dias", dias, *extra, error=True)


if __name__ == "__main__":
    main()
