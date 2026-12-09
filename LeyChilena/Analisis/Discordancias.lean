/-
  Analisis/Discordancias.lean
  Marco de análisis formal de antinomias, discordancias, falencias y lagunas normativas.
  Demuestra casos concretos fundamentados en normas reales de `CL-242302.md` (CPR) y
  `CL-172986.md` (Código Civil):
  1. Colisión resoluble por *lex specialis*: Art. 50 Código Civil vs. Art. 25 Ley 19.880.
  2. Colisión resoluble por *lex superior*: Reglamento que contradice rango legal/constitucional.
  3. Laguna normativa (*gap*) en subsistema sin regla supletoria y en Art. 48 CC (plazos de horas).
  4. Discordancia / asimetría de género en Art. 26 CC frente al Art. 19 N° 2 CPR.
  5. Regla derrotable con excepción y contraexcepción en Art. 10 N° 1 CPR.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas
import LeyChilena.Constitucion.CPR
import LeyChilena.Codigos.CodigoCivil
import LeyChilena.Codigos.CodigoProcedimientoCivil
import LeyChilena.Codigos.CodigoTributario
import LeyChilena.Codigos.CodigoComercio
import LeyChilena.Codigos.CodigoTrabajo
import LeyChilena.Codigos.CodigoPenal
import LeyChilena.Codigos.CodigoProcesalPenal
import LeyChilena.Leyes.Ley19880
import LeyChilena.Leyes.Ley18575
import LeyChilena.Leyes.Ley19496

namespace LeyChilena.Analisis

open LeyChilena.Kernel
open LeyChilena.Constitucion
open LeyChilena.Codigos.CodigoCivil
open LeyChilena.Codigos.CodigoProcedimientoCivil
open LeyChilena.Codigos.CodigoTributario
open LeyChilena.Codigos.CodigoComercio
open LeyChilena.Codigos.CodigoTrabajo
open LeyChilena.Codigos.CodigoPenal
open LeyChilena.Codigos.CodigoProcesalPenal
open LeyChilena.Leyes.Ley19880
open LeyChilena.Leyes.Ley18575
open LeyChilena.Leyes.Ley19496

/--
  **Caso 1 (Antinomia aparente resuelta por *lex specialis*)**:
  Para un procedimiento administrativo (`.administrativo`), la regla supletoria general
  del Art. 50 del Código Civil (`reglaPlazoCivil`) produce días `.corridos`, mientras que
  la regla especial del Art. 25 de la Ley N° 19.880 (`reglaPlazoAdministrativo`) produce
  `.habilesAdmin`. Ambas colisionan, pero *lex specialis* resuelve a favor de la Ley 19.880.
-/
theorem colision_plazos_civil_vs_admin :
    hayColision reglaPlazoCivil reglaPlazoAdministrativo .administrativo = true := by
  decide

theorem resolucion_plazos_por_lex_specialis :
    resolverAntinomia
      reglaPlazoCivil.referencia.jerarquia
      reglaPlazoAdministrativo.referencia.jerarquia
      false true
      { anio := 1855, mes := 12, dia := 14 }
      { anio := 2003, mes := 5, dia := 29 }
    = .prevaleceSegunda .lexSpecialis := by
  decide

/--
  **Caso 2 (Antinomia jerárquica resuelta por *lex superior*)**:
  Un Reglamento que pretende imponer un criterio incompatible con la Constitución
  (o con una Ley) cede siempre ante la norma superior por aplicación de `lexSuperior`.
-/
theorem reglamento_cede_ante_ley (f1 f2 : Fecha) (esp1 esp2 : Bool) :
    resolverAntinomia .leyOrdinaria .reglamento esp1 esp2 f1 f2
    = .prevalecePrimera .lexSuperior := by
  simp [resolverAntinomia, JerarquiaNormativa.rango]

