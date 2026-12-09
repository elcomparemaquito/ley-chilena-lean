"""Unit and integration tests for `ley-chilena-mcp`."""

from __future__ import annotations

import hashlib
import io
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

MCP_DIR = Path(__file__).resolve().parents[1]
REPO_ROOT = MCP_DIR.parent
if str(MCP_DIR) not in sys.path:
    sys.path.insert(0, str(MCP_DIR))

from ley_chilena_mcp.bcn_citations import (  # noqa: E402
    BcnCitationResolver,
    CitationNotFoundError,
    normalize_article_number,
)
from ley_chilena_mcp.cli_bridge import CliBridge, CliError  # noqa: E402
from ley_chilena_mcp.server import LeyChilenaMCPServer  # noqa: E402


def _has_compiled_binary() -> bool:
    return any(
        (REPO_ROOT / ".lake" / "build" / "bin" / name).is_file()
        for name in ("leychilena.exe", "leychilena")
    )


def _expected_bcn_hash(id_norma: int, articulo: str) -> str:
    data = json.loads((REPO_ROOT / "data" / "bcn_hashes.json").read_text(encoding="utf-8"))
    for entry in data.get("articles", []):
        if entry.get("idNorma") == id_norma and str(entry.get("articulo")) == articulo:
            return str(entry["sha256"])
    raise AssertionError(f"Missing ({id_norma}, {articulo}) in data/bcn_hashes.json")


