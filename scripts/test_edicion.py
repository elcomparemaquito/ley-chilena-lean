"""Pruebas negativas de distribución. Los cambios simulados ocurren en memoria."""
from unittest import TestCase, main
from unittest.mock import patch
from pathlib import Path
from zipfile import ZipFile
from tempfile import TemporaryDirectory

import edicion


class Edicion(TestCase):
    def test_inventario_cerrado(self):
        files = edicion.laboratorio([])
        self.assertEqual(set(files), set("""
          index.html estudio.js estudio.css edicion.js engine/expediente.js engine/escala52.js engine/inicio.js
          engine/feriados177.js engine/revisor-finiquito.js engine/recargo168.js LICENSE LEEME.md fuentes.json
        """.split()))
        for name,body in files.items():
            self.assertNotIn(b"%PDF-",body,name)
            self.assertNotIn(b"data:application/pdf",body,name)
        for name in edicion.biblioteca():
            self.assertNotIn(name.split("/")[0],["output",".lake","tmp"])
            self.assertNotIn("investigacion/v1",name)
            self.assertNotIn("ejemplos-pdf",name)
            self.assertNotIn("coordinacion",name)
            self.assertNotIn("hipotesis",name)
            self.assertFalse(name.endswith((".pdf",".zip",".exe",".msi")))

    def test_cambios_bloquean_empaquetado(self):
        real = edicion.leer
        for path in ["data/feriados_chile.json","web/engine/feriados177.js",
                     "LeyChilena/Kernel/FeriadosChileData.lean","docs/investigacion/v2/comparacion.json",
                     "docs/investigacion/v3_1/Inicio.lean","web/engine/inicio.js",
                     "docs/preguntas/lecturas-bcn.json","web/estudio.js","LeyChilena/Kernel/Evidencia.lean"]:
            with self.subTest(path=path), patch.object(edicion,"leer",
                    side_effect=lambda p: real(p)+(b" " if p==path else b"")):
                with self.assertRaisesRegex(ValueError,"Cambió"):
                    edicion.laboratorio([])
        inventario=edicion.inventario()
        inventario["articulos"]["LAB-177"]["207436/177"]["sha256"]="0"*64
        with patch.object(edicion,"inventario",return_value=inventario):
            with self.assertRaisesRegex(ValueError,"Cambió"):
                edicion.laboratorio([])

    def test_determinismo(self):
        with TemporaryDirectory() as tmp,patch.object(edicion,"OUT",Path(tmp)):
            for kind,files in [("web",edicion.laboratorio([])),("metodos",edicion.biblioteca())]:
                a=edicion.zipfile(kind+"-a.zip",files)
                b=edicion.zipfile(kind+"-b.zip",dict(reversed(list(files.items()))))
                self.assertEqual(a.read_bytes(),b.read_bytes())
                with ZipFile(a) as z:
                    self.assertIsNone(z.testzip())
                    self.assertEqual(len(z.namelist()),len(files)+1)

if __name__=="__main__":
    main()
