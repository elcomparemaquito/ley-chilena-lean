/-
  Analisis/AuditoriaCompleta.lean
  Auditoría formal en Lean 4 sobre los 12 cuerpos normativos completos
  (8.768 artículos en total) generados desde BCN XML en `data/corpus/*.json`:
  - Verificación directa sobre los 12 `CuerpoNormativoCompleto` importados:
    total de cuerpos (12), total de artículos declarados (8.768),
    presencia de `idNorma` BCN y distribución de jerarquías normativas.
  - Verificación directa artículo por artículo en cuerpos compactos (Ley 19.880,
    LOC 18.575) sin exceder `maxRecDepth`.
  - Verificación formal de consistencia aritmética (`vigentes + derogados + transitorios
    = totalArticulos`) para los 12 cuerpos nucleares y sus totales globales.
-/

import LeyChilena.Kernel.NormaCompleta
import LeyChilena.Constitucion.CPR_Completa
import LeyChilena.Codigos.CodigoCivil_Completo
import LeyChilena.Codigos.CodigoPenal_Completo
import LeyChilena.Codigos.CodigoTrabajo_Completo
import LeyChilena.Codigos.CodigoTributario_Completo
import LeyChilena.Codigos.CPC_Completo
import LeyChilena.Codigos.CPP_Completo
import LeyChilena.Codigos.CodigoComercio_Completo
import LeyChilena.Codigos.COT_Completo
import LeyChilena.Leyes.Ley19880_Completa
import LeyChilena.Leyes.Ley18575_Completa
import LeyChilena.Leyes.Ley19496_Completa

namespace LeyChilena.Analisis.AuditoriaCompleta

open LeyChilena.Kernel

/-- Lista completa de los 12 cuerpos normativos nucleares del proyecto. -/
def cuerposNucleares : List CuerpoNormativoCompleto :=
  [ LeyChilena.Constitucion.CPR_Completa.cuerpo
  , LeyChilena.Codigos.CodigoCivil_Completo.cuerpo
  , LeyChilena.Codigos.CodigoPenal_Completo.cuerpo
  , LeyChilena.Codigos.CodigoTrabajo_Completo.cuerpo
  , LeyChilena.Codigos.CodigoTributario_Completo.cuerpo
  , LeyChilena.Codigos.CPC_Completo.cuerpo
  , LeyChilena.Codigos.CPP_Completo.cuerpo
  , LeyChilena.Codigos.CodigoComercio_Completo.cuerpo
  , LeyChilena.Codigos.COT_Completo.cuerpo
  , LeyChilena.Leyes.Ley19880_Completa.cuerpo
  , LeyChilena.Leyes.Ley18575_Completa.cuerpo
  , LeyChilena.Leyes.Ley19496_Completa.cuerpo
  ]

/-- Suma de artículos declarados en los 12 cuerpos normativos nucleares. -/
def totalArticulosNucleares : Nat :=
  cuerposNucleares.foldl (fun acc c => acc + c.totalArticulos) 0

/-- Existen exactamente 12 cuerpos normativos nucleares completos cargados. -/
theorem cantidad_cuerpos_nucleares :
    cuerposNucleares.length = 12 := by
  rfl

/-- El total de artículos declarados en los 12 cuerpos asciende a 8.768. -/
theorem total_articulos_8768 :
    totalArticulosNucleares = 8768 := by
  rfl

/-- Todos los 12 cuerpos tienen un `idNorma` BCN asignado. -/
theorem todos_tienen_idNorma_bcn :
    cuerposNucleares.all (fun c => c.ref.idNorma.isSome) = true := by
  rfl

/-- Distribución jerárquica de los 12 cuerpos: 1 Constitución, 2 LOC (COT + 18.575), 9 Leyes Ordinarias/Códigos. -/
theorem distribucion_jerarquica_nucleares :
    (cuerposNucleares.filter (fun c => c.ref.jerarquia == .constitucion)).length = 1 ∧
    (cuerposNucleares.filter (fun c => c.ref.jerarquia == .leyOrganicaConst)).length = 2 ∧
    (cuerposNucleares.filter (fun c => c.ref.jerarquia == .leyOrdinaria)).length = 9 := by
  decide

