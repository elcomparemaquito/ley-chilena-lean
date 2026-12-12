# Registro de escenarios de regresión (`v1.0.0`)

El informe original se atribuyó a `abogado-experto`. Esa etiqueta no acredita una revisión humana independiente. Los resultados indican coincidencia con las salidas previstas por el proyecto.
**Dataset:** [110 escenarios de regresión](../benchmarks/casos_ciegos_v1.json).
**Evaluador:** [`scripts/run_blind_benchmark.py`](../scripts/run_blind_benchmark.py)

---

## 1. Resultados Medidos en Vivo

Ejecución directa contra el binario Lean 4 (`.lake/build/bin/leychilena.exe`) y el motor JavaScript (`web/engine/calculadoras.js`):

- **Coincidencias en la regresión:** **`110 / 110` (`100,0%`)** *(umbral objetivo: `≥ 95%`)*
- **Explicitud de Precondiciones Abiertas:** **`29 / 29` (`100,0%`)** *(umbral objetivo: `100%`)*
- **Desglose por Institución:**
  - **Corte Suprema (CS):** **`35 / 35`** (`100,0%`) — Finiquito CT (`10/10`), Plazos procesales/TTA sábado hábil (`6/6`), Prescripción comparada/cambiaria Ley N° 18.092 vs CCom Art. 822 vs suspensión civil Art. 2520 CC (`11/11`), Prescripción laboral Art. 510 inc. 1°/2°/4° (`8/8`).
  - **Contraloría General de la República (CGR):** **`24 / 24`** (`100,0%`) — Ley N° 19.880 (Arts. 25, 46, 53 con reforma Ley N° 21.850, 59, 64), Ley N° 20.285 (Arts. 14 y 24), Ley N° 19.886 / Ley N° 21.634, feriados territoriales (Arica y Parinacota), bancario (Art. 38 LGB), Art. 35 ter CT y Ley N° 20.983.
  - **Servicio de Impuestos Internos (SII):** **`30 / 30`** (`100,0%`) — IGC DL 824 Art. 52 (8 tramos) y Art. 52 bis letra b) + crédito 5%, NGA (Arts. 4 bis–quinquies CT) / Art. 14 A N° 9 LIR, Art. 10 inc. 3° y Art. 11 CT, Art. 53 CT (Ley N° 21.713), Art. 123 bis, 124, 126 y 200 CT.
  - **Tribunal Constitucional (TC):** **`18 / 18`** (`100,0%`) — Vigencias *point-in-time* y vacancias legales (Leyes N° 21.850, 21.719/21.855, 21.561 gradualidad 45→44→42→40h, 21.634, 21.713) y requerimientos de inaplicabilidad con precondiciones abiertas explícitas.
  - **Normativa:** `3 / 3`. Los IDs históricos `TC-VIG-15`, `TC-VIG-16` y `CGR-ADM-08` identifican dos límites temporales de la garantía legal y el alcance del feriado de Chillán y Chillán Viejo.

---

## 2. Cierre de las 2 Brechas Iniciales (`108/110` → `110/110`)

En la primera corrida del conjunto de pruebas (`108/110 = 98,18%`), se detectaron **2 brechas reales** de parametrización en `leychilena prescripcion` (`Main.lean`), ya resueltas:

1. **`CS-LAB-510-05` (Unificación Cuarta Sala CS, Art. 510 inc. 1° vs. inc. 2° CT):**
   - Agregado `--derecho-minimo-legal` en `Main.lean`: distingue los **24 meses** para derechos mínimos legales irrenunciables (Art. 510 inc. 1° CT) frente a los **6 meses** post-término para acciones contractuales (Art. 510 inc. 2° CT).
2. **`CS-CIV-PRESC-09` (Suspensión civil para menores/incapaces, Arts. 2509 y 2520 CC):**
   - Agregado `--acreedor-incapaz` en `Main.lean`: amplía el umbral civil a **120 meses** (10 años, Art. 2520 CC), mientras mantiene **48 meses** (4 años) en `--materia comercial` conforme al Art. 822 inc. 2° CCom (*"corren contra toda clase de personas"*).

---

## 3. Cobertura de Precondiciones Abiertas (`29 / 29 = 100%`)

Todos los casos cuya resolución jurídica depende de hechos probatorios o calificación judicial/administrativa no formalizables como aritmética cerrada declaran explícitamente sus precondiciones en `precondiciones_abiertas`:
- **Tributario:** Cumplimiento de NGA (Arts. 4 bis–quinquies CT), ausencia de retiros desproporcionados (Art. 14 A N° 9 / Art. 21 LIR), prestación efectiva en sociedades de profesionales (Art. 42 N° 2 LIR), error manifiesto del SII (Art. 126 N° 2 CT), fecha de pago efectivo para interés penal (Ley N° 21.713 / Circular SII N° 1/2025).
- **Laboral:** Declaración judicial de despido improcedente/injustificado/carente de motivo plausible (Art. 168 CT), naturaleza legal vs. contractual de la prestación (Art. 510 CT), contratación previa al 14-ago-1981 (Art. 7° transitorio CT).
- **Administrativo / Constitucional:** Audiencia previa y buena fe de terceros en invalidación (Art. 53 Ley N° 19.880), certificación y no afectación al patrimonio fiscal en silencio positivo (Arts. 64–65), juicio concreto de inaplicabilidad (Art. 93 N° 6 CPR).

---

## 4. Comandos de Reproducción

```bash
python scripts/run_blind_benchmark.py --validate-schema
python scripts/run_blind_benchmark.py
python scripts/run_blind_benchmark.py --json
```
