/-
  Leyes/Ley20720_Insolvencia.lean
  Formalización Nivel B de la Ley N° 20.720 de Reorganización y Liquidación de Empresas y Personas
  (idNorma BCN: 1058072; fuente: `data/corpus/1058072.json`).
  Incluye:
  - Arts. 1° y 2°: Sujetos concursales (Empresa Deudora vs. Persona Deudora) y procedimientos.
  - Art. 28: Honorarios del Veedor y preferencia del N° 4 del Art. 2472 CC.
  - Art. 57: Protección Financiera Concursal.
  - Arts. 115 y 117: Liquidación Voluntaria y Forzosa.
  - Arts. 241, 244, 255 y 260: Pagos administrativos, prelación y renegociación.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Leyes.Ley20720_Insolvencia

open LeyChilena.Kernel

/-- Referencia oficial a la Ley N° 20.720 en BCN. -/
def refInsolvencia (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1058072
    nombreNorma := "Ley N° 20.720 (Reorganización y Liquidación de Empresas y Personas)"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-- Clasificación subjetiva fundamental del Art. 2° Ley N° 20.720. -/
inductive SujetoConcursal where
  | empresaDeudora   -- Art. 2° N° 13
  | personaDeudora   -- Art. 2° N° 25
  deriving Repr, DecidableEq, BEq

/-- Procedimientos concursales regulados por la Ley N° 20.720 (Art. 1°). -/
inductive ProcedimientoConcursal where
  | reorganizacionJudicial     -- Arts. 54 y ss. (solo Empresa Deudora)
  | liquidacionVoluntaria      -- Arts. 115 y ss. / 273 A y ss.
  | liquidacionForzosa         -- Arts. 117 y ss.
  | renegociacionAdministrativa -- Arts. 260 y ss. (solo Persona Deudora ante SUPERIR)
  deriving Repr, DecidableEq, BEq

/-- Verifica la procedencia subjetiva del procedimiento concursal según Arts. 1°, 54, 115, 260. -/
def procedimientoDisponiblePara (s : SujetoConcursal) (p : ProcedimientoConcursal) : Bool :=
  match s, p with
  | .empresaDeudora, .reorganizacionJudicial      => true
  | .empresaDeudora, .liquidacionVoluntaria       => true
  | .empresaDeudora, .liquidacionForzosa          => true
  | .empresaDeudora, .renegociacionAdministrativa => false
  | .personaDeudora, .reorganizacionJudicial      => false
  | .personaDeudora, .liquidacionVoluntaria       => true
  | .personaDeudora, .liquidacionForzosa          => true
  | .personaDeudora, .renegociacionAdministrativa => true

/-- Plazo inicial de Protección Financiera Concursal (Art. 57 N° 1 Ley N° 20.720, en días). -/
def plazoInicialProteccionFinancieraDias : Nat := 30

/-- Art. 28 Ley N° 20.720: Preferencia legal de los honorarios del Veedor (Art. 2472 N° 4 CC). -/
def numeroPreferenciaArt2472HonorariosVeedor : Nat := 4

/-- Art. 244 Ley N° 20.720: Condición para pagos administrativos anticipados por el Liquidador. -/
def puedePagarCreditosArt244
    (existenFondosSuficientes : Bool)
    (activoRemanenteAseguraGastosYMejorDerecho : Bool) : Bool :=
  existenFondosSuficientes && activoRemanenteAseguraGastosYMejorDerecho

/-- Catálogo estructurado Nivel B de disposiciones de la Ley N° 20.720 (15 artículos clave). -/
def disposicionesLey20720 : Array ReferenciaBCN := #[
  refInsolvencia "1",
  refInsolvencia "2" (some "13"),
  refInsolvencia "2" (some "25"),
  refInsolvencia "28",
  refInsolvencia "54",
  refInsolvencia "57",
  refInsolvencia "115",
  refInsolvencia "117",
  refInsolvencia "129",
  refInsolvencia "241",
  refInsolvencia "244",
  refInsolvencia "255",
  refInsolvencia "260",
  refInsolvencia "261",
  refInsolvencia "273 A"
]

theorem persona_deudora_no_accede_a_reorganizacion :
    procedimientoDisponiblePara .personaDeudora .reorganizacionJudicial = false := by
  decide

theorem empresa_deudora_no_accede_a_renegociacion :
    procedimientoDisponiblePara .empresaDeudora .renegociacionAdministrativa = false := by
  decide

theorem honorarios_veedor_preferencia_2472_n4 :
    numeroPreferenciaArt2472HonorariosVeedor = 4 := rfl

theorem art244_requiere_resguardo_gastos :
    puedePagarCreditosArt244 true false = false := rfl

theorem cobertura_nivel_b_ley20720_al_menos_15 :
    disposicionesLey20720.size ≥ 15 := by
  decide

end LeyChilena.Leyes.Ley20720_Insolvencia