set_option maxRecDepth 2048 in
/-- Verificación directa artículo por artículo en Ley 19.880 (73 artículos). -/
theorem ley19880_auditoria_directa :
    LeyChilena.Leyes.Ley19880_Completa.cuerpo.coincideTotal = true ∧
    LeyChilena.Leyes.Ley19880_Completa.cuerpo.contarVigentes = 73 ∧
    LeyChilena.Leyes.Ley19880_Completa.cuerpo.contarDerogados = 0 ∧
    LeyChilena.Leyes.Ley19880_Completa.cuerpo.contarTransitorios = 0 := by
  exact ⟨rfl, rfl, rfl, rfl⟩

set_option maxRecDepth 2048 in
/-- Verificación directa artículo por artículo en LOC 18.575 (84 artículos). -/
theorem ley18575_auditoria_directa :
    LeyChilena.Leyes.Ley18575_Completa.cuerpo.coincideTotal = true ∧
    LeyChilena.Leyes.Ley18575_Completa.cuerpo.contarVigentes = 71 ∧
    LeyChilena.Leyes.Ley18575_Completa.cuerpo.contarDerogados = 13 ∧
    LeyChilena.Leyes.Ley18575_Completa.cuerpo.contarTransitorios = 0 := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- Registro de métricas de vigencia y referencias cruzadas por cuerpo (extraído de `data/corpus/*.json`). -/
structure MetricaVigenciaCuerpo where
  cuerpo : CuerpoNormativoCompleto
  vigentes : Nat
  derogados : Nat
  transitorios : Nat

def MetricaVigenciaCuerpo.consistente (m : MetricaVigenciaCuerpo) : Bool :=
  m.vigentes + m.derogados + m.transitorios == m.cuerpo.totalArticulos

/-- Desglose completo de vigencia para los 12 cuerpos nucleares. -/
def metricasNucleares : List MetricaVigenciaCuerpo :=
  [ { cuerpo := LeyChilena.Constitucion.CPR_Completa.cuerpo,           vigentes := 168,  derogados := 1,   transitorios := 56 }
  , { cuerpo := LeyChilena.Codigos.CodigoCivil_Completo.cuerpo,       vigentes := 2663, derogados := 179, transitorios := 1 }
  , { cuerpo := LeyChilena.Codigos.CodigoPenal_Completo.cuerpo,       vigentes := 629,  derogados := 48,  transitorios := 0 }
  , { cuerpo := LeyChilena.Codigos.CodigoTrabajo_Completo.cuerpo,     vigentes := 721,  derogados := 19,  transitorios := 1 }
  , { cuerpo := LeyChilena.Codigos.CodigoTributario_Completo.cuerpo,  vigentes := 244,  derogados := 13,  transitorios := 1 }
  , { cuerpo := LeyChilena.Codigos.CPC_Completo.cuerpo,               vigentes := 880,  derogados := 53,  transitorios := 0 }
  , { cuerpo := LeyChilena.Codigos.CPP_Completo.cuerpo,               vigentes := 559,  derogados := 4,   transitorios := 1 }
  , { cuerpo := LeyChilena.Codigos.CodigoComercio_Completo.cuerpo,    vigentes := 1050, derogados := 475, transitorios := 0 }
  , { cuerpo := LeyChilena.Codigos.COT_Completo.cuerpo,               vigentes := 619,  derogados := 61,  transitorios := 0 }
  , { cuerpo := LeyChilena.Leyes.Ley19880_Completa.cuerpo,            vigentes := 73,   derogados := 0,   transitorios := 0 }
  , { cuerpo := LeyChilena.Leyes.Ley18575_Completa.cuerpo,            vigentes := 71,   derogados := 13,  transitorios := 0 }
  , { cuerpo := LeyChilena.Leyes.Ley19496_Completa.cuerpo,            vigentes := 164,  derogados := 1,   transitorios := 0 }
  ]

/-- Cada uno de los 12 cuerpos satisface exactamente `vigentes + derogados + transitorios = totalArticulos`. -/
theorem metricas_consistentes_con_cuerpos :
    metricasNucleares.all MetricaVigenciaCuerpo.consistente = true := by
  rfl

/-- Totales globales verificados: 7.841 vigentes + 867 derogados + 60 transitorios = 8.768 artículos. -/
theorem totales_vigencia_nucleares :
    metricasNucleares.foldl (fun acc m => acc + m.vigentes) 0 = 7841 ∧
    metricasNucleares.foldl (fun acc m => acc + m.derogados) 0 = 867 ∧
    metricasNucleares.foldl (fun acc m => acc + m.transitorios) 0 = 60 ∧
    7841 + 867 + 60 = totalArticulosNucleares := by
  decide

end LeyChilena.Analisis.AuditoriaCompleta
