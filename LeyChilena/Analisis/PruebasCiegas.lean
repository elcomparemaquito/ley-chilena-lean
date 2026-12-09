/-
  Analisis/PruebasCiegas.lean
  Suite de pruebas ciegas y regresión normativa (inspirada en Lexifina) para
  prevenir *stale-doctrine drift*, olvidos de *lex specialis*, errores de unidades
  temporales y omisiones de cláusulas antielusión.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Codigos.CodigoComercio
import LeyChilena.Codigos.CodigoTributario
import LeyChilena.Leyes.Ley19880
import LeyChilena.Analisis.CasosPracticos

namespace LeyChilena.Analisis.PruebasCiegas

open LeyChilena.Kernel
open LeyChilena.Codigos.CodigoTributario
open LeyChilena.Leyes.Ley19880
open LeyChilena.Analisis.CasosPracticos

/--
  **Regresión 1 (Ley N° 21.850 Art. 4 — Tope 1 año en Art. 53 Ley 19.880)**:
  Verifica que la invalidación administrativa procede hasta 1 año desde la
  notificación y caduca automáticamente al año 2.
-/
theorem prueba_ciega_ley21850_art53_un_ano :
    puedeInvalidarArt53
      { actoContrarioADerecho := true, audienciaPreviaInteresado := true, anosDesdeNotificacion := 1 } = true ∧
    puedeInvalidarArt53
      { actoContrarioADerecho := true, audienciaPreviaInteresado := true, anosDesdeNotificacion := 2 } = false := by
  decide

/--
  **Regresión 2 (Art. 124 inc. 3° CT — Ampliación a 1 año en TTA tras pago en 90 días)**:
  Verifica que el pago dentro de los 90 días amplía el reclamo judicial a 365 días,
  admitiendo reclamo al día 200 y rechazándolo al día 400.
-/
theorem prueba_ciega_art124_inc3_ampliacion_1_ano :
    reclamoEnPlazoCT 200 { pagoDentroDe90Dias := true } = true ∧
    reclamoEnPlazoCT 400 { pagoDentroDe90Dias := true } = false := by
  decide

/--
  **Regresión 3 (Ley N° 18.092 Arts. 98 & 107 vs. CCom Art. 822)**:
  Un pagaré o letra de cambio prescribe en 1 año por *lex specialis* (Ley 18.092),
  desplazando la regla general mercantil de 4 años del Art. 822 CCom.
-/
inductive InstrumentoMercantil where
  | pagare
  | letraDeCambio
  | creditoMercantilOrdinario
  deriving Repr, DecidableEq, BEq

def prescripcionInstrumentoAnios : InstrumentoMercantil → Nat
  | .pagare                    => 1  -- Ley 18.092 Arts. 98 y 107
  | .letraDeCambio             => 1  -- Ley 18.092 Art. 98
  | .creditoMercantilOrdinario => LeyChilena.Codigos.CodigoComercio.plazoPrescripcionComercialAnios

theorem prueba_ciega_ley18092_override_ccom822 :
    prescripcionInstrumentoAnios .pagare = 1 ∧
    prescripcionInstrumentoAnios .creditoMercantilOrdinario = 4 := by
  decide

/--
  **Regresión 4 (Bloqueo NGA / Art. 14 A N° 9 LIR en Caso 2)**:
  Sin sustancia económica (NGA) o con retiro desproporcionado (Art. 14 A N° 9),
  `ahorroSplitting120UtaValido` retorna `none`.
-/
theorem prueba_ciega_nga_bloquea_splitting_abusivo :
    ahorroSplitting120UtaValido { cumpleSustanciaEconomicaNGA := false, sinRetiroDesproporcionadoArt14A := true } = none ∧
    ahorroSplitting120UtaValido { cumpleSustanciaEconomicaNGA := true, sinRetiroDesproporcionadoArt14A := false } = none := by
  decide

/--
  **Regresión 5 (Tipado de días y borde de calendario "Sábado Mágico")**:
  Un plazo de 1 día iniciado un sábado (día 5) con feriado el lunes (día 7)
  toma 1 día corrido (CPP), 2 días en CPC (sábado hábil), y 4 días en Ley 19.880
  (salta sábado, domingo y lunes feriado hasta el martes).
-/
theorem prueba_ciega_borde_sabado_y_feriado :
    let feriado := fun d : Nat => d == 7
    diasCalendarioParaPlazo .cppCorridos 1 feriado 5 0 = 6 ∧
    diasCalendarioParaPlazo .cpcJudicial 1 feriado 5 0 = 6 ∧
    diasCalendarioParaPlazo .ley19880Admin 1 feriado 5 0 = 9 := by
  decide

end LeyChilena.Analisis.PruebasCiegas
