/-
  Kernel/Lint.lean
  Motor de análisis estático y *linting* legislativo sobre `CuerpoNormativoCompleto`
  (inspirado en la taxonomía de errores lógicos de Lexifina).
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.Kernel.Lint

open LeyChilena.Kernel

/-- Taxonomía de fallas estructurales y lógicas detectables en cuerpos normativos. -/
inductive TipoFalla where
  | referenciaColgante
  | designacionDuplicada
  | saltoNumeracion
  | contradiccion
  | definicionCircular
  | condicionVacua
  deriving Repr, DecidableEq, BEq

instance : ToString TipoFalla where
  toString
    | .referenciaColgante   => "referenciaColgante"
    | .designacionDuplicada => "designacionDuplicada"
    | .saltoNumeracion      => "saltoNumeracion"
    | .contradiccion        => "contradiccion"
    | .definicionCircular   => "definicionCircular"
    | .condicionVacua       => "condicionVacua"

/-- Hallazgo individual producido por el auditor estático `auditarCuerpoLint`. -/
structure HallazgoLint where
  tipo : TipoFalla
  articulo : String
  detalle : String
  deriving Repr, DecidableEq, BEq

/-- Extrae el número entero inicial de un identificador de artículo (e.g. "24 bis" -> some 24). -/
private def numeroBaseOpt (s : String) : Option Nat :=
  let digits := s.trim.takeWhile Char.isDigit
  if digits.isEmpty then none else digits.toNat?

/--
  Audita un `CuerpoNormativoCompleto` buscando:
  1. Designaciones de artículos duplicadas (`.designacionDuplicada`).
  2. Saltos en la numeración correlativa de artículos (`.saltoNumeracion`).
  3. Artículos vigentes/transitorios sin contenido (`.condicionVacua`).
  4. Citas a normas externas ausentes en `catalogoIds` cuando éste se provee (`.referenciaColgante`).
-/
def auditarCuerpoLint
    (c : CuerpoNormativoCompleto)
    (catalogoIds : List Nat := []) : List HallazgoLint :=
  Id.run do
    let mut hallazgos : List HallazgoLint := []
    let mut vistos : List String := []
    let mut ultimoNum : Option Nat := none

    for art in c.articulos do
      let numNorm := art.numero.trim
      if !numNorm.isEmpty then
        if vistos.contains numNorm then
          hallazgos := hallazgos.concat
            { tipo := .designacionDuplicada
              articulo := art.numero
              detalle := s!"Designación duplicada del artículo '{numNorm}'." }
        else
          vistos := numNorm :: vistos

      if art.estado != .derogado && art.resumen.trim.isEmpty then
        hallazgos := hallazgos.concat
          { tipo := .condicionVacua
            articulo := art.numero
            detalle := s!"Artículo '{art.numero}' vigente/transitorio sin contenido." }

      if !catalogoIds.isEmpty then
        for idCit in art.citasNormas do
          if !catalogoIds.contains idCit then
            hallazgos := hallazgos.concat
              { tipo := .referenciaColgante
                articulo := art.numero
                detalle := s!"Cita externa a idNorma {idCit} ausente en catálogo." }

      match numeroBaseOpt numNorm, ultimoNum with
      | some n, some prev =>
        if n > prev + 1 then
          hallazgos := hallazgos.concat
            { tipo := .saltoNumeracion
              articulo := art.numero
              detalle := s!"Salto de numeración de {prev} a {n}." }
        if n >= prev then
          ultimoNum := some n
      | some n, none =>
        ultimoNum := some n
      | none, _ => pure ()

    return hallazgos

/-- Cuenta cuántos hallazgos corresponden a un `TipoFalla` dado. -/
def contarTipo (hallazgos : List HallazgoLint) (t : TipoFalla) : Nat :=
  hallazgos.foldl (fun acc h => if h.tipo == t then acc + 1 else acc) 0

end LeyChilena.Kernel.Lint
