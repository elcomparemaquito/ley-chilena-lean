# Auditoría Jurídica-Producto y Roadmap hacia `ley-chilena-lean` v1.0

**Rol Auditor:** Abogado Chileno Senior & Product Manager (LegalTech / Open Source)  
**Fecha de corte auditada:** Diciembre de 2026 (`version = "0.1.0"` en `lakefile.toml`)  
**Alcance de inspección:** Código fuente completo en Lean 4 (`LeyChilena.lean` + 129 módulos en `LeyChilena/**`), pipeline de ingesta y auditoría (`scripts/*.py`), PoC en Catala (`catala/dl824_art52_igc.catala_en`), flujos de CI/CD (`.github/workflows/*.yml`), corpus local (`data/corpus/`, `data/catalogo_bcn.json`, `data/catalogo_legislativo_bcn.json`) y documentación técnica/jurídica (`README.md`, `CONTRIBUTING.md`, `docs/*.md`).

---

## Resumen Ejecutivo: El Veredicto Honesto

`ley-chilena-lean` ha logrado algo inédito en el ecosistema jurídico chileno y latinoamericano: **un núcleo formal en Lean 4 (`v4.14.0`) que compila al 100% sin un solo `sorry` ni `axiom`**, con tipado estricto de regímenes de plazos (`DiasCorridos`, `DiasHabilesJudiciales`, `DiasHabilesAdmin`), modelamiento explícito de la pirámide normativa chilena (*lex superior*, *lex specialis*, *lex posterior*) y **23 casos reales de antinomias, asimetrías y trampas procesales/tributarias/laborales** verificados matemáticamente y depurados contra reformas vigentes de fines de 2026 (Leyes N° 21.634, 21.713, 21.850 y vacancia de la Ley N° 21.719 por Ley N° 21.855).

Sin embargo, evaluado con vara de **Producto Open-Source (v1.0)** y de **Práctica Jurídica Chilena**, el proyecto hoy **no es todavía un producto utilizable por abogados, ciudadanos, pymes ni asesores legislativos; es una infraestructura de investigación formal y prueba de concepto avanzada (`v0.1.0`)**. Existen tres brechas estructurales que separan el repositorio actual de un producto terminado:

1. **La ilusión de cobertura (99,6% catálogo de texto truncado vs. 0,4% reglas ejecutables):** El **86% de las líneas Lean del repositorio** (`19.548` de `22.726` líneas) corresponde a 102 módulos autogenerados (`*_Completo` y `LeyesCitadas/Ley_*.lean`) que almacenan `14.177` registros `ArticuloFormal` con un string `resumen` truncado a 160 caracteres y sin semántica lógica. Solo **~48 artículos** en los 14 módulos sustantivos (+ ~15 modelados ad-hoc en `Analisis/`) poseen funciones evaluables o teoremas de fondo.
2. **Ausencia total de capa de entrega (cero CLI, API, MCP o UI Web) y calendario incompleto:** `lakefile.toml` solo compila una librería interna (`[[lean_lib]]`). No existe ejecutable (`[[lean_exe]]`), CLI, servidor REST/MCP ni calculadora web. El cómputo de plazos carece de calendario gregoriano real, tabla oficial de feriados chilenos y reglas de prórroga/notificación, y `catala/` aún no se compila ni testea en local ni en CI.
3. **Deuda crítica en calidad de datos BCN y operación de CI:** El parser XML incrusta notas marginales de reforma dentro del texto legal; el extractor de referencias cruzadas mezcla *número de ley* (`19880`) con *`idNorma` BCN* (`210676`) y colisiona `Ley`, `DL` y `DFL`; en GitHub Actions `audit_drift.py` omite la verificación contra BCN porque `data/` está en `.gitignore`; y el job nocturno `sync-bcn-nightly.yml` ni detecta modificaciones sobre normas cacheadas (`--resume`) ni persiste sus cambios al finalizar.

Este documento traza el diagnóstico exacto basado en evidencia del código, define qué falta para alcanzar **v1.0**, especifica **5 casos de uso reales de alto impacto** y establece un **Roadmap priorizado (P0 / P1 / P2)** con criterios de aceptación medibles.

---

## 1. Diagnóstico Real de lo Construido Hoy

### 1.1. Inventario Cuantitativo Exacto del Repositorio

| Capa del Sistema | Archivos Reales | Volumen Verificado | Estado Real |
| :--- | :---: | :--- | :--- |
| **Raíz + Kernel Lean 4** (`LeyChilena.lean`, `LeyChilena/Kernel/*`) | 1 + 4 `.lean` | `406` líneas, `17 def`, `12 structure`, `8 inductive`, `2 theorem` | **Sólido (Producción interna)**. Primitivas limpias, jerarquía de 7 niveles y reglas derrotables. |
| **Módulos Semánticos ("Nivel B")** (`Constitucion/CPR`, 8 `Codigos/*`, 5 `Leyes/*`) | 14 `.lean` | `1.953` líneas, `104 def`, `27 structure`, `17 inductive`, `67 theorem` | **Prototipo curado de alta calidad**, pero cubre solo **~48 artículos** sustantivos. |
| **Análisis y Regresión** (`LeyChilena/Analisis/*`) | 5 `.lean` | `819` líneas, `35 def`, `45 theorem` (23 casos + 5 pruebas ciegas + auditoría) | **Diferenciador clave**. Demuestra valor real tras auditoría jurídica experta. |
| **Catálogo Estructural ("Nivel A")** (`12 *_Completo`, `90 LeyesCitadas/*`, `Catalogo`, `LeyesCitadas`, `2 Shards`) | 106 `.lean` | `19.548` líneas, `14.177 ArticuloFormal`, `204 theorem` (`rfl` de conteo/ID) | **Andamiaje estructural**, no formalización lógica (0 reglas ejecutables). |
| **Total Código Lean 4** | **130 `.lean`** (`129` bajo `LeyChilena/`) | **`22.726` líneas**, **`318` teoremas**, **`0 sorry`**, **`0 axiom`** | Compila limpio con `lake build` en Lean `v4.14.0`. |
| **Corpus Local (`data/corpus/`)** *(fuera de Git)* | `6.479` `.json` + `102` `.xml` | **`59.165` artículos** (`14.177` desde 102 BCN XML + `44.988` desde 6.377 MD `legalize-cl`) | Híbrido: 102 normas frescas de BCN XML + 6.377 normas estáticas de `legalize-cl`. |
| **Catálogo Legislativo (`data/catalogo_legislativo_bcn.json`)** | 1 `.json` (3,3 MB) | **`22.811` normas legislativas** (`15.302` leyes, `4.177` DL, `3.172` DFL, `152` tratados, `8` cód.) | Solo índice de metadatos (extraído vía espejo `pisanvs/ley-chile`). |
| **Capa Catala (`catala/`)** | 1 `.catala_en` | `323` líneas (DL 824 Art. 52 y marcador PoC Art. 52 bis + 4 tests `#[test]`) | **No verificado por compilador** (`catala`/`clerk` no instalados local ni en CI). |
| **Tooling Python y CI (`scripts/`, `.github/workflows/`)** | 7 `.py` + 2 `.yml` | `audit_drift.py` (9 reglas), `sync_bcn_completo.py`, `compile_to_lean.py`, sharding Lake | Funcional en local con `data/`, pero **parcial/efímero en GitHub Actions**. |

