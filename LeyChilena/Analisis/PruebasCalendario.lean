/-
  Analisis/PruebasCalendario.lean
  Teoremas básicos y pruebas ejecutables (#guard) sobre el motor de
  calendario real de Chile (`LeyChilena.Kernel.Calendario`) y la tabla oficial de
  feriados 2020–2030 (`FeriadosChileData`).
-/

import LeyChilena.Kernel.Calendario

namespace LeyChilena.Analisis.PruebasCalendario

open LeyChilena.Kernel

/-- 1. Año bisiesto 2024: 29 de febrero de 2024 es fecha válida y jueves. -/
theorem bisiesto_2024_02_29_valido_y_jueves :
    esFechaValida { anio := 2024, mes := 2, dia := 29 } = true ∧
    diaSemanaDeFecha { anio := 2024, mes := 2, dia := 29 } = .jueves := by
  decide

/-- 2. Año no bisiesto 2026: 29 de febrero de 2026 es fecha inválida. -/
theorem no_bisiesto_2026_02_29_invalido :
    esFechaValida { anio := 2026, mes := 2, dia := 29 } = false := by
  decide

-- Casos ejecutables del compilador. No se incorporan como teoremas.
/- 3. Parseo y formateo ISO-8601 redondo (`2026-09-14`). -/
-- iso_roundtrip_2026_09_14
#guard decide (
    Fecha.parseISO? "2026-09-14" = some { anio := 2026, mes := 9, dia := 14 } ∧
    Fecha.formatISO { anio := 2026, mes := 9, dia := 14 } = "2026-09-14")

/- 4. Fiestas Patrias 2026: 14-sep-2026 es lunes; 18-sep-2026 es viernes y feriado nacional. -/
-- fiestas_patrias_2026_dias_y_feriado
#guard decide (
    diaSemanaDeFecha { anio := 2026, mes := 9, dia := 14 } = .lunes ∧
    diaSemanaDeFecha { anio := 2026, mes := 9, dia := 18 } = .viernes ∧
    esFeriadoNacional { anio := 2026, mes := 9, dia := 18 } = true)

/-
  5. Divergencia real Fiestas Patrias 2026 (+15 días desde 2026-09-14):
     En CPC (sábado hábil) vence antes que en Ley 19.880 (sábado inhábil), y en
     días corridos vence exactamente el 29-sep-2026.
-/
-- divergencia_fiestas_patrias_2026_15_dias
#guard decide (
    let inicio : Fecha := { anio := 2026, mes := 9, dia := 14 }
    let rCorr := calcularVencimientoPlazo .corridosCivilArt50 15 inicio
    let rCPC  := calcularVencimientoPlazo .habilesJudicialesCPCArt66 15 inicio
    let rAdm  := calcularVencimientoPlazo .habilesAdminLey19880Art25 15 inicio
    rCorr.fechaVencimiento = { anio := 2026, mes := 9, dia := 29 } ∧
    Fecha.lt rCorr.fechaVencimiento rCPC.fechaVencimiento = true ∧
    Fecha.lt rCPC.fechaVencimiento rAdm.fechaVencimiento = true)

/-
  6. Asimetría del sábado: el sábado 2026-09-26 es hábil en CPC Art. 66 pero
     inhábil en Ley 19.880 Art. 25 y Código Tributario Art. 10.
-/
-- sabado_2026_09_26_cpc_vs_admin_y_sii
#guard decide (
    let sab : Fecha := { anio := 2026, mes := 9, dia := 26 }
    diaSemanaDeFecha sab = .sabado ∧
    esDiaHabilReal .habilesJudicialesCPCArt66 none sab = true ∧
    esDiaHabilReal .habilesAdminLey19880Art25 none sab = false ∧
    esDiaHabilReal .habilesTributarioSIIArt10 none sab = false)

/-
  7. Prórroga CPP Art. 14 inc. 3° vs. no-prórroga Civil Art. 50:
     Un plazo de 4 días corridos desde el lunes 2026-09-14 cae viernes 2026-09-18
     (feriado nacional): Civil Art. 50 NO prorroga; CPP Art. 14 inc. 3° SÍ prorroga
     saltando 18-sep, 19-sep y domingo 20-sep hasta el lunes 2026-09-21.
-/
-- prorroga_cpp_art14_vs_civil_art50_18_sep_2026
#guard decide (
    let inicio : Fecha := { anio := 2026, mes := 9, dia := 14 }
    let rCiv := calcularVencimientoPlazo .corridosCivilArt50 4 inicio
    let rCPP := calcularVencimientoPlazo .corridosPenalCPPArt14 4 inicio
    rCiv.fechaVencimiento = { anio := 2026, mes := 9, dia := 18 } ∧
    rCiv.aplicoProrroga = false ∧
    rCPP.fechaVencimiento = { anio := 2026, mes := 9, dia := 21 } ∧
    rCPP.aplicoProrroga = true)

