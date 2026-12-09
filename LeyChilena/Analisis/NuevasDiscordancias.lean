/-
  Analisis/NuevasDiscordancias.lean
  Formalización de 5 nuevas contradicciones, asimetrías y fracturas procedimentales
  detectadas sobre el corpus completo (`data/corpus/*.json`):
  1. Insolvencia vs. Código Civil (`Ley 20.720` idNorma 1058072 vs `CC` idNorma 172986).
  2. Datos Personales vs. Transparencia (`Ley 19.628` idNorma 141599 vs `Ley 20.285` idNorma 276363).
  3. Compras Públicas vs. Ley 19.880 (`Ley 19.886` idNorma 213004 vs `Ley 19.880` idNorma 210676).
  4. IVA vs. Código Tributario (`DL 825` idNorma 6369 vs `CT` idNorma 6374).
  5. Migración: fractura interna días hábiles vs. corridos (`Ley 21.325` idNorma 1158549 vs `Ley 19.880`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Analisis.NuevasDiscordancias

open LeyChilena.Kernel

def refLey (idNorma : Nat) (nombre articulo : String) (inciso : Option String := none) : ReferenciaBCN :=
  { idNorma := some idNorma
    nombreNorma := nombre
    articulo := articulo
    inciso := inciso
    jerarquia := .leyOrdinaria }

/-! ## Caso 1: Insolvencia vs. Código Civil (Ley 20.720 Arts. 28 & 244 vs CC Art. 2472 N° 4, 5 & 8) -/

/-- Prelación de créditos de primera clase según Art. 2472 CC (menor número = mayor prioridad). -/
def ordenPrelacionArt2472 : String → Nat
  | "gastosAdminLiquidadorN4"    => 4
  | "remuneracionesYIndemn90UFN5" => 5  -- Art. 244 N° 2 Ley 20.720: pagadero sin verificación hasta 90 UF
  | "indemnizacionesLaboralesN8"  => 8
  | _ => 99

/--
  Art. 244 N° 1, 2 y 3 Ley 20.720: el liquidador puede pagar honorarios del N° 4 sin
  verificación previa y remuneraciones/indemnizaciones del N° 5 hasta 90 UF, mientras
  restringe el pago administrativo inmediato de indemnizaciones del N° 8 al tope de
  1 mes por año de servicio.
-/
def topePagoInmediatoMesesPorAnoArt244N3 : Nat := 1

theorem insolvencia_prelacion_gastos_sobre_indemnizaciones :
    ordenPrelacionArt2472 "gastosAdminLiquidadorN4" < ordenPrelacionArt2472 "remuneracionesYIndemn90UFN5" ∧
    ordenPrelacionArt2472 "remuneracionesYIndemn90UFN5" < ordenPrelacionArt2472 "indemnizacionesLaboralesN8" ∧
    topePagoInmediatoMesesPorAnoArt244N3 = 1 := by
  decide

/-! ## Caso 2: Datos Personales vs. Transparencia (Ley 19.628 Art. 16 vs Ley 20.285 Arts. 14 & 24) -/
/-  Nota de vigencia (*vacancia legal*): La Ley N° 19.628 Art. 16 sigue vigente hoy
    porque la Ley N° 21.855 postergó la entrada en vigencia de la Ley N° 21.719
    hasta el 15-oct-2027. -/

inductive ForoDatosPublicos where
  | juezLetrasCivil         -- Ley 19.628 Art. 16 (habeas data)
  | consejoParaTransparencia -- Ley 20.285 Art. 24 (amparo de acceso)
  deriving Repr, DecidableEq, BEq

structure RegimenAccesoDatos where
  ref : ReferenciaBCN
  plazoRespuestaOrgano : DiasHabilesAdmin
  plazoReclamoFatal : Option DiasHabilesAdmin
  foro : ForoDatosPublicos
  deriving Repr, DecidableEq, BEq

def regimenLey19628Art16 : RegimenAccesoDatos :=
  { ref := refLey 141599 "Ley N° 19.628 (Protección de la Vida Privada)" "16"
    plazoRespuestaOrgano := ⟨2⟩
    plazoReclamoFatal := none
    foro := .juezLetrasCivil }

def regimenLey20285Art14_24 : RegimenAccesoDatos :=
  { ref := refLey 276363 "Ley N° 20.285 (Acceso a la Información Pública)" "14 y 24"
    plazoRespuestaOrgano := ⟨20⟩
    plazoReclamoFatal := some ⟨15⟩
    foro := .consejoParaTransparencia }

theorem colision_datos_personales_vs_transparencia :
    regimenLey19628Art16.plazoRespuestaOrgano.valor = 2 ∧
    regimenLey20285Art14_24.plazoRespuestaOrgano.valor = 20 ∧
    regimenLey20285Art14_24.plazoReclamoFatal = some ⟨15⟩ ∧
    regimenLey19628Art16.foro ≠ regimenLey20285Art14_24.foro := by
  decide

/-! ## Caso 3: Compras Públicas vs. Ley 19.880 (Ley 19.886 Art. 24, Ley 21.634 vs Ley 19.880 Arts. 53 & 59) -/

def plazoImpugnacionTCPArt24 : DiasHabilesJudiciales := ⟨10⟩ -- 10 días hábiles judiciales ante TCP
def plazoReposicionArt59 : DiasHabilesAdmin := ⟨5⟩           -- 5 días hábiles reposición Ley 19.880

/--
  Art. 24 Ley 19.886 (reformado por Ley N° 21.634): el TCP es un tribunal jurisdiccional
  (plazo en días hábiles judiciales), excluye acciones civiles contractuales, y la
  reposición administrativa previa SÍ suspende el plazo de 10 días ante el TCP.
-/
def tcpCompetente (esAccionCivilContractual : Bool) : Bool :=
  !esAccionCivilContractual

def reposicionSuspendePlazoTCP (reformaLey21634Vigente : Bool) : Bool :=
  reformaLey21634Vigente

theorem compras_publicas_limites_tcp_y_suspension_ley21634 :
    tcpCompetente true = false ∧
    tcpCompetente false = true ∧
    reposicionSuspendePlazoTCP true = true ∧
    plazoImpugnacionTCPArt24.valor = 10 ∧
    plazoReposicionArt59.valor = 5 := by
  decide

/-! ## Caso 4: IVA vs. Código Tributario (DL 825 Arts. 27 bis & 64 vs CT Arts. 10 & 126) -/

def diaPagoMensualIVAArt64 : Nat := 12                   -- Día 12 de cada mes
def periodosMinimosRemanenteArt27Bis : Nat := 2          -- 2 períodos tributarios consecutivos mínimo
def plazoDevolucionErrorPropioCTArt126 : DiasCorridos := ⟨1095⟩ -- 3 años corridos

theorem iva_exige_2_periodos_vs_devolucion_general :
    diaPagoMensualIVAArt64 = 12 ∧
    periodosMinimosRemanenteArt27Bis = 2 ∧
    plazoDevolucionErrorPropioCTArt126.valor = 1095 := by
  decide

/-! ## Caso 5: Migración — Fractura interna de cómputo de plazos (Ley 21.325 Arts. 139, 141 & 179 vs Ley 19.880 Art. 25) -/

inductive SancionMigratoria where
  | sancionMenor    -- Art. 139 + Art. 179: vía Ley 19.880 (días hábiles administrativos)
  | medidaExpulsion -- Art. 139 excluye + Art. 141: Corte de Apelaciones (10 días corridos)
  deriving Repr, DecidableEq, BEq

inductive ViaYPlazoMigratorio where
  | viaAdminLey19880 (plazo : DiasHabilesAdmin)
  | reclamoJudicialCorte (plazo : DiasCorridos)
  deriving Repr, DecidableEq, BEq

def viaMigratoria : SancionMigratoria → ViaYPlazoMigratorio
  | .sancionMenor    => .viaAdminLey19880 ⟨5⟩   -- reposición Ley 19.880 Art. 59 en días hábiles (Art. 179)
  | .medidaExpulsion => .reclamoJudicialCorte ⟨10⟩ -- Art. 141: 10 días corridos ante Corte de Apelaciones

theorem migracion_fractura_habiles_vs_corridos :
    viaMigratoria .sancionMenor = .viaAdminLey19880 ⟨5⟩ ∧
    viaMigratoria .medidaExpulsion = .reclamoJudicialCorte ⟨10⟩ := by
  decide

end LeyChilena.Analisis.NuevasDiscordancias
