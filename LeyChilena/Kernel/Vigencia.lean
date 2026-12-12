/-
  Kernel/Vigencia.lean
  Motor de temporalidad normativa (*Point-in-Time*):
  permite determinar si una regla jurídica se encuentra vigente, derogada,
  en vacancia legal o aún no promulgada en una `fechaHecho` determinada,
  soportando la evolución histórica de normas reformadas (e.g., Ley 21.850,
  Ley 21.719 / 21.855, Ley 21.634, Ley 21.561 gradualidad 45->44->42->40h, Ley 21.713).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Kernel

/-- Estado de vigencia temporal de una regla o versión normativa en una fecha dada. -/
inductive EstadoVigencia where
  | vigente
  | derogada
  | enVacanciaLegal
  | noPromulgada
  deriving Repr, DecidableEq, BEq

/-- Intervalo de vigencia temporal de una versión normativa. -/
structure IntervaloVigencia where
  fechaPromulgacion : Fecha
  vigenciaDesde : Fecha
  vigenciaHasta : Option Fecha := none
  normaModificatoria : Option String := none
  deriving Repr, DecidableEq, BEq

/-- Versión histórica de una regla jurídica con su parámetro vigente en el intervalo. -/
structure ReglaTemporal where
  idRegla : String
  referencia : ReferenciaBCN
  intervalo : IntervaloVigencia
  valorParametro : String
  valorNumerico : Option Nat := none
  deriving Repr, DecidableEq, BEq

/--
  Determina el estado de vigencia de un intervalo normativo en `fechaHecho`:
  - Anterior a `fechaPromulgacion`: `.noPromulgada`
  - Entre `fechaPromulgacion` y `vigenciaDesde` (exclusivo): `.enVacanciaLegal`
  - Desde `vigenciaDesde` hasta `vigenciaHasta` (inclusive, o abierto si `none`): `.vigente`
  - Posterior a `vigenciaHasta`: `.derogada`
-/
def estadoEnFecha (fechaHecho : Fecha) (i : IntervaloVigencia) : EstadoVigencia :=
  if Fecha.lt fechaHecho i.fechaPromulgacion then
    .noPromulgada
  else if Fecha.lt fechaHecho i.vigenciaDesde then
    .enVacanciaLegal
  else
    match i.vigenciaHasta with
    | none => .vigente
    | some hasta =>
      if Fecha.le fechaHecho hasta then .vigente else .derogada

inductive Seleccion (α : Type) where
  | falta
  | unica (regla : α)
  | superpuesta
  deriving Repr, DecidableEq

/-- Solo una versión aplicable permite usar el parámetro. El orden no decide. -/
def seleccionarVersion (id : String) (f : Fecha) (rs : List ReglaTemporal) :
    Seleccion ReglaTemporal :=
  match rs.filter (fun r => r.idRegla == id && estadoEnFecha f r.intervalo == .vigente) with
  | [] => .falta
  | [r] => .unica r
  | _ => .superpuesta

theorem duplicada_no_decide (r : ReglaTemporal) (f : Fecha)
    (h : estadoEnFecha f r.intervalo = .vigente) :
    seleccionarVersion r.idRegla f [r, r] = .superpuesta := by
  simp [seleccionarVersion, List.filter, h]
  rfl

