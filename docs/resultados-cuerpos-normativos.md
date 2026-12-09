# Resultados de Formalización de Cuerpos Normativos Chilenos en Lean 4

Este informe consolida la formalización en **Lean 4** (`v4.14.0`, compilación limpia con `lake build` y cero `sorry`/`axiom`) de los cuerpos normativos nucleares del ordenamiento jurídico chileno, junto con la auditoría del corpus `legalize-dev/legalize-cl` y las pruebas formales de antinomias, *discordancias* y lagunas normativas en [`LeyChilena/Analisis/Discordancias.lean`](../LeyChilena/Analisis/Discordancias.lean).

---

## 1. Cobertura de Cuerpos Normativos Formalizados (17 Módulos Lean 4)

| Capa / Módulo | `idNorma` BCN | Fuente | Disposiciones y Primitivas Formalizadas |
| :--- | :---: | :--- | :--- |
| **Kernel** (`TiposBasicos`, `Jerarquia`, `Reglas`) | — | Propia (inspirada en Lexifina) | `Fecha`, `Monto`, `Plazo`, `JerarquiaNormativa` (`rango` 1–7), `resolverAntinomia`, `ReferenciaBCN`, `ReglaDerrotable`, `esLaguna`, `hayColision` |
| **Catálogo** (`Catalogo.lean`) | 12 normas núcleo | `legalize-cl` + BCN | Registro verificado de los 12 cuerpos normativos núcleo y métricas del corpus |
| **Constitución Política** (`CPR.lean`) | `242302` | `CL-242302.md` | Art. 10 N° 1 (*ius soli* + excepción transeúntes + contraexcepción opción), Art. 11, Art. 13, Art. 19 N° 2 (`respetaIgualdadSexo`), Art. 66 |
| **Código Civil** (`CodigoCivil.lean`) | `172986` | `CL-172986.md` | Arts. 6–8 (promulgación/publicación/ignorancia), Art. 14, Art. 26 (edades), Art. 48 (plazos días/meses/años), Art. 50, Art. 56, Art. 1447 (capacidad), Arts. 2514–2515 (prescripción 3/5 años) |
| **Código de Procedimiento Civil** (`CodigoProcedimientoCivil.lean`) | `22740` | BCN XML | Art. 64 (fatalidad de plazos para partes vs. tribunal), Art. 66 (días hábiles judiciales; sábado hábil), Art. 152 (abandono del procedimiento, 6 meses) |
| **Código Tributario** (`CodigoTributario.lean`) | `6374` | `CL-6374.md` | Art. 10 (días hábiles administrativos tributarios; sábado inhábil), Art. 124 (reclamo 90 días / 1 año), Art. 200 (prescripción SII 3 años vs. 6 años) |
| **Código del Trabajo** (`CodigoTrabajo.lean`) | `207436` | `CL-207436.md` | Art. 22 (jornada 40 h y exclusiones), Art. 168 (reclamo despido 60/90 días hábiles y recargos), Art. 510 (prescripción 2 años / 6 meses) |
| **Código de Comercio** (`CodigoComercio.lean`) | `1974` | BCN XML | Arts. 2–3 (supletoriedad civil y actos de comercio con excepción accesoria), Art. 822 (prescripción mercantil 4 años y curso contra incapaces) |
| **Código Penal** (`CodigoPenal.lean`) | `1984` | BCN XML | Arts. 3 y 21 (crímenes/simples delitos/faltas), Art. 18 (irretroactividad e *in bonam partem*), Arts. 94–95 (prescripción 15/10/5 años / 6 meses) |
| **Código Procesal Penal** (`CodigoProcesalPenal.lean`) | `176595` | BCN XML | Art. 14 (todos los días/horas hábiles; sin suspensión por feriados), Art. 17 (nuevo plazo por fuerza mayor), Art. 250 (sobreseimiento definitivo) |
| **Código Orgánico de Tribunales** (`CodigoOrganicoTribunales.lean`) | `25563` | BCN XML | Arts. 1 y 5 (jurisdicción exclusiva de tribunales), Art. 108 (competencia) |
| **Ley N° 19.880** (`Ley19880.lean`) | `210676` | BCN XML | Art. 25 (días hábiles administrativos; sábado inhábil), Art. 53 (invalidación 2 años), Arts. 64–65 (silencio positivo y negativo) |
| **LOC N° 18.575** (`Ley18575.lean`) | `191865` | `CL-191865.md` | Art. 3 (principios), Art. 4 (responsabilidad patrimonial del Estado), Art. 52 (probidad administrativa), rango `.leyOrganicaConst` |
| **Ley N° 19.496** (`Ley19496.lean`) | `61438` / `1160403` | BCN XML / `CL-1160403.md` | Art. 16 (nulidad de cláusulas abusivas en contratos de adhesión), Art. 21 (garantía legal de 6 meses y perecibles) |
| **Análisis** (`Analisis/Discordancias.lean`) | Multi-norma | Verificado | 11 casos formales de antinomias, discordancias, lagunas y reglas derrotables |

---

## 2. Hallazgos del Corpus Masivo (`legalize-dev/legalize-cl`)

