# Cobertura Completa de Cuerpos Normativos Chilenos en Lean 4 (8.768 Artículos)

Este documento resume la ingesta íntegra desde **BCN / Ley Chile (`obtxml`)** y la compilación formal en **Lean 4** (`v4.14.0`, `lake build` exitoso con cero `sorry` y cero `axiom`) de los **12 cuerpos normativos nucleares** de Chile, verificados mediante [`LeyChilena/Analisis/AuditoriaCompleta.lean`](../LeyChilena/Analisis/AuditoriaCompleta.lean).

---

## 1. Panorama General del Universo BCN y Cobertura

| Capa | Alcance | Fuente |
| :--- | :--- | :--- |
| **Catálogo BCN SPARQL** | **748.821 normas** registradas en `datos.bcn.cl/sparql` | `scripts/sync_bcn_completo.py` → `data/catalogo_bcn.json` |
| **Índice `legalize-dev/legalize-cl`** | **6.401 normas** (50.546 artículos) indexadas | `data/legalize-cl/cl/` → `data/catalogo_bcn.json` |
| **12 Cuerpos Nucleares (100% artículos)** | **8.768 artículos** descargados en XML/JSON y compilados en Lean 4 | `leychile.cl/Consulta/obtxml` → `data/corpus/*.json` → `LeyChilena/` |

---

## 2. Desglose por Cuerpo Normativo (`8.768` Artículos)

| Cuerpo Normativo | `idNorma` | Módulo Lean 4 | Total | Vigentes | Derogados | Transitorios |
| :--- | :---: | :--- | :---: | :---: | :---: | :---: |
| **Constitución Política de la República** | `242302` | `LeyChilena.Constitucion.CPR_Completa` | 225 | 168 | 1 | 56 |
| **Código Civil** | `172986` | `LeyChilena.Codigos.CodigoCivil_Completo` | 2.843 | 2.663 | 179 | 1 |
| **Código Penal** | `1984` | `LeyChilena.Codigos.CodigoPenal_Completo` | 677 | 629 | 48 | 0 |
| **Código del Trabajo** | `207436` | `LeyChilena.Codigos.CodigoTrabajo_Completo` | 741 | 721 | 19 | 1 |
| **Código Tributario** | `6374` | `LeyChilena.Codigos.CodigoTributario_Completo` | 258 | 244 | 13 | 1 |
| **Código de Procedimiento Civil** | `22740` | `LeyChilena.Codigos.CPC_Completo` | 933 | 880 | 53 | 0 |
| **Código Procesal Penal** | `176595` | `LeyChilena.Codigos.CPP_Completo` | 564 | 559 | 4 | 1 |
| **Código de Comercio** | `1974` | `LeyChilena.Codigos.CodigoComercio_Completo` | 1.525 | 1.050 | 475 | 0 |
| **Código Orgánico de Tribunales** | `25563` | `LeyChilena.Codigos.COT_Completo` | 680 | 619 | 61 | 0 |
| **Ley N° 19.880 (Proc. Administrativos)** | `210676` | `LeyChilena.Leyes.Ley19880_Completa` | 73 | 73 | 0 | 0 |
| **LOC N° 18.575 (LOCBGAE)** | `191865` | `LeyChilena.Leyes.Ley18575_Completa` | 84 | 71 | 13 | 0 |
| **Ley N° 19.496 (Consumidor)** | `1160403` | `LeyChilena.Leyes.Ley19496_Completa` | 165 | 164 | 1 | 0 |
| **Total 12 Cuerpos Nucleares** | — | **12 módulos `*_Completo` / `*_Completa`** | **8.768** | **7.841** | **867** | **60** |

> **Observación destacada:** El **Código de Comercio** concentra **475 artículos derogados** (31,1% de su articulado), reflejando su reforma histórica (quiebras/insolvencia, títulos de crédito, comercio marítimo, etc.), mientras que la **CPR** concentra **56 artículos transitorios** (24,9% de sus disposiciones).

---

## 3. Auditoría de Referencias Cruzadas y Derogaciones

La auditoría cruzada ejecutada por `scripts/sync_bcn_completo.py` sobre los 8.768 artículos detectó:
- **173 leyes distintas** citadas explícitamente en el articulado de los 12 cuerpos nucleares.
- **3 normas citadas** figuran como derogadas (`repealed`) en el índice `legalize-cl`.
- **110 normas citadas** están ausentes de la muestra de 6.401 normas de `legalize-cl`, confirmando la necesidad de resolución directa vía BCN XML (`obtxml`).

---

## 4. Verificación Formal en `AuditoriaCompleta.lean` y Lecciones de Ingeniería

En [`LeyChilena/Analisis/AuditoriaCompleta.lean`](../LeyChilena/Analisis/AuditoriaCompleta.lean) se demuestran sin `sorry` ni `axiom`:
- `cantidad_cuerpos_nucleares`: exactamente 12 cuerpos nucleares cargados.
- `total_articulos_8768`: suma declarada exacta de **8.768 artículos**.
- `todos_tienen_idNorma_bcn`: los 12 cuerpos poseen `idNorma` BCN válido.
- `distribucion_jerarquica_nucleares`: 1 `.constitucion`, 2 `.leyOrganicaConst` (COT y LOC 18.575) y 9 `.leyOrdinaria`.
- `ley19880_auditoria_directa` y `ley18575_auditoria_directa`: verificación directa artículo por artículo (`coincideTotal`, `contarVigentes`, `contarDerogados`, `contarTransitorios`).
- `metricas_consistentes_con_cuerpos` y `totales_vigencia_nucleares`: consistencia aritmética exacta (`7.841 + 867 + 60 = 8.768`).

### Lecciones Técnicas de Compilación en Lean 4 a Escala
1. **Fragmentación en bloques pequeños (`--chunk-size 40`):** Arreglos monolíticos de >1.000 `ArticuloFormal` provocan `std::bad_alloc` o agotamiento de `maxHeartbeats` en el elaborador; dividir en bloques de 40 elementos (`bloque0 ++ bloque1 ++ ...`) permitió compilar los 31 módulos en segundos.
2. **Kernel reduction (`rfl` vs `decide`):** Evitar `decide` sobre `Array.foldl` de miles de elementos y evitar funciones opacas en el núcleo (como `String.trim` dentro de `articulosSinCuerpo`) en pruebas del kernel.
