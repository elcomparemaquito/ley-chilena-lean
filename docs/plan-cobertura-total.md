# Plan de Cobertura Total de la Legislación Chilena en Lean 4

Este plan define una estrategia por fases para escalar `ley-chilena-lean` desde los **12 cuerpos normativos nucleares (8.768 artículos)** hacia la cobertura completa del corpus legislativo chileno, evitando bloqueos por *rate-limiting* en BCN y límites de memoria/compilación en Lean 4 (`std::bad_alloc`, `maxRecDepth`, `maxHeartbeats`).

---

## 1. Diagnóstico Cuantitativo del Universo BCN (`datos.bcn.cl/sparql`)

La consulta directa al endpoint SPARQL oficial de BCN (`748.821` entidades `bcnnorms:Norm`) demuestra que **no todo el universo BCN requiere compilación en Lean 4**:

| Categoría (`bcnnorms:type`) | Cantidad | % del Total | Prioridad de Formalización |
| :--- | :---: | :---: | :--- |
| **Masa administrativa (`dto` 358.362 + `res` 310.902)** | **669.264** | **89,4%** | Solo índice/texto bajo demanda (nombramientos, actos particulares) |
| **Corpus legislativo núcleo** (`ley` 35.602, `dl` 9.843, `dfl` 7.798, `tra` 664, `lei` 176, `cod` 125) | **54.208** | **7,2%** | **Objetivo principal** de cobertura total (Nivel A + Nivel B selectivo) |
| **Regulación complementaria y judicial** (`cer` 5.950, `acd` 5.393, `cir` 4.098, `orz` 3.434, `avi` 2.023, `aa` 1.062, otros 3.389) | **25.349** | **3,4%** | Selectiva (p. ej. `aa` Autos Acordados de la Corte Suprema y `cir` SII) |
| **Total universo BCN** | **748.821** | **100,0%** | — |

Filtrar `dto` y `res` reduce el objetivo principal de **748.821** a **54.208 normas** (**reducción de 13,8×**).

---

## 2. Plan por Fases

### Fase 1: Cierre del Grafo de Dependencias Directas (110+ leyes citadas)
- **Alcance:** Descargar e indexar las **110 leyes externas** citadas por los 12 cuerpos nucleares que están ausentes en `legalize-cl` (de 173 leyes citadas en total), comenzando por las más referenciadas (`20050` [68 citas], `19496` [67], `18825` [35], `18700` [19], `16744` [19], `19519` [18], `19097` [16], `19628` [11], `19541` [8], `18556` [8], `19882` [8], `19880` [7], `19884` [6], `18834` [6], `19526` [5]), además de normas clave de interacción (`Ley 18.092`, `DL 824`, `DL 825`, `Ley 20.084`, `Ley 20.285`).
- **Mecanismo técnico:** Extender `scripts/sync_bcn_completo.py` con caché resumible (`--resume`, saltando `data/corpus/<idNorma>.json` ya existentes) y *rate-limiting* educado (`--rate-limit 1.0` seg/petición, *exponential backoff* ante HTTP 429/503).
- **Criterio de cierre:** 0 referencias rotas entre los 12 cuerpos nucleares y sus dependencias directas de primer nivel.

### Fase 2: Descarga Incremental del Corpus Legislativo Núcleo (`54.208` normas)
- **Filtro SPARQL:** Consultar `datos.bcn.cl/sparql` filtrando exclusivamente `bcnnorms:type` en `("ley", "dl", "dfl", "cod", "tra", "lei")` (y subconjunto `aa` para Autos Acordados), priorizando normas con estado vigente.
- **Descarga incremental nocturna:**
  - Ejecutar lotes automatizados nocturnos (p. ej. vía GitHub Actions programado o *runner* dedicado) con `--rate-limit 0.5–1.0s` y almacenamiento de artefactos/caché en bloques por década o rango de `idNorma`.
  - Si se dispone de *API key* institucional de BCN REST v1 (`/servicio/39/` y `/servicio/7/`), utilizar el endpoint oficial autenticado para mayor estabilidad y metadatos de vigencia histórica.
- **Resguardo de repositorio:** Mantener `data/` fuera de Git (`.gitignore`) y versionar únicamente índices compactos o manifiestos de *checksums* SHA-256.

### Fase 3: Escalabilidad en Lean 4 (Sharding, Nivel A vs. Nivel B)
Para evitar `std::bad_alloc` y tiempos de compilación prohibitivos al superar las decenas de miles de artículos:
1. **Particionamiento (*Sharding*) en paquetes Lake independientes:**
   - Dividir el código generado en sub-paquetes Lake por década o materia (`ley-chilena-codigos`, `ley-chilena-leyes-1900-1989`, `ley-chilena-leyes-1990-2009`, `ley-chilena-leyes-2010-2029`, `ley-chilena-dfl-dl`) con caché `.olean` precompilada por paquete.
   - Mantener `--chunk-size 40` en `scripts/compile_to_lean.py` y pruebas `rfl` sobre metadatos declarados (evitando `decide` sobre `Array.foldl` de miles de elementos).
2. **Arquitectura en dos niveles de formalización:**
   - **Nivel A (Estructural automático — 100% de las 54.208 normas):** Generación automática de `CuerpoNormativoCompleto` (artículos vigentes/derogados/transitorios, `idNorma`, grafo de citas cruzadas) para detectar derogaciones huérfanas y referencias rotas a escala nacional.
   - **Nivel B (Semántico profundo — normas de alto impacto):** Formalización lógica/matemática de reglas derrotables, plazos tipados (`DiasCorridos`, `DiasHabilesJudiciales`, `DiasHabilesAdmin`), fórmulas tributarias/laborales y precondiciones antielusión, protegida por `scripts/audit_drift.py` y `LeyChilena/Analisis/PruebasCiegas.lean`.

---

## 4. Estimación Realista de Tiempos, Ancho de Banda y Almacenamiento

| Etapa | Normas | Tiempo Descarga (1–2 req/s) | Espacio Disco (XML + JSON) | Fuentes `.lean` + Caché `.olean` |
| :--- | :---: | :---: | :---: | :---: |
| **Actual (12 cuerpos nucleares)** | 12 (8.768 arts.) | < 1 min | ~25 MB | ~40 MB |
| **Fase 1 (110+ leyes citadas)** | ~150 | ~2–4 min | ~60 MB | ~100 MB |
| **Fase 2 (Corpus legislativo núcleo)** | **54.208** | **~7,5–15 horas** (p. ej. 10 lotes nocturnos) | **~1,5–3,0 GB** | **~2–4 GB `.lean`** + **~6–12 GB `.olean`** (sharded) |
| **Espejo completo BCN (incl. `dto`/`res`)** | 748.821 | ~104–208 horas | ~20–40 GB | No recomendado compilar en Lean (mantener solo en índice JSON/SQLite) |

### Recomendación Operativa Inmediata
Ejecutar la **Fase 1** (~150 normas, < 5 minutos) y habilitar la **Fase 2** mediante lotes incrementales de **Nivel A** agrupados por década (`1990–2026` primero, donde se concentra la mayor actividad normativa vigente), reservando el **Nivel B** para las leyes con mayor centralidad en el grafo de citas y alto impacto ciudadano.
