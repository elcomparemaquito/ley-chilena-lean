/-
  LintBoletines/CasosBoletines.lean
  Casos de prueba reales de *bill-linting* sobre proyectos de ley chilenos:
  1. `boletinDefectuoso`: modifica Ley N° 19.880 / CT introduciendo 4 fallas reales
     (2 referencias colgantes, 1 contradicción de días hábiles vs. corridos y 1 designación duplicada).
  2. `boletinCorregido`: versión corregida del mismo proyecto con 0 hallazgos (`[]`).
-/

import LeyChilena.LintBoletines.SimuladorBoletin

namespace LeyChilena.LintBoletines

open LeyChilena.Kernel
open LeyChilena.Kernel.Lint

/-- Extracto limpio de Ley N° 19.880 (`idNorma := 210676`) como base de simulación. -/
def cuerpoLey19880Base : CuerpoNormativoCompleto :=
  { ref :=
      { idNorma := some 210676
        nombreNorma := "Ley N° 19.880"
        articulo := "completo"
        jerarquia := .leyOrdinaria }
    totalArticulos := 3
    articulos := #[
      { numero := "25", tituloLibro := "Plazos", estado := .vigente, resumen := "Días hábiles administrativos", citasNormas := [] },
      { numero := "26", tituloLibro := "Plazos", estado := .vigente, resumen := "Ampliación de plazos", citasNormas := [] },
      { numero := "53", tituloLibro := "Invalidación", estado := .vigente, resumen := "Invalidación de actos administrativos", citasNormas := [] }
    ] }

/-- Catálogo de `idNorma` válidos para la simulación. -/
def catalogoDemoBoletin : List Nat := [210676, 6374, 172986, 207436]

/--
  Boletín defectuoso (análogo chileno al caso H.R. 930 de Lexifina):
  1. Deroga `inciso 2°` del Art. 25, pero luego lo cita en el Art. 26 (`.referenciaColgante`).
  2. Cita `idNorma = 9999999` inexistente (`.referenciaColgante`).
  3. Mezcla `.diasHabilesAdmin` y `.diasCorridos` en el mismo Art. 25 (`.contradiccion`).
  4. Agrega dos veces el numeral `"1°"` al Art. 53 (`.designacionDuplicada`).
-/
def boletinDefectuoso : BoletinProyecto :=
  { boletin := "16999-07"
    titulo := "Proyecto de ley que agiliza procedimientos administrativos (versión con fallas)"
    idNormaObjetivo := 210676
    indicaciones :=
      [ { idIndicacion := "Ind-1", autor := "Moción", operacion := .derogarInciso "25" "inciso 2°" }
      , { idIndicacion := "Ind-2", autor := "Moción", operacion := .citarNorma "26" 210676 (some "inciso 2°") }
      , { idIndicacion := "Ind-3", autor := "Moción", operacion := .citarNorma "26" 9999999 none }
      , { idIndicacion := "Ind-4", autor := "Ejecutivo", operacion := .modificarPlazo "25" 15 .diasHabilesAdmin }
      , { idIndicacion := "Ind-5", autor := "Moción", operacion := .modificarPlazo "25" 15 .diasCorridos }
      , { idIndicacion := "Ind-6", autor := "Moción", operacion := .agregarNumeral "53" "1°" "Plazo general de invalidación" }
      , { idIndicacion := "Ind-7", autor := "Moción", operacion := .agregarNumeral "53" "1°" "Regla especial duplicada" }
      ] }

/-- Versión corregida del mismo boletín tras aplicar las observaciones del linter. -/
def boletinCorregido : BoletinProyecto :=
  { boletin := "16999-07"
    titulo := "Proyecto de ley que agiliza procedimientos administrativos (versión corregida)"
    idNormaObjetivo := 210676
    indicaciones :=
      [ { idIndicacion := "Ind-1", autor := "Moción", operacion := .derogarInciso "25" "inciso 2°" }
      , { idIndicacion := "Ind-2", autor := "Moción", operacion := .citarNorma "26" 210676 (some "inciso 1°") }
      , { idIndicacion := "Ind-3", autor := "Moción", operacion := .citarNorma "26" 6374 none }
      , { idIndicacion := "Ind-4", autor := "Ejecutivo", operacion := .modificarPlazo "25" 15 .diasHabilesAdmin }
      , { idIndicacion := "Ind-6", autor := "Moción", operacion := .agregarNumeral "53" "1°" "Plazo general de invalidación" }
      , { idIndicacion := "Ind-7", autor := "Moción", operacion := .agregarNumeral "53" "2°" "Regla especial de audiencia previa" }
      ] }

-- Casos ejecutables del compilador. No se incorporan como teoremas.
/- 1. El boletín defectuoso produce exactamente 2 referencias colgantes, 1 contradicción y 1 duplicación. -/
-- boletin_defectuoso_detecta_4_fallas
#guard decide (
    let hs := simularBoletin cuerpoLey19880Base boletinDefectuoso catalogoDemoBoletin
    hs.length = 4 ∧
    contarTipo hs .referenciaColgante = 2 ∧
    contarTipo hs .contradiccion = 1 ∧
    contarTipo hs .designacionDuplicada = 1)

/- 2. La versión corregida del boletín aprueba el linter con 0 hallazgos (`[]`). -/
-- boletin_corregido_cero_hallazgos
#guard decide (
    simularBoletin cuerpoLey19880Base boletinCorregido catalogoDemoBoletin = [])

/-
  3. Citar `"inciso 2°"` de otra norma externa válida (`6374`) tras derogar `"inciso 2°"`
     de `210676` NO genera falso positivo `.referenciaColgante`.
-/
-- cita_externa_mismo_inciso_sin_falso_positivo
#guard decide (
    let boletinExterno : BoletinProyecto :=
      { boletin := "16999-07-ext"
        titulo := "Cita a inciso 2° de norma externa distinta"
        idNormaObjetivo := 210676
        indicaciones :=
          [ { idIndicacion := "Ind-1", autor := "Moción", operacion := .derogarInciso "25" "inciso 2°" }
          , { idIndicacion := "Ind-2", autor := "Moción", operacion := .citarNorma "26" 6374 (some "inciso 2°") }
          ] }
    simularBoletin cuerpoLey19880Base boletinExterno catalogoDemoBoletin = [])

end LeyChilena.LintBoletines
