# Plan Maestro de Implementación por Swarms (`v0.5` $\rightarrow$ `v1.0.0`)

**Autor:** Abogado Chileno Senior & Product Manager (`@abogado-pm`)  
**Línea Base Verificada:** `v0.5` (P0 completado: **136 archivos `.lean` bajo `LeyChilena/`** + `LeyChilena.lean` + `Main.lean` = **138 archivos `.lean` totales**, `lake exe leychilena` con 5 subcomandos, `LeyChilena/Kernel/Lint.lean`, `lexifina/chile-law` con 382 actos y 14 Códigos compilados, `data/bcn_hashes.json` con 59 artículos Nivel B y 6.623 `idNormas`, `scripts/audit_drift.py --ci` con cero `SKIP`, `0 sorry`, `0 axiom`).  
**Especificación legible por máquina acompañante:** [`docs/sprints.json`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/docs/sprints.json)

---

## Protocolo Operativo Anti-Colisiones para Ejecución con `/swarm`

Todo coordinador (`/swarm`) que ejecute cualquiera de los 5 Sprints de este documento **debe aplicar estas 5 reglas invariantes**:

1. **Propiedad Exclusiva de Archivos (Zero-Collision Invariant):** Ningún archivo del repositorio puede tener dos autores simultáneos en la misma fase. Las matrices de propiedad de cada Sprint asignan particiones disjuntas.
2. **Prohibición de `lake build` Concurrente en Autores de Hojas (`.lake/` Lock Rule):**
   - Los workers que crean o editan módulos hoja (`.lean`) **NO deben ejecutar `lake build` ni `lake build leychilena`** mientras otros agentes trabajan en paralelo, para evitar contención de locks y corrupción de `.olean` en `.lake/build/`.
   - Todo autor de módulo hoja valida su archivo individualmente con **`lake env lean <Ruta/Al/Modulo.lean>`** (que verifica tipos y pruebas usando los `.olean` ya compilados del `Kernel/`).
   - **Únicamente `@lean-architect` (Integrador)** edita `LeyChilena.lean`, `Main.lean`, `lakefile.toml` y `.github/workflows/lean.yml`, y ejecuta `lake build` + `lake build leychilena` en la fase de integración, seguido por `@verifier` en la fase de cierre.
3. **Compatibilidad Aditiva en Módulos Existentes:** Cuando un worker amplía un módulo Nivel B existente (ej. `CodigoTrabajo.lean`, `CodigoTributario.lean`, `DL824_LIR.lean`), **debe preservar intactos los nombres, firmas, constructores y campos públicos existentes** para no romper `LeyChilena/Analisis/*` ni `Main.lean`.
4. **Doble Compuerta Jurídico-Formal:** Ningún Sprint se cierra solo porque compila. `@abogado-experto` audita en modo *read-only* la fidelidad legal/jurisprudencial contra BCN (escribiendo únicamente su reporte `docs/validacion-sprintN-*.md`), el autor corrige si hay hallazgos, y `@verifier` ejecuta todos los *gates* técnicos en modo solo lectura.
5. **Higiene de `.gitignore` sobre `data/`:** Como `.gitignore` contiene `data/*` + `!data/bcn_hashes.json`, cualquier nuevo artefacto liviano que deba vivir en Git para que el CI funcione sin `SKIP` (ej. `!data/feriados_chile.json`, `!data/vigencias_historicas.json`, `!data/manifiesto_nivel_a.json`) tiene **un único dueño** encargado de añadir su excepción explícita en `.gitignore`.

---

## Mapa General de Sprints (`v0.5` $\rightarrow$ `v1.0.0`)

| Sprint | Versión Objetivo | Fase Roadmap | Entregable Estrella | Nuevas Capacidades Clave |
| :---: | :---: | :---: | :--- | :--- |
| **Sprint 1** | `v0.6` | P1 (Parte A) | **Motor de Calendario Real y Feriados de Chile** | `Kernel/Calendario.lean` (sin `fuel := 60`), `data/feriados_chile.json` (2020–2030), prórroga día inhábil, notificaciones y `leychilena plazo --desde YYYY-MM-DD`. |
| **Sprint 2** | `v0.7` | P1 (Parte B) | **Servidor MCP + Vigencia *Point-in-Time*** | Paquete `mcp/` (`ley-chilena-mcp` con 6 tools y certificados BCN), `Kernel/Vigencia.lean`, `data/vigencias_historicas.json` y `--fecha-hecho YYYY-MM-DD`. |
| **Sprint 3** | `v0.8 Beta` | P1 (Cierre) | **Catala Productivo + Verificación Diferencial + Web** | Art. 52 bis real, `codigo_trabajo_finiquito.catala_en`, `CodigoTrabajoFiniquito.lean`, test diferencial 1.000 vectores Lean $\leftrightarrow$ Catala y simulador estático `web/`. |
| **Sprint 4** | `v0.9` | P2 (Parte A) | ***Linting* de Boletines + Radar DO + 22.811 Normas** | `LeyChilena/LintBoletines/` (estilo `H.R. 930`), `radar_diario_oficial.py` con PR automático en `sync-bcn-nightly.yml` y arquitectura sharded para `22.811` normas. |
| **Sprint 5** | `v1.0.0` | P2 (Release) | **Benchmark Ciego $\ge 100$ Fallos + $\ge 300$ Arts. Nivel B** | Expansión aditiva a $\ge 300$ artículos Nivel B, benchmark ciego CS/TC/CGR/SII ($\ge 95\%$ exactitud), `doc-gen4`, plantillas juristas y release `v1.0.0`. |

---

## Sprint 1 (`v0.6`): Motor de Calendario Real y Feriados Oficiales de Chile

### 1.1. Workers Sugeridos y Propiedad Exclusiva de Archivos

| Worker | Rol | Archivos de Propiedad Exclusiva (Lectura/Escritura) | Archivos Prohibidos / Restricción `lake` |
| :--- | :--- | :--- | :--- |
| `@feriados-data` | Corpus Feriados & Tabla Lean | `.gitignore`, `data/feriados_chile.json`, `scripts/build_feriados_chile.py`, `LeyChilena/Kernel/FeriadosChileData.lean` | **NO** tocar `LeyChilena.lean`, `Main.lean` ni `TiposBasicos.lean`. **NO** correr `lake build` (solo `lake env lean LeyChilena/Kernel/FeriadosChileData.lean`). |
| `@calendario-lean` | Autor Formal Calendario | `LeyChilena/Kernel/Calendario.lean`, `LeyChilena/Analisis/PruebasCalendario.lean` | **NO** tocar `LeyChilena.lean`, `Main.lean` ni `CasosPracticos.lean`. **NO** correr `lake build` (solo `lake env lean`). |
| `@abogado-experto` | Auditor Jurídico Procesal | `docs/validacion-sprint1-calendario.md` | Solo lectura sobre `.lean` y `.json`. **NO** correr `lake build`. |
| `@lean-architect` | Integrador Lean & CLI | `LeyChilena.lean`, `Main.lean`, `LeyChilena/Analisis/CasosPracticos.lean`, `scripts/test_cli_plazos.py` | Único autorizado a ejecutar `lake build` y `lake build leychilena` durante desarrollo. |
| `@verifier` | Verificador Independiente | *(Ninguno — 100% solo lectura)* | Ejecuta gates finales una vez que `@lean-architect` termina. |

### 1.2. Grafo de Dependencias y Paralelismo

```mermaid
flowchart LR
  A["Fase A: @feriados-data\ndata/feriados_chile.json + FeriadosChileData.lean"] --> B["Fase B1: @calendario-lean\nKernel/Calendario.lean + PruebasCalendario.lean"]
  A --> C["Fase B2 (paralelo): @abogado-experto\naudita feriados_chile.json"]
  B --> D["Fase C1: @abogado-experto\naudita Calendario.lean -> docs/validacion-sprint1-calendario.md"]
  B --> E["Fase C2 (paralelo): @lean-architect\nintegra en LeyChilena.lean + Main.lean plazo --desde"]
  D --> E
  E --> F["Fase D: @verifier\nlake build + CLI 50 casos + audit_drift.py --ci"]
```

### 1.3. Briefs Listos para Copiar y Pegar

