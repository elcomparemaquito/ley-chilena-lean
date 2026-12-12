/-
  Kernel/Jerarquia.lean
  Jerarquía normativa del ordenamiento jurídico chileno y criterios formales
  de resolución de antinomias (lex superior, lex specialis, lex posterior)
  y detección de discordancias/lagunas.
-/

import LeyChilena.Kernel.TiposBasicos

namespace LeyChilena.Kernel

/--
  Jerarquía de las normas jurídicas en Chile (de mayor a menor rango).
  Ref: Constitución Política de la República (Art. 5° inc. 2°, 63, 66, 93).
-/
inductive JerarquiaNormativa where
  | constitucion          -- Constitución Política de la República (CPR)
  | tratadoDDHH           -- Tratados Internacionales de Derechos Humanos (Art. 5° inc. 2° CPR)
  | leyOrganicaConst      -- Ley Orgánica Constitucional (LOC, quórum según art. 66 CPR vigente)
  | leyQuorumCalificado   -- Ley de Quórum Calificado (LQC, mayoría absoluta)
  | leyOrdinaria          -- Ley Ordinaria, DFL, DL y Códigos con rango legal
  | reglamento            -- Decretos Supremos, Reglamentos, Ordenanzas
  | resolucion            -- Resoluciones, Circulares e Instrucciones administrativas
  deriving Repr, DecidableEq, BEq

namespace JerarquiaNormativa

/-- Rango numérico (mayor valor = mayor jerarquía normativa). -/
def rango : JerarquiaNormativa → Nat
  | .constitucion        => 7
  | .tratadoDDHH         => 6
  | .leyOrganicaConst    => 5
  | .leyQuorumCalificado => 4
  | .leyOrdinaria        => 3
  | .reglamento          => 2
  | .resolucion          => 1

/-- Relación estricta de superioridad jerárquica (`a` prima sobre `b` por *lex superior*). -/
def superiorA (a b : JerarquiaNormativa) : Prop :=
  a.rango > b.rango

instance (a b : JerarquiaNormativa) : Decidable (superiorA a b) :=
  inferInstanceAs (Decidable (a.rango > b.rango))

/-- La superioridad jerárquica es transitiva. -/
theorem superiorA_trans {a b c : JerarquiaNormativa}
    (hab : superiorA a b) (hbc : superiorA b c) : superiorA a c := by
  unfold superiorA at *
  omega

/-- La superioridad jerárquica es irreflexiva. -/
theorem superiorA_irrefl (a : JerarquiaNormativa) : ¬ superiorA a a := by
  unfold superiorA
  omega

end JerarquiaNormativa

/-- Criterio aplicable para resolver una antinomia normativa. -/
inductive CriterioAntinomia where
  | lexSuperior   -- Norma de rango superior deroga o inaplica a la inferior
  | lexSpecialis  -- Norma especial prima sobre la norma general
  | lexPosterior  -- Norma posterior deroga tácitamente a la anterior de igual rango
  | irresoluble   -- Discordancia real sin criterio inequívoco de resolución
  deriving Repr, DecidableEq, BEq

/-- Resultado de clasificar un conflicto entre dos normas `n1` y `n2`. -/
inductive ResultadoConflicto where
  | prevalecePrimera (criterio : CriterioAntinomia)
  | prevaleceSegunda (criterio : CriterioAntinomia)
  | discordanciaReal (motivo : String)
  deriving Repr, DecidableEq, BEq

/--
  Resuelve la precedencia entre dos normas según jerarquía, especialidad y fecha de vigencia.
  Si `esEspecial1` / `esEspecial2` difieren en igualdad de rango, aplica *lex specialis*;
  en igualdad de rango y especialidad, aplica *lex posterior* si las fechas difieren.
-/
def resolverAntinomia
    (j1 j2 : JerarquiaNormativa)
    (esEspecial1 esEspecial2 : Bool)
    (fecha1 fecha2 : Fecha) : ResultadoConflicto :=
  if j1.rango > j2.rango then
    .prevalecePrimera .lexSuperior
  else if j2.rango > j1.rango then
    .prevaleceSegunda .lexSuperior
  else if esEspecial1 && !esEspecial2 then
    .prevalecePrimera .lexSpecialis
  else if esEspecial2 && !esEspecial1 then
    .prevaleceSegunda .lexSpecialis
  else if Fecha.lt fecha2 fecha1 then
    .prevalecePrimera .lexPosterior
  else if Fecha.lt fecha1 fecha2 then
    .prevaleceSegunda .lexPosterior
  else
    .discordanciaReal "Igual rango, especialidad y fecha de vigencia: antinomia real."

end LeyChilena.Kernel