### 1.2. Qué Tenemos Realmente (Activos Sólidos y Defendibles)

1. **Verificación formal estricta y cero deuda de prueba (`0 sorry` / `0 axiom`):** Los 129 módulos bajo `LeyChilena/` más `LeyChilena.lean` compilan determinísticamente. La disciplina impuesta tras la auditoría jurídica adversarial (`docs/validacion-abogado-experto.md` y `docs/validacion-nuevas-discordancias.md`) demostró que el ciclo *Abogado Experto $\leftrightarrow$ Arquitecto Lean* corrige errores sutiles que cualquier LLM comercial comete hoy (ej. tope de 1 año en Art. 53 Ley 19.880 tras Ley N° 21.850; suspensión del plazo ante el TCP en Art. 24 Ley 19.886 tras Ley N° 21.634; prelación laboral de 90 UF del Art. 2472 N° 5 CC en liquidación concursal; y prescripción especial de 1 año del pagaré en Ley N° 18.092 frente a los 4 años del Art. 822 CCom).
2. **Diseño de tipos jurídicos en `Kernel/` bien encaminado:**
   - Separar `DiasCorridos`, `DiasHabilesJudiciales` y `DiasHabilesAdmin` en `Kernel/TiposBasicos.lean` eliminó de raíz el error clásico de sumar o comparar días hábiles administrativos (lunes a viernes), judiciales (lunes a sábado) y corridos como simples enteros (`Nat`).
   - `Kernel/Jerarquia.lean` codifica formalmente los 7 escalones normativos chilenos (`constitucion` > `tratadoDDHH` > `leyOrganicaConst` > `leyQuorumCalificado` > `leyOrdinaria` > `reglamento` > `resolucion`) y `resolverAntinomia`.
   - `Kernel/Reglas.lean` modela reglas derrotables (`ReglaDerrotable` con lista de `Excepcion`), detección formal de lagunas (`esLaguna`) y colisiones (`hayColision`).
3. **Suite demostrativa de 23 casos jurídicos reales y 5 pruebas ciegas de regresión:**
   - `Discordancias.lean` (`11` casos / `17` teoremas), `CasosPracticos.lean` (`7` casos / `10` teoremas), `NuevasDiscordancias.lean` (`5` casos / `5` teoremas) y `PruebasCiegas.lean` (`5` regresiones) prueban que el motor detecta problemas reales de alto valor práctico: el *"Sábado Mágico"* entre SII y TTA, la trampa entre devolución administrativa (Art. 126 N° 2 CT) y reclamo judicial ampliado por pago (Art. 124 inc. 3° CT), la fractura interna de plazos en expulsiones migratorias (Ley N° 21.325 Art. 141 vs. Art. 179), la asimetría sexuada de impubertad (Art. 26 CC vs. Art. 19 N° 2 CPR) y la colisión procedimental entre *habeas data* (Ley N° 19.628 Art. 16, vigente durante la vacancia de la Ley N° 21.719 hasta el 15-oct-2027) y amparo de transparencia (Ley N° 20.285).
4. **Ingeniería de escalabilidad en Lean 4 resuelta a nivel de compilación:** El particionamiento de arreglos grandes en bloques de 40 elementos (`compile_to_lean.py --chunk-size 40`) y la generación automática de shards Lake (`generate_sharded_lake.py` $\rightarrow$ `lakefile.sharded.toml`) resuelven los límites de `maxRecDepth`, `maxHeartbeats` y memoria (`std::bad_alloc`) al compilar decenas de miles de registros en Lean 4.

### 1.3. Qué es Todavía Prototipo / Infraestructura y NO Producto Terminado

Una auditoría línea por línea del código fuente revela **7 brechas concretas** que impiden considerar el estado actual como un producto:

1. **Las 102 normas "completas" (`14.177` artículos) son catálogos superficiales, no leyes formalizadas:**
   - `Kernel/NormaCompleta.lean` representa cada artículo como `ArticuloFormal { numero, tituloLibro, estado, resumen, citasNormas }`, donde `resumen` son únicamente los **primeros 160 caracteres del texto plano** (`texto[:160]` en `scripts/sync_bcn_completo.py:314`).
   - Los `204` teoremas de esos 102 módulos son exclusivamente `total_articulos_declarado := rfl` y `referencia_id := rfl`. Lean 4 no "entiende" qué obliga, prohíbe o permite ninguno de esos `14.177` artículos salvo los **~48–63 artículos** codificados manualmente en los módulos de Nivel B y `Analisis/` (**~0,44%** de lo compilado en Lean; **~0,11%** de los `59.165` artículos en `data/corpus/`).
   - Incluso dentro de los 14 módulos semánticos escritos a mano, **solo 12 definiciones** utilizan la estructura formal `ReglaDerrotable` con `ReferenciaBCN` en tiempo de ejecución; el resto son funciones booleanas/aritméticas ad-hoc cuya referencia legal solo existe en comentarios `/-- ... -/`.
