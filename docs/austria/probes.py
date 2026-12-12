"""Reproduce the report's counterexamples without changing any product sources.
Run from the repository root after lake build leychilena. Output describes the
audited snapshot, so a later correction can legitimately change the observations.
"""
import json
from pathlib import Path
import subprocess
import tempfile


def run(*args, check=True):
    return subprocess.run(args, encoding="utf-8", capture_output=True, check=check)


def threshold_experiment():
    original = Path("LeyChilena/Codigos/CodigoTrabajoFiniquito.lean").read_text(encoding="utf-8")
    condition = "if mesesFraccion > 6 then"
    if original.count(condition) != 1:
        raise ValueError("The threshold implementation has changed. Revisit this experiment.")
    mutant = original.replace(condition, "if mesesFraccion >= 6 then")
    witness = "\nexample : LeyChilena.Codigos.Finiquito.aniosComputablesArt163 3 6 true = 3 := by decide\n"
    with tempfile.TemporaryDirectory(dir=".lake") as tmp:
        probe = Path(tmp) / "Probe.lean"
        for label, text in [("baseline + boundary", original + witness),
                            ("mutant", mutant), ("mutant + boundary", mutant + witness)]:
            probe.write_text(text, encoding="utf-8")
            result = run("lake", "env", "lean", str(probe), check=False)
            print(label, "exit", result.returncode)
            if not result.returncode and label == "mutant + boundary":
                raise RuntimeError("The new boundary example failed to reject the mutation.")
            if result.returncode:
                print(result.stdout, result.stderr)
                if label != "mutant + boundary" or "is false" not in result.stdout:
                    raise RuntimeError("Unexpected failure. Inspect the Lean diagnostics.")


def interface_examples():
    cli = Path(".lake/build/bin/leychilena")
    if cli.with_suffix(".exe").is_file():
        cli = cli.with_suffix(".exe")
    deadline = run(cli, "plazo", "--regimen", "admin", "--desde", "2030-12-31", "--dias", "1", "--json")
    print("Administrative deadline across calendar horizon", json.loads(deadline.stdout)["fecha_vencimiento"])
    wages = run(cli, "finiquito", "--causal", "art161", "--sueldo-uf", "60", "--anios", "5", "--json")
    print("CLI, default judicial scenario, UF", json.loads(wages.stdout)["subtotal_indemnizaciones_uf"])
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
    threshold_experiment()
