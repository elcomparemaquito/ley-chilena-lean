/-
  Kernel/FeriadosChileData.lean
  Tabla oficial de feriados de Chile (2020–2030) generada por `scripts/build_feriados_chile.py`.
  Incluye feriados nacionales (Ley 2.977, 19.668, 20.299, 21.357, 20.215), territoriales
  (Ley 20.663 Arica y Parinacota, Ley 20.768 Chillán y Chillán Viejo) y feriado bancario (Art. 38 LGB).
-/

import LeyChilena.Kernel.TiposBasicos

namespace LeyChilena.Kernel

/-- Ámbito territorial o sectorial de un feriado oficial en Chile. -/
inductive AmbitoFeriado where
  | nacional
  | regionalArica
  | chillanYChillanViejo
  | bancario
  deriving Repr, DecidableEq, BEq

/-- Registro de un feriado oficial chileno. -/
structure FeriadoOficial where
  fecha : Fecha
  nombre : String
  ambito : AmbitoFeriado
  irrenunciable : Bool := false
  deriving Repr, DecidableEq, BEq

private def feriadosAnio2020 : Array FeriadoOficial := #[
  { fecha := { anio := 2020, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2020, mes := 4, dia := 10 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 4, dia := 11 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2020, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2020, mes := 6, dia := 29 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2020, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2020, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2020, mes := 10, dia := 12 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2020, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2020, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2021 : Array FeriadoOficial := #[
  { fecha := { anio := 2021, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2021, mes := 4, dia := 2 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 4, dia := 3 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2021, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2021, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 6, dia := 28 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2021, mes := 9, dia := 17 }, nombre := "Fiestas Patrias (feriado adicional)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2021, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2021, mes := 10, dia := 11 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2021, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2021, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2022 : Array FeriadoOficial := #[
  { fecha := { anio := 2022, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2022, mes := 4, dia := 15 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 4, dia := 16 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2022, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2022, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 6, dia := 27 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2022, mes := 9, dia := 16 }, nombre := "Fiestas Patrias 2022", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2022, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2022, mes := 10, dia := 10 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2022, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2022, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2023 : Array FeriadoOficial := #[
  { fecha := { anio := 2023, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2023, mes := 1, dia := 2 }, nombre := "Año Nuevo (feriado adicional lunes)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 4, dia := 7 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 4, dia := 8 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2023, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2023, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 6, dia := 26 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2023, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2023, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2023, mes := 10, dia := 9 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 10, dia := 27 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2023, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2023, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2024 : Array FeriadoOficial := #[
  { fecha := { anio := 2024, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2024, mes := 3, dia := 29 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 3, dia := 30 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2024, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2024, mes := 6, dia := 20 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 6, dia := 29 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2024, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2024, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2024, mes := 9, dia := 20 }, nombre := "Fiestas Patrias (feriado adicional)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 10, dia := 12 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2024, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2024, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2025 : Array FeriadoOficial := #[
  { fecha := { anio := 2025, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2025, mes := 4, dia := 18 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 4, dia := 19 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2025, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2025, mes := 6, dia := 20 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 6, dia := 29 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2025, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2025, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2025, mes := 10, dia := 12 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2025, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2025, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2026 : Array FeriadoOficial := #[
  { fecha := { anio := 2026, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2026, mes := 4, dia := 3 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 4, dia := 4 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2026, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2026, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 6, dia := 29 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2026, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2026, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2026, mes := 10, dia := 12 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2026, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2026, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2027 : Array FeriadoOficial := #[
  { fecha := { anio := 2027, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2027, mes := 3, dia := 26 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 3, dia := 27 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2027, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2027, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 6, dia := 28 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2027, mes := 9, dia := 17 }, nombre := "Fiestas Patrias (feriado adicional)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2027, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2027, mes := 10, dia := 11 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2027, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2027, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2028 : Array FeriadoOficial := #[
  { fecha := { anio := 2028, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2028, mes := 4, dia := 14 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 4, dia := 15 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2028, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2028, mes := 6, dia := 20 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 6, dia := 26 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2028, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2028, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2028, mes := 10, dia := 9 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 10, dia := 27 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2028, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2028, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2029 : Array FeriadoOficial := #[
  { fecha := { anio := 2029, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2029, mes := 3, dia := 30 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 3, dia := 31 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2029, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2029, mes := 6, dia := 20 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 7, dia := 2 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2029, mes := 9, dia := 17 }, nombre := "Fiestas Patrias (feriado adicional)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2029, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2029, mes := 10, dia := 15 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 11, dia := 2 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2029, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2029, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

private def feriadosAnio2030 : Array FeriadoOficial := #[
  { fecha := { anio := 2030, mes := 1, dia := 1 }, nombre := "Año Nuevo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2030, mes := 4, dia := 19 }, nombre := "Viernes Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 4, dia := 20 }, nombre := "Sábado Santo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 5, dia := 1 }, nombre := "Día Nacional del Trabajo", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2030, mes := 5, dia := 21 }, nombre := "Día de las Glorias Navales", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 6, dia := 7 }, nombre := "Asalto y Toma del Morro de Arica (Arica y Parinacota)", ambito := .regionalArica, irrenunciable := false },
  { fecha := { anio := 2030, mes := 6, dia := 21 }, nombre := "Día Nacional de los Pueblos Indígenas", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 6, dia := 29 }, nombre := "San Pedro y San Pablo", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 7, dia := 16 }, nombre := "Día de la Virgen del Carmen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 8, dia := 15 }, nombre := "Asunción de la Virgen", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 8, dia := 20 }, nombre := "Natalicio del Libertador Bernardo O'Higgins (Chillán y Chillán Viejo)", ambito := .chillanYChillanViejo, irrenunciable := false },
  { fecha := { anio := 2030, mes := 9, dia := 18 }, nombre := "Independencia Nacional", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2030, mes := 9, dia := 19 }, nombre := "Día de las Glorias del Ejército", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2030, mes := 9, dia := 20 }, nombre := "Fiestas Patrias (feriado adicional)", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 10, dia := 12 }, nombre := "Encuentro de Dos Mundos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 10, dia := 31 }, nombre := "Día Nacional de las Iglesias Evangélicas y Protestantes", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 11, dia := 1 }, nombre := "Día de Todos los Santos", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 12, dia := 8 }, nombre := "Inmaculada Concepción", ambito := .nacional, irrenunciable := false },
  { fecha := { anio := 2030, mes := 12, dia := 25 }, nombre := "Navidad", ambito := .nacional, irrenunciable := true },
  { fecha := { anio := 2030, mes := 12, dia := 31 }, nombre := "Feriado Bancario", ambito := .bancario, irrenunciable := false }
]

/-- Tabla completa de feriados oficiales de Chile (2020–2030). -/
def feriadosChile : Array FeriadoOficial := feriadosAnio2020 ++ feriadosAnio2021 ++ feriadosAnio2022 ++ feriadosAnio2023 ++ feriadosAnio2024 ++ feriadosAnio2025 ++ feriadosAnio2026 ++ feriadosAnio2027 ++ feriadosAnio2028 ++ feriadosAnio2029 ++ feriadosAnio2030

/-- Verifica si una fecha es feriado nacional (excluye feriados solo regionales o bancario). -/
def esFeriadoNacional (f : Fecha) : Bool :=
  feriadosChile.any (fun h => h.ambito == .nacional && h.fecha == f)

/-- Verifica si una fecha es feriado bancario (31 de diciembre, Art. 38 LGB). -/
def esFeriadoBancario (f : Fecha) : Bool :=
  feriadosChile.any (fun h => h.ambito == .bancario && h.fecha == f)

end LeyChilena.Kernel
