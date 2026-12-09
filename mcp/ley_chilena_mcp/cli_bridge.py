"""Bridge to invoke the deterministic `leychilena` Lean 4 CLI."""

from __future__ import annotations

import json
import os
import subprocess
from pathlib import Path
from typing import Any


ALLOWED_REGIMENES = ("corridos", "cpp", "judicial", "admin", "tributario", "migracion")
ALLOWED_NOTIFICACIONES = ("directa", "carta-admin", "carta-sii")
ALLOWED_REGIONES = ("nacional", "arica", "chillan", "chillan-viejo", "resto-nuble", "bancario")
ALLOWED_MATERIAS = ("civil", "comercial", "laboral", "tributario", "penal", "cambiaria")


class CliError(RuntimeError):
    """Raised when invoking `leychilena` fails or returns invalid output."""


def find_repo_root(start: Path | None = None) -> Path:
    """Locate the repository root containing `lakefile.toml` or `Main.lean`."""
    current = (start or Path(__file__).resolve()).resolve()
    if current.is_file():
        current = current.parent
    for candidate in (current, *current.parents):
        if (candidate / "lakefile.toml").exists() or (candidate / "Main.lean").exists():
            return candidate
    return Path.cwd()


class CliBridge:
    """Invokes `leychilena` subcommands with `--json` and parses structured output."""

    def __init__(
        self,
        repo_root: Path | str | None = None,
        binary_path: Path | str | None = None,
        timeout_seconds: float = 30.0,
    ) -> None:
        self.repo_root = Path(repo_root).resolve() if repo_root else find_repo_root()
        self.timeout_seconds = timeout_seconds
        self._explicit_binary = Path(binary_path).resolve() if binary_path else None

    def resolve_command_prefix(self) -> list[str]:
        """Return the command prefix to run `leychilena` (preferring built binary)."""
        if self._explicit_binary is not None:
            return [str(self._explicit_binary)]

        env_bin = os.environ.get("LEYCHILENA_BIN")
        if env_bin:
            return [env_bin]

        for name in ("leychilena.exe", "leychilena"):
            candidate = self.repo_root / ".lake" / "build" / "bin" / name
            if candidate.is_file():
                return [str(candidate)]

        return ["lake", "exe", "leychilena"]

    def run_json(self, subcommand: str, args: list[str]) -> dict[str, Any]:
        """Execute `leychilena <subcommand> <args...> --json` and parse JSON stdout."""
        cmd = [*self.resolve_command_prefix(), subcommand, *args]
        if "--json" not in cmd:
            cmd.append("--json")

        try:
            proc = subprocess.run(
                cmd,
                cwd=str(self.repo_root),
                capture_output=True,
                text=True,
                encoding="utf-8",
                errors="replace",
                timeout=self.timeout_seconds,
                shell=False,
                check=False,
            )
        except FileNotFoundError as exc:
            raise CliError(f"Executable not found for command {cmd[0]!r}: {exc}") from exc
        except subprocess.TimeoutExpired as exc:
            raise CliError(
                f"Command {cmd!r} timed out after {self.timeout_seconds}s"
            ) from exc

        if proc.returncode != 0:
            err_detail = proc.stderr.strip() or proc.stdout.strip() or f"exit code {proc.returncode}"
            raise CliError(f"leychilena {subcommand} failed: {err_detail}")

        stdout = proc.stdout.strip()
        if not stdout:
            raise CliError(f"leychilena {subcommand} returned empty stdout")

        try:
            parsed = json.loads(stdout)
        except json.JSONDecodeError:
            # `lake exe` may emit build/info lines before the JSON line.
            parsed = None
            for line in reversed(stdout.splitlines()):
                line = line.strip()
                if line.startswith("{") and line.endswith("}"):
                    try:
                        parsed = json.loads(line)
                        break
                    except json.JSONDecodeError:
                        continue
            if parsed is None:
                raise CliError(
                    f"leychilena {subcommand} did not return valid JSON: {stdout[:300]}"
                )

        if not isinstance(parsed, dict):
            raise CliError(f"Expected JSON object from leychilena {subcommand}, got {type(parsed).__name__}")
        return parsed

    def calcular_plazo(
        self,
        desde: str,
        regimen: str = "admin",
        dias: int = 15,
        notificacion: str = "directa",
        region: str = "nacional",
    ) -> dict[str, Any]:
        """Calculate a legal deadline via `leychilena plazo`."""
        if not desde or not isinstance(desde, str):
            raise ValueError("'desde' must be a non-empty YYYY-MM-DD date string")
        if regimen not in ALLOWED_REGIMENES:
            raise ValueError(f"Invalid regimen {regimen!r}; allowed: {', '.join(ALLOWED_REGIMENES)}")
        if notificacion not in ALLOWED_NOTIFICACIONES:
            raise ValueError(
                f"Invalid notificacion {notificacion!r}; allowed: {', '.join(ALLOWED_NOTIFICACIONES)}"
            )
        if region not in ALLOWED_REGIONES:
            raise ValueError(f"Invalid region {region!r}; allowed: {', '.join(ALLOWED_REGIONES)}")
        if isinstance(dias, bool) or not isinstance(dias, int) or dias < 0:
            raise ValueError("'dias' must be a non-negative integer")

        return self.run_json(
            "plazo",
            [
                "--desde",
                desde,
                "--regimen",
                regimen,
                "--dias",
                str(dias),
                "--notificacion",
                notificacion,
                "--region",
                region,
                "--json",
            ],
        )

    def simular_igc(self, uta: int, socios: int = 1) -> dict[str, Any]:
        """Simulate Impuesto Global Complementario via `leychilena igc`."""
        if isinstance(uta, bool) or not isinstance(uta, int) or uta < 0:
            raise ValueError("'uta' must be a non-negative integer")
        if isinstance(socios, bool) or not isinstance(socios, int) or socios < 1:
            raise ValueError("'socios' must be an integer >= 1")

        return self.run_json(
            "igc",
            ["--uta", str(uta), "--socios", str(socios), "--json"],
        )

    def auditar_prescripcion(
        self,
        materia: str,
        meses: int,
        derecho_minimo_legal: bool = False,
        acreedor_incapaz: bool = False,
    ) -> dict[str, Any]:
        """Audit prescription status via `leychilena prescripcion`."""
        if materia not in ALLOWED_MATERIAS:
            raise ValueError(f"Invalid materia {materia!r}; allowed: {', '.join(ALLOWED_MATERIAS)}")
        if isinstance(meses, bool) or not isinstance(meses, int) or meses < 0:
            raise ValueError("'meses' must be a non-negative integer")
        if not isinstance(derecho_minimo_legal, bool):
            raise ValueError("'derecho_minimo_legal' must be a boolean")
        if not isinstance(acreedor_incapaz, bool):
            raise ValueError("'acreedor_incapaz' must be a boolean")

        args = ["--materia", materia, "--meses", str(meses)]
        if derecho_minimo_legal:
            args.append("--derecho-minimo-legal")
        if acreedor_incapaz:
            args.append("--acreedor-incapaz")
        args.append("--json")
        return self.run_json("prescripcion", args)

    def verificar_vigencia(self, regla: str, fecha_hecho: str) -> dict[str, Any]:
        """Verify point-in-time rule validity via `leychilena vigencia`."""
        if not regla or not isinstance(regla, str):
            raise ValueError("'regla' must be a non-empty rule identifier")
        if not fecha_hecho or not isinstance(fecha_hecho, str):
            raise ValueError("'fecha_hecho' must be a non-empty YYYY-MM-DD date string")

        return self.run_json(
            "vigencia",
            ["--regla", regla, "--fecha-hecho", fecha_hecho, "--json"],
        )
