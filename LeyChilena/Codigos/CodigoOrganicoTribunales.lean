/-
  Codigos/CodigoOrganicoTribunales.lean
  Formalización de principios del Código Orgánico de Tribunales (COT)
  (Ley N° 7.421; idNorma BCN: 25563).
  Incluye:
  - Art. 1°: Jurisdicción exclusiva de los tribunales de justicia.
  - Art. 5°: Tribunales ordinarios y tribunales especiales.
  - Art. 108°: Concepto de competencia.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Codigos.CodigoOrganicoTribunales

open LeyChilena.Kernel

/-- Referencia oficial al Código Orgánico de Tribunales en BCN. -/
def refCOT (articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some 25563
    nombreNorma := "Código Orgánico de Tribunales"
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrganicaConst }

/-- Categoría de órgano para evaluar jurisdicción (Art. 1° y 5° COT). -/
inductive TipoOrgano where
  | tribunalOrdinario
  | tribunalEspecial
  | organoAdministrativo
  deriving Repr, DecidableEq, BEq

/--
  Art. 1° y Art. 5° del COT:
  La facultad de conocer de las causas civiles y criminales, de juzgarlas y de hacer
  ejecutar lo juzgado pertenece exclusivamente a los tribunales que establece la ley.
-/
def tieneJurisdiccion : TipoOrgano → Bool
  | .tribunalOrdinario => true
  | .tribunalEspecial  => true
  | .organoAdministrativo => false

/--
  Art. 108° del COT:
  "La competencia es la facultad que tiene cada juez o tribunal para conocer de los
  negocios que la ley ha colocado dentro de la esfera de sus atribuciones."
-/
structure AtribucionCompetencia where
  organo : TipoOrgano
  dentroEsferaAtribuciones : Bool
  deriving Repr, DecidableEq, BEq

def esCompetente (a : AtribucionCompetencia) : Bool :=
  tieneJurisdiccion a.organo && a.dentroEsferaAtribuciones

/-- Art. 1° COT: Un órgano administrativo carece de jurisdicción y competencia judicial. -/
theorem organo_administrativo_sin_jurisdiccion (dentro : Bool) :
    esCompetente { organo := .organoAdministrativo, dentroEsferaAtribuciones := dentro } = false := by
  rfl

-- ============================================================================
-- Nivel B Sprint 5: Preceptos Adicionales del COT
-- ============================================================================

/-- Art. 2° COT: Facultades conservadoras, disciplinarias y económicas de los tribunales. -/
def refArt2COT : ReferenciaBCN := refCOT "2"

inductive FacultadAnexaTribunalArt2 where
  | conservadora
  | disciplinaria
  | economica
  deriving Repr, DecidableEq, BEq

/-- Art. 3° COT: Intervención en actos judiciales no contenciosos. -/
def refArt3COT : ReferenciaBCN := refCOT "3"

def conoceActoNoContenciosoArt3 (leyExpresaLoEncomienda : Bool) : Bool :=
  leyExpresaLoEncomienda

/-- Art. 4° COT: Prohibición al Poder Judicial de mezclarse en atribuciones de otros poderes públicos. -/
def refArt4COT : ReferenciaBCN := refCOT "4"

def respetaSeparacionPoderesArt4 (invadeAtribucionesOtroPoder : Bool) : Bool :=
  !invadeAtribucionesOtroPoder

/-- Art. 7° COT: Principio de territorialidad de la potestad jurisdiccional. -/
def refArt7COT : ReferenciaBCN := refCOT "7"

def actuaDentroDeTerritorioArt7 (dentroDeTerritorioAsignado : Bool) (excepcionLegal : Bool) : Bool :=
  dentroDeTerritorioAsignado || excepcionLegal

/-- Art. 10° inc. 2° COT: Principio de inexcusabilidad judicial. -/
def refArt10COT : ReferenciaBCN := refCOT "10" (some "2")

structure RequerimientoJudicialArt10 where
  reclamadaEnFormaLegal : Bool
  dentroDeCompetencia : Bool
  existeLeyQueResuelvaContienda : Bool
  deriving Repr, DecidableEq, BEq

/-- Un tribunal competente requerido legalmente no puede excusarse ni aun por falta de ley. -/
def debeFallarPorInexcusabilidadArt10 (r : RequerimientoJudicialArt10) : Bool :=
  r.reclamadaEnFormaLegal && r.dentroDeCompetencia

theorem art10_falta_de_ley_no_excusa_al_juez :
    debeFallarPorInexcusabilidadArt10
      { reclamadaEnFormaLegal := true, dentroDeCompetencia := true, existeLeyQueResuelvaContienda := false } = true := by
  rfl

/-- Art. 11° COT: Facultad de imperio para hacer ejecutar lo juzgado. -/
def refArt11COT : ReferenciaBCN := refCOT "11"

def puedeRequerirAuxilioFuerzaPublicaArt11 (esTribunalOrdinarioOEspecial : Bool) : Bool :=
  esTribunalOrdinarioOEspecial

/-- Art. 109° COT: Regla de la radicación o fijeza. -/
def refArt109COT : ReferenciaBCN := refCOT "109"

def mantieneCompetenciaPorRadicacionArt109 (radicadoLegalmente : Bool) (causaSobreviniente : Bool) : Bool :=
  radicadoLegalmente && (causaSobreviniente || !causaSobreviniente)

theorem art109_causa_sobreviniente_no_altera_radicacion (c : Bool) :
    mantieneCompetenciaPorRadicacionArt109 true c = true := by
  simp [mantieneCompetenciaPorRadicacionArt109]

/-- Art. 110° COT: Regla del grado o jerarquía. -/
def refArt110COT : ReferenciaBCN := refCOT "110"

def quedaFijadoSuperiorJerarquicoArt110 (fijadaPrimeraInstancia : Bool) : Bool :=
  fijadaPrimeraInstancia

/-- Art. 111° COT: Regla de la extensión (incidentes y reconvención). -/
def refArt111COT : ReferenciaBCN := refCOT "111"

def esCompetentePorExtensionArt111 (competenteEnAsuntoPrincipal : Bool) : Bool :=
  competenteEnAsuntoPrincipal

/-- Art. 134° COT: Regla general supletoria de competencia territorial (domicilio del demandado). -/
def refArt134COT : ReferenciaBCN := refCOT "134"

def esCompetenteTerritorialmenteArt134 (coincideConDomicilioDemandado : Bool) (reglaEspecialDistinta : Bool) : Bool :=
  if reglaEspecialDistinta then false else coincideConDomicilioDemandado

/-- Arts. 195° y 196° COT: Implicancias (irrenunciables) y recusaciones (renunciables). -/
def refArt195COT : ReferenciaBCN := refCOT "195"
def refArt196COT : ReferenciaBCN := refCOT "196"

inductive CausalInhabilidadJuez where
  | implicanciaArt195
  | recusacionArt196
  deriving Repr, DecidableEq, BEq

def esRenunciableInhabilidadJuez : CausalInhabilidadJuez → Bool
  | .implicanciaArt195 => false
  | .recusacionArt196 => true

theorem art195_implicancia_es_irrenunciable :
    esRenunciableInhabilidadJuez .implicanciaArt195 = false := by
  rfl

end LeyChilena.Codigos.CodigoOrganicoTribunales