2. **Contaminación del texto BCN y bugs de identidad en el grafo de citas cruzadas:**
   - **Ruido de notas marginales en XML:** En `scripts/fetch_bcn.py:41`, `collect_text` concatena todo `elem.itertext()` sin filtrar subnodos de anotaciones históricas. Como resultado, en `CPR_Completa.lean:22` se lee: `"La familia es el núcleo CPR Art. 1° D.O. fundamental de la sociedad. 24.10.1980"`.
   - **Confusión entre ley citada y ley modificatoria:** `LEY_CITE_RE` (`sync_bcn_completo.py:306`) captura notas de reforma al pie de cada artículo, atribuyendo `citasNormas := [20050]` a decenas de artículos de la Constitución solo porque fueron reformados por la Ley N° 20.050.
   - **Mezcla de `numeroLey` con `idNorma` BCN:** `sync_bcn_completo.py:312` guarda en `ArticuloFormal.citasNormas` el **número de la ley** (ej. `19880`), pero `NormaCompleta.citasExternas` (`Kernel/NormaCompleta.lean:76`) compara esos elementos contra `c.ref.idNorma` (ej. `210676`), mezclando dos identificadores distintos.
   - **Colisión `Ley` / `DL` / `DFL` y fallos de descarga:** En `sync_bcn_completo.py:274`, la condición `"ley" in entry["official_type"].lower()` indexa en el mismo diccionario por número tanto a una `Ley` como a un `Decreto Ley` y a un `Decreto con Fuerza de Ley`. Esto produjo falsos positivos documentados en `data/catalogo_bcn.json:153-169` (reportando como "leyes citadas derogadas" dos DFL de plantas municipales de Chiguayante `idNorma: 3770` y Villarrica `idNorma: 5335`), además de `86` fallos de descarga (`failedCount: 86`) sobre las `173` leyes citadas por los 12 códigos nucleares.
3. **Inexistencia de interfaz de usuario y duplicación interna de modelos:**
   - No hay `[[lean_exe]]`, CLI, API REST, servidor MCP ni aplicación web. Ningún usuario externo puede hacer una consulta sin instalar el compilador Lean 4 y evaluar expresiones en un editor.
   - Falta una API interna canónica: por ejemplo, la escala del Impuesto Global Complementario (Art. 52 LIR) está programada **dos veces con firmas incompatibles**: `calcularIGCArt52Escala` en `DL824_LIR.lean:76` (entrada en milésimos de UTA, salida en diezmilésimos de `MilliUTA`) e `impuestoGlobalCompCienMilesimas` en `CasosPracticos.lean:74` (entrada en décimos de UTA, salida en cienmilésimas de UTA).
4. **Simulador de plazos sin calendario real de Chile:**
   - `Fecha` (`Kernel/TiposBasicos.lean:10`) no valida meses/días (acepta `{ anio := 2026, mes := 2, dia := 31 }`), no maneja años bisiestos ni deriva `DiaSemana` desde una fecha real.
   - `diasCalendarioParaPlazo` vive dentro de `Analisis/CasosPracticos.lean:149` con un límite fijo `fuel : Nat := 60` (cualquier plazo real de 60 o 90 días hábiles se corta silenciosamente al día calendario 60), carece de los feriados legales de Chile, omite la prórroga cuando el último día cae en inhábil (Art. 25 inc. 3° Ley 19.880; Art. 14 inc. 3° CPP) y no modela el inicio del cómputo desde la notificación.
5. **Catala aún desconectado y con marcador incompleto en Art. 52 bis:**
   - `catala/dl824_art52_igc.catala_en` no se ejecuta en CI (ni `catala` ni `clerk` están instalados), implementa la escala de autoridades del Art. 52 bis LIR con una sobretasa ficticia del `5%` declarada como *"marcador PoC"* (líneas 219–234) en vez de la tabla legal de la letra b), y no tiene puente ni test diferencial automatizado contra `DL824_LIR.lean`.
6. **Puntos ciegos en `audit_drift.py` y en `.github/workflows/`:**
   - `DRIFT_RULES` (`scripts/audit_drift.py:34-107`) solo verifica **9 reglas** en 6 archivos, usando búsquedas `re.search` a nivel de archivo completo (p. ej. exigir `r"6"` o `r"18"` en cualquier línea del `.lean`, lo que arroja falsos `PASS`).
   - En GitHub Actions (`.github/workflows/lean.yml:30-34`), como `data/` está excluido por `.gitignore`, el runner ejecuta `audit_drift.py --ci` y **omite (`SKIP`) tanto la verificación de `idNorma` como el chequeo de deriva contra BCN en cada Pull Request**. Además, `lean.yml:22` hace `grep` crudo de `sorry|axiom` sin limpiar comentarios.
   - `.github/workflows/sync-bcn-nightly.yml` ejecuta `--resume` (que ignora actualizaciones en las 102 normas ya existentes si el JSON está en disco) y **no hace `git commit`, Pull Request ni subida de artefactos**, perdiendo todo el trabajo al cerrarse el contenedor efímero.
7. **Desalineación documental e higiene de archivos:**
   - `README.md` sigue describiendo el PoC inicial de 2 normas (`CodigoCivil.lean` y `Ley19880.lean`), `docs/resultados-cuerpos-normativos.md` (líneas 22 y 53) conserva la referencia antigua de *"invalidación 2 años"* en Art. 53 Ley 19.880, `lakefile.sharded.toml` no está integrado al flujo principal de `lakefile.toml`, y hay 7 archivos compilados `*.cpython-311.pyc` sueltos directamente en `scripts/`.

---

## 2. Qué Falta para un Producto Finalizado Open-Source (`v1.0`)

### 2.1. Brechas de Datos y Vigencia

1. **Superar el desfase temporal y el techo estructural de `legalize-cl`:**
   - El subconjunto `legalize-dev/legalize-cl` (`6.401` normas, última actualización `2026-06-23`) es una muestra estratificada (~1.600 normas por categoría) donde el **54,8% de las leyes citadas no existe** (faltaban originalmente CPC, CPP, CP, CCom, COT y Ley 19.880) y el campo `rank` aplana LOC, LQC, Códigos y leyes ordinarias bajo `"ley"`.
   - En derecho chileno vivo, seis meses de desfase producen errores graves de praxis: una base congelada en junio de 2026 ignora la **Ley N° 21.850** (DO 17-oct-2026, que redujo de 2 a 1 año la invalidación del Art. 53 Ley 19.880) o la **Ley N° 21.855** (que postergó la vigencia de la Ley N° 21.719 de Datos Personales al 15-oct-2027). **BCN XML/JSON oficial debe pasar a ser la única fuente primaria de verdad (`single source of truth`)**, relegando `legalize-cl` a referencia histórica comparativa.