/--
  **Caso 3A (Detección de Laguna Normativa / *Gap*)**:
  Si un subsistema normativo sólo contempla reglas para el ámbito `.administrativo`
  (por ejemplo, aplicando únicamente `reglaPlazoAdministrativo`), entonces el ámbito
  `.judicial` constituye una laguna normativa verificable formalmente.
-/
theorem laguna_en_subsistema_sin_regla_supletoria :
    esLaguna [reglaPlazoAdministrativo] .judicial = true := by
  decide

theorem cierre_laguna_con_codigo_civil :
    esLaguna [reglaPlazoAdministrativo, reglaPlazoCivil] .judicial = false := by
  decide

/--
  **Caso 3B (Laguna normativa real en Art. 48 del Código Civil: plazos de horas)**:
  El Art. 48 del Código Civil regula plazos de días, meses y años, pero omite los
  plazos expresados en horas, produciendo una laguna en la regla general de cómputo.
-/
theorem laguna_art48_plazos_de_horas :
    esLaguna [reglaPlazosArt48] .horas = true := by
  decide

/--
  **Caso 4 (Discordancia / asimetría de sexo en Art. 26 CC vs. Art. 19 N° 2 CPR)**:
  El texto vigente del Art. 26 del Código Civil fija el término de la impubertad en
  14 años para el varón y 12 para la mujer. A los 13 años de edad, la clasificación
  difiere únicamente por sexo, lo cual incumple `respetaIgualdadSexo`.
-/
theorem discordancia_art26_cc_edad_pubertad :
    clasificarEdad 13 false = .impuber ∧
    clasificarEdad 13 true = .menorAdulto ∧
    respetaIgualdadSexo (clasificarEdad 13) = false := by
  decide

/--
  **Caso 5 (Excepción y contraexcepción en Art. 10 N° 1 CPR)**:
  Un hijo de extranjeros transeúntes nacido en Chile queda excluido del *ius soli*
  automático, pero la contraexcepción constitucional ("sin embargo, podrán optar")
  permite adquirir la nacionalidad mediante opción.
-/
theorem transeunte_sin_opcion_no_chileno :
    esChileno { nacidoEnChile := true, hijosExtranjerosTranseuntes := true, optaPorNacionalidad := false } = false := by
  rfl

theorem transeunte_con_opcion_es_chileno :
    esChileno { nacidoEnChile := true, hijosExtranjerosTranseuntes := true, optaPorNacionalidad := true } = true := by
  rfl

-- ============================================================================
-- Casos 6–11: Antinomias y discordancias inter-normativas (Códigos y Leyes)
-- ============================================================================

/--
  **Caso 6 (Fragmentación cuatripartita del cómputo de días hábiles)**:
  Un mismo día sábado no feriado es hábil en el procedimiento civil (Art. 66 CPC),
  pero inhábil en el procedimiento tributario administrativo (Art. 10 CT) y en el
  procedimiento administrativo general (Art. 25 Ley 19.880), mientras que en el
  procedimiento penal (Art. 14 CPP) todos los días corren sin suspensión por feriados.
-/
theorem asimetria_sabado_cpc_vs_tributario :
    esDiaHabilCPC .sabado false = true ∧
    esDiaHabilCT .sabado false = false ∧
    reglaPlazoProcesalPenal.evaluar true = some .corridos := by
  decide

theorem colision_judicial_civil_vs_cpc :
    hayColision reglaPlazoCivil reglaPlazoJudicial .judicial = true ∧
    resolverAntinomia
      reglaPlazoCivil.referencia.jerarquia
      reglaPlazoJudicial.referencia.jerarquia
      false true
      { anio := 1855, mes := 12, dia := 14 }
      { anio := 1902, mes := 8, dia := 30 }
    = .prevaleceSegunda .lexSpecialis := by
  decide