/-- Catálogo verificado de versiones históricas de reglas chilenas reformadas. -/
def reglasHistoricas : Array ReglaTemporal := #[
  -- Ley N° 19.880 Art. 53: 2 años -> 1 año (Ley N° 21.850 Art. 4)
  { idRegla := "ley19880-art53"
    referencia := { idNorma := some 210676, nombreNorma := "Ley N° 19.880", articulo := "53", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2003, mes := 5, dia := 22 }
        vigenciaDesde := { anio := 2003, mes := 5, dia := 29 }
        vigenciaHasta := some { anio := 2026, mes := 10, dia := 16 } }
    valorParametro := "2 años"
    valorNumerico := some 24 },
  { idRegla := "ley19880-art53"
    referencia := { idNorma := some 210676, nombreNorma := "Ley N° 19.880", articulo := "53", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2026, mes := 10, dia := 17 }
        vigenciaDesde := { anio := 2026, mes := 10, dia := 17 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.850 Art. 4" }
    valorParametro := "1 año"
    valorNumerico := some 12 },

  -- Ley N° 19.628 Art. 16: vigente hasta 2027-10-14 (reemplazada por Ley N° 21.719 / Ley N° 21.855)
  { idRegla := "ley19628-art16"
    referencia := { idNorma := some 141599, nombreNorma := "Ley N° 19.628", articulo := "16", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 1999, mes := 8, dia := 18 }
        vigenciaDesde := { anio := 1999, mes := 8, dia := 28 }
        vigenciaHasta := some { anio := 2027, mes := 10, dia := 14 }
        normaModificatoria := some "Ley N° 21.719 / Ley N° 21.855" }
    valorParametro := "vigente"
    valorNumerico := none },

  -- Ley N° 21.719 Datos Personales: promulgada 2024-12-13, en vacancia legal hasta 2027-10-15 (Ley N° 21.855)
  { idRegla := "ley21719-datos"
    referencia := { idNorma := some 1209272, nombreNorma := "Ley N° 21.719 (Protección de Datos Personales)", articulo := "1", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2024, mes := 12, dia := 13 }
        vigenciaDesde := { anio := 2027, mes := 10, dia := 15 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.855" }
    valorParametro := "vigente"
    valorNumerico := none },

  -- Ley N° 19.886 Art. 24: sin suspensión -> suspensión por reposición (Ley N° 21.634)
  { idRegla := "ley19886-art24"
    referencia := { idNorma := some 213004, nombreNorma := "Ley N° 19.886", articulo := "24", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2003, mes := 7, dia := 11 }
        vigenciaDesde := { anio := 2003, mes := 7, dia := 30 }
        vigenciaHasta := some { anio := 2024, mes := 12, dia := 11 } }
    valorParametro := "sin suspensión"
    valorNumerico := none },
  { idRegla := "ley19886-art24"
    referencia := { idNorma := some 213004, nombreNorma := "Ley N° 19.886", articulo := "24", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2023, mes := 12, dia := 11 }
        vigenciaDesde := { anio := 2024, mes := 12, dia := 12 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.634" }
    valorParametro := "suspensión por reposición"
    valorNumerico := none },

  -- Código del Trabajo Art. 22: gradualidad Ley N° 21.561 (45h -> 44h -> 42h -> 40h)
  { idRegla := "ctrab-art22-jornada"
    referencia := { idNorma := some 207436, nombreNorma := "Código del Trabajo", articulo := "22", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2002, mes := 7, dia := 31 }
        vigenciaDesde := { anio := 2003, mes := 1, dia := 16 }
        vigenciaHasta := some { anio := 2024, mes := 4, dia := 25 } }
    valorParametro := "45 horas"
    valorNumerico := some 45 },
  { idRegla := "ctrab-art22-jornada"
    referencia := { idNorma := some 207436, nombreNorma := "Código del Trabajo", articulo := "22", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2023, mes := 4, dia := 26 }
        vigenciaDesde := { anio := 2024, mes := 4, dia := 26 }
        vigenciaHasta := some { anio := 2026, mes := 4, dia := 25 }
        normaModificatoria := some "Ley N° 21.561" }
    valorParametro := "44 horas"
    valorNumerico := some 44 },
  { idRegla := "ctrab-art22-jornada"
    referencia := { idNorma := some 207436, nombreNorma := "Código del Trabajo", articulo := "22", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2023, mes := 4, dia := 26 }
        vigenciaDesde := { anio := 2026, mes := 4, dia := 26 }
        vigenciaHasta := some { anio := 2028, mes := 4, dia := 25 }
        normaModificatoria := some "Ley N° 21.561" }
    valorParametro := "42 horas"
    valorNumerico := some 42 },
  { idRegla := "ctrab-art22-jornada"
    referencia := { idNorma := some 207436, nombreNorma := "Código del Trabajo", articulo := "22", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2023, mes := 4, dia := 26 }
        vigenciaDesde := { anio := 2028, mes := 4, dia := 26 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.561" }
    valorParametro := "40 horas"
    valorNumerico := some 40 },

  -- Código Tributario Art. 53: interés penal 1,5% mensual -> diario CMF + 3,5% (Ley N° 21.713)
  { idRegla := "ct-art53-interes"
    referencia := { idNorma := some 6374, nombreNorma := "Código Tributario", articulo := "53", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 1974, mes := 12, dia := 27 }
        vigenciaDesde := { anio := 1974, mes := 12, dia := 31 }
        vigenciaHasta := some { anio := 2024, mes := 12, dia := 31 } }
    valorParametro := "1,5% mensual"
    valorNumerico := none },
  { idRegla := "ct-art53-interes"
    referencia := { idNorma := some 6374, nombreNorma := "Código Tributario", articulo := "53", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2024, mes := 10, dia := 24 }
        vigenciaDesde := { anio := 2025, mes := 1, dia := 1 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.713" }
    valorParametro := "diario CMF + 3,5%"
    valorNumerico := none },

  -- Para la garantía general, fechaHecho es la fecha de compra. El plazo corre desde la recepción.
  { idRegla := "ley19496-art21"
    referencia := { idNorma := some 1160403, nombreNorma := "Ley N° 19.496 (Protección de los Derechos de los Consumidores)", articulo := "21", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 1997, mes := 3, dia := 7 }
        vigenciaDesde := { anio := 1997, mes := 6, dia := 5 }
        vigenciaHasta := some { anio := 2022, mes := 3, dia := 23 } }
    valorParametro := "3 meses"
    valorNumerico := some 3 },
  { idRegla := "ley19496-art21"
    referencia := { idNorma := some 1160403, nombreNorma := "Ley N° 19.496 (Protección de los Derechos de los Consumidores)", articulo := "21", jerarquia := .leyOrdinaria }
    intervalo :=
      { fechaPromulgacion := { anio := 2021, mes := 12, dia := 13 }
        vigenciaDesde := { anio := 2022, mes := 3, dia := 24 }
        vigenciaHasta := none
        normaModificatoria := some "Ley N° 21.398, art. quinto transitorio" }
    valorParametro := "6 meses"
    valorNumerico := some 6 }
]