La auditoría automatizada mediante [`scripts/batch_ingest.py`](../scripts/batch_ingest.py) (detallada en [`docs/corpus-audit.md`](./corpus-audit.md)) sobre **6.401 normas** (**50.546 artículos**) detectó:
1. **Muestra estratificada, no universo completo:** ~1.600 normas por tipo (`Decreto`, `DL`, `Ley`, `DFL`); **54,8%** (1.120 de 2.043) de las leyes citadas en el texto no están presentes en `legalize-cl` (entre ellas CPC, CPP, Código Penal, Código de Comercio, COT, Ley 19.880), lo que se mitiga mediante [`scripts/fetch_bcn.py`](../scripts/fetch_bcn.py) contra `leychile.cl/Consulta/obtxml`.
2. **Granularidad insuficiente de `rank`:** El frontmatter agrupa bajo `ley` tanto a leyes ordinarias como a LOC (`18.575`), LQC y Códigos; la jerarquía real se modela explícitamente en Lean 4 mediante `JerarquiaNormativa`.
3. **249 saltos de numeración de artículos** (concentrados en leyes modificatorias y artículos derogados intermedios) y **1.393 normas sin articulado estándar** (21,8%).

---

## 3. Antinomias, Discordancias y Lagunas Probadas Formalmente (`Discordancias.lean`)

Todas las proposiciones siguientes compilan sin `sorry` bajo `lake build`:

| Caso | Teorema(s) en `LeyChilena.Analisis` | Normas Involucradas | Tipo de Hallazgo |
| :---: | :--- | :--- | :--- |
| **1** | `colision_plazos_civil_vs_admin`, `resolucion_plazos_por_lex_specialis` | CC Art. 50 vs. Ley 19.880 Art. 25 | Antinomia aparente resuelta por *lex specialis* (`.habilesAdmin` prima en sede administrativa) |
| **2** | `reglamento_cede_ante_ley` | Ley Ordinaria vs. Reglamento | Antinomia jerárquica resuelta por *lex superior* |
| **3A** | `laguna_en_subsistema_sin_regla_supletoria`, `cierre_laguna_con_codigo_civil` | Ley 19.880 + CC Art. 50 | Detección formal de laguna normativa y cierre mediante regla supletoria |
| **3B** | `laguna_art48_plazos_de_horas` | CC Art. 48 | **Laguna normativa real**: el Art. 48 CC regula días, meses y años pero omite plazos de horas |
| **4** | `discordancia_art26_cc_edad_pubertad` | CC Art. 26 vs. CPR Art. 19 N° 2 | **Discordancia constitucional**: asimetría de impubertad por sexo (14 varón / 12 mujer) vulnera `respetaIgualdadSexo` |
| **5** | `transeunte_sin_opcion_no_chileno`, `transeunte_con_opcion_es_chileno` | CPR Art. 10 N° 1 | Regla derrotable con excepción (transeúntes) y contraexcepción (*"podrán optar"*) |
| **6** | `asimetria_sabado_cpc_vs_tributario`, `colision_judicial_civil_vs_cpc` | CPC Art. 66, CT Art. 10, CPP Art. 14, CC Art. 50 | **Fragmentación cuatripartita de días hábiles**: un mismo sábado es hábil en CPC, inhábil en CT/Ley 19.880 y corrido en CPP |
| **7** | `asimetria_prescripcion_a_los_4_anios`, `prescripcion_comercial_corre_contra_incapaz` | CCom Art. 822, CT Art. 200, CC Art. 2515, CP Art. 94 | **Asimetría de prescripción**: a los 4 años prescriben acciones comerciales y SII, pero subsisten acciones ordinarias civiles (5 a.) y penales de simple delito (60 m.); además en CCom la prescripción corre contra incapaces |
| **8** | `locbgae_prevalece_sobre_ley_ordinaria` | LOC 18.575 vs. Ley Ordinaria | Primacía jerárquica de `.leyOrganicaConst` sobre cualquier ley ordinaria por *lex superior* |
| **9** | `asimetria_invalidacion_19880_vs_fiscalizacion_sii` | Ley 19.880 Art. 53 vs. CT Art. 200 | Caducidad de la invalidación administrativa general (2 años) mientras subsiste la fiscalización tributaria del SII (3/6 años) |
| **10** | `clausula_abusiva_derrota_autonomia_voluntad` | Ley 19.496 Art. 16 letra e) vs. CC | Orden público de consumo invalida la limitación absoluta de responsabilidad en contratos de adhesión |
| **11** | `prescripcion_simple_delito_obliga_sobreseimiento` | CP Arts. 94–95 + CPP Art. 250 c) | Acoplamiento sustantivo-procesal: prescripción penal a los 60 meses obliga al sobreseimiento definitivo |

---

## 4. Próximos Pasos Recomendados

1. **Integración automática de definiciones por artículo:** Ampliar `scripts/fetch_bcn.py` y `scripts/parse_md.py` para extraer referencias cruzadas (`Ley N° ...`, `artículo ...`) y verificar su existencia en `Catalogo.lean` o BCN.
2. **Validación ciega (*blind test*):** Siguiendo la lección del *"development gap"* de Lexifina, evaluar nuevas reglas formalizadas contra fallos reales de la Corte Suprema y del Tribunal Constitucional no vistos durante el modelado.
3. **Expansión de lagunas y discordancias:** Modelar reglas de *lex posterior* entre leyes modificatorias recientes (p. ej. Ley 21.561 sobre jornada de 40 h y Ley 21.398 pro-consumidor) y sus textos refundidos en BCN.
