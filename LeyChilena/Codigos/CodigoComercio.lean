/-
  Codigos/CodigoComercio.lean
  Formalización de disposiciones clave del Código de Comercio de Chile
  (idNorma BCN: 1974; fuente: BCN XML `fetch_bcn.py`).
  Incluye:
  - Art. 2°: Supletoriedad del Código Civil.
  - Art. 3°: Actos de comercio (regla general y contraexcepción de accesoriedad no comercial).
  - Art. 822: Prescripción extintiva comercial general de 4 años y curso contra toda persona.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Codigos.CodigoComercio

open LeyChilena.Kernel

/-- Referencia oficial al Código de Comercio en BCN. -/
def refCCom (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 1974
    nombreNorma := "Código de Comercio"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Título Preliminar: Supletoriedad y Actos de Comercio (Arts. 2° y 3°) -/

/--
  Art. 2° del Código de Comercio:
  "En los casos que no estén especialmente resueltos por este Código, se aplicarán las
  disposiciones del Código Civil."
-/
def aplicaCodigoCivilSupletorio (resueltoEspecialmenteEnCCom : Bool) : Bool :=
  !resueltoEspecialmenteEnCCom

/-- Categorías representativas de actos de comercio enumerados en el Art. 3° CCom. -/
inductive CategoriaActoComercio where
  | compraPermutaMueblesConAnimoReventa   -- Art. 3° N° 1
  | compraEstablecimientoComercio          -- Art. 3° N° 2
  | arrendamientoMueblesParaSubarrendar    -- Art. 3° N° 3
  | comisionOMandatoComercial              -- Art. 3° N° 4
  | empresaFabricaManufacturaTienda        -- Art. 3° N° 5
  | empresaTransporte                      -- Art. 3° N° 6
  | empresaDepositoAgenciaMartillo         -- Art. 3° N° 7
  | empresaEspectaculosPublicos            -- Art. 3° N° 8
  | seguroTerrestreAPrima                  -- Art. 3° N° 9
  | operacionCambioBancoCorretaje          -- Art. 3° N° 10-11
  | actoCivilNoMercantil
  deriving Repr, DecidableEq, BEq

/-- Antecedentes para calificar una compraventa/permuta mobiliaria según el Art. 3° N° 1 CCom. -/
structure DatosCompraMueble where
  esCosaMueble : Bool
  conAnimoVenderPermutarOArrendar : Bool
  complementoAccesorioIndustriaNoComercial : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 3° N° 1 CCom como regla derrotable:
  Es acto de comercio la compra/permuta de cosas muebles con ánimo de venderlas, permutarlas
  o arrendarlas; sin embargo, NO lo es si complementa accesoriamente las operaciones
  principales de una industria no comercial.
-/
def reglaCompraVentaMercantilArt3N1 : ReglaDerrotable DatosCompraMueble Bool :=
  { referencia := refCCom "3" (some "1°")
    condicionBase := fun d => d.esCosaMueble && d.conAnimoVenderPermutarOArrendar
    excepciones :=
      [ { descripcion := "Compra o permuta accesoria a industria no comercial (Art. 3° N° 1 parte final)"
          referencia := refCCom "3" (some "1°")
          aplica := fun d => d.complementoAccesorioIndustriaNoComercial } ]
    consecuencia := fun _ => true }

/--
  Calificación general de acto de comercio según el Art. 3° CCom.
  Nótese que el Art. 3° establece mercantilidad "ya de parte de ambos contratantes,
  ya de parte de uno de ellos" (actos mixtos).
-/
def esActoDeComercio : CategoriaActoComercio → Bool
  | .actoCivilNoMercantil => false
  | _                     => true

theorem compra_accesoria_industria_no_comercial_excluida (d : DatosCompraMueble)
    (hAcc : d.complementoAccesorioIndustriaNoComercial = true) :
    reglaCompraVentaMercantilArt3N1.evaluar d = none := by
  unfold reglaCompraVentaMercantilArt3N1 ReglaDerrotable.evaluar
  by_cases hBase : (d.esCosaMueble && d.conAnimoVenderPermutarOArrendar) = true
  · simp [hBase, hAcc]
  · simp [hBase]

theorem acto_civil_no_es_mercantil :
    esActoDeComercio .actoCivilNoMercantil = false := rfl

/-! ## Libro II, Título XVII: Prescripción comercial general (Art. 822) -/

/-- Plazo general de prescripción de las acciones mercantiles del Libro II (Art. 822 inc. 1°). -/
def plazoPrescripcionComercialAnios : Nat := 4

/-- Antecedentes para evaluar la prescripción extintiva comercial según Art. 822 CCom. -/
structure DatosPrescripcionComercial where
  aniosDesdeExigibilidad : Nat
  tienePlazoEspecial : Bool := false
  plazoEspecialAnios : Option Nat := none
  interrumpida : Bool := false
  acreedorEsIncapaz : Bool := false
  deriving Repr, DecidableEq, BEq

/--
  Art. 822 inc. 2° CCom:
  "Las prescripciones establecidas en este Código corren contra toda clase de personas."
  Por ello, la incapacidad del acreedor no suspende el cómputo de prescripción comercial.
-/
def prescripcionCorreContraPersona (_acreedorEsIncapaz : Bool) : Bool :=
  true

/--
  Art. 822 CCom: Prescripción de 4 años para las acciones que procedan de las obligaciones
  del Libro II que no tengan señalado un plazo especial de prescripción.
-/
def accionComercialPrescrita (d : DatosPrescripcionComercial) : Bool :=
  if d.interrumpida then
    false
  else
    let plazo :=
      if d.tienePlazoEspecial then
        d.plazoEspecialAnios.getD plazoPrescripcionComercialAnios
      else
        plazoPrescripcionComercialAnios
    d.aniosDesdeExigibilidad >= plazo

theorem prescripcion_comercial_general_4_anios (d : DatosPrescripcionComercial)
    (hNoEsp : d.tienePlazoEspecial = false)
    (hNoInt : d.interrumpida = false)
    (hAnios : d.aniosDesdeExigibilidad ≥ 4) :
    accionComercialPrescrita d = true := by
  simp [accionComercialPrescrita, hNoEsp, hNoInt, plazoPrescripcionComercialAnios, hAnios]

theorem prescripcion_comercial_corre_contra_incapaces (d : DatosPrescripcionComercial)
    (hNoEsp : d.tienePlazoEspecial = false)
    (hNoInt : d.interrumpida = false)
    (_hIncap : d.acreedorEsIncapaz = true)
    (hAnios : d.aniosDesdeExigibilidad ≥ 4) :
    prescripcionCorreContraPersona d.acreedorEsIncapaz = true ∧
      accionComercialPrescrita d = true := by
  exact ⟨rfl, prescripcion_comercial_general_4_anios d hNoEsp hNoInt hAnios⟩

/-! ## Expansión Nivel B (Sprint 5): Costumbre, Comerciante y Formación del Consentimiento -/

/-- Plazo máximo de aceptación de propuesta escrita en la misma plaza (Art. 98 CCom, en horas). -/
def plazoAceptacionMismaPlazaHoras : Nat := 24

/-- Art. 4° CCom: Requisitos copulativos para que la costumbre mercantil supla el silencio de la ley. -/
structure DatosCostumbreMercantil where
  uniforme : Bool
  publica : Bool
  generalmenteEjecutada : Bool
  reiteradaEnElTiempo : Bool
  deriving Repr, DecidableEq, BEq

/-- Art. 4° CCom: Evalúa si los hechos constituyen costumbre mercantil jurídicamente vinculante. -/
def costumbreSupleSilencioArt4 (d : DatosCostumbreMercantil) : Bool :=
  d.uniforme && d.publica && d.generalmenteEjecutada && d.reiteradaEnElTiempo

/-- Art. 97 CCom: La propuesta verbal debe ser aceptada en el acto de ser conocida. -/
def ofertaVerbalAceptadaEnTiempo (aceptadaEnElActo : Bool) : Bool :=
  aceptadaEnElActo

/-- Art. 98 CCom: Propuesta por escrito en el mismo lugar caduca si no se acepta dentro de 24 horas. -/
def ofertaEscritaMismaPlazaVigente (horasTranscurridas : Nat) : Bool :=
  horasTranscurridas <= plazoAceptacionMismaPlazaHoras

/-- Catálogo estructurado Nivel B de disposiciones del Código de Comercio (20 artículos clave). -/
def disposicionesCCom : Array ReferenciaBCN := #[
  refCCom "1",
  refCCom "2",
  refCCom "3" (some "1°"),
  refCCom "3" (some "2°"),
  refCCom "3" (some "5°"),
  refCCom "4",
  refCCom "5",
  refCCom "6",
  refCCom "7",
  refCCom "8",
  refCCom "96",
  refCCom "97",
  refCCom "98",
  refCCom "99",
  refCCom "101",
  refCCom "127",
  refCCom "233",
  refCCom "424",
  refCCom "512",
  refCCom "822"
]

theorem costumbre_sin_uniformidad_no_suple_ley (d : DatosCostumbreMercantil)
    (h : d.uniforme = false) :
    costumbreSupleSilencioArt4 d = false := by
  simp [costumbreSupleSilencioArt4, h]

theorem oferta_escrita_misma_plaza_caduca_sobre_24h (h : Nat) (hGt : h > 24) :
    ofertaEscritaMismaPlazaVigente h = false := by
  have hNot : ¬ (h ≤ 24) := by omega
  simp [ofertaEscritaMismaPlazaVigente, plazoAceptacionMismaPlazaHoras, hNot]

theorem cobertura_nivel_b_ccom_al_menos_20 :
    disposicionesCCom.size ≥ 20 := by
  decide

end LeyChilena.Codigos.CodigoComercio