class TestCliBridge(unittest.TestCase):
    def setUp(self) -> None:
        self.bridge = CliBridge(repo_root=REPO_ROOT, binary_path="/fake/leychilena")

    def test_calcular_plazo_builds_expected_args(self) -> None:
        fake_stdout = json.dumps(
            {
                "regimen": "admin",
                "fecha_acto": "2026-12-08",
                "fecha_vencimiento": "2026-12-15",
                "dias_plazo": 5,
            }
        )
        completed = subprocess.CompletedProcess(
            args=[], returncode=0, stdout=fake_stdout, stderr=""
        )
        with patch("ley_chilena_mcp.cli_bridge.subprocess.run", return_value=completed) as mock_run:
            res = self.bridge.calcular_plazo(
                desde="2026-12-08",
                regimen="admin",
                dias=5,
                notificacion="directa",
                region="nacional",
            )
        self.assertEqual(res["fecha_vencimiento"], "2026-12-15")
        cmd = mock_run.call_args.args[0]
        self.assertEqual(
            cmd[1:],
            [
                "plazo",
                "--desde",
                "2026-12-08",
                "--regimen",
                "admin",
                "--dias",
                "5",
                "--notificacion",
                "directa",
                "--region",
                "nacional",
                "--json",
            ],
        )

    def test_plazo_requiere_ambito_comunal_en_nuble(self) -> None:
        with patch.object(self.bridge, "run_json", return_value={}) as run_json:
            with self.assertRaisesRegex(ValueError, "chillan-viejo"):
                self.bridge.calcular_plazo(desde="2026-08-19", region="nuble")
            run_json.assert_not_called()
            for region in ("chillan", "chillan-viejo", "resto-nuble"):
                self.bridge.calcular_plazo(desde="2026-08-19", region=region)
                args = run_json.call_args.args[1]
                self.assertEqual(args[args.index("--region") + 1], region)

    def test_simular_igc_builds_expected_args(self) -> None:
        fake_stdout = json.dumps({"uta": 100, "socios": 2, "ahorro_uta": 8.08})
        completed = subprocess.CompletedProcess(
            args=[], returncode=0, stdout=fake_stdout, stderr=""
        )
        with patch("ley_chilena_mcp.cli_bridge.subprocess.run", return_value=completed) as mock_run:
            res = self.bridge.simular_igc(uta=100, socios=2)
        self.assertEqual(res["ahorro_uta"], 8.08)
        cmd = mock_run.call_args.args[0]
        self.assertEqual(cmd[1:], ["igc", "--uta", "100", "--socios", "2", "--json"])

    def test_auditar_prescripcion_builds_expected_args(self) -> None:
        fake_stdout = json.dumps({"materia": "civil", "meses": 60, "prescrito": True})
        completed = subprocess.CompletedProcess(
            args=[], returncode=0, stdout=fake_stdout, stderr=""
        )
        with patch("ley_chilena_mcp.cli_bridge.subprocess.run", return_value=completed) as mock_run:
            res = self.bridge.auditar_prescripcion(
                materia="laboral",
                meses=18,
                derecho_minimo_legal=True,
                acreedor_incapaz=False,
            )
        self.assertTrue(res["prescrito"])
        cmd = mock_run.call_args.args[0]
        self.assertEqual(
            cmd[1:],
            [
                "prescripcion",
                "--materia",
                "laboral",
                "--meses",
                "18",
                "--derecho-minimo-legal",
                "--json",
            ],
        )

    def test_verificar_vigencia_builds_expected_args(self) -> None:
        fake_stdout = json.dumps(
            {
                "regla": "ley19880-art53",
                "fecha_hecho": "2025-06-01",
                "estado": "vigente",
                "valor": "2 años",
            }
        )
        completed = subprocess.CompletedProcess(
            args=[], returncode=0, stdout=fake_stdout, stderr=""
        )
        with patch("ley_chilena_mcp.cli_bridge.subprocess.run", return_value=completed) as mock_run:
            res = self.bridge.verificar_vigencia(
                regla="ley19880-art53", fecha_hecho="2025-06-01"
            )
        self.assertEqual(res["regla"], "ley19880-art53")
        cmd = mock_run.call_args.args[0]
        self.assertEqual(
            cmd[1:],
            ["vigencia", "--regla", "ley19880-art53", "--fecha-hecho", "2025-06-01", "--json"],
        )

    def test_nonzero_exit_raises_cli_error(self) -> None:
        completed = subprocess.CompletedProcess(
            args=[], returncode=1, stdout="", stderr="Error: fecha inválida"
        )
        with patch("ley_chilena_mcp.cli_bridge.subprocess.run", return_value=completed):
            with self.assertRaises(CliError) as ctx:
                self.bridge.calcular_plazo(desde="bad-date")
        self.assertIn("fecha inválida", str(ctx.exception))

    def test_validation_errors(self) -> None:
        with self.assertRaises(ValueError):
            self.bridge.calcular_plazo(desde="2026-12-08", regimen="desconocido")
        with self.assertRaises(ValueError):
            self.bridge.calcular_plazo(desde="2026-12-08", dias=-1)
        with self.assertRaises(ValueError):
            self.bridge.simular_igc(uta=-5)
        with self.assertRaises(ValueError):
            self.bridge.simular_igc(uta=10, socios=0)
        with self.assertRaises(ValueError):
            self.bridge.auditar_prescripcion(materia="invalida", meses=10)
        with self.assertRaises(ValueError):
            self.bridge.verificar_vigencia(regla="", fecha_hecho="2026-12-08")

    @unittest.skipUnless(_has_compiled_binary(), "leychilena binary not built")
    def test_real_binary_plazo_igc_prescripcion(self) -> None:
        real_bridge = CliBridge(repo_root=REPO_ROOT)
        plazo = real_bridge.calcular_plazo(
            desde="2026-12-08", regimen="admin", dias=5, notificacion="directa", region="nacional"
        )
        self.assertEqual(plazo["fecha_vencimiento"], "2026-12-15")

        igc = real_bridge.simular_igc(uta=100, socios=2)
        self.assertEqual(igc["uta"], 100)
        self.assertEqual(igc["socios"], 2)

        presc = real_bridge.auditar_prescripcion(materia="civil", meses=60)
        self.assertTrue(presc["prescrito"])

        presc_lab = real_bridge.auditar_prescripcion(
            materia="laboral", meses=18, derecho_minimo_legal=True
        )
        self.assertEqual(presc_lab["plazo_base_meses"], 24)
        self.assertFalse(presc_lab["prescrito"])
        self.assertTrue(presc_lab["derecho_minimo_legal"])

        presc_civ_inc = real_bridge.auditar_prescripcion(
            materia="civil", meses=72, acreedor_incapaz=True
        )
        self.assertEqual(presc_civ_inc["plazo_base_meses"], 120)
        self.assertFalse(presc_civ_inc["prescrito"])
        self.assertTrue(presc_civ_inc["acreedor_incapaz"])

        presc_com_inc = real_bridge.auditar_prescripcion(
            materia="comercial", meses=50, acreedor_incapaz=True
        )
        self.assertEqual(presc_com_inc["plazo_base_meses"], 48)
        self.assertTrue(presc_com_inc["prescrito"])
        self.assertTrue(presc_com_inc["acreedor_incapaz"])

        vig_2025 = real_bridge.verificar_vigencia(
            regla="ley19880-art53", fecha_hecho="2025-06-01"
        )
        self.assertEqual(vig_2025["regla"], "ley19880-art53")

        vig_2026 = real_bridge.verificar_vigencia(
            regla="ley19880-art53", fecha_hecho="2026-11-01"
        )
        self.assertEqual(vig_2026["regla"], "ley19880-art53")
        self.assertNotEqual(vig_2025, vig_2026)

        vig_datos = real_bridge.verificar_vigencia(
            regla="ley21719-datos", fecha_hecho="2026-12-08"
        )
        self.assertEqual(vig_datos.get("estado"), "enVacanciaLegal")