2. **Historial de versiones y vigencia *point-in-time* (estándar `lexifina/chile-law`):**
   - En litigación tributaria, laboral, penal y administrativa chilena no basta el texto vigente "hoy": los juicios se fallan aplicando la ley vigente a la fecha del hecho, contrato o infracción (*tempus regit actum*, Art. 9 CC, Ley sobre Efecto Retroactivo de las Leyes, e *in bonam partem* del Art. 18 CP).
   - Falta extender `ReferenciaBCN` y `data/corpus/<idNorma>.json` para modelar explícitamente `vigenciaDesde`, `vigenciaHasta`, `vacanciaLegal` (vigencia diferida por artículo o disposición transitoria) e historial de versiones por `idParte` / `fechaVersion` de BCN, versionando los snapshots normativos en un repositorio o artefacto Git dedicado al estilo `lexifina/chile-law`.
3. **Sincronización completa y autenticada del universo legislativo (`22.811` normas + regulación crítica):**
   - Integrar soporte productivo de **API Key institucional BCN REST v1** (`/servicio/39/` para inventario maestro de `idNorma`, `/servicio/7/` XML y `/servicio/7.2/` JSON, con respaldo `obtxml?opt=7&idNorma=`) para descargar de forma confiable las **22.811 normas legislativas** de `catalogo_legislativo_bcn.json` (aclarando en la documentación que las `54.208` entradas vistas en SPARQL incluyen múltiples URIs/registros RDF frente a los `22.811` `idNorma` legislativos únicos), más un subconjunto curado de **Autos Acordados de la Corte Suprema (`aa`)**, **Circulares SII (`cir`)** y **Reglamentos (`dto`)** esenciales (ej. Reglamento de Compras Públicas DS 661).
   - Reemplazar `--resume` por sincronización diferencial basada en `fechaModificacion` / hash SHA-256 por artículo.
4. **Pipeline de extracción semántica `artículo → regla` más allá de `resumen`:**
   - Separar limpiamente en el parser XML el texto normativo dispositivo (`<Texto>`) de las notas de modificación (`<Anotaciones>`) y desglosar cada artículo en árbol `Artículo → Inciso → Numeral / Letra` con su `idParte` BCN.
   - Implementar un pipeline asistido de traducción semántica siguiendo el paradigma de Lexifina (*LLMs como heurística de borrador, compilador Lean 4 + solver Z3 de Catala + auditor humano como invariante inquebrantable*) para escalar de ~50 artículos formalizados a los **500–1.000 artículos de mayor impacto práctico** del país.

### 2.2. Brechas de Producto y Experiencia de Usuario (UX)

1. **CLI multiplataforma (`ley-chilena`) y paquete distribuible:**
   - Agregar objetivos `[[lean_exe]]` en `lakefile.toml` y/o un wrapper Python/Rust instalable vía `pipx` / binario precompilado en GitHub Releases para que cualquier usuario ejecute sin instalar `elan`:
     - `ley-chilena plazo --regimen cpc --dias 15 --desde 2026-12-09 --notificacion estado-diario`
     - `ley-chilena igc --renta-uta 120 --anio-tributario 2027 --json`
     - `ley-chilena auditar --id-norma 210676`
2. **Simulador Web 100% Client-Side (Catala $\rightarrow$ JavaScript):**
   - Compilar los módulos Catala verificados mediante `catala js` hacia una aplicación web estática (cero costo de servidores, cero captura de datos sensibles del ciudadano o pyme) con formularios guiados para plazos, impuestos y finiquitos/prescripciones.
3. **API REST y Servidor MCP (`ley-chilena-mcp`) para agentes e integraciones:**
   - Exponer las funciones verificadas de Lean 4 y Catala mediante un servidor **Model Context Protocol (MCP)** y OpenAPI REST, permitiendo que estudios jurídicos y herramientas de IA consulten un oráculo determinista en vez de improvisar aritmética legal con un LLM.
4. **Explicabilidad jurídica radical con citas verificables a BCN:**
   - Ningún abogado chileno firmará un escrito confiando en una caja negra que devuelve `true` o `$14.944.000`. Toda evaluación debe devolver un **Certificado de Razonamiento Jurídico** (JSON/HTML/PDF) que explicite: (i) regla base aplicada, (ii) cada excepción evaluada y por qué se activó o descartó (`ReglaDerrotable` / trazas `clerk run --trace`), (iii) criterio de prevalencia aplicado (*lex specialis* / *lex superior*), (iv) texto literal vigente del inciso y link directo a `https://www.bcn.cl/leychile/navegar?idNorma=<ID>&idParte=<ID_PARTE>`, y (v) fecha de vigencia del corpus utilizado + *disclaimer* de responsabilidad profesional.
5. **Motor completo de calendario y feriados oficiales de Chile:**
   - Formalizar en `LeyChilena/Kernel/Calendario.lean` (y su par en Catala) un calendario gregoriano verificado con años bisiestos, cálculo exacto de día de la semana, feriados nacionales fijos y móviles (Leyes N° 2.977, 19.668, 19.973 y leyes anuales especiales), feriados regionales (ej. Ley N° 20.663 Arica y Parinacota, Ley N° 20.768 Chillán y Chillán Viejo), feriado bancario (Art. 38 LGB), reglas de prórroga del último día inhábil y reglas de perfeccionamiento de notificaciones (Art. 46 Ley 19.880 carta certificada +3 días; Art. 11 CT notificación SII; Ley N° 20.886 tramitación electrónica).

### 2.3. Brechas de Calidad Jurídica y Gobernanza

