# Ejecución de Fase 1 e Infraestructura de Fase 2 (`ley-chilena-lean`)

Este documento resume la ejecución real de la **Fase 1** (cierre de dependencias citadas y catálogo legislativo) y la puesta en marcha de la infraestructura automatizada de **Fase 2** (escalamiento fragmentado en Lean 4 y sincronización nocturna incremental).

---

## 1. Catálogo Legislativo Indexado (`22.811` Normas)

- **Archivo generado:** `data/catalogo_legislativo_bcn.json` (mediante `scripts/sync_bcn_completo.py --fetch-sparql-legislative`).
- **Cobertura:** **22.811 normas legislativas** clasificadas por tipo:
  - `ley`: **15.302**
  - `dl` (Decretos Ley): **4.177**
  - `dfl` (Decretos con Fuerza de Ley): **3.172**
  - `tra` (Tratados): **152**
  - `cod` (Códigos): **8**
- **Nota técnica de ingesta:** La paginación `OFFSET` sobre el endpoint público Virtuoso de `datos.bcn.cl/sparql` presentó *timeouts* más allá de ~6.000 filas; para completar el índice sin bloqueos se utilizó como respaldo el catálogo abierto `pisanvs/ley-chile/catalog.json` (35 MB).

---

## 2. Fase 1: Descarga y Compilación en Lean 4 (`102` Normas / `14.177` Artículos)

### Descarga XML + JSON (`data/corpus/*.json`)
Se alcanzaron **102 normas completas** en texto íntegro (**14.177 artículos** en total):
- **12 cuerpos nucleares previos:** **8.768 artículos**.
- **90 normas citadas / prioritarias nuevas de Fase 1:** **5.409 artículos**, incluyendo:
  - `6368.json` (**DL 824 LIR**, 179 arts.) y `6369.json` (**DL 825 IVA**, 115 arts.)
  - `29517.json` (**Ley N° 18.092** Letra de Cambio y Pagaré, 116 arts.)
  - `276363.json` (**Ley N° 20.285** Transparencia, 64 arts.) y `141599.json` (**Ley N° 19.628** Datos Personales, 27 arts.)
  - `1058072.json` (**Ley N° 20.720**, 455 arts.), `30210.json` (**Ley N° 18.834**, 187 arts.), `211480.json` (**Ley N° 19.882**, 108 arts.), `30082.json` (**Ley N° 18.700**, 269 arts.), `29472.json` (**Ley N° 18.045**, 266 arts.), `29473.json` (**Ley N° 18.046**, 176 arts.), `1158549.json` (**Ley N° 21.325**, 192 arts.), `213004.json` (**Ley N° 19.886**, 117 arts.), entre otras.

### Compilación y Formalización Profunda en Lean 4
1. **Nivel A (Estructural — 90 módulos):** Todas las 90 normas nuevas (5.409 artículos) fueron compiladas con `scripts/compile_to_lean.py --chunk-size 40` hacia `LeyChilena/LeyesCitadas/Ley_<idNorma>.lean` y agrupadas en [`LeyChilena/LeyesCitadas.lean`](../LeyChilena/LeyesCitadas.lean).
2. **Nivel B (Semántico profundo):**
   - [`LeyChilena/Leyes/Ley18092.lean`](../LeyChilena/Leyes/Ley18092.lean) (`idNorma := 29517`): Arts. 1°/102 (`tituloFormalmenteValido`, `sin_firma_no_vale_como_titulo`) y Arts. 98–100/107 (`accionCambiariaPrescrita`, `prescripcion_cambiaria_1_anio`, `prescripcion_reembolso_6_meses`, `interrupcion_es_personal_art100`).
   - [`LeyChilena/Leyes/DL824_LIR.lean`](../LeyChilena/Leyes/DL824_LIR.lean) (`idNorma := 6368`): Art. 52 (`tramosArt52`, `tasaMarginalArt52`, `calcularIGCArt52Escala`, `renta_hasta_13_5_uta_exenta`, `splitting_120_uta_vs_4_de_30_uta`), Art. 21 (`impuestoUnicoArt21`, `art21_impuesto_unico_40_porciento`) y Art. 42 (`CategoriaRentaArt42`, `sujetaAImpuestoUnicoSegundaCategoria`).
3. **Verificación integral:** Conectado todo en [`LeyChilena.lean`](../LeyChilena.lean):
   - `lake build`: **exitoso** (`128/129` objetivos, 0 errores).
   - `python scripts/audit_drift.py`: **exitoso** (`DRIFT_EXIT=0`, **128 archivos `.lean`**, **6.479 `idNorma` verificados**, **0 deriva**, **0 `sorry` / `axiom`**).

---

## 3. Infraestructura de Fase 2 y Manejo de Límites BCN (HTTP 429 / 401)

- **Sharding en Lean 4 (`scripts/generate_sharded_lake.py`):** Agrupa automáticamente módulos `Ley_<idNorma>.lean` en fragmentos de hasta 50 módulos (`LeyChilena/Shards/Shard_000.lean`, `Shard_001.lean` + `lakefile.sharded.toml`) para evitar `std::bad_alloc` al escalar hacia las 22.811 normas del catálogo.
- **Sincronización nocturna ([`.github/workflows/sync-bcn-nightly.yml`](../.github/workflows/sync-bcn-nightly.yml)):** Ejecuta lotes incrementales diarios/manuales con `sync_bcn_completo.py --resume --rate-limit`, `compile_to_lean.py`, `generate_sharded_lake.py`, `lake build` y `audit_drift.py`.
- **Transparencia sobre límites de BCN:**
  - Durante `--fetch-cited --resume`, el *backoff* exponencial absorbió correctamente las respuestas **HTTP 429** (*rate-limit*) de BCN.
  - Algunas consultas por número de ley mediante `obtxml?opt=7&idLey=...` retornaron **HTTP 401** cuando el `idNorma` no estaba resuelto previamente; en los lotes incrementales de Fase 2 estas normas se descargan resolviendo primero su `idNorma=` exacto desde `data/catalogo_legislativo_bcn.json` (o mediante *API key* de BCN REST `/servicio/39/` + `/servicio/7/`), evitando errores 401 y saturación del servidor oficial.
