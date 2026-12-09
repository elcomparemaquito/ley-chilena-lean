# Comparación de Repositorios de Legislación Chilena en Markdown

Este documento compara los cuatro repositorios principales de legislación chilena en formato Markdown (`.md`) disponibles en GitHub para seleccionar la fuente primaria de ingesta hacia `ley-chilena-lean`.

---

## 1. Tabla Comparativa

| Criterio | `legalize-dev/legalize-cl` | `pisanvs/ley-chile` | `lexifina/chile-law` | `opensourcechile/constitucion_chile` |
| :--- | :--- | :--- | :--- | :--- |
| **Cobertura** | **6.401 normas** consolidadas (`cl/CL-<idNorma>.md`) | **333.020 normas** / 343.967 versiones desde 1810 (branch `historial`) | **382 normas** curadas (Constitución, Códigos, leyes/DL/DFL clave) | **1 norma** (solo Constitución Política, 16 capítulos) |
| **Tamaño del repo** | **25,8 MB** (`25.770 KB`) | **~7,97 GB** (`7.972.292 KB`) | **65,3 MB** (`65.317 KB`) | **572 KB** |
| **Última actualización (`pushed_at`)** | `2026-06-23` | `2026-12-08` (pipeline activo) | `2026-12-04` | `2019-11-13` (desactualizado) |
| **Estrellas GitHub** | 24 | 44 | 4 | 48 |
| **Licencia** | Pipeline **MIT** / Textos: **Dominio público** | **AGPL-3.0** (`LICENSE` en repo; badge MIT en README) | **Dominio público** (fuente BCN LeyChile) | Sin licencia declarada (`null`) |
| **Estructura de archivos** | Un archivo por norma: `cl/CL-<idNorma>.md` | Un directorio por norma en `historial`: `texto.md` + `metadata.json` | Un directorio por norma, un `.md` por artículo (`art-001.md`) + `corpus.json` | 16 archivos `.md` por capítulo (`01-Capítulo_I.md`, etc.) |
| **Frontmatter / Metadatos** | **YAML frontmatter completo** (`identifier`, `rank`, `publication_date`, `last_updated`, `status`, `source` con `idNorma`, `official_type`, `official_number`) | Sin frontmatter YAML en `texto.md`; metadatos en `metadata.json` separado; comentarios `<!-- parte:ID -->` | Sin frontmatter YAML en artículos; metadatos globales en `corpus.json` | Sin frontmatter |
| **Jerarquía de artículos** | Encabezados Markdown limpios: `## Capítulo ...`, `##### Artículo 1` | Encabezados Markdown: `## Título ...`, `#### Artículo 1°` | Archivos planos por artículo (`Artículo 1°.- ...`) | Texto por capítulo |

---

## 2. Detalle de Formato del Repositorio Ganador (`legalize-dev/legalize-cl`)

Cada norma en `legalize-dev/legalize-cl` reside en `cl/CL-<idNorma>.md`, permitiendo direccionamiento directo por `idNorma` BCN (ej. `CL-242302.md` para la Constitución, `CL-172986.md` para el Código Civil).

Ejemplo real (`cl/CL-242302.md`):

```markdown
---
title: "FIJA EL TEXTO REFUNDIDO, COORDINADO Y SISTEMATIZADO DE LA CONSTITUCION POLITICA DE LA REPUBLICA DE CHILE"
identifier: "CL-242302"
country: "cl"
rank: "constitucion"
publication_date: "2005-09-22"
last_updated: "2005-09-22"
status: "in_force"
source: "https://www.bcn.cl/leychile/navegar?idNorma=242302"
department: "MINISTERIO SECRETARÍA GENERAL DE LA PRESIDENCIA"
official_type: "Decreto"
official_number: "100"
---
# FIJA EL TEXTO REFUNDIDO...

## Capítulo I BASES DE LA INSTITUCIONALIDAD

##### Artículo 1

Las personas nacen libres e iguales en dignidad y derechos...
```

---

## 3. Selección y Justificación

### Fuente Primaria Seleccionada: `legalize-dev/legalize-cl`
1. **Balance óptimo cobertura / peso:** 6.401 normas (todos los códigos, Constitución y leyes principales) en solo **25,8 MB**, frente a los **~7,97 GB** de `pisanvs/ley-chile`.
2. **Metadatos listos para Lean 4:** El YAML frontmatter incluye `identifier` (`CL-<idNorma>`), `rank` (`constitucion`, etc.), `status` (`in_force`), `official_type`, `official_number` y URL directa a BCN, mapeando 1-a-1 con `ReferenciaBCN` y `JerarquiaNormativa`.
3. **Licenciamiento compatible:** Textos explícitamente en dominio público y pipeline MIT, 100% compatible con la licencia **MIT** de `ley-chilena-lean` (evitando la ambigüedad/copyleft **AGPL-3.0** de `pisanvs/ley-chile`).
4. **Direccionamiento determinista:** Dado cualquier `idNorma`, la ruta remota es predecible: `cl/CL-{idNorma}.md`.

### Fuentes Complementarias
- **`pisanvs/ley-chile` (branch `historial`) / BCN XML (`scripts/fetch_bcn.py`):** Respaldo cuando una norma histórica o muy específica no esté entre las 6.401 de `legalize-cl`.
- **`lexifina/chile-law`:** Referencia de benchmarking para contrastar cobertura (382 normas) y casos de prueba de formalización.