1. **Benchmark ciego (*Blind Test*) contra jurisprudencia real (CS / TC / CGR / SII):**
   - Lexifina demostró empíricamente el *"development gap"*: modelos que aciertan ~90% sobre ejemplos leídos durante el desarrollo caen a ~82% sobre casos ciegos no vistos.
   - Hoy `PruebasCiegas.lean` contiene 5 tests unitarios sintéticos creados *después* de encontrar errores conocidos (son pruebas de regresión, no un benchmark ciego externo). Para `v1.0` se requiere un dataset congelado de **al menos 100 casos reales resueltos** de:
     - **Corte Suprema** (unificación laboral sobre Art. 510 y Art. 168 CT; casación civil/comercial sobre prescripción Ley 18.092 vs. Art. 822 CCom y Art. 2515 CC; casación tributaria sobre cómputo de sábado hábil en TTA Art. 66 CPC y Art. 124/126 CT).
     - **Tribunal Constitucional** (control de quórums LOC/LQC Art. 66 CPR e inaplicabilidades relevantes).
     - **Contraloría General de la República (CGR)** (dictámenes vinculantes sobre Art. 25, Art. 53 y silencio administrativo Arts. 64–65 de la Ley N° 19.880, y compras públicas Ley N° 19.886 / 21.634).
     - **Servicio de Impuestos Internos (SII)** (Oficios y Circulares oficiales con ejercicios numéricos de IGC Art. 52 LIR, Art. 21 LIR, IVA Art. 27 bis DL 825 y prescripción Art. 200 CT).
2. **Cobertura integral de `audit_drift.py` mediante `hashTextoBCN` por artículo:**
   - Reemplazar la lista manual de 9 regex en `audit_drift.py` por un registro declarativo obligatorio: toda regla en Lean 4 o Catala debe declarar `(idNorma, idParte/articulo, sha256TextoNormalizado)`. Si BCN publica una reforma en el Diario Oficial que cambie una coma de ese artículo, `audit_drift.py` detecta el cambio de hash automáticamente, marca exactamente qué definiciones y teoremas quedaron potencialmente desactualizados y abre un Issue/PR bloqueante.
3. **Gobernanza y flujo de contribución para juristas que NO programan en Lean 4:**
   - La barrera de entrada de Lean 4 excluye al 99,9% de los abogados, profesores de derecho y asesores parlamentarios chilenos si se les exige hacer `fork` y correr `lake build` (como hoy pide `CONTRIBUTING.md`).
   - Se requiere un modelo de contribución en dos vías:
     - **Vía Jurista (Cero Lean):** Formularios estructurados de GitHub Issues (*"Reportar Reforma / Deriva"*, *"Proponer Caso de Discordancia"*, *"Aportar Fallo al Benchmark"*) y edición en navegador de fichas normativas en Markdown/Catala *literate* donde el texto BCN y los casos de prueba numéricos se leen en español llano.
     - **Doble firma en Pull Requests (`CODEOWNERS`):** Ninguna regla de Nivel B entra a `main` sin aprobación técnica (`CI Lean + Catala = PASS`) **y** revisión sustantiva de un revisor con rol jurídico (institucionalizando el protocolo `@abogado-experto` + `@verifier`).

---

## 3. Casos de Uso Reales de Alto Impacto

A continuación se priorizan **5 productos concretos** construibles directamente sobre los cimientos actuales del repositorio, detallando usuario objetivo, flujo operativo, impacto medible y brecha exacta de lanzamiento.

### Caso de Uso 1: Calculadora Unificada y Certificable de Plazos Legales Chilenos
- **Usuario objetivo:** Abogados litigantes, procuradores, estudios jurídicos, clínicas jurídicas universitarias, defensores públicos/migratorios y ciudadanos que reciben una notificación administrativa o judicial.
- **Problema crítico que resuelve:** La fragmentación cuatripartita del cómputo de días en Chile (corridos CC/CPP/expulsión migratoria Art. 141 Ley 21.325; hábiles judiciales con sábado hábil CPC/TTA/TCP/Laboral; hábiles administrativos sin sábado Ley 19.880/SII RAV) es una de las principales causas de inadmisibilidad por extemporaneidad y responsabilidad civil profesional de abogados en Chile.
- **Flujo paso a paso:**
  1. El usuario selecciona el acto o recurso (ej. *"Reclamo TTA contra liquidación SII"*, *"Reposición compra pública + Demanda TCP"*, *"Despido injustificado con reclamo en Inspección"*, *"Reclamo judicial contra expulsión migratoria"*), la forma y fecha de notificación, y la región.
  2. El motor verificado determina el régimen exacto (`DiasHabilesJudiciales`, `DiasHabilesAdmin` o `DiasCorridos`), aplica reglas de notificación, descuenta domingos/sábados/feriados oficiales según régimen, verifica suspensiones legales (ej. Art. 168 CT o Ley N° 21.634 en TCP) y aplica prórroga si el vencimiento cae en inhábil.
  3. Entrega la **fecha y hora exacta de vencimiento**, una alerta visual si existe asimetría peligrosa (ej. *"Atención: ante el TTA los sábados SON hábiles por remisión del Art. 148 CT al Art. 66 CPC"*) y exporta una **Minuta de Cómputo Verificada** (PDF/JSON) con enlaces exactos a BCN.
- **Valor medible (KPIs):** Reducción a **0%** de errores de régimen de sábado/feriado en los procedimientos soportados; tiempo de verificación y respaldo documental de un plazo complejo reducido de ~25 minutos a **< 15 segundos**; adopción orgánica inicial en estudios y clínicas jurídicas.
- **Qué tenemos vs. qué falta exactamente para lanzarlo:**
  - *Ya existe:* Tipos `DiasCorridos`/`DiasHabilesJudiciales`/`DiasHabilesAdmin` (`TiposBasicos.lean`), reglas base de CC Art. 48/50, CPC Art. 64/66, Ley 19.880 Art. 25, CT Art. 10/124, CPP Art. 14/17, CTrab Art. 168, Ley 19.886/21.634 Art. 24 y Ley 21.325 Arts. 139/141/179.
  - *Falta construir:* `Kernel/Calendario.lean` con calendario gregoriano real (sin tope `fuel := 60`), base oficial de feriados chilenos (nacionales, móviles y regionales), reglas de prórroga de último día inhábil y perfeccionamiento de notificación, compilación a JS/Web + CLI `ley-chilena plazo`.

