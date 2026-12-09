"""Zero-dependency stdio JSON-RPC 2.0 MCP Server for `ley-chilena-lean`."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any, TextIO

from .bcn_citations import BcnCitationResolver, CitationNotFoundError
from .cli_bridge import (
    ALLOWED_MATERIAS,
    ALLOWED_NOTIFICACIONES,
    ALLOWED_REGIONES,
    ALLOWED_REGIMENES,
    CliBridge,
    CliError,
)

SERVER_NAME = "ley-chilena-mcp"
SERVER_VERSION = "1.0.0"
DEFAULT_PROTOCOL_VERSION = "2024-11-05"

TOOL_DEFINITIONS: list[dict[str, Any]] = [
    {
        "name": "calcular_plazo",
        "description": (
            "Calcula el vencimiento exacto de un plazo legal en Chile usando el motor formal "
            "en Lean 4 (`leychilena plazo`), considerando feriados oficiales de Chile (2020-2030), "
            "sábados inhábiles/hábiles según régimen, modo de notificación y ámbito regional."
        ),
        "inputSchema": {
            "type": "object",
            "properties": {
                "desde": {
                    "type": "string",
                    "description": "Fecha del acto o notificación en formato ISO YYYY-MM-DD.",
                },
                "regimen": {
                    "type": "string",
                    "enum": list(ALLOWED_REGIMENES),
                    "default": "admin",
                    "description": "Régimen legal de cómputo de plazos.",
                },
                "dias": {
                    "type": "integer",
                    "minimum": 0,
                    "default": 15,
                    "description": "Número de días del plazo.",
                },
                "notificacion": {
                    "type": "string",
                    "enum": list(ALLOWED_NOTIFICACIONES),
                    "default": "directa",
                    "description": "Modo de notificación del acto.",
                },
                "region": {
                    "type": "string",
                    "enum": list(ALLOWED_REGIONES),
                    "default": "nacional",
                    "description": "En Ñuble indique chillan, chillan-viejo o resto-nuble según la comuna. El feriado del 20 de agosto rige en Chillán y Chillán Viejo (Ley 20.768).",
                },
            },
            "required": ["desde"],
            "additionalProperties": False,
        },
    },
    {
        "name": "simular_igc",
        "description": (
            "Simula el Impuesto Global Complementario (DL 824 Art. 52) en UTA para una renta "
            "y opcionalmente evalúa su división entre socios (`leychilena igc`)."
        ),
        "inputSchema": {
            "type": "object",
            "properties": {
                "uta": {
                    "type": "integer",
                    "minimum": 0,
                    "description": "Renta imponible anual expresada en UTA enteras.",
                },
                "socios": {
                    "type": "integer",
                    "minimum": 1,
                    "default": 1,
                    "description": "Número de socios para simular distribución de renta.",
                },
            },
            "required": ["uta"],
            "additionalProperties": False,
        },
    },
    {
        "name": "auditar_prescripcion",
        "description": (
            "Audita si una acción legal se encuentra prescrita según su materia y meses "
            "transcurridos (`leychilena prescripcion`)."
        ),
        "inputSchema": {
            "type": "object",
            "properties": {
                "materia": {
                    "type": "string",
                    "enum": list(ALLOWED_MATERIAS),
                    "description": "Materia jurídica de la acción.",
                },
                "meses": {
                    "type": "integer",
                    "minimum": 0,
                    "description": "Meses transcurridos desde que se hizo exigible la obligación.",
                },
                "derecho_minimo_legal": {
                    "type": "boolean",
                    "default": False,
                    "description": "En materia laboral, aplica el plazo de 24 meses para derechos mínimos legales irrenunciables (Art. 510 inc. 1° CT).",
                },
                "acreedor_incapaz": {
                    "type": "boolean",
                    "default": False,
                    "description": "Evalúa suspensión en favor de acreedores incapaces (Art. 2520 CC: 120 meses en civil; no suspende en comercial Art. 822 inc. 2° CCom).",
                },
            },
            "required": ["materia", "meses"],
            "additionalProperties": False,
        },
    },
    {
        "name": "verificar_vigencia",
        "description": (
            "Verifica la vigencia histórica point-in-time de una norma o regla reformada "
            "para una fecha de hecho determinada (`leychilena vigencia`)."
        ),
        "inputSchema": {
            "type": "object",
            "properties": {
                "regla": {
                    "type": "string",
                    "description": "Identificador de la regla temporal (ej. 'ley19880-art53', 'ley19628-art16', 'ctrab-art22-jornada').",
                },
                "fecha_hecho": {
                    "type": "string",
                    "description": "Fecha del hecho en formato ISO YYYY-MM-DD.",
                },
            },
            "required": ["regla", "fecha_hecho"],
            "additionalProperties": False,
        },
    },
    {
        "name": "consultar_norma_bcn",
        "description": (
            "Consulta texto exacto de un artículo, URL oficial de la Biblioteca del Congreso "
            "Nacional (BCN) y hash SHA-256 verificable desde `data/bcn_hashes.json` y `data/corpus_chile_law/`."
        ),
        "inputSchema": {
            "type": "object",
            "properties": {
                "id_norma": {
                    "type": "integer",
                    "minimum": 1,
                    "description": "ID oficial BCN de la norma (ej. 242302, 172986, 210676).",
                },
                "norma": {
                    "type": "string",
                    "description": "Slug o nombre de la norma (ej. 'codigo-civil', 'ley-19880', 'Constitución Política').",
                },
                "articulo": {
                    "type": "string",
                    "description": "Número o designación del artículo (ej. '10', '1545', '25'). Si se omite, retorna metadatos de la norma.",
                },
            },
            "additionalProperties": False,
        },
    },
]


_HERMENEUTICS_METADATA: dict[str, dict[str, Any]] = {
    "calcular_plazo": {
        "justificacion_interna": "Deducción formal en Lean 4 (LeyChilena.Kernel.Calendario) sobre calendario gregoriano y 215 feriados oficiales BCN (2020-2030).",
        "eleccion_hermeneutica": "Se aplica el régimen de días y modalidad de notificación seleccionados por el usuario (Art. 48 CC / Art. 25 Ley 19.880 / Art. 66 CPC / Art. 10 CT).",
        "cuestiones_criticas_walton": [
            "¿La notificación se practicó en fecha/modalidad distinta o medió entorpecimiento (Art. 79 CPC)?",
            "¿Aplica un feriado local específico o regla especial (ej. Art. 35 ter CT / Ley 20.983)?",
        ],
    },
    "simular_igc": {
        "justificacion_interna": "Deducción aritmética exacta en MilliUTA sobre la escala progresiva del Art. 52 DL 824.",
        "eleccion_hermeneutica": "Se evalúa la escala general del Art. 52 LIR sobre la renta declarada, sin recalificación antielusiva previa.",
        "cuestiones_criticas_walton": [
            "¿La división entre socios tiene sustancia económica real o es elusiva (NGA Arts. 4 bis-quinquies CT)?",
            "¿Aplican retiros desproporcionados (Art. 14 A N° 9 / Art. 21 LIR 40%) o Art. 53 LIR (cónyuges)?",
        ],
    },
    "auditar_prescripcion": {
        "justificacion_interna": "Comparación deductiva en Lean 4 entre meses transcurridos y el umbral legal de prescripción por materia.",
        "eleccion_hermeneutica": "La tesis interpretativa depende de la materia y los flags explícitos (--derecho-minimo-legal Art. 510 inc. 1° CT; --acreedor-incapaz Art. 2520 CC vs Art. 822 inc. 2° CCom).",
        "cuestiones_criticas_walton": [
            "¿Hubo interrupción civil/natural o suspensión de la prescripción (Arts. 2503, 2509, 2518 CC)?",
            "¿En materia laboral, la acción versa sobre derechos mínimos irrenunciables (24m) o beneficios contractuales (6m)?",
        ],
    },
    "verificar_vigencia": {
        "justificacion_interna": "Evaluación temporal point-in-time en Lean 4 (LeyChilena.Kernel.Vigencia) sobre intervalos vigenciaDesde/vigenciaHasta.",
        "eleccion_hermeneutica": "Se toma `fecha_hecho` como punto de conexión temporal (en Art. 53 CT / Ley 21.713, corresponde a la fecha de pago efectivo).",
        "cuestiones_criticas_walton": [
            "¿La norma invocada se encontraba en vacancia legal (ej. Ley 21.719/21.855 hasta 2027-10-15) o aplica ultraactividad?",
            "¿La fecha relevante jurídica es la del hecho, la del acto administrativo o la del pago efectivo?",
        ],
    },
    "consultar_norma_bcn": {
        "justificacion_interna": "Recuperación determinista de texto normativo, URL canónica BCN y sello SHA-256 desde data/bcn_hashes.json y corpus verificado.",
        "eleccion_hermeneutica": "Se entrega el texto literal vigente (Normtext); la construcción de la norma aplicable (Rechtsnorm) requiere interpretación sistemática.",
        "cuestiones_criticas_walton": [
            "¿Existe una ley especial posterior o modificatoria aún no incorporada al texto refundido consultado?",
            "¿El artículo citado remite a un reglamento o norma complementaria necesaria para su aplicación?",
        ],
    },
}


class LeyChilenaMCPServer:
    """MCP JSON-RPC 2.0 server dispatching deterministic tools."""

    def __init__(
        self,
        repo_root: Path | str | None = None,
        cli_bridge: CliBridge | None = None,
        citation_resolver: BcnCitationResolver | None = None,
    ) -> None:
        self.cli = cli_bridge or CliBridge(repo_root=repo_root)
        self.citations = citation_resolver or BcnCitationResolver(repo_root=repo_root)

    def list_tools(self) -> list[dict[str, Any]]:
        """Return MCP tool definitions."""
        return TOOL_DEFINITIONS

    def call_tool(self, name: str, arguments: dict[str, Any] | None = None) -> dict[str, Any]:
        """Execute a named tool and return its structured JSON result."""
        args = arguments or {}
        if not isinstance(args, dict):
            raise ValueError("Tool arguments must be a JSON object")

        if name == "calcular_plazo":
            if "desde" not in args:
                raise ValueError("Missing required argument 'desde'")
            res = self.cli.calcular_plazo(
                desde=args["desde"],
                regimen=args.get("regimen", "admin"),
                dias=args.get("dias", 15),
                notificacion=args.get("notificacion", "directa"),
                region=args.get("region", "nacional"),
            )
            return _attach_hermeneutics(name, res)

        if name == "simular_igc":
            if "uta" not in args:
                raise ValueError("Missing required argument 'uta'")
            res = self.cli.simular_igc(
                uta=args["uta"],
                socios=args.get("socios", 1),
            )
            return _attach_hermeneutics(name, res)

        if name == "auditar_prescripcion":
            if "materia" not in args or "meses" not in args:
                raise ValueError("Missing required arguments 'materia' and 'meses'")
            res = self.cli.auditar_prescripcion(
                materia=args["materia"],
                meses=args["meses"],
                derecho_minimo_legal=args.get("derecho_minimo_legal", False),
                acreedor_incapaz=args.get("acreedor_incapaz", False),
            )
            return _attach_hermeneutics(name, res)

        if name == "verificar_vigencia":
            if "regla" not in args or "fecha_hecho" not in args:
                raise ValueError("Missing required arguments 'regla' and 'fecha_hecho'")
            res = self.cli.verificar_vigencia(
                regla=args["regla"],
                fecha_hecho=args["fecha_hecho"],
            )
            return _attach_hermeneutics(name, res)

        if name == "consultar_norma_bcn":
            res = self.citations.consultar_norma_bcn(
                id_norma=args.get("id_norma"),
                norma=args.get("norma"),
                articulo=args.get("articulo"),
            )
            return _attach_hermeneutics(name, res)

        raise KeyError(f"Unknown tool: {name}")

    def handle_request(self, request: dict[str, Any]) -> dict[str, Any] | None:
        """Handle a single JSON-RPC 2.0 request or notification."""
        if not isinstance(request, dict) or request.get("jsonrpc") != "2.0":
            return _jsonrpc_error(None, -32600, "Invalid Request")

        req_id = request.get("id")
        method = request.get("method")
        params = request.get("params") or {}

        # Notifications have no `id` and expect no response.
        if req_id is None and isinstance(method, str) and method.startswith("notifications/"):
            return None

        if not isinstance(method, str):
            return _jsonrpc_error(req_id, -32600, "Invalid Request: missing method")

        if method == "initialize":
            client_proto = params.get("protocolVersion") if isinstance(params, dict) else None
            proto = client_proto if isinstance(client_proto, str) and client_proto else DEFAULT_PROTOCOL_VERSION
            return _jsonrpc_result(
                req_id,
                {
                    "protocolVersion": proto,
                    "capabilities": {"tools": {"listChanged": False}},
                    "serverInfo": {"name": SERVER_NAME, "version": SERVER_VERSION},
                },
            )

        if method == "ping":
            return _jsonrpc_result(req_id, {})

        if method == "tools/list":
            return _jsonrpc_result(req_id, {"tools": self.list_tools()})

        if method == "tools/call":
            if not isinstance(params, dict) or not isinstance(params.get("name"), str):
                return _jsonrpc_error(req_id, -32602, "Invalid params: 'name' is required")
            tool_name = params["name"]
            tool_args = params.get("arguments") or {}
            try:
                result = self.call_tool(tool_name, tool_args)
            except KeyError as exc:
                return _jsonrpc_error(req_id, -32602, str(exc))
            except (ValueError, CliError, CitationNotFoundError) as exc:
                return _jsonrpc_result(
                    req_id,
                    {
                        "content": [
                            {
                                "type": "text",
                                "text": json.dumps({"error": str(exc)}, ensure_ascii=False),
                            }
                        ],
                        "isError": True,
                    },
                )
            return _jsonrpc_result(
                req_id,
                {
                    "content": [
                        {
                            "type": "text",
                            "text": json.dumps(result, ensure_ascii=False, indent=2),
                        }
                    ],
                    "isError": False,
                },
            )

        if req_id is None:
            return None
        return _jsonrpc_error(req_id, -32601, f"Method not found: {method}")

    def serve_stdio(
        self,
        stdin: TextIO | None = None,
        stdout: TextIO | None = None,
    ) -> None:
        """Run the line-delimited JSON-RPC 2.0 loop on stdio."""
        in_stream = stdin or sys.stdin
        out_stream = stdout or sys.stdout

        for raw_line in in_stream:
            line = raw_line.strip()
            if not line:
                continue
            try:
                payload = json.loads(line)
            except json.JSONDecodeError as exc:
                resp = _jsonrpc_error(None, -32700, f"Parse error: {exc}")
                out_stream.write(json.dumps(resp, ensure_ascii=False) + "\n")
                out_stream.flush()
                continue

            resp = self.handle_request(payload)
            if resp is not None:
                out_stream.write(json.dumps(resp, ensure_ascii=False) + "\n")
                out_stream.flush()


def _attach_hermeneutics(tool_name: str, result: dict[str, Any]) -> dict[str, Any]:
    """Ensure every MCP tool response explicitly separates internal justification, hermeneutic choice, and Walton questions."""
    meta = _HERMENEUTICS_METADATA.get(tool_name)
    if not meta:
        return result
    enriched = dict(result)
    enriched.setdefault("justificacion_interna", meta["justificacion_interna"])
    enriched.setdefault("eleccion_hermeneutica", meta["eleccion_hermeneutica"])
    enriched.setdefault("cuestiones_criticas_walton", list(meta["cuestiones_criticas_walton"]))
    return enriched


def _jsonrpc_result(req_id: Any, result: dict[str, Any]) -> dict[str, Any]:
    return {"jsonrpc": "2.0", "id": req_id, "result": result}


def _jsonrpc_error(req_id: Any, code: int, message: str) -> dict[str, Any]:
    return {"jsonrpc": "2.0", "id": req_id, "error": {"code": code, "message": message}}


def main(argv: list[str] | None = None) -> int:
    """CLI entry point for `ley-chilena-mcp`."""
    parser = argparse.ArgumentParser(description="Run ley-chilena-mcp stdio MCP server.")
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=None,
        help="Path to ley-chilena-lean repository root.",
    )
    args = parser.parse_args(argv)
    server = LeyChilenaMCPServer(repo_root=args.repo_root)
    server.serve_stdio()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