/--
  **Caso 7 (Asimetría de plazos de prescripción extintiva entre códigos)**:
  Transcurridos 4 años (48 meses) desde la exigibilidad:
  - Prescribe la acción mercantil general (Art. 822 CCom: 4 años) y la acción
    ordinaria de fiscalización del SII (Art. 200 CT: 3 años),
  - Pero NO prescribe la acción ordinaria civil (Art. 2515 CC: 5 años) ni la
    acción penal por simple delito (Art. 94 CP: 60 meses).
-/
theorem asimetria_prescripcion_a_los_4_anios :
    accionComercialPrescrita { aniosDesdeExigibilidad := 4 } = true ∧
    accionSIIPrescrita {} 4 = true ∧
    accionPrescritaCC { tipo := .ordinaria, aniosDesdeExigibilidad := 4 } = false ∧
    estaPrescritaAccionPenal .simpleDelito 48 = false := by
  decide

/--
  **Caso 7B (Curso de la prescripción contra incapaces: CCom Art. 822 vs. CC)**:
  En materia mercantil (Art. 822 inc. 2° CCom), la prescripción corre contra toda
  clase de personas, incluidos los incapaces, a diferencia de la suspensión civil.
-/
theorem prescripcion_comercial_corre_contra_incapaz :
    prescripcionCorreContraPersona true = true ∧
    accionComercialPrescrita { aniosDesdeExigibilidad := 4, acreedorEsIncapaz := true } = true := by
  decide

/--
  **Caso 8 (Primacía jerárquica de LOC N° 18.575 sobre leyes ordinarias)**:
  Cualquier antinomia entre la LOCBGAE (Ley N° 18.575, rango `.leyOrganicaConst`)
  y una ley ordinaria (p. ej. Ley 19.880, Código Civil o CPC) se resuelve por
  `lexSuperior` a favor de la LOC, con independencia de fecha o especialidad.
-/
theorem locbgae_prevalece_sobre_ley_ordinaria (esp1 esp2 : Bool) (f1 f2 : Fecha) :
    resolverAntinomia (refLey18575 "3").jerarquia .leyOrdinaria esp1 esp2 f1 f2
    = .prevalecePrimera .lexSuperior := by
  simp [resolverAntinomia, refLey18575, JerarquiaNormativa.rango]

/--
  **Caso 9 (Caducidad de invalidación administrativa vs. fiscalización tributaria)**:
  Al segundo año desde el acto, la potestad invalidatoria general del Art. 53
  Ley 19.880 (tope 1 año según Art. 4 Ley N° 21.850) ya caducó, mientras la
  fiscalización ordinaria del SII (Art. 200 CT, 3 años) sigue vigente.
-/
theorem asimetria_invalidacion_19880_vs_fiscalizacion_sii :
    puedeInvalidarArt53
      { actoContrarioADerecho := true, audienciaPreviaInteresado := true, anosDesdeNotificacion := 2 } = false ∧
    accionSIIPrescrita {} 2 = false := by
  decide

/--
  **Caso 10 (Orden público de consumo vs. autonomía de la voluntad civil)**:
  La limitación absoluta de responsabilidad en contrato de adhesión carece de todo
  efecto conforme al Art. 16 letra e) de la Ley N° 19.496.
-/
theorem clausula_abusiva_derrota_autonomia_voluntad :
    clausulaProduceEfecto
      { esContratoAdhesion := true, causal := .limitacionAbsolutaResponsabilidad } = false := by
  decide

/--
  **Caso 11 (Acoplamiento sustantivo-procesal penal: CP Arts. 94-95 + CPP Art. 250 c)**:
  Cumplidos 60 meses desde la comisión de un simple delito, la acción penal prescribe
  (Art. 94 CP) y, extinguida la responsabilidad penal, procede obligatoriamente el
  sobreseimiento definitivo (Art. 250 letra c) CPP).
-/
theorem prescripcion_simple_delito_obliga_sobreseimiento :
    estaPrescritaAccionPenal .simpleDelito 60 = true ∧
    debeDictarseSobreseimientoDefinitivo { extintaResponsabilidadPenal := true } = true := by
  decide

end LeyChilena.Analisis