### Caso de Uso 2: Auditor Legislativo de Discordancias, Quórums y Derogaciones Huérfanas
- **Usuario objetivo:** Comisiones legislativas del Senado y Cámara de Diputados, investigadores de la Biblioteca del Congreso Nacional (BCN), División Jurídico-Legislativa de SEGPRES, centros de políticas públicas y facultades de Derecho.
- **Problema crítico que resuelve:** En Chile se ingresan cientos de mociones y mensajes anuales que modifican plazos, reenvían a leyes ya derogadas, crean fracturas procedimentales involuntarias o alteran materias de Ley Orgánica Constitucional (LOC, quórum 4/7 + control preventivo TC Art. 66 y 93 CPR) sin detectar los efectos colaterales en otros códigos.
- **Flujo paso a paso:**
  1. Un asesor legislativo ingresa el borrador articulado de un Boletín parlamentario (o selecciona una ley vigente del corpus de 22.811 normas).
  2. El auditor cruza automáticamente el grafo de citas normalizado a `idNorma`/`idParte` contra los cuerpos vigentes y ejecuta los verificadores de Lean 4.
  3. Emite un **Informe de Impacto e Higiene Normativa** que alerta: (a) citas a artículos o normas derogadas (`detectarCitasDerogadas`), (b) colisiones de jerarquía o necesidad de quórum LOC/LQC (`JerarquiaNormativa` / `quorumExigido`), (c) introducción de regímenes de días incompatibles dentro del mismo procedimiento, y (d) vigencias diferidas (*vacancias legales*) afectadas.
- **Valor medible (KPIs):** **100% de las 22.811 normas legislativas** auditadas por referencias rotas/derogadas; detección preventiva de antinomias y errores de remisión antes de promulgación; publicación de un *Reporte Anual Abierto de Higiene Legislativa de Chile*.
- **Qué tenemos vs. qué falta exactamente para lanzarlo:**
  - *Ya existe:* `Jerarquia.lean`, `CPR.lean` (Art. 66), `NormaCompleta.lean` (`citasExternas`, `detectarCitasDerogadas`), 102 normas en Nivel A y 23 discordancias modelo.
  - *Falta construir:* Corregir el parser XML (`<Anotaciones>`) y la resolución `numeroLey` + tipo (`Ley`/`DL`/`DFL`) $\rightarrow$ `idNorma` en `sync_bcn_completo.py`; completar ingesta Nivel A de las 22.811 normas; construir el comando `ley-chilena auditar-boletin <archivo.md>` con reporte Markdown/HTML.

### Caso de Uso 3: Simulador Tributario-Laboral Auditable (Catala $\rightarrow$ Web + Respaldo Lean 4)
- **Usuario objetivo:** Contadores auditores, pymes (regímenes Art. 14 A y Pro Pyme Art. 14 D LIR), trabajadores, sindicatos y asesores laborales.
- **Problema crítico que resuelve:** Las calculadoras web informales de impuestos, finiquitos y prescripción laboral en Chile suelen contener tablas desactualizadas, omiten topes o recargos legales, ignoran cláusulas antielusión y no explican de dónde sale cada peso ni qué vías procesales cierra una decisión (como pagar un giro del SII dentro o fuera de 90 días).
- **Flujo paso a paso:**
  1. En una web estática (100% en navegador, sin subir datos contables a ningún servidor), el usuario simula: (a) **Impuesto Global Complementario / Segunda Categoría / impacto de estructura societaria** con alertas explícitas de NGA (Art. 4 bis CT) y retiros desproporcionados (Art. 14 A N° 9 / Art. 21 LIR 40%); (b) **Árbol de decisión ante liquidación/giro SII** (RAV 30 días vs. TTA 90 días vs. pago dentro de 90 días con ampliación a 1 año Art. 124 inc. 3° vs. bloqueo Art. 126 N° 2); o (c) **Finiquito, recargos Art. 168 CT (30%–100%), prelación concursal hasta 90 UF (Art. 2472 N° 5 CC) y prescripción Art. 510 CT** (distinguiendo derechos mínimos legales de 2 años vs. estipulaciones contractuales/horas extra de 6 meses).
  2. El motor Catala compilado a JS calcula el monto exacto en UTA/UF/UTM y CLP (consumiendo valores oficiales diarios) y despliega paso a paso la traza de artículos e incisos aplicados.
  3. Cada propiedad matemática del motor Catala está respaldada en CI por teoremas universales de equivalencia en Lean 4.
- **Valor medible (KPIs):** **100% de coincidencia exacta** frente a tablas y ejemplos oficiales del SII y Dirección del Trabajo en suite de benchmark; **0 discrepancias** entre el backend Catala-JS y las funciones verificadas de Lean 4 en CI.
- **Qué tenemos vs. qué falta exactamente para lanzarlo:**
  - *Ya existe:* `DL824_LIR.lean`, `catala/dl824_art52_igc.catala_en`, `CodigoTributario.lean`, `CodigoTrabajo.lean`, `CasosPracticos.lean` (Casos 1, 2 y 4) y `NuevasDiscordancias.lean` (Casos 1 y 4).
  - *Falta construir:* Instalar `catala`/`clerk` en CI, completar escala real del Art. 52 bis letra b) + Art. 43 N° 1 LIR + cálculo completo de indemnizaciones Art. 163/172 CT (tope 90 UF y 11 años), conector de valores UF/UTM/UTA, tests de equivalencia Lean $\leftrightarrow$ Catala y frontend web estático.

### Caso de Uso 4: Servidor MCP y Guardrail Determinista para IA Jurídica con Cita Verificable
- **Usuario objetivo:** Equipos de LegalTech chilenos, gerencias legales, oficiales de cumplimiento (*compliance*) y estudios de abogados que utilizan agentes de IA (Claude, Gemini, ChatGPT, copilotos internos).
- **Problema crítico que resuelve:** Los LLMs generalistas alucinan sistemáticamente en derecho chileno: citan plazos derogados por leyes recientes (ej. 2 años en vez de 1 año en Art. 53 Ley 19.880; interés penal de 1,5% mensual derogado por Ley 21.713), aplican reglas generales ignorando *lex specialis* (4 años del CCom a un pagaré de 1 año) o confunden vigencias diferidas (aplicando hoy la Ley N° 21.719 que recién entra en vigor el 15-oct-2027).
- **Flujo paso a paso:**
  1. El asistente de IA del estudio jurídico se conecta localmente a `ley-chilena-mcp`.
  2. Cuando un abogado pregunta sobre admisibilidad, prescripción, garantías del consumidor (Ley N° 19.496 Arts. 16 y 21), títulos de crédito (Ley N° 18.092), silencio administrativo o vigencia de una norma, el agente invoca las herramientas deterministas del MCP (`consultar_norma_bcn`, `evaluar_regla_formal`, `calcular_plazo`, `verificar_vigencia`).
  3. El MCP devuelve el resultado calculado por Lean 4 / Catala junto con el texto oficial exacto de BCN (`idNorma`, `idParte`, `fechaVersion`) y las precondiciones abiertas que el abogado debe verificar fácticamente (ej. existencia de sustancia económica NGA o notificación personal del Art. 100 Ley 18.092).