/-- Normaliza alias cortos de `vigencias_historicas.json` hacia sus claves canónicas. -/
def normalizarIdRegla : String → String
  | "ctrab-art22" => "ctrab-art22-jornada"
  | "ct-art53"    => "ct-art53-interes"
  | s             => s

/--
  Evalúa una regla histórica por su `idRegla` (aceptando tanto `reglaId` de
  `vigencias_historicas.json` como alias largos) en una `fechaHecho` determinada.
  Prioriza la versión `.vigente` en esa fecha; si ninguna está vigente (e.g., vacancia legal
  o derogación sin reemplazo), retorna la primera versión coincidente junto a su `EstadoVigencia`.
-/
def evaluarReglaHistorica (idRegla : String) (fechaHecho : Fecha) :
    Option (EstadoVigencia × ReglaTemporal) :=
  let idCanon := normalizarIdRegla idRegla
  let candidatas := reglasHistoricas.filter (fun r => r.idRegla == idCanon)
  match candidatas.find? (fun r => estadoEnFecha fechaHecho r.intervalo == .vigente) with
  | some rVig => some (.vigente, rVig)
  | none =>
    match candidatas.find? (fun r => estadoEnFecha fechaHecho r.intervalo == .enVacanciaLegal) with
    | some rVac => some (.enVacanciaLegal, rVac)
    | none =>
      match candidatas[0]? with
      | some r0 => some (estadoEnFecha fechaHecho r0.intervalo, r0)
      | none => none

end LeyChilena.Kernel
