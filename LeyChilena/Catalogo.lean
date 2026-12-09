/-
  LeyChilena/Catalogo.lean
  Catálogo verificado de cuerpos normativos chilenos y métricas del corpus
  `legalize-dev/legalize-cl` (generado por `scripts/batch_ingest.py`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Catalogo

open LeyChilena.Kernel

/-- Total de normas consolidadas auditadas en `legalize-dev/legalize-cl`. -/
def totalNormasCorpus : Nat := 6401

/-- Total de artículos extraídos del corpus `legalize-cl`. -/
def totalArticulosCorpus : Nat := 50546

/-- Normas del corpus sin artículos estructurados detectados. -/
def normasSinArticulos : Nat := 1393

/-- Referencias cruzadas a `Ley N° ...` no resueltas dentro del subconjunto `legalize-cl`. -/
def referenciasLeyNoResueltas : Nat := 1120

/-- Constitución Política de la República de Chile (`idNorma := 242302`, fuente: legalize-cl + BCN). -/
def refConstitucion (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 242302
    nombreNorma := "Constitución Política de la República de Chile"
    articulo := articulo
    inciso := inciso
    jerarquia := .constitucion }

/-- Código Civil (DFL 1, 2000, Min. Justicia) (`idNorma := 172986`, fuente: legalize-cl + BCN). -/
def refCodigoCivil (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 172986
    nombreNorma := "Código Civil (DFL 1, 2000, Min. Justicia)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código Penal (`idNorma := 1984`, fuente: BCN XML (ausente en legalize-cl)). -/
def refCodigoPenal (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1984
    nombreNorma := "Código Penal"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código del Trabajo (DFL 1, 2002) (`idNorma := 207436`, fuente: legalize-cl + BCN). -/
def refCodigoTrabajo (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 207436
    nombreNorma := "Código del Trabajo (DFL 1, 2002)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código Tributario (DL 830, 1974) (`idNorma := 6374`, fuente: legalize-cl + BCN). -/
def refCodigoTributario (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 6374
    nombreNorma := "Código Tributario (DL 830, 1974)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código de Procedimiento Civil (Ley 1.552) (`idNorma := 22740`, fuente: BCN XML (ausente en legalize-cl)). -/
def refCodigoProcedimientoCivil (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 22740
    nombreNorma := "Código de Procedimiento Civil (Ley 1.552)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código Procesal Penal (Ley 19.696) (`idNorma := 176595`, fuente: BCN XML (ausente en legalize-cl)). -/
def refCodigoProcesalPenal (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 176595
    nombreNorma := "Código Procesal Penal (Ley 19.696)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código de Comercio (`idNorma := 1974`, fuente: BCN XML (ausente en legalize-cl)). -/
def refCodigoComercio (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1974
    nombreNorma := "Código de Comercio"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Código Orgánico de Tribunales (Ley 7.421) (`idNorma := 25563`, fuente: BCN XML (ausente en legalize-cl)). -/
def refCodigoOrganicoTribunales (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 25563
    nombreNorma := "Código Orgánico de Tribunales (Ley 7.421)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrganicaConst }

/-- Ley N° 19.880 (Bases de los Procedimientos Administrativos) (`idNorma := 210676`, fuente: BCN XML (ausente en legalize-cl)). -/
def refLey19880 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 210676
    nombreNorma := "Ley N° 19.880 (Bases de los Procedimientos Administrativos)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- LOC N° 18.575 (Bases Generales de la Administración del Estado) (`idNorma := 191865`, fuente: legalize-cl + BCN). -/
def refLey18575 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 191865
    nombreNorma := "LOC N° 18.575 (Bases Generales de la Administración del Estado)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrganicaConst }

/-- Ley N° 19.496 (Protección de los Derechos de los Consumidores) (`idNorma := 61438`, fuente: BCN XML (ausente en legalize-cl)). -/
def refLey19496 (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 61438
    nombreNorma := "Ley N° 19.496 (Protección de los Derechos de los Consumidores)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

end LeyChilena.Catalogo
