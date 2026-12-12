"""Pruebas de ingestión aisladas. No acceden a la red."""
import io
from pathlib import Path
import re
import unittest
from unittest.mock import patch
from urllib.error import HTTPError

from articulos_bcn import buscar_texto
import radar_diario_oficial as radar
import sync_bcn_completo as sync


class Fuentes(unittest.TestCase):
    def test_rotulos(self):
        casos = ["66", "66 quinquies", "152 quáter Ñ", "152 quáter O bis", "183-AA", "211-B bis"]
        registros = []
        for n in casos:
            art = {"numero": "#2", "texto": f"Artículo {n}.- El ejemplo."}
            self.assertEqual(sync.classify_article(art)[0], n)
            registros.append(art)
        data = {"articulos": list(reversed(registros))}
        for art, n in zip(registros, casos):
            self.assertEqual(buscar_texto(data, n), art["texto"])
        self.assertIsNone(buscar_texto(data, "152"))
        data["articulos"].append({"numero": "66", "texto": "Art. 66. Otro texto"})
        self.assertIsNone(buscar_texto(data, "66"))

    def test_catalogo_trabajo(self):
        s = Path("LeyChilena/Codigos/CodigoTrabajo_Completo.lean").read_text(encoding="utf-8")
        for n in ["66", "66 quinquies", "152 quáter Ñ", "152 quáter O ter", "183-AA", "211-B bis"]:
            self.assertEqual(s.count(f'numero := "{n}"'), 1)
        for n, t in re.findall(r'numero := "([^"]+)".*?resumen := "([^"]+)', s):
            self.assertEqual(sync.classify_article({"texto": t, "numero": n})[0], n)

    @patch("sync_bcn_completo.time.sleep")
    @patch("sync_bcn_completo.urllib.request.urlopen")
    def test_limite_por_servidor(self, abrir, dormir):
        abrir.side_effect = [HTTPError("https://example.org", 429, "", {"Retry-After": "31"}, None),
                             io.BytesIO(b"<ok/>")]
        self.assertEqual(sync.http_get_with_backoff("https://example.org", rate_limit=0), b"<ok/>")
        dormir.assert_called_once_with(31)

    @patch("radar_diario_oficial.fetch_xml", return_value=b"<Norma/>")
    def test_radar_incompleto(self, _):
        reporte = radar.run_live_radar(Path("data/bcn_hashes.json"), rate_limit=0, max_norms=1)
        self.assertTrue(reporte["errores"])
        self.assertEqual(reporte["totalAuditados"], 0)
        with patch.object(radar, "run_live_radar", return_value=reporte), \
             patch("sys.argv", ["radar"]), patch("sys.stdout", io.StringIO()), patch("sys.stderr", io.StringIO()):
            self.assertNotEqual(radar.main(), 0)


if __name__ == "__main__":
    unittest.main()
