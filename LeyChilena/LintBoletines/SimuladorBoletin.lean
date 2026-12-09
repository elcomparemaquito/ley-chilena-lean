/-
  LintBoletines/SimuladorBoletin.lean
  Simulador de indicaciones legislativas que aplica un `BoletinProyecto` sobre un
  `CuerpoNormativoCompleto` y detecta fallas lógicas y estructurales (`HallazgoLint`):
  - `.referenciaColgante`: cita a `idNorma` inexistente o a inciso/subdivisión derogada.
  - `.designacionDuplicada`: renumeración o agregado hacia un numeral ya existente.
  - `.contradiccion`: mezcla incompatible de regímenes de días en un mismo artículo.
  - `.condicionVacua`: agregado sin contenido o plazo nulo (0 días).
-/

import LeyChilena.LintBoletines.AstIndicacion

namespace LeyChilena.LintBoletines

open LeyChilena.Kernel
open LeyChilena.Kernel.Lint

/-- Estado acumulado durante la simulación secuencial de indicaciones de un boletín. -/
structure EstadoSimulacion where
  cuerpo : CuerpoNormativoCompleto
  subdivisionesDerogadas : List (String × String) := []
  regimenesPorArticulo : List (String × RegimenDiasIndicacion) := []
  numeralesPorArticulo : List (String × List String) := []
  hallazgos : List HallazgoLint := []

private def obtenerNumerales (art : String) (mapa : List (String × List String)) : List String :=
  match mapa.find? (fun (a, _) => a == art) with
  | some (_, nums) => nums
  | none => []

private def actualizarNumerales
    (art : String) (nums : List String) (mapa : List (String × List String)) :
    List (String × List String) :=
  (art, nums) :: mapa.filter (fun (a, _) => a != art)

private def obtenerRegimen (art : String) (mapa : List (String × RegimenDiasIndicacion)) :
    Option RegimenDiasIndicacion :=
  (mapa.find? (fun (a, _) => a == art)).map Prod.snd

private def existeArticuloEnCuerpo (c : CuerpoNormativoCompleto) (art : String) : Bool :=
  c.articulos.any (fun a => a.numero.trim == art.trim)

/-- Aplica una única `Indicacion` al estado de simulación y registra eventuales `HallazgoLint`. -/
def aplicarIndicacion
    (catalogoIds : List Nat)
    (st : EstadoSimulacion)
    (ind : Indicacion) : EstadoSimulacion :=
  match ind.operacion with
  | .derogarInciso art inc =>
    let st1 :=
      if existeArticuloEnCuerpo st.cuerpo art then st
      else
        { st with
          hallazgos := st.hallazgos.concat
            { tipo := .referenciaColgante
              articulo := art
              detalle := s!"[{ind.idIndicacion}] Deroga '{inc}' de artículo '{art}' ausente en norma." } }
    { st1 with subdivisionesDerogadas := (art, inc) :: st1.subdivisionesDerogadas }

  | .renumerarSubdivision art ant nuevo =>
    let nums := obtenerNumerales art st.numeralesPorArticulo
    if nums.contains nuevo then
      { st with
        hallazgos := st.hallazgos.concat
          { tipo := .designacionDuplicada
            articulo := art
            detalle := s!"[{ind.idIndicacion}] Renumeración de '{ant}' a '{nuevo}' colisiona con subdivisión existente." } }
    else
      let nums' := nuevo :: nums.filter (fun n => n != ant)
      { st with numeralesPorArticulo := actualizarNumerales art nums' st.numeralesPorArticulo }

  | .agregarNumeral art num resumen =>
    if resumen.trim.isEmpty then
      { st with
        hallazgos := st.hallazgos.concat
          { tipo := .condicionVacua
            articulo := art
            detalle := s!"[{ind.idIndicacion}] Numeral '{num}' agregado sin contenido normativo." } }
    else
      let nums := obtenerNumerales art st.numeralesPorArticulo
      if nums.contains num then
        { st with
          hallazgos := st.hallazgos.concat
            { tipo := .designacionDuplicada
              articulo := art
              detalle := s!"[{ind.idIndicacion}] Numeral duplicado '{num}' en artículo '{art}'." } }
      else
        { st with numeralesPorArticulo := actualizarNumerales art (num :: nums) st.numeralesPorArticulo }

  | .modificarPlazo art dias reg =>
    if dias == 0 then
      { st with
        hallazgos := st.hallazgos.concat
          { tipo := .condicionVacua
            articulo := art
            detalle := s!"[{ind.idIndicacion}] Plazo modificado a 0 días en artículo '{art}'." } }
    else
      match obtenerRegimen art st.regimenesPorArticulo with
      | some regPrev =>
        if regPrev != reg then
          { st with
            hallazgos := st.hallazgos.concat
              { tipo := .contradiccion
                articulo := art
                detalle := s!"[{ind.idIndicacion}] Contradicción de cómputo en artículo '{art}': mezcla regímenes incompatibles." } }
        else st
      | none =>
        { st with regimenesPorArticulo := (art, reg) :: st.regimenesPorArticulo }

  | .citarNorma art idCit subOpt =>
    let hs1 :=
      if !catalogoIds.isEmpty && !catalogoIds.contains idCit then
        st.hallazgos.concat
          { tipo := .referenciaColgante
            articulo := art
            detalle := s!"[{ind.idIndicacion}] Cita a idNorma {idCit} inexistente en catálogo BCN." }
      else
        st.hallazgos
    let hs2 :=
      match subOpt with
      | some sub =>
        if st.cuerpo.ref.idNorma == some idCit &&
            st.subdivisionesDerogadas.any (fun (_, s) => s == sub) then
          hs1.concat
            { tipo := .referenciaColgante
              articulo := art
              detalle := s!"[{ind.idIndicacion}] Cita a subdivisión derogada '{sub}' (idNorma {idCit})." }
        else
          hs1
      | none => hs1
    { st with hallazgos := hs2 }

/--
  Simula todas las indicaciones de `boletin` sobre `cuerpo` y retorna la lista
  de `HallazgoLint` detectados. Un proyecto consistente retorna `[]`.
-/
def simularBoletin
    (cuerpo : CuerpoNormativoCompleto)
    (boletin : BoletinProyecto)
    (catalogoIds : List Nat := []) : List HallazgoLint :=
  let init : EstadoSimulacion := { cuerpo := cuerpo }
  let finalSt := boletin.indicaciones.foldl (aplicarIndicacion catalogoIds) init
  finalSt.hallazgos

end LeyChilena.LintBoletines