- **Valor medible (KPIs):** Reducción de **> 95% en errores de deriva normativa y cálculo** respecto de un LLM sin herramientas en el benchmark de pruebas ciegas chilenas; latencia de respuesta local **< 50 ms** por consulta.
- **Qué tenemos vs. qué falta exactamente para lanzarlo:**
  - *Ya existe:* `PruebasCiegas.lean`, 14 módulos de Nivel B, corpus JSON local con `idNorma` e `idParte`.
  - *Falta construir:* Estandarizar todas las funciones de Nivel B sobre una interfaz serializable uniforme con `ReferenciaBCN` obligatoria, empaquetar `ley-chilena-mcp` (Python + ejecutable Lean/Catala) y ampliar Nivel B a ~250 artículos de alta rotación corporativa/consumo/administrativo.

### Caso de Uso 5: Radar Público de Deriva Normativa y Vacancias Legales ("CI del Diario Oficial")
- **Usuario objetivo:** Áreas de compliance regulatorio, editoriales jurídicas, colegios profesionales y ciudadanía.
- **Problema crítico que resuelve:** Cuando una ley miscelánea o sectorial modifica silenciosamente un inciso de otro cuerpo legal (como la Ley N° 21.850 modificando la Ley N° 19.880, o la Ley N° 21.855 postergando la Ley N° 21.719), los manuales, contratos tipo y sistemas informáticos tardan meses en enterarse.
- **Flujo paso a paso:**
  1. Un job diario autenticado consulta BCN por normas publicadas o modificadas en las últimas 24 horas y verifica plazos de vacancia legal próximos a cumplirse.
  2. Compara los hashes SHA-256 artículo por artículo contra el corpus versionado y localiza todas las reglas formales (Lean/Catala) y citas entrantes afectadas.
  3. Publica automáticamente un boletín/PR abierto con el *diff* exacto del artículo en BCN y la lista de reglas o teoremas que se rompieron o requieren actualización.
- **Valor medible (KPIs):** Tiempo de detección de una reforma publicada en BCN sobre cualquier artículo formalizado **< 24 horas**; **0 derivas silenciosas** en `main`.
- **Qué tenemos vs. qué falta exactamente para lanzarlo:**
  - *Ya existe:* `scripts/audit_drift.py`, `scripts/sync_bcn_completo.py` y `.github/workflows/sync-bcn-nightly.yml`.
  - *Falta construir:* Detección diferencial por `fechaModificacion`/hash SHA-256 (sin `--resume` ciego), persistencia automatizada vía Pull Request en GitHub Actions y registro de vacancias legales activas.

---

## 4. Roadmap Priorizado hacia `v1.0` (P0 / P1 / P2)

### Fase P0 — Integridad de Datos, CI Real y Primera CLI Ejecutable (`v0.5`, Semanas 1–4)
*Objetivo: Eliminar toda deuda técnica engañosa del prototipo actual, garantizar que los datos y el CI sean 100% confiables y entregar el primer binario ejecutable del proyecto.*

| ID | Entregable Concreto | Criterio de Aceptación Medible (Definition of Done) |
| :--- | :--- | :--- |
| **P0.1** | **Saneamiento del Parser XML BCN y Grafo de Citas** (`fetch_bcn.py`, `sync_bcn_completo.py`, `NormaCompleta.lean`) | 1) `collect_text` separa `<Texto>` de `<Anotaciones>` (0 notas marginales tipo `"CPR Art. 1° D.O."` incrustadas en oraciones).<br>2) Separación estricta de claves `(tipoNorma, numero)` para `Ley` vs. `DL` vs. `DFL` (0 falsos positivos municipales en `catalogo_bcn.json`).<br>3) `citasNormas` normalizado exclusivamente a `idNorma : Nat` resueltos contra `catalogo_legislativo_bcn.json`, cerrando las 86 citas fallidas de Fase 1 a `0` pendientes resolubles. |
| **P0.2** | **Unificación Semántica Interna y Trazabilidad en Runtime** (`LeyChilena/**`) | 1) Eliminación de funciones duplicadas (una sola implementación canónica del Art. 52 LIR reutilizada en `DL824_LIR.lean` y `CasosPracticos.lean`).<br>2) 100% de las reglas evaluables de los 14 módulos de Nivel B vinculadas programáticamente a `ReferenciaBCN` (con `idNorma`, `articulo`, `inciso` e `idParte`). |
| **P0.3** | **CI Verificable sin Puntos Ciegos y `audit_drift.py` v2** (`.github/workflows/*.yml`, `scripts/audit_drift.py`) | 1) Manifiesto compacto `data/bcn_hashes.json` versionado en Git con texto/SHA-256 de todos los artículos formalizados en Nivel B, de modo que **cada PR en `lean.yml` ejecute `[1/3]`, `[2/3]` y `[3/3]` de `audit_drift.py` sin `SKIP`**.<br>2) Cobertura de `audit_drift.py` ampliada de 9 reglas regex a **100% de los artículos de Nivel B (~60+ artículos)** mediante hash/patrón por definición.<br>3) `lean.yml` usa el chequeo con limpieza de comentarios de `audit_drift.py`; `sync-bcn-nightly.yml` detecta cambios de `fechaVersion` y abre un Pull Request automático cuando detecta reformas. |
| **P0.4** | **Primera CLI Ejecutable (`lake exe leychilena`) + Higiene Documental** (`lakefile.toml`, `README.md`) | 1) Nuevo target `[[lean_exe]] name = "leychilena"` compilando limpio y respondiendo subcomandos `igc`, `prescripcion`, `silencio-admin` y `auditar-cuerpo` en formato texto y `--json` con citas BCN.<br>2) `README.md` y `docs/resultados-cuerpos-normativos.md` actualizados a las métricas reales vigentes; eliminación de los 7 archivos `.pyc` sueltos en `scripts/`. |

---

### Fase P1 — Capa Ejecutable Ciudadana: Calendario Real, Catala en CI/Web y Servidor MCP (`v0.8 Beta`, Meses 2–3)
*Objetivo: Transformar el motor formal en herramientas utilizables sin instalar Lean 4 por abogados, pymes y desarrolladores LegalTech.*