class TestBcnCitations(unittest.TestCase):
    def setUp(self) -> None:
        self.resolver = BcnCitationResolver(repo_root=REPO_ROOT)

    def test_normalize_article_number(self) -> None:
        self.assertEqual(normalize_article_number("Art. 10°"), "10")
        self.assertEqual(normalize_article_number("Artículo 25º."), "25")
        self.assertEqual(normalize_article_number("1545"), "1545")

    def test_consultar_cpr_art10_by_id_norma(self) -> None:
        res = self.resolver.consultar_norma_bcn(id_norma=242302, articulo="10")
        self.assertEqual(res["idNorma"], 242302)
        self.assertEqual(res["bcn_url"], "https://www.bcn.cl/leychile/navegar?idNorma=242302")
        self.assertEqual(len(res["sha256"]), 64)
        self.assertEqual(res["sha256"], _expected_bcn_hash(242302, "10"))
        self.assertEqual(res["hash_source"], "bcn_hashes.json")
        self.assertIn("chilenos", res["texto"].lower())
        self.assertNotIn("cpr art. 10", res["texto"].lower())

    @unittest.skipUnless(
        (REPO_ROOT / "data" / "corpus_chile_law" / "codigo-civil.json").is_file(),
        "corpus_chile_law is gitignored in clean CI clones",
    )
    def test_consultar_codigo_civil_art1545_by_slug(self) -> None:
        res = self.resolver.consultar_norma_bcn(norma="codigo-civil", articulo="Art. 1545")
        self.assertEqual(res["idNorma"], 172986)
        self.assertEqual(res["bcn_url"], "https://www.bcn.cl/leychile/navegar?idNorma=172986")
        self.assertEqual(
            res["sha256"],
            hashlib.sha256(res["texto"].encode("utf-8")).hexdigest(),
        )
        self.assertIn("contrato", res["texto"].lower())

    def test_consultar_norma_metadata_without_articulo(self) -> None:
        res = self.resolver.consultar_norma_bcn(norma="ley-19880")
        self.assertEqual(res["idNorma"], 210676)
        self.assertEqual(res["bcn_url"], "https://www.bcn.cl/leychile/navegar?idNorma=210676")
        self.assertGreaterEqual(res["hashed_articles_count"], 1)
        if "totalArticulos" in res:
            self.assertGreater(res["totalArticulos"], 0)

    def test_clean_ci_without_corpus_dir(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            tmp_root = Path(tmpdir)
            tmp_data = tmp_root / "data"
            tmp_data.mkdir(parents=True, exist_ok=True)
            shutil.copy2(REPO_ROOT / "data" / "bcn_hashes.json", tmp_data / "bcn_hashes.json")
            vig_src = REPO_ROOT / "data" / "vigencias_historicas.json"
            if vig_src.is_file():
                shutil.copy2(vig_src, tmp_data / "vigencias_historicas.json")

            ci_resolver = BcnCitationResolver(repo_root=tmp_root)

            ley_meta = ci_resolver.consultar_norma_bcn(norma="ley-19880")
            self.assertEqual(ley_meta["idNorma"], 210676)
            self.assertGreaterEqual(ley_meta["hashed_articles_count"], 1)
            if vig_src.is_file():
                reglas = [v.get("reglaId") for v in ley_meta.get("vigencias_historicas", [])]
                self.assertIn("ley19880-art53", reglas)

            cc_meta = ci_resolver.consultar_norma_bcn(norma="codigo-civil")
            self.assertEqual(cc_meta["idNorma"], 172986)

            cpr_art10 = ci_resolver.consultar_norma_bcn(id_norma=242302, articulo="Art. 10°")
            self.assertEqual(len(cpr_art10["sha256"]), 64)
            self.assertEqual(cpr_art10["sha256"], _expected_bcn_hash(242302, "10"))
            self.assertEqual(cpr_art10["hash_source"], "bcn_hashes.json")
            self.assertNotIn("cpr art. 10", cpr_art10["texto"].lower())

    def test_missing_norm_or_article_raises(self) -> None:
        with self.assertRaises(CitationNotFoundError):
            self.resolver.consultar_norma_bcn(id_norma=999999999, articulo="1")
        with self.assertRaises(CitationNotFoundError):
            self.resolver.consultar_norma_bcn(norma="codigo-civil", articulo="999999")
        with self.assertRaises(ValueError):
            self.resolver.consultar_norma_bcn()


class TestMcpServerProtocol(unittest.TestCase):
    def setUp(self) -> None:
        self.bridge = CliBridge(repo_root=REPO_ROOT, binary_path="/fake/leychilena")
        self.resolver = BcnCitationResolver(repo_root=REPO_ROOT)
        self.server = LeyChilenaMCPServer(
            repo_root=REPO_ROOT,
            cli_bridge=self.bridge,
            citation_resolver=self.resolver,
        )

    def test_initialize_and_tools_list(self) -> None:
        init_resp = self.server.handle_request(
            {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "initialize",
                "params": {"protocolVersion": "2024-11-05"},
            }
        )
        assert init_resp is not None
        self.assertEqual(init_resp["result"]["serverInfo"]["name"], "ley-chilena-mcp")
        self.assertEqual(init_resp["result"]["protocolVersion"], "2024-11-05")

        notif = self.server.handle_request(
            {"jsonrpc": "2.0", "method": "notifications/initialized"}
        )
        self.assertIsNone(notif)

        tools_resp = self.server.handle_request(
            {"jsonrpc": "2.0", "id": 2, "method": "tools/list"}
        )
        assert tools_resp is not None
        tools = tools_resp["result"]["tools"]
        names = [t["name"] for t in tools]
        self.assertEqual(
            names,
            [
                "calcular_plazo",
                "simular_igc",
                "auditar_prescripcion",
                "verificar_vigencia",
                "consultar_norma_bcn",
            ],
        )

    def test_stdio_roundtrip(self) -> None:
        requests = [
            json.dumps({"jsonrpc": "2.0", "id": 1, "method": "ping"}),
            json.dumps(
                {
                    "jsonrpc": "2.0",
                    "id": 2,
                    "method": "tools/call",
                    "params": {
                        "name": "consultar_norma_bcn",
                        "arguments": {"id_norma": 242302, "articulo": "10"},
                    },
                }
            ),
            "{invalid json",
            json.dumps({"jsonrpc": "2.0", "id": 3, "method": "unknown/method"}),
        ]
        stdin = io.StringIO("\n".join(requests) + "\n")
        stdout = io.StringIO()
        self.server.serve_stdio(stdin=stdin, stdout=stdout)

        lines = [json.loads(line) for line in stdout.getvalue().splitlines() if line.strip()]
        self.assertEqual(len(lines), 4)
        self.assertEqual(lines[0]["result"], {})
        self.assertFalse(lines[1]["result"]["isError"])
        tool_payload = json.loads(lines[1]["result"]["content"][0]["text"])
        self.assertEqual(tool_payload["idNorma"], 242302)
        self.assertIn("justificacion_interna", tool_payload)
        self.assertIn("eleccion_hermeneutica", tool_payload)
        self.assertGreaterEqual(len(tool_payload["cuestiones_criticas_walton"]), 1)
        self.assertEqual(lines[2]["error"]["code"], -32700)
        self.assertEqual(lines[3]["error"]["code"], -32601)

    def test_tool_error_returns_is_error_true(self) -> None:
        resp = self.server.handle_request(
            {
                "jsonrpc": "2.0",
                "id": 10,
                "method": "tools/call",
                "params": {
                    "name": "consultar_norma_bcn",
                    "arguments": {"id_norma": 999999999, "articulo": "1"},
                },
            }
        )
        assert resp is not None
        self.assertTrue(resp["result"]["isError"])
        err = json.loads(resp["result"]["content"][0]["text"])
        self.assertIn("error", err)

    def test_unknown_tool_returns_invalid_params(self) -> None:
        resp = self.server.handle_request(
            {
                "jsonrpc": "2.0",
                "id": 11,
                "method": "tools/call",
                "params": {"name": "no_such_tool", "arguments": {}},
            }
        )
        assert resp is not None
        self.assertEqual(resp["error"]["code"], -32602)


if __name__ == "__main__":
    unittest.main()