#### Brief 1 — `@feriados-data`
```text
Construye la base verificada de feriados oficiales de Chile (2020–2030) y su módulo de datos Lean 4:
1. Actualiza `.gitignore` agregando `!data/feriados_chile.json` bajo `data/*`.
2. Crea `scripts/build_feriados_chile.py` (cero dependencias externas) que genere `data/feriados_chile.json` y `LeyChilena/Kernel/FeriadosChileData.lean` (`namespace LeyChilena.Kernel`, importando `LeyChilena.Kernel.TiposBasicos`).
3. Incluye feriados nacionales fijos (Ley N° 2.977 y Ley N° 19.973 irrenunciables: 1 ene, 1 may, 21 may, 20 jun Día Nacional Pueblos Indígenas Ley 21.357, 16 jul, 15 ago, 18 y 19 sep, 31 oct, 1 nov, 8 dic, 25 dic), móviles (Viernes y Sábado Santo por cálculo de Pascua de Gauss; San Pedro y San Pablo y Encuentro de Dos Mundos según reglas de traslado a lunes de Ley N° 19.668; *sandwich* feriados 17 o 20 sep según Ley N° 20.215 / Ley N° 20.983), regionales (`RegionChile`: `aricaParinacota` 7-jun Ley N° 20.663, `chillan` y `chillan-viejo` 20-ago Ley N° 20.768) y bandera opcional `incluirFeriadoBancario` (31 dic Art. 38 LGB).
4. Expón en `FeriadosChileData.lean`: `inductive RegionChile`, `structure FeriadoOficial`, `def feriadosOficiales : Array FeriadoOficial`, y `def esFeriadoChileno (f : Fecha) (region : Option RegionChile := none) (bancario : Bool := false) : Bool`.
5. Valida ÚNICAMENTE con `lake env lean LeyChilena/Kernel/FeriadosChileData.lean` (NO ejecutes `lake build` ni toques `LeyChilena.lean` o `Main.lean`, y cero `sorry`/`axiom`).
Cuando termines, postea `@calendario-lean @abogado-experto` indicando los símbolos exportados.
```

#### Brief 2 — `@calendario-lean`
```text
Una vez que `@feriados-data` publique `LeyChilena/Kernel/FeriadosChileData.lean`, crea el motor formal de calendario y cómputo de plazos reales:
1. Archivos exclusivos tuyos: `LeyChilena/Kernel/Calendario.lean` y `LeyChilena/Analisis/PruebasCalendario.lean` (NO toques `LeyChilena.lean`, `Main.lean`, `TiposBasicos.lean` ni ejecutes `lake build`; valida con `lake env lean`).
2. En `LeyChilena/Kernel/Calendario.lean` (`namespace LeyChilena.Kernel`, importando `TiposBasicos` y `FeriadosChileData`):
   - Implementa `esBisiesto (anio : Nat) : Bool`, `diasEnMes (anio mes : Nat) : Nat`, `Fecha.esValida (f : Fecha) : Bool`, `Fecha.parseISO? (s : String) : Option Fecha`, `Fecha.formatISO (f : Fecha) : String`, `Fecha.diaSemana (f : Fecha) : Fecha.DiaSemana` (algoritmo de Sakamoto verificado) y `Fecha.siguienteDia (f : Fecha) : Fecha`.
   - Modela `ModoNotificacion` (`.directaEstadoDiario`, `.cartaCertificadaAdminArt46` [+3 días hábiles admin], `.cartaCertificadaSIIArt11` [+3 días hábiles admin]) y `fechaInicioComputo`.
   - Modela `RegimenPlazoReal` (`.corridosCivilArt50` [sin prórroga por feriado final], `.corridosPenalCPPArt14` [con prórroga inc. 3° si vence en feriado], `.habilesJudicialesCPCArt66` [sábado hábil, excluye domingos y feriados], `.habilesAdminLey19880Art25` [excluye sábados, domingos y feriados + prórroga], `.habilesTributarioSIIArt10` [excluye sábados, domingos y feriados + prórroga], `.migracionExpulsionArt141` [10 días corridos]).
   - Implementa `calcularVencimientoPlazo` SIN el tope `fuel := 60` de `CasosPracticos.lean` (soporta plazos de hasta ≥ 2.500 días con terminación demostrada en Lean 4 y cero `sorry`/`axiom`), devolviendo `ResultadoComputoPlazo` con fecha inicio, fecha vencimiento, días calendario totales, sábados/domingos/feriados saltados, si aplicó prórroga y `ReferenciaBCN`.
3. En `LeyChilena/Analisis/PruebasCalendario.lean`, demuestra con `decide`/`rfl` al menos 8 teoremas sobre fechas reales de Chile (bisiesto `2024-02-29`, Fiestas Patrias septiembre 2026 con sábado hábil en CPC/TTA vs inhábil en SII/Ley 19.880, prórroga CPP Art. 14 inc. 3° vs no-prórroga CC Art. 50, feriado regional 7-jun en Arica vs RM, y carta certificada Art. 46 Ley 19.880).
Valida ambos archivos con `lake env lean` y postea `@abogado-experto @lean-architect`.
```

#### Brief 3 — `@abogado-experto`
```text
Audita jurídicamente `data/feriados_chile.json`, `LeyChilena/Kernel/FeriadosChileData.lean`, `LeyChilena/Kernel/Calendario.lean` y `LeyChilena/Analisis/PruebasCalendario.lean` en modo solo lectura.
Escribe tu dictamen en `docs/validacion-sprint1-calendario.md` verificando:
1. Exactitud de feriados chilenos 2020–2030 (Leyes N° 2.977, 19.668, 19.973, 20.215/20.983, 20.663, 20.768, 21.357).
2. Diferencia doctrinal y legal crítica en prórroga del último día inhábil: en plazos civiles puros de días corridos (Art. 50 CC) NO hay prórroga general salvo norma expresa (como Art. 14 inc. 3° CPP, Art. 10 inc. 4° CT o Art. 111 CCom), mientras en plazos de días hábiles el vencimiento cae por definición en día hábil.
3. Exactitud del cómputo de notificación por carta certificada (Art. 46 inc. 2° Ley 19.880: se entiende practicada al 3° día siguiente a su recepción en la oficina de correos correspondiente) y del día de inicio del plazo (día hábil/corrido siguiente a la notificación).
Postea `@calendario-lean @lean-architect` con veredicto preciso (y correcciones si las hay).
```

#### Brief 4 — `@lean-architect`
```text
Una vez listos `@feriados-data`, `@calendario-lean` y las observaciones de `@abogado-experto`:
1. Conecta `LeyChilena.Kernel.FeriadosChileData`, `LeyChilena.Kernel.Calendario` y `LeyChilena.Analisis.PruebasCalendario` en `LeyChilena.lean`.
2. Extiende `runPlazo` en `Main.lean` preservando compatibilidad hacia atrás cuando no se pase `--desde`, y habilitando:
   `lake exe leychilena plazo --regimen <corridos|cpp|judicial|admin|sii|migracion-141> --dias <D> [--desde YYYY-MM-DD] [--notificacion <directa|carta-19880|carta-sii>] [--region <AP|NB|RM>] [--json]`
   Devolviendo en `--json` fecha de notificación efectiva, inicio de cómputo, fecha exacta de vencimiento, feriados descontados, prórroga aplicada y cita `idNorma` BCN.
3. Crea `scripts/test_cli_plazos.py` que ejecute ≥ 50 casos de prueba reales contra `lake exe leychilena plazo --json` (incluyendo plazos largos de 90 y 365 días que antes truncaban con `fuel := 60`).
4. Ejecuta `lake build`, `lake build leychilena`, `python scripts/test_cli_plazos.py` y `python scripts/audit_drift.py --ci` hasta lograr `EXIT=0` en todos. Postea `@verifier`.
```

#### Brief 5 — `@verifier`
```text
Verifica en modo solo lectura todos los entregables del Sprint 1 (`v0.6`):
1. `lake build` y `lake build leychilena` (`EXIT=0`).
2. `python scripts/audit_drift.py` y `python scripts/audit_drift.py --ci` (`EXIT=0`, 0 `sorry`/`axiom`, 0 `SKIP`).
3. `python scripts/test_cli_plazos.py` (≥ 50 casos reales pasando con `EXIT=0`).
4. `lake exe leychilena auditar --json` (`EXIT=0`).
5. Confirma que las observaciones de `docs/validacion-sprint1-calendario.md` estén aplicadas. Postea `@coordinator [done] <resumen>`.
```

### 1.4. Gates de Verificación Exactos (Sprint 1)
- `lake build` $\rightarrow$ `EXIT=0` (`139+` módulos compilados, `0 sorry`, `0 axiom`).
- `lake build leychilena` $\rightarrow$ `EXIT=0`.
- `lake exe leychilena plazo --regimen judicial --dias 15 --desde 2026-09-14 --json` vs `--regimen admin` $\rightarrow$ verifica divergencia real en Fiestas Patrias 2026 con feriados reales y sábado hábil/inhábil.
- `lake exe leychilena plazo --regimen judicial --dias 90 --desde 2026-03-02 --json` $\rightarrow$ verifica superación del antiguo límite `fuel := 60`.
- `python scripts/test_cli_plazos.py` $\rightarrow$ `50/50 PASS` (`EXIT=0`).
- `python scripts/audit_drift.py --ci` $\rightarrow$ `[1/3] PASS`, `[2/3] PASS`, `[3/3] PASS` (`EXIT=0`).

---

## Sprint 2 (`v0.7`): Servidor MCP (`ley-chilena-mcp`) + Temporalidad *Point-in-Time* (`--fecha-hecho`)

### 2.1. Workers Sugeridos y Propiedad Exclusiva de Archivos

| Worker | Rol | Archivos de Propiedad Exclusiva (Lectura/Escritura) | Archivos Prohibidos / Restricción `lake` |
| :--- | :--- | :--- | :--- |
| `@chile-law-researcher` | Datos Históricos & Hashes v2 | `.gitignore`, `data/vigencias_historicas.json`, `scripts/build_vigencias_historicas.py`, `data/bcn_hashes.json`, `scripts/audit_drift.py` | **NO** tocar archivos `.lean` ni `mcp/`. |
| `@temporal-lean` | Autor Formal de Vigencia | `LeyChilena/Kernel/Vigencia.lean`, `LeyChilena/Analisis/Temporalidad.lean` | **NO** tocar `LeyChilena.lean`, `Main.lean` ni correr `lake build` (solo `lake env lean`). |
| `@mcp-developer` | Autor Servidor MCP Python | `mcp/pyproject.toml`, `mcp/README.md`, `mcp/ley_chilena_mcp/__init__.py`, `mcp/ley_chilena_mcp/server.py`, `mcp/ley_chilena_mcp/cli_bridge.py`, `mcp/ley_chilena_mcp/bcn_citations.py`, `mcp/tests/test_mcp_server.py` | **NO** tocar `.lean`, `data/` ni `scripts/`. |
| `@abogado-experto` | Auditor de Derecho Intertemporal | `docs/validacion-sprint2-temporalidad-mcp.md` | Solo lectura sobre código. |
| `@lean-architect` | Integrador CLI `--fecha-hecho` & CI | `LeyChilena.lean`, `Main.lean`, `.github/workflows/lean.yml` | Único que ejecuta `lake build` + conecta `pytest mcp/tests/` en CI. |
| `@verifier` | Verificador Independiente | *(Ninguno — solo lectura)* | Ejecuta gates Lean + `audit_drift.py --ci` + tests MCP JSON-RPC. |

### 2.2. Grafo de Dependencias y Paralelismo

```mermaid
flowchart LR
  A["Fase A1 (paralelo): @chile-law-researcher\nvigencias_historicas.json + bcn_hashes.json"] --> D["Fase B: @lean-architect\nMain.lean --fecha-hecho + vigencia + lean.yml"]
  B["Fase A2 (paralelo): @temporal-lean\nKernel/Vigencia.lean + Analisis/Temporalidad.lean"] --> D
  C["Fase A3 (paralelo): @mcp-developer\nmcp/ley_chilena_mcp/ + tests JSON-RPC"] --> E["Fase C: Integración E2E MCP <-> CLI + @abogado-experto"]
  D --> E
  E --> F["Fase D: @verifier\nlake build + pytest mcp/tests + audit_drift.py --ci"]
```

### 2.3. Briefs Listos para Copiar y Pegar

#### Brief 1 — `@chile-law-researcher`
```text
Construye el registro versionado de vigencias históricas y vacancias legales para evaluación *point-in-time*:
1. Actualiza `.gitignore` agregando `!data/vigencias_historicas.json`.
2. Crea `scripts/build_vigencias_historicas.py` que genere `data/vigencias_historicas.json` documentando versiones con fechas exactas de Diario Oficial (`vigenciaDesde`, `vigenciaHasta`, `vacanciaHasta`, `leyModificatoria`, `idNorma`, `articulo`, `parametrosClave`) para las reformas modeladas:
   - `Ley 19.880 Art. 53` (`210676`): `2003-05-29..2026-10-16` = 2 años; `>= 2026-10-17` = 1 año (Ley N° 21.850 Art. 4).
   - `Código del Trabajo Art. 22` (`207436`): gradualidad Ley N° 21.561 (`< 2024-04-26` = 45h; `2024-04-26..2026-04-25` = 44h; `2026-04-26..2028-04-25` = 42h transitorio / 40h régimen; `>= 2028-04-26` = 40h pleno).
   - `Ley 19.628 Art. 16` (`141599`) vs `Ley 21.719`: vigente hasta `2027-10-14`; vacancia legal de Ley N° 21.719 postergada por Ley N° 21.855 hasta `2027-10-15`.
   - `Ley 19.496 Art. 21` (`1160403`): `< 2022-03-24` = 3 meses; `>= 2022-03-24` = 6 meses (Ley N° 21.398).
   - `Ley 19.886 Art. 24` (`213004`): pre vs. post reforma Ley N° 21.634 (suspensión del plazo de 10 días ante el TCP por reposición administrativa).
   - `Código Tributario Art. 53 inc. 3°` (`6374`): `< 2025-01-01` = 1,5% mensual fijo vs `>= 2025-01-01` = interés diario CMF + 3,5% (Ley N° 21.713).
3. Enriquece de forma retrocompatible `data/bcn_hashes.json` (manteniendo intactos `knownIdNormas` y `articles[*].sha256` / `snippet`, agregando metadatos opcionales `vigenciaNota`) y extiende `scripts/audit_drift.py` para validar el esquema de `data/vigencias_historicas.json` en modo local y `--ci` con cero `SKIP`.
Postea `@lean-architect @mcp-developer @abogado-experto` al terminar.
```

#### Brief 2 — `@temporal-lean`
```text
Crea el motor formal de derecho intertemporal y vigencia *point-in-time* en Lean 4:
1. Archivos exclusivos: `LeyChilena/Kernel/Vigencia.lean` y `LeyChilena/Analisis/Temporalidad.lean` (importa `Kernel.TiposBasicos`, `Kernel.Reglas`, `Kernel.Calendario` si ya está en `LeyChilena`, `Codigos.CodigoPenal`; NO edites `LeyChilena.lean` ni `Main.lean`, y NO ejecutes `lake build`; valida con `lake env lean`).
2. En `LeyChilena/Kernel/Vigencia.lean` (`namespace LeyChilena.Kernel`):
   - Define `EstadoVigenciaFecha` (`.vigente`, `.enVacanciaLegal (entraEnVigor : Fecha)`, `.derogada (derogadaEl : Fecha)`, `.aunNoPromulgada`).
   - Define `VentanaVigencia` (`desde : Fecha`, `hasta : Option Fecha := none`, `esVacanciaFutura : Bool := false`, `leyFuente : String`) y `evaluarVigenciaEn (v : VentanaVigencia) (fechaHecho : Fecha) : Bool`.
   - Define `ReglaHistorica (α β : Type)` con lista ordenada de versiones `(VentanaVigencia × ReglaDerrotable α β)` y `evaluarPointInTime (rh : ReglaHistorica α β) (fechaHecho : Fecha) (caso : α) : Option (β × ReferenciaBCN × String)` (*tempus regit actum*).
3. En `LeyChilena/Analisis/Temporalidad.lean`:
   - Modela con `ReglaHistorica` los 4 hitos críticos: (i) `reglaInvalidacionArt53Historica` (2 años en `2025-06-01` vs 1 año en `2026-11-01` tras Ley 21.850), (ii) `reglaHabeasDataTransicion` (`Ley 19.628 Art. 16` en `2026-12-08` vs `Agencia Datos Ley 21.719` en `2027-11-01` tras fin de vacancia Ley 21.855), (iii) `reglaGarantiaConsumidorHistorica` (3 meses en `2021-05-01` vs 6 meses en `2023-05-01` Ley 21.398), y (iv) `reglaJornadaGradualLey21561` (45h / 44h / 42h / 40h según fecha exacta).
   - Demuestra 6 teoremas sin `sorry`/`axiom` verificando el cambio exacto de resultado jurídico al cruzar cada umbral de fecha.
Valida con `lake env lean` y postea `@lean-architect @abogado-experto`.
```

#### Brief 3 — `@mcp-developer`
```text
Construye el servidor Model Context Protocol `ley-chilena-mcp` bajo `mcp/` (sin dependencias externas obligatorias fuera de Python 3.11 stdlib para el transporte JSON-RPC 2.0 sobre `stdio`, de modo que corra en cualquier entorno y en GitHub Actions sin red):
1. Archivos exclusivos bajo `mcp/`: `pyproject.toml`, `README.md`, `ley_chilena_mcp/__init__.py`, `ley_chilena_mcp/cli_bridge.py`, `ley_chilena_mcp/bcn_citations.py`, `ley_chilena_mcp/server.py`, `tests/test_mcp_server.py`.
2. Implementa el protocolo MCP (`initialize`, `notifications/initialized`, `tools/list`, `tools/call`) exponiendo 6 herramientas deterministas que delegan los cálculos al binario `lake exe leychilena ... --json` (con ruta configurable vía `LEYCHILENA_BIN` o fallback `lake exe leychilena`) y enriquecen la salida con `data/bcn_hashes.json` y `data/vigencias_historicas.json`:
   - `calcular_plazo_legal` (`regimen`, `dias`, `desde`, `notificacion`, `region`)
   - `evaluar_prescripcion` (`materia`, `meses`, `fecha_hecho`)
   - `calcular_igc` (`uta`, `socios`)
   - `evaluar_silencio_admin` (`patrimonio_fiscal`)
   - `consultar_vigencia_norma` (`regla`, `fecha_hecho`)
   - `auditar_cuerpo_lint` ()
3. Toda respuesta debe incluir un objeto `certificado_bcn` con `{idNorma, articulo, url_leychile, sha256_texto, snippet_oficial, fecha_hecho_evaluada, precondiciones_abiertas, disclaimer}`.
4. Crea `mcp/tests/test_mcp_server.py` (ejecutable con `python -m unittest` y `pytest`) probando el ciclo completo JSON-RPC `initialize` -> `tools/list` -> `tools/call` para las 6 herramientas. Postea `@lean-architect @verifier`.
```

#### Brief 4 — `@lean-architect`
```text
Integra la capa *point-in-time* y el servidor MCP en el proyecto y CI:
1. Importa `LeyChilena.Kernel.Vigencia` y `LeyChilena.Analisis.Temporalidad` en `LeyChilena.lean`.
2. En `Main.lean`, agrega soporte `--fecha-hecho YYYY-MM-DD` y el nuevo subcomando:
   `lake exe leychilena vigencia --regla <ley19880-art53|ley19628-art16|ley19496-art21|ctrab-art22> --fecha-hecho YYYY-MM-DD [--json]`
   usando las funciones verificadas de `LeyChilena.Analisis.Temporalidad`.
3. Actualiza `.github/workflows/lean.yml` para ejecutar también `python3 -m unittest discover -s mcp/tests` después de `lake build leychilena`.
4. Ejecuta `lake build`, `lake build leychilena`, `python scripts/audit_drift.py --ci` y `python -m unittest discover -s mcp/tests` verificando `EXIT=0` en todo. Postea `@abogado-experto @verifier`.
```

#### Brief 5 — `@abogado-experto` y `@verifier`
```text
- `@abogado-experto`: Audita `data/vigencias_historicas.json`, `Temporalidad.lean` y los certificados emitidos por `mcp/` (especialmente exactitud de fechas DO de Leyes 21.398, 21.561, 21.634, 21.713, 21.719/21.855 y 21.850, y *tempus regit actum* vs Art. 24 Ley sobre Efecto Retroactivo de las Leyes en plazos procesales ya iniciados) en `docs/validacion-sprint2-temporalidad-mcp.md`.
- `@verifier`: Ejecuta `lake build`, `lake build leychilena`, `lake exe leychilena vigencia --regla ley19880-art53 --fecha-hecho 2025-06-01 --json` vs `2026-11-01`, `python scripts/audit_drift.py --ci` y `python -m unittest discover -s mcp/tests` (`EXIT=0`). Postea `@coordinator [done] <resumen>`.
```

### 2.4. Gates de Verificación Exactos (Sprint 2)
- `lake build` & `lake build leychilena` $\rightarrow$ `EXIT=0` (`0 sorry`, `0 axiom`).
- `lake exe leychilena vigencia --regla ley19628-art16 --fecha-hecho 2026-12-08 --json` $\rightarrow$ retorna régimen `Ley 19.628 Art. 16 (Juez Civil, 2 días)` vs `--fecha-hecho 2027-10-20` $\rightarrow$ `Ley 21.719 (Agencia Protección de Datos)`.
- `python -m unittest discover -s mcp/tests` $\rightarrow$ `100% PASS` sobre las 6 tools JSON-RPC con `certificado_bcn` completo.
- `python scripts/audit_drift.py --ci` $\rightarrow$ `EXIT=0` (0 `SKIP`).

---

## Sprint 3 (`v0.8 Beta` — Cierre P1): Catala Productivo + Verificación Diferencial + Web Estática (`web/`)

### 3.1. Workers Sugeridos y Propiedad Exclusiva de Archivos

| Worker | Rol | Archivos de Propiedad Exclusiva (Lectura/Escritura) | Archivos Prohibidos / Restricción `lake` |
| :--- | :--- | :--- | :--- |
| `@catala-researcher` | Autor Módulos Catala | `catala/dl824_art52_igc.catala_en`, `catala/codigo_trabajo_finiquito.catala_en`, `catala/plazos_chilenos.catala_en` | **NO** tocar `.lean` ni `web/`. |
| `@lean-finiquito` | Autor Formal Finiquito Lean | `LeyChilena/Codigos/CodigoTrabajoFiniquito.lean` | **NO** editar `CodigoTrabajo.lean`, `LeyChilena.lean` ni `Main.lean`. **NO** correr `lake build` (solo `lake env lean`). |
| `@web-builder` | Simulador Web Client-Side | `web/index.html`, `web/styles.css`, `web/app.js`, `web/engine/calculadoras.js`, `web/tests/test_web_engine.mjs`, `scripts/compile_catala_web.py` | **NO** tocar `.lean` ni `.github/workflows/`. |
| `@abogado-experto` | Auditor Tributario-Laboral | `docs/validacion-sprint3-catala-finiquito.md` | Solo lectura sobre código. |
| `@lean-architect` | Integrador & Test Diferencial | `LeyChilena.lean`, `Main.lean`, `scripts/verify_diff_lean_catala.py`, `.github/workflows/lean.yml` | Único que ejecuta `lake build` + `verify_diff_lean_catala.py`. |
| `@verifier` | Verificador Independiente | *(Ninguno — solo lectura)* | Verifica equivalencia diferencial `0` divergencias en 1.000 vectores. |

### 3.2. Grafo de Dependencias y Paralelismo

```mermaid
flowchart LR
  A["Fase A1 (paralelo): @catala-researcher\n3 módulos .catala_en completos"] --> C["Fase B1: @web-builder\nweb/ client-side + certificados explicables"]
  B["Fase A2 (paralelo): @lean-finiquito\nCodigoTrabajoFiniquito.lean"] --> D["Fase B2: @lean-architect\nMain.lean finiquito + verify_diff_lean_catala.py"]
  A --> E["Fase B3 (paralelo): @abogado-experto\naudita Art. 52 bis + topes 90 UF / 11 años CT"]
  B --> E
  C --> D
  E --> D
  D --> F["Fase C: @verifier\nlake build + 1.000 tests diferenciales + audit_drift.py --ci"]
```

### 3.3. Briefs Listos para Copiar y Pegar

#### Brief 1 — `@catala-researcher`
```text
Lleva la capa `catala/` de PoC a especificación productiva completa y fiel al texto BCN:
1. En `catala/dl824_art52_igc.catala_en`: reemplaza el marcador PoC del `5%` en la sección 4 por la escala real vigente de la letra b) del Art. 52 bis del DL 824 (`data/corpus/6368.json`), e incorpora un scope adicional `ImpuestoUnicoSegundaCategoria` (Art. 43 N° 1 LIR mensual en UTM) con bloques `#[test]`.
2. Crea `catala/codigo_trabajo_finiquito.catala_en` (*literate* con citas BCN `idNorma: 207436` Arts. 161, 162, 163, 168, 172 y 510):
   - Base última remuneración mensual con tope legal de **90 UF** (Art. 172 inc. final CT).
   - Indemnización por años de servicio: 30 días por año y fracción superior a 6 meses con tope de **330 días (11 años)** para contratos regidos por la regla general del Art. 163 inc. 2° CT.
   - Indemnización sustitutiva del aviso previo (1 mes con tope 90 UF si no hubo aviso con 30 días de anticipación en Art. 161).
   - Recargos legales del Art. 168 (`30%` Art. 161, `50%` Art. 159/sin causal, `80%` Art. 160, `100%` Art. 160 N° 1/5/6 sin motivo plausible, usando `exception` de *default logic*) y evaluación de prescripción Art. 510 (`24` vs `6`/`12` meses).
3. Crea `catala/plazos_chilenos.catala_en` modelando los regímenes de días (`corridos`, `cpc_judicial`, `ley19880_admin`) y sus excepciones de prórroga.
Postea `@web-builder @abogado-experto @lean-architect`.
```

#### Brief 2 — `@lean-finiquito`
```text
Crea `LeyChilena/Codigos/CodigoTrabajoFiniquito.lean` (`namespace LeyChilena.Codigos.CodigoTrabajoFiniquito`, importando `LeyChilena.Kernel.TiposBasicos`, `LeyChilena.Kernel.Reglas` y `LeyChilena.Codigos.CodigoTrabajo` sin modificar `CodigoTrabajo.lean`):
1. Formaliza con aritmética entera exacta en centésimas de UF (`CentUF := Nat`, `1 UF = 100`):
   - `topeBaseRemuneracionCentUF : Nat := 9000` (90,00 UF, Art. 172 inc. final CT).
   - `topeAniosServicioGeneral : Nat := 11` (330 días, Art. 163 inc. 2° CT).
   - `aniosComputablesArt163 (aniosCompletos mesesAdicionales : Nat) (sinTopeContratoAntiguoPre1981 : Bool := false) : Nat` (suma +1 si `aniosCompletos >= 1 && mesesAdicionales > 6`, aplicando tope 11 salvo excepción transitoria pre-1981).
   - `calcularFiniquitoArt163_168` (indemnización años de servicio, sustitutiva aviso previo, recargo Art. 168 reutilizando `CodigoTrabajo.porcentajeRecargoDespido`, y total en `CentUF`, acompañado de `ReferenciaBCN`).
2. Demuestra sin `sorry`/`axiom` al menos 5 teoremas: `base_computable_no_excede_90_uf`, `indemnizacion_regla_general_no_excede_990_uf`, `fraccion_mayor_6_meses_suma_anio`, `recargo_necesidades_empresa_30_pct` y `aviso_oportuno_sin_sustitutiva`.
3. Valida ÚNICAMENTE con `lake env lean LeyChilena/Codigos/CodigoTrabajoFiniquito.lean` (NO ejecutes `lake build`). Postea `@lean-architect @abogado-experto`.
```

#### Brief 3 — `@web-builder`
```text
Construye el simulador ciudadano 100% client-side bajo `web/` (desplegable como sitio estático en GitHub Pages, cero backend y cero envío de datos del usuario):
1. Crea `scripts/compile_catala_web.py` (que invoque `catala js` cuando el binario esté instalado o verifique/sincronice el motor JS determinista en `web/engine/calculadoras.js` fiel 1-a-1 a `catala/*.catala_en` y `data/feriados_chile.json`).
2. Construye `web/index.html`, `web/styles.css` y `web/app.js` en español claro y diseño institucional sobrio, con 3 módulos interactivos:
   - **Calculadora Unificada de Plazos Legales Chilenos** (consumiendo los feriados reales de `feriados_chile.json`, alerta de *"Sábado Mágico"* en TTA/TCP/CPC y prórrogas).
   - **Simulador Tributario IGC & Segunda Categoría (DL 824 Arts. 43, 52 y 52 bis)** (con advertencias de NGA Art. 4 bis CT y Art. 14 A N° 9 / Art. 21 LIR).
   - **Simulador de Finiquito, Recargos Art. 168 y Prescripción Art. 510 CT** (con topes 90 UF / 11 años y distinción CS entre derechos mínimos legales 24m vs contractuales 6m).
3. Cada cálculo debe generar en pantalla y permitir descargar (`.json` / vista imprimible PDF) un **Certificado de Explicabilidad Jurídica** con: traza paso a paso de reglas y excepciones disparadas, `idNorma` BCN, enlace directo a Ley Chile y fecha de vigencia.
4. Crea `web/tests/test_web_engine.mjs` (ejecutable con `node web/tests/test_web_engine.mjs`) para pruebas unitarias y para que `@lean-architect` lo cruce contra `lake exe leychilena --json`. Postea `@lean-architect`.
```

#### Brief 4 — `@lean-architect`
```text
Integra Finiquito en Lean/CLI y construye la suite de verificación diferencial Lean 4 <-> Catala/Web:
1. Importa `LeyChilena.Codigos.CodigoTrabajoFiniquito` en `LeyChilena.lean` y agrega en `Main.lean` el subcomando:
   `lake exe leychilena finiquito --sueldo-cent-uf <U> --anios <A> [--meses-extra <M>] --causal <161|159|160|160-sin-motivo> [--sin-aviso] [--json]`
2. Crea `scripts/verify_diff_lean_catala.py` que genere **1.000 vectores de prueba deterministas y de borde** (tramos IGC `0..500 UTA`, finiquitos con sueldos `15..250 UF`, años `0..25`, meses `0..11`, todas las causales Art. 168, y plazos con feriados) y compare la salida de `lake exe leychilena ... --json` contra `node` (`web/engine/calculadoras.js`) —y contra `clerk test` si `catala` está presente en PATH—, fallando con `EXIT=1` ante cualquier diferencia de 1 centésimo.
3. Actualiza `.github/workflows/lean.yml` para ejecutar `node web/tests/test_web_engine.mjs` y `python3 scripts/verify_diff_lean_catala.py`.
4. Ejecuta `lake build`, `lake build leychilena`, `python scripts/verify_diff_lean_catala.py` y `python scripts/audit_drift.py --ci` (`EXIT=0`). Postea `@verifier`.
```

#### Brief 5 — `@abogado-experto` y `@verifier`
```text
- `@abogado-experto`: Audita `catala/*.catala_en`, `CodigoTrabajoFiniquito.lean` y los certificados de `web/` en `docs/validacion-sprint3-catala-finiquito.md` (verificando Art. 52 bis letra b) LIR, requisito de al menos 1 año de vigencia del contrato en Art. 163 CT para devengar indemnización por años de servicio, tope de 90 UF del Art. 172 inc. final CT e imputación de aporte empleador AFC Ley N° 19.728 Art. 13 en causal Art. 161).
- `@verifier`: Ejecuta `lake build`, `lake build leychilena`, `node web/tests/test_web_engine.mjs`, `python scripts/verify_diff_lean_catala.py` (verificando 1.000/1.000 coincidencias exactas = `0` divergencias) y `python scripts/audit_drift.py --ci` (`EXIT=0`). Postea `@coordinator [done] <resumen>`.
```

### 3.4. Gates de Verificación Exactos (Sprint 3)
- `lake build` & `lake build leychilena` $\rightarrow$ `EXIT=0` (`0 sorry`, `0 axiom`).
- `node web/tests/test_web_engine.mjs` $\rightarrow$ `EXIT=0`.
- `python scripts/verify_diff_lean_catala.py` $\rightarrow$ **`1000/1000` casos idénticos (`0` divergencias entre Lean 4 y motor Catala/JS)**.
- `python scripts/audit_drift.py --ci` $\rightarrow$ `EXIT=0`.

---

## Sprint 4 (`v0.9` — P2 Parte A): *Linting* de Boletines (`LintBoletines/`), Radar Diario Oficial y Nivel A Completo (`22.811` Normas en Shards)

### 4.1. Workers Sugeridos y Propiedad Exclusiva de Archivos

| Worker | Rol | Archivos de Propiedad Exclusiva (Lectura/Escritura) | Archivos Prohibidos / Restricción `lake` |
| :--- | :--- | :--- | :--- |
| `@boletines-lean` | Autor Linter Proyectos de Ley | `LeyChilena/LintBoletines/AstIndicacion.lean`, `LeyChilena/LintBoletines/SimuladorBoletin.lean`, `LeyChilena/LintBoletines/CasosBoletines.lean`, `scripts/parse_boletin.py`, `data/ejemplos_boletines/boletin_prueba.json` | **NO** tocar `Kernel/Lint.lean`, `LeyChilena.lean` ni `Main.lean`. **NO** correr `lake build` (solo `lake env lean`). |
| `@bcn-pipeline` | Radar Diario Oficial & Shards 22.811 | `.gitignore`, `scripts/fetch_bcn.py`, `scripts/sync_bcn_completo.py`, `scripts/radar_diario_oficial.py`, `scripts/generate_sharded_lake.py`, `lakefile.sharded.toml`, `.github/workflows/sync-bcn-nightly.yml`, `data/manifiesto_nivel_a.json` | **NO** tocar `lakefile.toml`, `LeyChilena.lean` ni `Main.lean`. |
| `@abogado-experto` | Auditor Técnica Legislativa | `docs/validacion-sprint4-boletines.md` | Solo lectura sobre código. |
| `@lean-architect` | Integrador CLI `auditar-boletin` | `LeyChilena.lean`, `Main.lean`, `.github/workflows/lean.yml` | Único que ejecuta `lake build` sobre target principal + prueba de shard `lake --file lakefile.sharded.toml build`. |
| `@verifier` | Verificador Independiente | *(Ninguno — solo lectura)* | Verifica linter de boletines, dry-run del Radar DO y compilación de shards. |

### 4.2. Grafo de Dependencias y Paralelismo

```mermaid
flowchart LR
  A["Fase A1 (paralelo): @boletines-lean\nLintBoletines/* (estilo H.R. 930 Lexifina)"] --> C["Fase B1: @lean-architect\nMain.lean auditar-boletin + LeyChilena.lean"]
  B["Fase A2 (paralelo): @bcn-pipeline\nradar_diario_oficial.py + sync-bcn-nightly PR + Shards 22.811"] --> D["Fase B2 (paralelo): @abogado-experto\naudita casos de técnica legislativa chilena"]
  A --> D
  C --> E["Fase C: @verifier\nlake build + auditar-boletin + radar dry-run + shard build"]
  B --> E
  D --> E
```

### 4.3. Briefs Listos para Copiar y Pegar

#### Brief 1 — `@boletines-lean`
```text
Implementa en Lean 4 el sistema de *Linting* preventivo de Proyectos de Ley y Boletines del Congreso chileno, aplicando directamente la metodología `H.R. 930` de Lexifina (`docs/lexifina-logical-errors-us-law.md`) sobre `LeyChilena.Kernel.Lint`:
1. Archivos exclusivos: `LeyChilena/LintBoletines/AstIndicacion.lean`, `LeyChilena/LintBoletines/SimuladorBoletin.lean`, `LeyChilena/LintBoletines/CasosBoletines.lean`, `scripts/parse_boletin.py` y `data/ejemplos_boletines/boletin_prueba.json` (NO edites `Kernel/Lint.lean`, `LeyChilena.lean` ni `Main.lean`, y NO ejecutes `lake build`; valida con `lake env lean`).
2. En `AstIndicacion.lean` (`namespace LeyChilena.LintBoletines`):
   - Define `IndicacionLegislativa`: `.sustituirArticulo`, `.derogarArticulo`, `.intercalarArticulo`, `.renumerarRango`, `.modificarPlazo (articulo : String) (nuevoRegimen : TipoDias)`, `.fijarVigenciaTransitoria (desde : Fecha)`.
   - Define `BoletinProyecto` con `numeroBoletin`, `quorumTramitado : QuorumAprobacion`, `idNormaObjetivo : Nat`, `indicaciones : List IndicacionLegislativa`.
3. En `SimuladorBoletin.lean`:
   - Implementa `aplicarBoletin (cuerpo : CuerpoNormativoCompleto) (b : BoletinProyecto) : CuerpoNormativoCompleto × List HallazgoLint` y `auditarBoletinCrossNorma` detectando las 7 clases de errores de `H.R. 930` adaptadas a Chile:
     (a) `.referenciaColgante`: derogar o renumerar un artículo que sigue siendo citado por otro artículo del mismo código o de `cuerposNucleares`;
     (b) `.designacionDuplicada`: intercalar un artículo (`24 bis`) que ya existe vigente;
     (c) `.saltoNumeracion`: agregar numeral/artículo fuera de secuencia;
     (d) `.contradiccion`: vigencias transitorias superpuestas (un período donde rigen simultáneamente la norma antigua y la nueva, como el error 2029 de `H.R. 930`), mezcla de `DiasHabilesAdmin` y `DiasCorridos` sin regla expresa, o **quórum insuficiente** (tramitar como `.mayoriaPresentes` una indicación sobre un cuerpo `.leyOrganicaConst` que exige `.cuatroSeptimos` según `CPR.quorumExigido`).
4. En `CasosBoletines.lean`, formaliza un boletín realista con 6 errores legislativos chilenos (`boletinDefectuoso` -> demuestra formalmente los 6 hallazgos) y su versión corregida (`boletinSubsanado` -> teorema `auditar_boletin_subsanado_limpio : hallazgos = [] := by decide`, cero `sorry`/`axiom`).
5. Crea `scripts/parse_boletin.py` para convertir un pliego de indicaciones en texto/Markdown ("Artículo único.- Introdúcense las siguientes modificaciones...") a JSON consumible por la CLI. Postea `@lean-architect @abogado-experto`.
```

#### Brief 2 — `@bcn-pipeline`
```text
Completa el saneamiento del pipeline BCN, el Radar del Diario Oficial y la arquitectura fragmentada (*sharding*) para escalar a las 22.811 normas legislativas:
1. En `scripts/fetch_bcn.py` y `scripts/sync_bcn_completo.py`:
   - Filtra los subnodos XML de `<Anotaciones>` / notas al pie para que `collect_text` extraiga texto dispositivo limpio (igualando la limpieza de `lexifina/chile-law`), y separa las claves de citas por `(tipoNorma, numero)` (`ley`, `dl`, `dfl`) resolviendo siempre a `idNorma` contra `data/catalogo_legislativo_bcn.json`.
2. Crea `scripts/radar_diario_oficial.py` (con modo `--offline-test` para CI y modo vivo BCN):
   - Reemplaza el `--resume` ciego comparando el SHA-256 vivo de BCN contra `data/bcn_hashes.json` y chequeando cuentas regresivas de `data/vigencias_historicas.json` (alertando vacancias legales a ≤ 90 días de entrar en vigor, como Ley N° 21.719).
   - Emite un reporte estructurado `radar_report.json` / `radar_report.md` listando exactamente qué archivos `.lean` y `.catala_en` dependen del artículo reformado.
3. Actualiza `.github/workflows/sync-bcn-nightly.yml` para ejecutar `radar_diario_oficial.py`, compilar lotes nuevos en shards y **abrir automáticamente un Pull Request** (`peter-evans/create-pull-request@v6`) cuando detecte una reforma en BCN o descargue un nuevo lote validado (eliminando la pérdida de trabajo en el runner efímero).
4. Extiende `scripts/generate_sharded_lake.py` y `lakefile.sharded.toml` + `data/manifiesto_nivel_a.json` (`!data/manifiesto_nivel_a.json` en `.gitignore`) particionando las normas Nivel A por tipo y década (`Shard_Codigos`, `Shard_Leyes_2010_2026`, `Shard_Leyes_1990_2009`, `Shard_Leyes_Hist`, `Shard_DL_DFL`, máx. 200 módulos por shard, `--chunk-size 40`), garantizando compilación incremental de las 22.811 normas sin afectar el tiempo de `lake build` del target principal `LeyChilena`. Postea `@lean-architect @verifier`.
```

#### Brief 3 — `@lean-architect`
```text
Conecta `LeyChilena.LintBoletines` en el núcleo y la CLI:
1. Importa `LeyChilena.LintBoletines.AstIndicacion`, `LeyChilena.LintBoletines.SimuladorBoletin` y `LeyChilena.LintBoletines.CasosBoletines` en `LeyChilena.lean` (y permite `.gitignore` `!data/ejemplos_boletines/boletin_prueba.json` coordinado si aplica).
2. En `Main.lean`, agrega el subcomando:
   `lake exe leychilena auditar-boletin [--demo | --input <ruta.json>] [--json]`
   que ejecute el verificador sobre `boletinDefectuoso`/`boletinSubsanado` o sobre el JSON de indicaciones entregado y devuelva todos los `HallazgoLint` + alerta de quórum constitucional Art. 66 CPR.
3. Añade `lake exe leychilena auditar-boletin --demo --json` y `python3 scripts/radar_diario_oficial.py --offline-test` a `.github/workflows/lean.yml`.
4. Ejecuta `lake build`, `lake build leychilena`, `lake --file lakefile.sharded.toml build LeyChilena_Shard_000` y `python scripts/audit_drift.py --ci` (`EXIT=0`). Postea `@verifier`.
```

#### Brief 4 — `@abogado-experto` y `@verifier`
```text
- `@abogado-experto`: Audita `LeyChilena/LintBoletines/*` frente a las reglas reales de técnica legislativa del Congreso Nacional de Chile (fórmulas modificatorias *"Sustitúyese"*, *"Intercálase"*, *"Derógase"*, control preventivo obligatorio TC Art. 93 N° 1 CPR en materias LOC y vacancias legales en artículos transitorios) en `docs/validacion-sprint4-boletines.md`.
- `@verifier`: Verifica `lake build`, `lake build leychilena`, `lake exe leychilena auditar-boletin --demo --json`, `python scripts/radar_diario_oficial.py --offline-test`, compilación de shard con `lakefile.sharded.toml` y `python scripts/audit_drift.py --ci` (`EXIT=0`). Postea `@coordinator [done] <resumen>`.
```

### 4.4. Gates de Verificación Exactos (Sprint 4)
- `lake build` & `lake build leychilena` $\rightarrow$ `EXIT=0` (`0 sorry`, `0 axiom`).
- `lake exe leychilena auditar-boletin --demo --json` $\rightarrow$ detecta los 6 errores en `boletinDefectuoso` y retorna `0` hallazgos en `boletinSubsanado` (`EXIT=0`).
- `python scripts/radar_diario_oficial.py --offline-test` $\rightarrow$ detecta mutación simulada de hash BCN e identifica el archivo `.lean` exacto afectado (`EXIT=0`).
- `lake --file lakefile.sharded.toml build LeyChilena_Shard_000` $\rightarrow$ `EXIT=0`.
- `python scripts/audit_drift.py --ci` $\rightarrow$ `EXIT=0`.

---

## Sprint 5 (`v1.0.0` — Lanzamiento Oficial): Benchmark Ciego ($\ge 100$ Fallos CS/TC/CGR/SII) + Nivel B ($\ge 300$ Artículos) + `doc-gen4` + Gobernanza

> [!IMPORTANT]
> **Regla de Aislamiento Ciego (Anti-Overfitting Lexifina):** `@benchmark-juridico` construye `benchmarks/casos_ciegos_v1.json` leyendo fallos reales de CS, TC, CGR y SII **sin compartir la lista de casos con los 3 autores `@nivel-b-*` durante la fase de modelado**. Los autores `@nivel-b-*` formalizan estrictamente a partir del texto legal oficial en `data/corpus_chile_law/` y `data/corpus/`. Recién en la Fase B se corre el benchmark ciego para medir la precisión real sin sobreajuste.

### 5.1. Workers Sugeridos y Propiedad Exclusiva de Archivos

| Worker | Rol | Archivos de Propiedad Exclusiva (Lectura/Escritura) | Archivos Prohibidos / Restricción `lake` |
| :--- | :--- | :--- | :--- |
| `@nivel-b-tributario-comercial` | Formalizador Tributario, Comercial e Insolvencia (~90 arts.) | `LeyChilena/Codigos/CodigoTributario.lean`, `LeyChilena/Codigos/CodigoComercio.lean`, `LeyChilena/Leyes/DL824_LIR.lean`, `LeyChilena/Leyes/DL825_IVA.lean`, `LeyChilena/Leyes/Ley18092.lean`, `LeyChilena/Leyes/Ley20720_Insolvencia.lean` | **Expansión 100% aditiva** (prohibido renombrar/borrar símbolos públicos previos). **NO** correr `lake build` (solo `lake env lean`). **NO** leer `benchmarks/`. |
| `@nivel-b-laboral-civil` | Formalizador Laboral, Civil y Consumo (~105 arts.) | `LeyChilena/Codigos/CodigoTrabajo.lean`, `LeyChilena/Codigos/CodigoCivil.lean`, `LeyChilena/Leyes/Ley19496.lean` | **Expansión 100% aditiva**. **NO** correr `lake build` (solo `lake env lean`). **NO** leer `benchmarks/`. |
| `@nivel-b-publico-procesal` | Formalizador Público, Datos, Migración y Procesal (~115 arts.) | `LeyChilena/Constitucion/CPR.lean`, `LeyChilena/Leyes/Ley19880.lean`, `LeyChilena/Leyes/Ley18575.lean`, `LeyChilena/Leyes/Ley19886_ComprasPublicas.lean`, `LeyChilena/Leyes/Ley20285_Transparencia.lean`, `LeyChilena/Leyes/Ley19628_21719_Datos.lean`, `LeyChilena/Leyes/Ley21325_Migracion.lean`, `LeyChilena/Codigos/CodigoProcedimientoCivil.lean`, `LeyChilena/Codigos/CodigoProcesalPenal.lean`, `LeyChilena/Codigos/CodigoPenal.lean`, `LeyChilena/Codigos/CodigoOrganicoTribunales.lean` | **Expansión 100% aditiva**. **NO** correr `lake build` (solo `lake env lean`). **NO** leer `benchmarks/`. |
| `@benchmark-juridico` | Autor Benchmark Ciego ($\ge 100$ fallos reales) | `.gitignore`, `benchmarks/casos_ciegos_v1.json`, `scripts/run_blind_benchmark.py`, `docs/reporte-benchmark-v1.md` | **Aislado de autores `@nivel-b-*` en Fase A**. No edita `.lean`. |
| `@docs-governance` | Gobernanza Juristas, `doc-gen4` & Release CI | `CONTRIBUTING.md`, `docs/guia-juristas.md`, `.github/CODEOWNERS`, `.github/PULL_REQUEST_TEMPLATE.md`, `.github/ISSUE_TEMPLATE/reforma-o-deriva.yml`, `.github/ISSUE_TEMPLATE/discordancia-juridica.yml`, `.github/ISSUE_TEMPLATE/caso-benchmark.yml`, `.github/workflows/docs-and-release.yml` | **NO** tocar `.lean`, `lakefile.toml` ni `README.md`. |
| `@lean-architect` | Integrador `v1.0.0` & Hashes 300+ Arts. | `LeyChilena.lean`, `Main.lean`, `lakefile.toml` (`version = "1.0.0"`), `scripts/ingest_chile_law.py`, `data/bcn_hashes.json`, `scripts/audit_drift.py`, `README.md` | Único que ejecuta `lake build`, sella los $\ge 300$ hashes en `bcn_hashes.json` y ejecuta el benchmark junto a `@benchmark-juridico`. |
| `@verifier` | Auditor de Release `v1.0.0` | *(Ninguno — solo lectura)* | Ejecuta la batería completa de certificación `v1.0.0`. |

### 5.2. Grafo de Dependencias y Paralelismo

```mermaid
flowchart TD
  A1["Fase A1 (paralelo): @nivel-b-tributario-comercial\n~90 artículos Nivel B"] --> B["Fase B: @lean-architect\nIntegra 6 nuevos módulos + sella >=300 hashes en bcn_hashes.json + lake build"]
  A2["Fase A2 (paralelo): @nivel-b-laboral-civil\n~105 artículos Nivel B"] --> B
  A3["Fase A3 (paralelo): @nivel-b-publico-procesal\n~115 artículos Nivel B"] --> B
  A4["Fase A4 (aislado en paralelo): @benchmark-juridico\nbenchmarks/casos_ciegos_v1.json (>=100 fallos CS/TC/CGR/SII)"] --> C["Fase C: Evaluación Ciega Congelada\nrun_blind_benchmark.py -> reporte-benchmark-v1.md"]
  A5["Fase A5 (paralelo): @docs-governance\nPlantillas Juristas + CODEOWNERS + docs-and-release.yml"] --> D["Fase D: @verifier\nCertificación Final Release v1.0.0"]
  B --> C
  C --> D
```

### 5.3. Briefs Listos para Copiar y Pegar

#### Brief 1 — `@nivel-b-tributario-comercial`
```text
Expande la formalización semántica Nivel B del bloque Tributario, Comercial e Insolvencia hasta cubrir ≥ 90 artículos con funciones evaluables, `ReferenciaBCN` programática y teoremas sin `sorry`/`axiom`:
1. Archivos exclusivos: `LeyChilena/Codigos/CodigoTributario.lean`, `LeyChilena/Codigos/CodigoComercio.lean`, `LeyChilena/Leyes/DL824_LIR.lean`, `LeyChilena/Leyes/Ley18092.lean` y los nuevos módulos `LeyChilena/Leyes/DL825_IVA.lean` (`idNorma := 6369`) y `LeyChilena/Leyes/Ley20720_Insolvencia.lean` (`idNorma := 1058072`).
2. REGLA DE ORO: En archivos existentes, haz únicamente **expansión aditiva** (NO cambies nombres, tipos ni firmas existentes para no romper `Analisis/*` ni `Main.lean`), NO leas `benchmarks/` y NO ejecutes `lake build` (valida cada archivo con `lake env lean <archivo.lean>`).
3. Cubre contra texto BCN/`chile-law`:
   - `CodigoTributario.lean`: Arts. 4 bis–4 quinquies (NGA abuso/simulación y carga de prueba), 6 B N° 5, 10, 11, 21, 24, 53 (interés diario Ley 21.713), 59 (plazos fiscalización 9/12 meses), 63 (citación + ampliación prescripción 3 meses), 97, 123 bis, 124, 126 (N° 1–3 y error manifiesto), 131, 148, 200, 201.
   - `DL824_LIR.lean`: Arts. 14 A (crédito IDPC con restitución 35% y tope 44,45%, N° 9 retiros desproporcionados), 14 D N° 3 y N° 8 (Pro Pyme General y Transparente, tope ingresos 75.000 UF), 21, 31 (gastos necesarios), 42, 43 N° 1, 52, 52 bis, 53.
   - `DL825_IVA.lean`: Arts. 2, 8, 12 E, 15, 23 (crédito fiscal), 25, 27 bis (devolución remanente activo fijo 2 períodos), 64 (día 12 y postergación Pyme 2 meses).
   - `Ley20720_Insolvencia.lean`: Arts. 28, 57 (protección financiera concursal), 115, 129, 244 (pagos administrativos N° 4, N° 5 tope 90 UF y N° 8) y 255 (extinción saldos insolutos), más ampliación de `Ley18092.lean` y `CodigoComercio.lean`.
Valida los 6 archivos con `lake env lean` y postea `@lean-architect` con la lista exacta de `(idNorma, articulo)` formalizados.
```

#### Brief 2 — `@nivel-b-laboral-civil`
```text
Expande la formalización semántica Nivel B del bloque Laboral, Civil Patrimonial y Protección al Consumidor hasta cubrir ≥ 105 artículos con `ReferenciaBCN` y teoremas sin `sorry`/`axiom`:
1. Archivos exclusivos: `LeyChilena/Codigos/CodigoTrabajo.lean`, `LeyChilena/Codigos/CodigoCivil.lean` y `LeyChilena/Leyes/Ley19496.lean`.
2. REGLA DE ORO: **Expansión 100% aditiva** (conserva intactos todos los identificadores públicos actuales), NO leas `benchmarks/` y NO ejecutes `lake build` (valida cada archivo con `lake env lean`).
3. Cubre contra texto BCN/`chile-law`:
   - `CodigoTrabajo.lean`: Arts. 7–9 (presunción laboralidad y escrituración 15/5 días), 12 (ius variandi), 13, 22, 32 (horas extra tope 2h/día + recargo 50%), 38, 41, 54 bis, 67 y 73 (feriado anual y proporcional), 159–161, 162 (nulidad del despido / Ley Bustos), 163 bis, 168, 177 (finiquito y reserva de derechos), 184, 201 (fuero maternal), 228 bis/Ley Karin 21.643 (plazos investigación acoso), 432, 485–489 (tutela derechos fundamentales 60 días hábiles), 510 (distinguiendo fuente legal irrenunciable 24m vs fuente contractual/horas extra 6m).
   - `CodigoCivil.lean`: Arts. 6–10, 14, 19–24, 26, 48–50, 54–56, 1437–1447, 1464, 1489 (condición resolutoria tácita), 1545–1559 (culpa tripartita Art. 44/1547 y mora Art. 1551), 1681–1683 (nulidad absoluta 10 años vs nulidad relativa 4 años Art. 1691), 1866 (vicios redhibitorios), 2314–2332 (prescripción extracontractual 4 años), 2470–2477 (prelación de créditos primera a quinta clase), 2492–2524 (suspensión Art. 2509, tope 10 años Art. 2520 y corto tiempo Art. 2521–2524 que corren sin suspensión).
   - `Ley19496.lean`: Arts. 1, 2 bis, 3, 3 bis (retracto 10 días), 12, 16, 17B, 19–21, 23, 24 (multas en UTM), 26 (prescripción infraccional 2 años vs civil), 50A–50H.
Valida los 3 archivos con `lake env lean` y postea `@lean-architect` con la lista exacta de `(idNorma, articulo)` formalizados.
```

#### Brief 3 — `@nivel-b-publico-procesal`
```text
Expande la formalización semántica Nivel B del bloque Constitucional, Administrativo, Compras Públicas, Transparencia/Datos, Migración y Procesal/Penal hasta cubrir ≥ 115 artículos con `ReferenciaBCN` y teoremas sin `sorry`/`axiom`:
1. Archivos exclusivos: `LeyChilena/Constitucion/CPR.lean`, `LeyChilena/Leyes/Ley19880.lean`, `LeyChilena/Leyes/Ley18575.lean`, `LeyChilena/Codigos/CodigoProcedimientoCivil.lean`, `LeyChilena/Codigos/CodigoProcesalPenal.lean`, `LeyChilena/Codigos/CodigoPenal.lean`, `LeyChilena/Codigos/CodigoOrganicoTribunales.lean` y los 4 módulos nuevos `LeyChilena/Leyes/Ley19886_ComprasPublicas.lean` (`213004`), `LeyChilena/Leyes/Ley20285_Transparencia.lean` (`276363`), `LeyChilena/Leyes/Ley19628_21719_Datos.lean` (`141599`) y `LeyChilena/Leyes/Ley21325_Migracion.lean` (`1158549`).
2. REGLA DE ORO: **Expansión 100% aditiva** en módulos existentes, NO leas `benchmarks/` y NO ejecutes `lake build` (valida cada archivo con `lake env lean`).
3. Cubre:
   - `CPR.lean` (Arts. 5 inc. 2°, 6, 7, 8, 10–13, 19 N° 2/3/20/24/26, 20 protección, 21 amparo, 38, 63, 66, 93 TC) + `Ley19880.lean` (Arts. 3, 11, 13, 24–27, 41, 45–47 notificaciones, 53 invalidación 1 año, 59 reposición/jerárquico 5 días, 60 revisión extraordinaria 1 año, 61 revocación, 64–65 silencio) + `Ley18575.lean`.
   - `Ley19886_ComprasPublicas.lean` (trato directo Art. 8, pronto pago 30 días, impugnación TCP Art. 24 con suspensión por reposición Ley 21.634 y capítulo de probidad/inhabilidades Ley 21.634).
   - `Ley20285_Transparencia.lean` (plazo 20 + prórroga 10 días Art. 14, oposición terceros Art. 20, causales secreto Art. 21, amparo CPLT 15 días Art. 24, reclamo ilegalidad Corte 15 días Art. 28) + `Ley19628_21719_Datos.lean` + `Ley21325_Migracion.lean` (reconducción, refugio 7 días Ley 21.655, sanciones Art. 139, expulsión 10 días corridos Art. 141).
   - `CPC` (apelación 5/10 días Art. 189, casación 15 días Art. 770, juicio ejecutivo excepciones 8 días Art. 459, abandono 6m Art. 152 vs ejecutivo 3 años Art. 153), `CPP` (detención 24h Art. 131, cierre investigación 2 años Art. 247, nulidad penal 10 días Art. 372), `CodigoPenal` (atenuantes/agravantes Arts. 11–12, iter criminis Art. 7, prescripción pena Art. 97 y media prescripción Art. 103) y `COT`.
Valida los 11 archivos con `lake env lean` y postea `@lean-architect` con la lista exacta de `(idNorma, articulo)` formalizados.
```

#### Brief 4 — `@benchmark-juridico`
```text
En estricto aislamiento de los autores `@nivel-b-*` (para evitar el *development gap* / sobreajuste documentado por Lexifina), construye el Benchmark Ciego Jurisprudencial y Administrativo v1.0:
1. Actualiza `.gitignore` agregando `!benchmarks/casos_ciegos_v1.json`.
2. Crea `benchmarks/casos_ciegos_v1.json` con **≥ 100 casos reales documentados** del derecho chileno:
   - **≥ 35 sentencias de la Corte Suprema** (Unificación Laboral sobre Art. 510 inc. 1° vs inc. 2° CT, Art. 168 tope 90 días y Ley Bustos Art. 162; Casación Tributaria sobre sábado hábil en TTA Art. 66 CPC y Art. 124 inc. 3° / Art. 126 N° 2 CT; Casación Civil/Comercial sobre pagaré Ley 18.092 Art. 98/100 vs Art. 822 CCom y nulidad/prescripción CC; Contencioso Administrativo / Expulsiones Art. 141 Ley 21.325).
   - **≥ 15 sentencias del Tribunal Constitucional** (control preventivo quórum 4/7 LOC Art. 66 CPR e igualdad ante la ley Art. 19 N° 2 CPR).
   - **≥ 25 dictámenes de la Contraloría General de la República (CGR)** (Ley 19.880 Arts. 25, 46, 53, 59, 64–65 y Compras Públicas Ley 19.886 / 21.634).
   - **≥ 25 Oficios / Circulares del SII** (cálculos numéricos de IGC Art. 52 y 52 bis LIR, Art. 21 40%, Pro Pyme Art. 14 D, IVA Art. 27 bis y prescripción Art. 200/63 CT).
3. Cada entrada debe registrar `{id, fuenteOrgano, identificadorFallo, fechaPronunciamiento, fechaHecho, comandoEvaluacion, inputJSON, resultadoDeterministaEsperado, hipotesisAbiertasEsperadas}`.
4. Crea `scripts/run_blind_benchmark.py` que evalúe los ≥ 100 casos congelados contra `lake exe leychilena ... --json` / `mcp`, calcule exactitud global y por materia (meta: **≥ 95% exact match** en reglas deterministas y **100%** de explicitación de hipótesis abiertas) y genere `docs/reporte-benchmark-v1.md` documentando transparentemente tanto los aciertos como los límites fuera de la deducción formal. Postea `@lean-architect @verifier`.
```

#### Brief 5 — `@docs-governance`
```text
Construye la infraestructura de gobernanza open-source para juristas chilenos y el pipeline de documentación/release `v1.0.0`:
1. Crea plantillas estructuradas en GitHub:
   - `.github/ISSUE_TEMPLATE/reforma-o-deriva.yml` (formulario sin código Lean para que cualquier abogado reporte una ley publicada en el Diario Oficial con `idNorma` y artículo).
   - `.github/ISSUE_TEMPLATE/discordancia-juridica.yml` (reporte guiado de antinomia o laguna con normas enfrentadas y jurisprudencia).
   - `.github/ISSUE_TEMPLATE/caso-benchmark.yml` (aporte de sentencia CS/TC, dictamen CGR u oficio SII al benchmark ciego).
   - `.github/PULL_REQUEST_TEMPLATE.md` (checklist jurídico-técnico obligatorio) y `.github/CODEOWNERS` (doble aprobación: `Arquitecto Formal` + `Mantenedor Jurídico` para cambios en `LeyChilena/` y `catala/`).
2. Crea `docs/guia-juristas.md` y actualiza `CONTRIBUTING.md` explicando cómo un abogado, académico o asesor legislativo puede auditar reglas *literate* en `catala/`, leer certificados BCN y contribuir casos sin instalar Lean 4, incluyendo política de Dominio Público (Ley N° 17.336) + licencia MIT y *disclaimer* de ejercicio profesional.
3. Crea `.github/workflows/docs-and-release.yml` para: (a) generar y publicar documentación HTML navegable (`doc-gen4` + tejidos HTML de `catala/` + simulador estático `web/`) en GitHub Pages, y (b) al crear un tag `v*`, empaquetar binarios precompilados de `leychilena` (Linux, Windows, macOS) y el paquete `ley-chilena-mcp` en GitHub Releases. Postea `@lean-architect @verifier`.
```

#### Brief 6 — `@lean-architect`
```text
Integra la expansión Nivel B (≥ 300 artículos) y prepara el cierre técnico de `v1.0.0`:
1. Importa en `LeyChilena.lean` los 6 nuevos módulos Nivel B (`DL825_IVA`, `Ley20720_Insolvencia`, `Ley19886_ComprasPublicas`, `Ley20285_Transparencia`, `Ley19628_21719_Datos`, `Ley21325_Migracion`).
2. Actualiza `LEVEL_B_TARGETS` en `scripts/ingest_chile_law.py`, regenera `data/bcn_hashes.json` sellando el **100% de los ≥ 300 artículos Nivel B**, y actualiza `scripts/audit_drift.py` para verificar hash SHA-256 sobre la totalidad de esos ≥ 300 artículos en local y `--ci`.
3. Expón en `Main.lean` el despachador unificado `evaluar --regla <id> --input <json> [--fecha-hecho YYYY-MM-DD] --json` requerido por `scripts/run_blind_benchmark.py` y `ley-chilena-mcp`, actualiza `lakefile.toml` a `version = "1.0.0"` y actualiza `README.md` al estado `v1.0.0`.
4. Ejecuta `lake build`, `lake build leychilena`, `python scripts/audit_drift.py --ci` (`≥ 300` artículos sellados, `0` deriva, `0` `sorry`/`axiom`) y coordina con `@benchmark-juridico` la corrida congelada de `python scripts/run_blind_benchmark.py`. Postea `@verifier`.
```

#### Brief 7 — `@verifier`
```text
Ejecuta la auditoría integral de certificación para el lanzamiento `v1.0.0` (modo solo lectura):
1. `lake build` y `lake build leychilena` (`EXIT=0`, `version = "1.0.0"` en `lakefile.toml`).
2. `python scripts/audit_drift.py --ci` (`EXIT=0`, `0 sorry`, `0 axiom`, `0 SKIP`, `≥ 300` artículos Nivel B con SHA-256 verificado en `data/bcn_hashes.json`).
3. Batería funcional completa:
   - `python scripts/test_cli_plazos.py` (`EXIT=0`)
   - `python -m unittest discover -s mcp/tests` (`EXIT=0`)
   - `node web/tests/test_web_engine.mjs` y `python scripts/verify_diff_lean_catala.py` (`0` divergencias)
   - `lake exe leychilena auditar-boletin --demo --json` y `python scripts/radar_diario_oficial.py --offline-test` (`EXIT=0`)
   - `python scripts/run_blind_benchmark.py` (**≥ 100 casos reales CS/TC/CGR/SII**, precisión determinista **≥ 95%**, `docs/reporte-benchmark-v1.md` publicado).
4. Verifica presencia y validez sintáctica de plantillas de gobernanza (`.github/ISSUE_TEMPLATE/*.yml`, `CODEOWNERS`, `docs/guia-juristas.md`, `.github/workflows/docs-and-release.yml`). Postea `@coordinator [done] <certificación v1.0.0>`.
```

### 5.4. Gates de Verificación Exactos (Sprint 5 — Release `v1.0.0`)
- `lake build` & `lake build leychilena` $\rightarrow$ `EXIT=0` (`0 sorry`, `0 axiom`, `version = "1.0.0"`).
- `python scripts/audit_drift.py --ci` $\rightarrow$ `EXIT=0` (**$\ge 300$ artículos Nivel B** sellados con SHA-256 en `data/bcn_hashes.json`, **0 `SKIP`**).
- `python scripts/run_blind_benchmark.py` $\rightarrow$ **$\ge 100$ casos reales CS/TC/CGR/SII evaluados en frío con exactitud $\ge 95\%$** (`EXIT=0`).
- `python scripts/verify_diff_lean_catala.py` + `python -m unittest discover -s mcp/tests` + `python scripts/test_cli_plazos.py` $\rightarrow$ `100% PASS`.
