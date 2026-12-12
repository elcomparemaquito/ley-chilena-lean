"""Check six deliberate mutations and the corrected CLI and JavaScript examples.
Run after lake build leychilena. For the original baseline use commit 369cfa0.
"""
import json
from pathlib import Path
import subprocess
import tempfile


def run(*args, check=True):
    return subprocess.run(args, encoding="utf-8", capture_output=True, check=check)


def mutation_experiments():
    """Require an actual rejected witness, not a parser, import or configuration failure."""
    mutations = [
        ("Codigos/CodigoTrabajoFiniquito", "if mesesFraccion > 6 ||", "if mesesFraccion >= 6 ||"),
        ("Constitucion/CPR", "| .organica => .mayoriaAbsoluta", "| .organica => .cuatroSeptimos"),
        ("Kernel/Evidencia", "if dia ≤ vence ∧ dia ≤ corte", "if dia < vence ∧ dia ≤ corte"),
        ("Kernel/Evidencia", "| .desconocida => abierto", "| .desconocida => no"),
        ("Kernel/Evidencia", "if dia ≤ d.conocido ∧ d.conocido ≤ corte then", "if dia ≤ d.conocido then"),
        ("Kernel/Evidencia", "decide (t ≤ u)", "decide (t < u)"),
    ]
    with tempfile.TemporaryDirectory(dir=".lake") as tmp:
        probe = Path(tmp) / "Probe.lean"
        for module, original, replacement in mutations:
            source = Path(f"LeyChilena/{module}.lean").read_text(encoding="utf-8")
            if source.count(original) != 1:
                raise ValueError(f"Revisit the {module} mutation at {original}")
            probe.write_text(source, encoding="utf-8")
            run("lake", "env", "lean", str(probe))
            probe.write_text(source.replace(original, replacement), encoding="utf-8")
            result = run("lake", "env", "lean", str(probe), check=False)
            if result.returncode == 0 or "is false" not in result.stdout:
                raise RuntimeError(f"Expected a failed witness for {module}: {result.stdout} {result.stderr}")
            print(f"Rejected: {module}, {replacement}")


def interface_examples():
    cli = Path(".lake/build/bin/leychilena")
    if cli.with_suffix(".exe").is_file():
        cli = cli.with_suffix(".exe")
    deadline = run(cli, "plazo", "--regimen", "admin", "--desde", "2030-12-31", "--dias", "1", "--json", check=False)
    assert deadline.returncode and "cobertura" in deadline.stderr, deadline
    print("Out-of-coverage deadline rejected")
    wages = run(cli, "finiquito", "--causal", "art161", "--sueldo-uf", "60", "--anios", "5", "--json")
    print("CLI, ordinary scenario, UF", json.loads(wages.stdout)["subtotal_indemnizaciones_uf"])
    print(run("node", "--input-type=module", "-e", """
        import { calcularFiniquito } from './web/engine/calculadoras.js';
        for (const flag of [undefined, false, true]) {
          const r = calcularFiniquito({causal: 'art161Necesidades', sueldoUF: 60,
            aniosCompletos: 5, mesesFraccion: 0, conAvisoPrevio: true,
            despidoDeclaradoInjustificado: flag});
          console.log('JS, judicial flag', flag, 'UF', r.subtotal_indemnizaciones_uf);
        }
    """).stdout)


if __name__ == "__main__":
    interface_examples()
    mutation_experiments()