/-
  8. Feriado regional de Arica (7 de junio, Ley 20.663):
     2027-06-07 (lunes) es inhábil en `.regionalArica`, pero hábil a nivel nacional.
-/
-- feriado_regional_arica_2027_06_07
#guard decide (
    let f : Fecha := { anio := 2027, mes := 6, dia := 7 }
    esDiaHabilReal .habilesAdminLey19880Art25 none f = true ∧
    esDiaHabilReal .habilesAdminLey19880Art25 (some .regionalArica) f = false)

/- Ley 20.768: el 20 de agosto de 2026 es inhábil en Chillán y Chillán Viejo.
    En el resto de Ñuble se aplica el calendario nacional. -/
-- ley20768_feriado_comunal_2026_08_20
#guard decide (
    let f : Fecha := { anio := 2026, mes := 8, dia := 20 }
    esDiaHabilReal .habilesAdminLey19880Art25 (some .chillanYChillanViejo) f = false ∧
    esDiaHabilReal .habilesAdminLey19880Art25 none f = true)

/-
  9. Feriado bancario del 31 de diciembre (Art. 38 LGB):
     2026-12-31 (jueves) es feriado bancario, inhábil bajo ámbito `.bancario`,
     pero hábil bajo ámbito nacional general.
-/
-- feriado_bancario_2026_12_31
#guard decide (
    let f : Fecha := { anio := 2026, mes := 12, dia := 31 }
    esFeriadoBancario f = true ∧
    esDiaHabilReal .habilesAdminLey19880Art25 (some .bancario) f = false ∧
    esDiaHabilReal .habilesAdminLey19880Art25 none f = true)

/-
  10. Plazos largos > 60 días sin truncamiento (`fuel := 60` eliminado):
      Un plazo de 90 días hábiles judiciales desde 2026-03-02 (lunes) completa
      los 90 días solicitados y supera los 90 días calendario.
-/
-- plazo_90_dias_sin_truncamiento
#guard decide (
    let inicio : Fecha := { anio := 2026, mes := 3, dia := 2 }
    let res := calcularVencimientoPlazo .habilesJudicialesCPCArt66 90 inicio
    res.diasPlazoSolicitados = 90 ∧
    res.diasCalendarioTotales > 90)

/-
  11. Notificación por carta certificada (Art. 46 Ley 19.880):
      Carta enviada el lunes 2026-09-14 se entiende practicada el jueves 2026-09-17
      (+3 días hábiles administrativos).
-/
-- notificacion_carta_certificada_art46_2026_09_14
#guard decide (
    fechaInicioPorNotificacion .cartaCertificadaAdminArt46 { anio := 2026, mes := 9, dia := 14 } =
      { anio := 2026, mes := 9, dia := 17 })

/-
  12. Art. 35 ter CT (Ley 20.215): viernes 20-sep-2024 es feriado nacional cuando
      18 y 19 de septiembre caen miércoles y jueves; 1 día hábil admin desde
      2024-09-17 vence el lunes 2024-09-23.
-/
-- art35ter_ct_2024_09_20_feriado_y_vencimiento_2024_09_23
#guard decide (
    esFeriadoNacional { anio := 2024, mes := 9, dia := 20 } = true ∧
    (calcularVencimientoPlazo .habilesAdminLey19880Art25 1 { anio := 2024, mes := 9, dia := 17 }).fechaVencimiento =
      { anio := 2024, mes := 9, dia := 23 })

/-
  13. Ley N° 20.983: cuando el 1 de enero cae domingo (2023), el lunes 2023-01-02 es feriado nacional.
-/
-- ley20983_lunes_2023_01_02_feriado
#guard decide (
    diaSemanaDeFecha { anio := 2023, mes := 1, dia := 1 } = .domingo ∧
    esFeriadoNacional { anio := 2023, mes := 1, dia := 2 } = true)

/-
  14. Identidad exacta de desglose en CPC Art. 66 (sin doble conteo de sábado feriado 2026-09-19):
      15 días + 0 sábados saltados + 2 domingos + 2 feriados = 19 días calendario.
-/
-- identidad_desglose_cpc_2026_09_14
#guard decide (
    let rCPC := calcularVencimientoPlazo .habilesJudicialesCPCArt66 15 { anio := 2026, mes := 9, dia := 14 }
    rCPC.sabadosSaltados = 0 ∧
    rCPC.domingosSaltados = 2 ∧
    rCPC.feriadosSaltados = 2 ∧
    rCPC.diasCalendarioTotales = 19 ∧
    rCPC.diasPlazoSolicitados + rCPC.sabadosSaltados + rCPC.domingosSaltados + rCPC.feriadosSaltados =
      rCPC.diasCalendarioTotales)

end LeyChilena.Analisis.PruebasCalendario
