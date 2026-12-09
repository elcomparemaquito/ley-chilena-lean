# Auditoría del Corpus `legalize-dev/legalize-cl` (6.401 Normas)

Este documento resume los resultados de la ingesta y auditoría estructural automática ejecutada mediante [`scripts/batch_ingest.py`](../scripts/batch_ingest.py) sobre las **6.401 normas** en Markdown del repositorio `legalize-dev/legalize-cl` (`data/legalize-cl/cl/`).

---

## 1. Métricas Generales del Corpus

| Métrica | Valor |
| :--- | :---: |
| **Total de normas escaneadas** | **6.401** |
| **Total de artículos extraídos** | **50.546** |
| **Identificadores duplicados** | **0** |
| **Normas sin artículos estructurados (`totalArticulos == 0`)** | **1.393** (21,8%) |
| **Saltos de numeración de artículos detectados** | **249** |
| **Referencias `Ley N° ...` distintas encontradas** | **2.043** |
| **Referencias `Ley N° ...` no resueltas dentro de `legalize-cl`** | **1.120** (54,8%) |
| **Referencias `idNorma=` no resueltas dentro de `legalize-cl`** | **2** (`30594`, `129136`) |

---

## 2. Distribución por `rank`, `status` y `official_type`

### Por `rank` (etiqueta del frontmatter)
| `rank` | Cantidad | % |
| :--- | :---: | :---: |
| `decreto` | 1.607 | 25,1% |
| `decreto_ley` | 1.601 | 25,0% |
| `ley` | 1.599 | 25,0% |
| `decreto_con_fuerza_de_ley` | 1.592 | 24,9% |
| `constitucion` | 1 | <0,1% |
| `otro` | 1 | <0,1% |

> **Hallazgo clave de muestreo:** La distribución casi exacta (~1.600 por cada categoría principal: Decreto, DL, Ley, DFL) confirma que `legalize-cl` contiene una **muestra estratificada de 6.401 normas** y no el universo completo de BCN (~333.000 normas).

### Por `status`
| `status` | Cantidad | % |
| :--- | :---: | :---: |
| `in_force` | 6.295 | 98,3% |
| `repealed` | 106 | 1,7% |

### Por `official_type`
| `official_type` | Cantidad |
| :--- | :---: |
| `Decreto` | 1.608 |
| `Decreto Ley` | 1.601 |
| `Ley` | 1.599 |
| `Decreto con Fuerza de Ley` | 1.592 |
| `Aviso` | 1 |

---

## 3. Anomalías Estructurales y Hallazgos para Formalización

1. **Granularidad insuficiente del campo `rank` en `legalize-cl`:**
   - El campo `rank` no distingue entre **Ley Orgánica Constitucional (LOC)**, **Ley de Quórum Calificado (LQC)**, **Ley Ordinaria** y **Código**: todas las 1.599 leyes aparecen etiquetadas genéricamente como `ley`.
   - **Inconsistencia detectada:** `official_type: "Decreto"` se mapea a `decreto` (1.607 veces) y a `constitucion` (1 vez, `CL-242302.md`, debido a que el texto refundido fue fijado por el Decreto 100 de 2005).
   - **Implicancia Lean 4:** La jerarquía normativa (`JerarquiaNormativa` en `LeyChilena/Kernel/Jerarquia.lean`) no puede inferirse solo desde `rank`; requiere clasificación explícita en `LeyChilena/Catalogo.lean` o desde BCN XML.

2. **Normas sin articulado estándar (1.393 normas / 21,8%):**
   - Corresponden principalmente a decretos administrativos, avisos o normas cuyo cuerpo no usa encabezados `Artículo N` (ej. `CL-1012237.md`, `CL-1036756.md`, `CL-1219455.md`).

3. **Saltos de numeración de artículos (249 saltos):**
   - Concentrados en **leyes modificatorias** que intercalan o reemplazan artículos específicos de otros códigos (ej. `CL-1007297.md` con saltos `[1→17]`, `[20→239]`, `[2→146]`, `[3→447]`; `CL-1050848.md` que modifica el Art. 512 del Código de Comercio) y en normas con artículos derogados intermedios.

4. **Referencias cruzadas no resueltas dentro del subconjunto `legalize-cl` (1.120 de 2.043 leyes citadas):**
   - El 54,8% de las leyes citadas en el texto de las 6.401 normas no está presente en `legalize-cl`.
   - Entre las más citadas y ausentes como `official_type: Ley` destacan: **Ley 18.834** (2.228 citas), **Ley 19.882** (1.229 citas), **Ley 18.575** (827 citas — presente en `legalize-cl` solo vía texto refundido DFL 1-19653 `CL-191865.md`), **Ley 19.880** (735 citas — ausente), **Ley 18.695** (366 citas) y **Ley 19.300** (258 citas).
   - **Mitigación implementada:** Para toda norma ausente en `legalize-cl`, `scripts/fetch_bcn.py` descarga el texto oficial vigente directamente desde `leychile.cl/Consulta/obtxml`.

---

## 4. Cobertura de los 12 Cuerpos Normativos Núcleo (`LeyChilena/Catalogo.lean`)

| Cuerpo Normativo | `idNorma` BCN | ¿En `legalize-cl`? | Fuente utilizada |
| :--- | :---: | :---: | :--- |
| **Constitución Política de la República** | `242302` | Sí (`CL-242302.md`) | `legalize-cl` + BCN |
| **Código Civil** | `172986` | Sí (`CL-172986.md`) | `legalize-cl` + BCN |
| **Código del Trabajo** | `207436` | Sí (`CL-207436.md`) | `legalize-cl` + BCN |
| **Código Tributario (DL 830)** | `6374` | Sí (`CL-6374.md`) | `legalize-cl` + BCN |
| **LOC N° 18.575 (DFL 1-19653)** | `191865` | Sí (`CL-191865.md`) | `legalize-cl` + BCN |
| **Código Penal** | `1984` | No | BCN XML (`fetch_bcn.py`) |
| **Código de Comercio** | `1974` | No | BCN XML (`fetch_bcn.py`) |
| **Código de Procedimiento Civil** | `22740` | No | BCN XML (`fetch_bcn.py`) |
| **Código Procesal Penal** | `176595` | No | BCN XML (`fetch_bcn.py`) |
| **Código Orgánico de Tribunales** | `25563` | No | BCN XML (`fetch_bcn.py`) |
| **Ley N° 19.880 (Proc. Administrativos)** | `210676` | No | BCN XML (`fetch_bcn.py`) |
| **Ley N° 19.496 (Consumidor)** | `61438` | No | BCN XML (`fetch_bcn.py`) |
