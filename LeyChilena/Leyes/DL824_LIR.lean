/-
  Leyes/DL824_LIR.lean
  Formalización semántica del Decreto Ley N° 824 sobre Impuesto a la Renta (LIR)
  (idNorma BCN: 6368; fuente: `data/corpus/6368.json`).
  Incluye:
  - Art. 52: Escala progresiva de tramos del Impuesto Global Complementario (IGC)
    en Unidades Tributarias Anuales (UTA), usando aritmética entera exacta en milésimos
    (mUTA y diezmilésimos de tasa) para evitar errores de punto flotante.
  - Teoremas de exención hasta 13,5 UTA y arbitrabilidad por división de rentas (*splitting*).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.DL824_LIR

open LeyChilena.Kernel

/-- Referencia oficial al DL 824 (Ley sobre Impuesto a la Renta) en BCN. -/
def refLIR (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 6368
    nombreNorma := "DL N° 824 (Ley sobre Impuesto a la Renta)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Título III: Impuesto Global Complementario (Art. 52) -/

/--
  Unidades en milésimos de UTA (`1 UTA = 1000 mUTA`) para representar con exactitud
  decimal los tramos del Art. 52 LIR (e.g., `13,5 UTA = 13500 mUTA`).
-/
abbrev MilliUTA := Nat

/--
  Tasa marginal expresada en diezmilésimos (`1% = 100`, `4% = 400`, `13,5% = 1350`,
  `30,4% = 3040`, `40% = 4000`).
-/
abbrev TasaDiezmilesimos := Nat

/-- Tramos oficiales del Impuesto Global Complementario (Art. 52 DL 824). -/
structure TramoIGC where
  desdeMilliUTA : MilliUTA
  hastaMilliUTA : Option MilliUTA -- `none` = tramo superior abierto (> 310 UTA)
  tasaDiezmilesimos : TasaDiezmilesimos
  deriving Repr, DecidableEq, BEq

/-- Tabla oficial de los 8 tramos del Art. 52 LIR. -/
def tramosArt52 : List TramoIGC :=
  [ { desdeMilliUTA := 0,      hastaMilliUTA := some 13500,  tasaDiezmilesimos := 0 }    -- ≤ 13,5 UTA: Exento
  , { desdeMilliUTA := 13500,  hastaMilliUTA := some 30000,  tasaDiezmilesimos := 400 }  -- 4%
  , { desdeMilliUTA := 30000,  hastaMilliUTA := some 50000,  tasaDiezmilesimos := 800 }  -- 8%
  , { desdeMilliUTA := 50000,  hastaMilliUTA := some 70000,  tasaDiezmilesimos := 1350 } -- 13,5%
  , { desdeMilliUTA := 70000,  hastaMilliUTA := some 90000,  tasaDiezmilesimos := 2300 } -- 23%
  , { desdeMilliUTA := 90000,  hastaMilliUTA := some 120000, tasaDiezmilesimos := 3040 } -- 30,4%
  , { desdeMilliUTA := 120000, hastaMilliUTA := some 310000, tasaDiezmilesimos := 3500 } -- 35%
  , { desdeMilliUTA := 310000, hastaMilliUTA := none,        tasaDiezmilesimos := 4000 } -- 40%
  ]

/-- Tasa marginal aplicable (en diezmilésimos) para una renta imponible en milésimos de UTA. -/
def tasaMarginalArt52 (rentaMilliUTA : MilliUTA) : TasaDiezmilesimos :=
  if rentaMilliUTA <= 13500 then 0
  else if rentaMilliUTA <= 30000 then 400
  else if rentaMilliUTA <= 50000 then 800
  else if rentaMilliUTA <= 70000 then 1350
  else if rentaMilliUTA <= 90000 then 2300
  else if rentaMilliUTA <= 120000 then 3040
  else if rentaMilliUTA <= 310000 then 3500
  else 4000

/--
  Cálculo exacto del Impuesto Global Complementario (Art. 52 LIR) por tramos marginales.
  Retorna el impuesto en diezmilésimos de MilliUTA (`impuesto_real_UTA = resultado / 10_000_000`).
-/
def aporteArt52 (renta : MilliUTA) (t : TramoIGC) : Nat :=
  let tope := match t.hastaMilliUTA with
    | some h => min renta h
    | none => renta
  (tope - t.desdeMilliUTA) * t.tasaDiezmilesimos

def calcularIGCArt52Escala (rentaMilliUTA : MilliUTA) : Nat :=
  tramosArt52.foldl (fun acc t => acc + aporteArt52 rentaMilliUTA t) 0

theorem aporte_monotono (t : TramoIGC) {a b : Nat} (h : a ≤ b) :
    aporteArt52 a t ≤ aporteArt52 b t := by
  unfold aporteArt52
  apply Nat.mul_le_mul_right
  cases t.hastaMilliUTA <;> simp <;> omega

theorem escala_monotona {a b : Nat} (h : a ≤ b) :
    calcularIGCArt52Escala a ≤ calcularIGCArt52Escala b := by
  have aux (ts : List TramoIGC) (x y : Nat) (hxy : x ≤ y) :
      ts.foldl (fun z t => z + aporteArt52 a t) x ≤
      ts.foldl (fun z t => z + aporteArt52 b t) y := by
    induction ts generalizing x y with
    | nil => exact hxy
    | cons t _ ih => exact ih _ _ (Nat.add_le_add hxy (aporte_monotono t h))
  exact aux tramosArt52 0 0 (Nat.le_refl 0)

/-- Art. 52 LIR: Toda renta que no exceda de 13,5 UTA (13.500 mUTA) está exenta (impuesto = 0). -/
theorem renta_hasta_13_5_uta_exenta (r : MilliUTA) (h : r ≤ 13500) :
    tasaMarginalArt52 r = 0 ∧ calcularIGCArt52Escala r = 0 := by
  constructor
  · simp [tasaMarginalArt52, h]
  · exact Nat.eq_zero_of_le_zero (Nat.le_trans (escala_monotona h) (by decide))

/--
  Asimetría práctica de *splitting* en Art. 52 LIR:
  Una renta de 120 UTA concentrada en 1 persona paga mucho más IGC que dividida en 4 socios
  de 30 UTA cada uno (4 × 13,5 UTA = 54 UTA exentas en lugar de 13,5 UTA).
-/
theorem splitting_120_uta_vs_4_de_30_uta :
    4 * calcularIGCArt52Escala 30000 < calcularIGCArt52Escala 120000 := by
  decide

/-! ## Título II: Impuesto Único de 40% sobre gastos rechazados (Art. 21) y Rentas Art. 42 -/

/-- Tasa del impuesto único sobre partidas del Art. 21 inc. 1° LIR (40% = 4000 diezmilésimos). -/
def tasaImpuestoUnicoArt21Diezmilesimos : TasaDiezmilesimos := 4000

/-- Calcula el impuesto único del Art. 21 inc. 1° LIR (40% sobre la partida rechazada). -/
def impuestoUnicoArt21 (montoPartidaRechazada : Nat) : Nat :=
  (montoPartidaRechazada * 40) / 100

theorem art21_impuesto_unico_40_porciento (m : Nat) :
    impuestoUnicoArt21 (100 * m) = 40 * m := by
  unfold impuestoUnicoArt21
  omega

/-- Categoría de renta del trabajo según Art. 42 LIR. -/
inductive CategoriaRentaArt42 where
  | dependienteN1   -- Art. 42 N° 1: sueldos, salarios, pensiones (Impuesto Único 2ª Categoría)
  | independienteN2 -- Art. 42 N° 2: honorarios profesionales / ocupaciones lucrativas (Art. 50)
  deriving Repr, DecidableEq, BEq

/-- Determina si la renta tributa vía Impuesto Único de Segunda Categoría (N° 1) o IGC (N° 2). -/
def sujetaAImpuestoUnicoSegundaCategoria : CategoriaRentaArt42 → Bool
  | .dependienteN1   => true
  | .independienteN2 => false

/-! ## Expansión Nivel B (Sprint 5): Regímenes Art. 14, Ingresos No Renta Art. 17 y Gastos Art. 31 -/

/-- Regímenes generales de tributación empresarial del Art. 14 DL 824. -/
inductive RegimenTributarioArt14 where
  | general14A             -- Régimen general semi-integrado (IDPC 27%)
  | proPymeGeneral14D3     -- Régimen Pro Pyme general (IDPC 25%)
  | proPymeTransparente14D8 -- Régimen Pro Pyme transparente (sin IDPC, tributación directa)
  deriving Repr, DecidableEq, BEq

/-- Tasa legal del Impuesto de Primera Categoría (Art. 20 / Art. 14 DL 824, en porcentaje). -/
def tasaIDPCArt14Porcentaje : RegimenTributarioArt14 → Nat
  | .general14A              => 27
  | .proPymeGeneral14D3      => 25
  | .proPymeTransparente14D8 => 0

/-- Tipos representativos de ingresos no constitutivos de renta (Art. 17 DL 824). -/
inductive CausalIngresoNoRentaArt17 where
  | indemnizacionDanoEmergente   -- Art. 17 N° 1
  | indemnizacionAccidentesTrabajo -- Art. 17 N° 2
  | asignacionAlimentacionOMovilizacion -- Art. 17 N° 14
  | ingresoGravadoOrdinario
  deriving Repr, DecidableEq, BEq

/-- Art. 17 DL 824: Determina si el ingreso está exento de tributación como no-renta. -/
def esIngresoNoRentaArt17 : CausalIngresoNoRentaArt17 → Bool
  | .ingresoGravadoOrdinario => false
  | _                        => true

/-- Art. 31 inc. 1° DL 824: Requisitos copulativos de deducibilidad del gasto necesario. -/
def gastoNecesarioDeducibleArt31
    (tieneAptitudGenerarRenta : Bool)
    (noRebajadoEnCostoDirecto : Bool)
    (pagadoOAdeudadoEnEjercicio : Bool)
    (acreditadoFehacientemente : Bool) : Bool :=
  tieneAptitudGenerarRenta &&
  noRebajadoEnCostoDirecto &&
  pagadoOAdeudadoEnEjercicio &&
  acreditadoFehacientemente

/-- Catálogo estructurado Nivel B de disposiciones del DL N° 824 (18 artículos clave). -/
def disposicionesDL824 : Array ReferenciaBCN := #[
  refLIR "14" (some "A"),
  refLIR "14" (some "D N° 3"),
  refLIR "14" (some "D N° 8"),
  refLIR "17" (some "1°"),
  refLIR "17" (some "8°"),
  refLIR "20",
  refLIR "21" (some "1"),
  refLIR "31" (some "1"),
  refLIR "33" (some "1"),
  refLIR "42" (some "1°"),
  refLIR "42" (some "2°"),
  refLIR "43" (some "1°"),
  refLIR "50",
  refLIR "52",
  refLIR "52 bis",
  refLIR "54",
  refLIR "65",
  refLIR "69"
]

theorem pro_pyme_transparente_sin_idpc :
    tasaIDPCArt14Porcentaje .proPymeTransparente14D8 = 0 := rfl

theorem indemnizacion_dano_emergente_no_renta :
    esIngresoNoRentaArt17 .indemnizacionDanoEmergente = true := rfl

theorem cobertura_nivel_b_dl824_al_menos_18 :
    disposicionesDL824.size ≥ 18 := by
  decide

end LeyChilena.Leyes.DL824_LIR
