/-
  Analisis/Temporalidad.lean
  Teoremas verificados de vigencia normativa *Point-in-Time* (`LeyChilena.Kernel.Vigencia`):
  demuestra cambios de régimen legal según `fechaHecho`, vacancia legal y
  gradualidad de leyes chilenas (Ley 21.850, Ley 21.719/21.855, Ley 21.561, Ley 21.634, Ley 21.713).
-/

import LeyChilena.Kernel.Vigencia

namespace LeyChilena.Analisis.Temporalidad

open LeyChilena.Kernel

/-- 1. Ley 19.880 Art. 53 en 2025-06-01: plazo de invalidación vigente de 2 años (24 meses). -/
theorem ley19880_art53_en_2025_es_2_anios :
    (evaluarReglaHistorica "ley19880-art53" { anio := 2025, mes := 6, dia := 1 }).map
      (fun (est, r) => (est, r.valorParametro, r.valorNumerico)) =
      some (.vigente, "2 años", some 24) := by
  native_decide

/-- 2. Ley 19.880 Art. 53 en 2026-11-01 (tras Ley 21.850): plazo reducido a 1 año (12 meses). -/
theorem ley19880_art53_en_2026_11_es_1_anio :
    (evaluarReglaHistorica "ley19880-art53" { anio := 2026, mes := 11, dia := 1 }).map
      (fun (est, r) => (est, r.valorParametro, r.valorNumerico)) =
      some (.vigente, "1 año", some 12) := by
  native_decide

/--
  3. Ley 19.628 Art. 16 vs. Ley 21.719 en 2026-12-08:
     Ley 19.628 sigue `.vigente` mientras Ley 21.719 se encuentra `.enVacanciaLegal`
     hasta el 2027-10-15 (prórroga Ley N° 21.855).
-/
theorem ley19628_vigente_y_ley21719_en_vacancia_2026_12_08 :
    let f : Fecha := { anio := 2026, mes := 12, dia := 8 }
    (evaluarReglaHistorica "ley19628-art16" f).map Prod.fst = some .vigente ∧
    (evaluarReglaHistorica "ley21719-datos" f).map Prod.fst = some .enVacanciaLegal := by
  native_decide

/--
  4. Transición completa de datos personales en 2027-10-15:
     Ley 19.628 pasa a `.derogada` y Ley 21.719 entra a `.vigente`.
-/
theorem transicion_ley21719_2027_10_15 :
    let f : Fecha := { anio := 2027, mes := 10, dia := 15 }
    (evaluarReglaHistorica "ley19628-art16" f).map Prod.fst = some .derogada ∧
    (evaluarReglaHistorica "ley21719-datos" f).map Prod.fst = some .vigente := by
  native_decide

/--
  5. Gradualidad jornada laboral Art. 22 CT (Ley N° 21.561):
     45h (2023) -> 44h (2025-06-01) -> 42h (2026-12-08) -> 40h (2028-05-01).
-/
theorem gradualidad_jornada_ley21561 :
    (evaluarReglaHistorica "ctrab-art22-jornada" { anio := 2023, mes := 6, dia := 1 }).bind
      (fun (_, r) => r.valorNumerico) = some 45 ∧
    (evaluarReglaHistorica "ctrab-art22-jornada" { anio := 2025, mes := 6, dia := 1 }).bind
      (fun (_, r) => r.valorNumerico) = some 44 ∧
    (evaluarReglaHistorica "ctrab-art22-jornada" { anio := 2026, mes := 12, dia := 8 }).bind
      (fun (_, r) => r.valorNumerico) = some 42 ∧
    (evaluarReglaHistorica "ctrab-art22-jornada" { anio := 2028, mes := 5, dia := 1 }).bind
      (fun (_, r) => r.valorNumerico) = some 40 := by
  native_decide

/-- 6. Ley 19.886 Art. 24: antes y después de la Ley N° 21.634 (2024-12-12). -/
theorem ley19886_art24_antes_y_despues_ley21634 :
    (evaluarReglaHistorica "ley19886-art24" { anio := 2024, mes := 12, dia := 11 }).map
      (fun (_, r) => r.valorParametro) = some "sin suspensión" ∧
    (evaluarReglaHistorica "ley19886-art24" { anio := 2024, mes := 12, dia := 12 }).map
      (fun (_, r) => r.valorParametro) = some "suspensión por reposición" := by
  native_decide

/-- 7. Código Tributario Art. 53: interés penal antes y después de Ley N° 21.713 (2025-01-01). -/
theorem ct_art53_antes_y_despues_ley21713 :
    (evaluarReglaHistorica "ct-art53-interes" { anio := 2024, mes := 12, dia := 31 }).map
      (fun (_, r) => r.valorParametro) = some "1,5% mensual" ∧
    (evaluarReglaHistorica "ct-art53-interes" { anio := 2025, mes := 1, dia := 1 }).map
      (fun (_, r) => r.valorParametro) = some "diario CMF + 3,5%" := by
  native_decide

/-- 8. Garantía legal general según fecha de compra, Ley 21.398 art. quinto transitorio. -/
theorem ley19496_art21_garantia_3_a_6_meses :
    (evaluarReglaHistorica "ley19496-art21" { anio := 2021, mes := 12, dia := 24 }).map
      (fun (_, r) => r.valorNumerico) = some (some 3) ∧
    (evaluarReglaHistorica "ley19496-art21" { anio := 2022, mes := 3, dia := 23 }).map
      (fun (est, r) => (est, r.valorParametro, r.valorNumerico)) =
      some (.vigente, "3 meses", some 3) ∧
    (evaluarReglaHistorica "ley19496-art21" { anio := 2022, mes := 3, dia := 24 }).map
      (fun (est, r) => (est, r.valorParametro, r.valorNumerico)) =
      some (.vigente, "6 meses", some 6) := by
  native_decide

/-- 9. Alias cortos de `vigencias_historicas.json` (`ctrab-art22`, `ct-art53`) resuelven idénticamente. -/
theorem alias_cortos_vigencias_historicas :
    (evaluarReglaHistorica "ctrab-art22" { anio := 2026, mes := 12, dia := 8 }).bind
      (fun (_, r) => r.valorNumerico) = some 42 ∧
    (evaluarReglaHistorica "ct-art53" { anio := 2025, mes := 1, dia := 1 }).map
      (fun (_, r) => r.valorParametro) = some "diario CMF + 3,5%" := by
  native_decide

end LeyChilena.Analisis.Temporalidad