| ID | Entregable Concreto | Criterio de Aceptación Medible (Definition of Done) |
| :--- | :--- | :--- |
| **P1.1** | **Motor Formal de Calendario y Feriados Oficiales de Chile** (`Kernel/Calendario.lean` + `data/feriados_chile.json`) | 1) Validación completa de fechas gregorianas (años bisiestos, día de la semana exacto) y eliminación del límite `fuel := 60`.<br>2) Base verificada de feriados chilenos 2020–2030 (fijos, móviles, irrenunciables, regionales y bancario), prórroga de vencimiento en día inhábil y reglas de notificación.<br>3) Comando `leychilena plazo` pasando **50+ casos de prueba reales** entre regímenes CC, CPC/TTA/TCP, Ley 19.880/SII, CPP, Laboral y Migración. |
| **P1.2** | **Pipeline Catala Productivo y Verificación Diferencial Lean $\leftrightarrow$ Catala** (`catala/*`, CI) | 1) Compilador `catala` y `clerk test` ejecutándose obligatoriamente en GitHub Actions.<br>2) Módulos Catala completos (sin marcadores PoC) para: (a) DL 824 IGC Art. 52 + Art. 52 bis real + Impuesto Único 2ª Categoría Art. 43 N° 1; (b) Finiquito, recargos Art. 168 y prescripción Art. 510 CT; y (c) Calculadora de Plazos.<br>3) Suite automática de equivalencia diferencial (1.000 entradas aleatorias/*property-based*) verificando `salida_catala == salida_lean` con **0 divergencias**. |
| **P1.3** | **Aplicación Web Estática Client-Side + Certificados de Explicabilidad** (`web/`) | 1) Despliegue público en GitHub Pages compilado vía `catala js` (0 servidores backend).<br>2) Cada cálculo genera un *Certificado de Explicabilidad* descargable con traza de reglas/excepciones (`--trace`) y links verificados a `bcn.cl/leychile` (`idNorma` + `idParte`). |
| **P1.4** | **Servidor MCP (`ley-chilena-mcp`) y Modelo Temporal *Point-in-Time*** | 1) Paquete `ley-chilena-mcp` instalable en 1 comando e integrable en clientes MCP (Claude Desktop, Cursor, Antigravity, etc.) exponiendo 5 herramientas verificadas.<br>2) Soporte de parámetro `--fecha-hecho YYYY-MM-DD` en `ReferenciaBCN` y evaluadores para manejar vigencias históricas y vacancias legales (ej. transición Ley 19.628 $\rightarrow$ Ley 21.719 el `2027-10-15`). |

---

### Fase P2 — Escala Nacional, Benchmark Jurisprudencial Ciego y Gobernanza `v1.0` (Meses 4–6)
*Objetivo: Alcanzar cobertura estructural completa del catálogo legislativo chileno, validar precisión jurídica contra fallos reales y abrir la contribución a la comunidad jurídica nacional.*

| ID | Entregable Concreto | Criterio de Aceptación Medible (Definition of Done) |
| :--- | :--- | :--- |
| **P2.1** | **Cobertura Nivel A del 100% del Catálogo Legislativo + Expansión Nivel B** | 1) Ingesta autenticada BCN REST v1 de las **22.811 normas legislativas** (+ Autos Acordados CS esenciales), compiladas en paquetes Lake fragmentados (`lakefile.sharded.toml` promovido a arquitectura multi-paquete con caché `.olean` en CI) y grafo nacional de derogaciones/citas publicado.<br>2) Expansión de **Nivel B (semántico ejecutable)** de ~50 a **≥ 300 artículos críticos** en Tributario, Laboral, Administrativo/Compras Públicas, Consumidor, Títulos de Crédito/Insolvencia y Procesal. |
| **P2.2** | **Benchmark Ciego Jurisprudencial y Administrativo (CS / TC / CGR / SII)** (`benchmarks/`) | 1) Conjunto de evaluación congelado (*hold-out*) de **≥ 100 casos reales documentados** (sentencias CS/TC, dictámenes CGR y oficios SII con rol/número y fecha).<br>2) Precisión exacta **≥ 95%** en cálculos deterministas (plazos, tasas, prescripciones, quórums) y **100% de explicitación** de hipótesis abiertas/discrecionales (NGA, error manifiesto, fuerza mayor), publicando transparentemente los límites del modelo formal. |
| **P2.3** | **Portal de Contribución para Juristas, Documentación `doc-gen4` y Lanzamiento `v1.0.0`** | 1) Sitio de documentación automática (`doc-gen4` para Lean 4 + HTML *literate* tejido por Catala) navegable por código, ley y artículo.<br>2) Plantillas guiadas de contribución sin código para abogados, guía de doble revisión (`Mantenedor Jurídico` + `Arquitecto Formal` en `CODEOWNERS`), política clara de licencia MIT + Dominio Público BCN y *disclaimer* ético-profesional.<br>3) Release `v1.0.0` etiquetado con binarios CLI multiplataforma (Windows, Linux, macOS), paquete MCP, app web activa y **0 `sorry`, 0 `axiom`, 0 deriva BCN**. |

---

## Conclusión Estratégica

El mayor riesgo de un proyecto como `ley-chilena-lean` es confundir **compilar miles de artículos como strings dentro de Lean 4** con **tener un producto jurídico útil**. Su mayor fortaleza, en cambio, ya está demostrada en sus módulos de Nivel B y `Analisis/`: **cuando una regla chilena compleja se modela con tipos estrictos y pasa por auditoría jurídica experta, Lean 4 + Catala atrapan trampas procesales, reformas recientes y colisiones normativas que ningún buscador tradicional ni LLM generalista puede garantizar**.

La ruta hacia `v1.0` no consiste en inflar líneas de código autogenerado, sino en: **(P0)** sanear la fidelidad de los datos BCN, blindar el CI y exponer una primera CLI; **(P1)** entregar valor diario inmediato a abogados, pymes y desarrolladores mediante la *Calculadora Unificada de Plazos con Calendario Chileno*, el *Simulador Tributario-Laboral en Catala-JS* y el *Servidor MCP*; y **(P2)** consolidar el estándar público de referencia en Chile con el grafo legislativo completo de 22.811 normas y un benchmark auditable contra jurisprudencia real de la Corte Suprema, el TC, la CGR y el SII.
