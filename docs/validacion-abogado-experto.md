# Auditoría Jurídica Experta: Casos Prácticos y Formalización en Lean 4

**Auditor:** Abogado Chileno Experto / Auditor Jurídico (`abogado-experto`)  
**Alcance:** Revisión adversarial de los 7 casos prácticos en [`docs/discrepancias-practicas.md`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/docs/discrepancias-practicas.md), [`LeyChilena/Analisis/CasosPracticos.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/CasosPracticos.lean), [`LeyChilena/Analisis/Discordancias.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/Discordancias.lean) y módulos base, contrastados con el corpus BCN local (`data/corpus/*.json`), legislación vigente (incluyendo Leyes N° 21.210, 21.420, 21.515, 21.713 y 21.850), doctrina y jurisprudencia de la Corte Suprema y del SII.

---

## Resumen Ejecutivo de Veredictos

| # | Caso | Veredicto | Hallazgo Principal |
|---|---|---|---|
| 1 | Trampa Tributaria del Pago sin Reclamo (CT Arts. 123 bis, 124, 126, 200) | **REQUIERE CORRECCIÓN** | El ejemplo omite la **ampliación a 1 año del reclamo judicial ante el TTA** si se paga dentro de 90 días (Art. 124 inc. 3° CT, ¡sí modelado en `CodigoTributario.lean`!) y cita el interés penal derogado de 1,5% mensual (modificado por Ley N° 21.713). |
| 2 | Arbitraje de Tramos en Global Complementario (*Income Splitting*, DL 824 Art. 52) | **VÁLIDO CON MATICES** | Aritmética del Art. 52 LIR es exacta, pero el modelo ignora límites legales determinantes: **NGA** (Arts. 4 bis–quinquies CT), **retiros desproporcionados** con impuesto único de 40% (Art. 14 A N° 9 y Art. 21 LIR), requisitos de **sociedades de profesionales** y régimen de **cónyuges** (Art. 53 LIR). |
| 3 | El "Sábado Mágico" (CPC Art. 66, Ley 19.880 Art. 25, CT Art. 10, CPP Art. 14) | **VÁLIDO** | Divergencia real y confirmada por la **Corte Suprema** para TTA: al ser procedimientos jurisdiccionales (Arts. 131 y 148 CT → Art. 66 CPC), **el sábado es hábil** ante el TTA, a diferencia del Art. 10 CT (sede SII). |
| 4 | Laboral: Salto 60→90 días y Acantilado 2 años → 6 meses (CT Arts. 168 y 510) | **VÁLIDO CON MATICES** | El Art. 168 es exacto. En el Art. 510, la **Corte Suprema** (unificación de jurisprudencia) distingue entre **derechos mínimos legales** (2 años, inc. 1°) y **acciones de fuente contractual** (6 meses, inc. 2°), lo que matiza el ejemplo ciudadano. |
| 5 | Menores e Incapaces en lo Comercial vs. Civil (CCom Art. 822 vs CC Arts. 2509/2520) | **REQUIERE CORRECCIÓN** | La asimetría normativa es real, pero el ejemplo ciudadano yerra al citar un **pagaré** como sujeto a 4 años del Art. 822 CCom: el pagaré prescribe en **1 año** (Art. 98 y 107 **Ley N° 18.092**). |
| 6 | Invalidación Admin. (1 año) vs. SII (3/6 años) y Silencio Fiscal (Ley 19.880 Arts. 53, 64, 65) | **VÁLIDO** *(inconsistencia interna en otros `.lean`)* | **No hubo error de parseo XML**: el Art. 53 Ley 19.880 fue reducido de **2 años a 1 año** por el Art. 4 de la **Ley N° 21.850** (DO 17-oct-2026). Sin embargo, `Ley19880.lean` y `Discordancias.lean` siguen usando el plazo derogado de 2 años. |
| 7 | Brecha Etaria Sexuada CC (12 vs 14 años) vs. CT Art. 13 y CPR Art. 19 N° 2 | **VÁLIDO** | El Art. 26 CC vigente mantiene la distinción 12/14 años (la Ley N° 21.515 solo reformó el matrimonio, y el Boletín 15.989-07 sigue en trámite). |

---

## Análisis Detallado Caso por Caso

### Caso 1: La Trampa Tributaria del Pago sin Reclamo (CT Arts. 123 bis, 124, 126, 200)
- **Veredicto:** `REQUIERE CORRECCIÓN`
- **Verificación normativa y jurisprudencial:**
  1. **Regla del Art. 126 N° 2 CT:** Efectivamente, el Art. 126 N° 2 (confirmado en `data/corpus/6374.json`) establece que respecto de pagos provenientes de una liquidación o giro no reclamados oportunamente *"no procederá devolución alguna, salvo que el pago se hubiere originado por un error manifiesto de la liquidación o giro"*. Según jurisprudencia uniforme de los TTA, Cortes y criterios del SII, el **error manifiesto** es únicamente aquel patente, ostensible y verificable de la simple lectura del acto administrativo del SII (v. gr. error aritmético o de transcripción), sin admitir discusión jurídica de fondo ni errores propios del contribuyente (Art. 126 N° 1).
  2. **Omisión grave del Art. 124 inc. 3° CT:** El texto vigente del Art. 124 inc. 3° CT —confirmado en `data/corpus/6374.json` y además **ya formalizado en [`CodigoTributario.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Codigos/CodigoTributario.lean#L98-L135)**— dispone expresamente: *"Con todo, dicho plazo fatal se ampliará a un año cuando el contribuyente, de conformidad con lo dispuesto en el inciso tercero del artículo 24, pague la suma determinada por el Servicio dentro del plazo de noventa días, contado desde la notificación correspondiente."*
     - En consecuencia, en el ejemplo de `docs/discrepancias-practicas.md`, si la pyme pagó el giro **dentro de los 90 días**, **NO perdió el derecho a discutir el fondo** al día 105: aunque la petición administrativa del Art. 126 es inadmisible, **conserva abierta la vía judicial de reclamo ante el TTA hasta completar 1 año** desde la notificación. Solo pierde toda acción de fondo si pagó **después** de vencidos los 90 días hábiles sin haber reclamado, o si dejó transcurrir el año completo.
  3. **Interés penal desactualizado por Ley N° 21.713:** El ejemplo cita un interés penal de **"1,5% mensual"**. La **Ley N° 21.713** (Cumplimiento Tributario, octubre 2024) modificó el **Art. 53 inc. 3° CT**, eliminando la tasa fija del 1,5% mensual y reemplazándola por un **interés penal diario** equivalente a la tasa de interés corriente para operaciones reajustables en moneda nacional de un año o más (≤ 2.000 UF) publicada por la CMF, incrementada en un **3,5%**.
  4. **RAV (Art. 123 bis CT):** Confirmado el plazo de **30 días** (hábiles administrativos, Art. 10 CT), silencio negativo a los **90 días** (letra b) y suspensión del plazo del Art. 124 (letra c).
- **Evaluación de la formalización en Lean 4 (`CasosPracticos.lean`):**
  - **Qué captura bien:** Modela la inaplicabilidad del Art. 126 frente a liquidaciones/giros y la desproporción temporal frente al Art. 200 CT.
  - **Límites / errores del modelo:**
    - `ventanaContribuyenteEfectivaDias true = 90` contradice a `CodigoTributario.lean` (`plazoReclamoAmpliadoDias = 365`), pues ignora que el pago oportuno dentro de 90 días amplía la ventana judicial a 1 año.
    - Mezcla unidades heterogéneas en aritmética de `Nat`: `1095` y `2190` son días corridos (3 y 6 años), mientras `90` son **días hábiles judiciales** (sábado hábil, ~105 días corridos) y `30` son **días hábiles administrativos** (sábado inhábil, ~42 días corridos). Restar `1095 - 90 = 1005` o dividir `2190 / 90 = 24` es dimensionalmente impreciso.
    - No modela la excepción cualitativa de **"error manifiesto"** del Art. 126 N° 2.

---

### Caso 2: Arbitraje de Tramos en el Impuesto Global Complementario (*Income Splitting*, DL 824 LIR Art. 52)
- **Veredicto:** `VÁLIDO CON MATICES`
- **Verificación normativa y doctrinaria:**
  1. **Escala del Art. 52 LIR:** Vigente y exacta (exento hasta 13,5 UTA; 4%; 8%; 13,5%; 23%; 30,4%; 35%; y 40% sobre el exceso de 310 UTA). Los cálculos de `CasosPracticos.lean` (`18,68 UTA` para 1 persona con 120 UTA vs. `2,64 UTA` para 4 personas con 30 UTA cada una; ahorro de `16,04 UTA` / 85,9%) son matemáticamente impecables.
  2. **Límites jurídicos reales contra el *income splitting* artificial:**
     - **Norma General Antielusión (NGA, Arts. 4 bis–4 quinquies CT, reformada por Ley N° 21.713):** Si la distribución entre familiares carece de sustancia económica (socios pasivos sin aporte real de capital ni trabajo) y busca únicamente erosionar la progresividad del IGC, el SII puede recalificarla como abuso de las formas jurídicas o simulación.
     - **Retiros desproporcionados (Art. 14 letra A N° 9 LIR en relación con Art. 21 inc. 1° LIR, Ley N° 21.210):** Norma especial antielusión que faculta al SII para gravar con el **impuesto único del 40%** (Art. 21 inc. 1°) la parte de los retiros/distribuciones entre propietarios relacionados contribuyentes de IGC que resulte desproporcionada a su participación en el capital sin razones comerciales, económicas, financieras, patrimoniales o administrativas válidas (además del reintegro de créditos SAC).
     - **Sociedades de profesionales (Art. 42 N° 2 LIR / Ley N° 21.420):** Exigen que todos los socios sean personas naturales (u otras sociedades de profesionales) que **ejerzan efectivamente su profesión** en la sociedad; no permite incorporar cónyuges o hijos no profesionales o meramente nominales.
     - **Reglas de cónyuges (Art. 53 LIR):** No existe declaración conjunta opcional libre; en sociedad conyugal declara el marido las rentas sociales (salvo patrimonio reservado del Art. 150 CC), y en separación total convencional existe *obligación* de declaración conjunta en ciertos supuestos (sociedad conyugal no liquidada, comunidad de bienes o mandato de administración).
     - **Integración con IDPC (Art. 14 A y tope 44,45%):** Si la renta proviene de una empresa del Art. 14 A, ya tributó con IDPC (27%) con restitución parcial del 35% del crédito, lo que altera el flujo neto real frente al cálculo aislado del Art. 52.
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** Demuestra formalmente la no linealidad estricta (convexidad) de la escala progresiva por tramos del Art. 52 LIR y la magnitud exacta del incentivo económico al fraccionamiento.
  - **Límites:** Es un modelo puramente aritmético sobre bases imponibles dadas; no captura la sustancia económica, la vinculación familiar, la NGA (Art. 4 bis CT), ni el impuesto sanción del 40% (Art. 21 LIR).

---

### Caso 3: El "Sábado Mágico" (CPC Art. 66, Ley 19.880 Art. 25, CT Art. 10, CPP Art. 14)
- **Veredicto:** `VÁLIDO`
- **Verificación normativa y jurisprudencial:**
  - **Cómputos verificados:**
    - `CPP Art. 14`: plazos de días **corridos** (incluye sábados, domingos y feriados).
    - `CPC Art. 66`: suspende solo durante feriados (domingos y festivos); **el sábado es hábil**. No ha habido reforma que declare inhábil el sábado en el CPC.
    - `Ley 19.880 Art. 25` y `CT Art. 10 inc. 2°`: excluyen explícitamente **sábados, domingos y festivos**.
  - **Operación exacta en TTA (Art. 131 CT vs. Art. 66 CPC):** Confirmado por jurisprudencia reiterada de la **Corte Suprema**. Aunque el Art. 131 CT señala que los plazos del Libro III comprenderán *"sólo días hábiles"*, el procedimiento ante los TTA es de **naturaleza jurisdiccional** (no administrativa), por lo que: (i) queda expresamente excluido del Art. 10 CT (*"Salvo los plazos establecidos para procedimientos judiciales..."*), y (ii) por remisión supletoria del **Art. 148 CT** al Libro I del CPC, rige el **Art. 66 CPC**, siendo **el día sábado hábil** ante los TTA. El riesgo práctico descrito es completamente real.
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** Simula con exactitud en un calendario discreto (`diasCalendarioParaPlazo`) la divergencia real (`15` vs `18` vs `22` días calendario).
  - **Límites:** No modela la **regla de prórroga del último día inhábil** (Art. 25 inc. 4° Ley 19.880 y Art. 14 inc. 2° CPP: si el último día vence en inhábil/feriado, se prorroga al primer día hábil siguiente), ni las reglas especiales de suspensión por feriado judicial/entendimiento electrónico.

---

### Caso 4: Laboral: Salto 60→90 Días y Acantilado de Prescripción (CT Arts. 168 y 510)
- **Veredicto:** `VÁLIDO CON MATICES`
- **Verificación normativa y jurisprudencial:**
  1. **Art. 168 CT:** Plazo judicial de **60 días hábiles** (sábados hábiles vía Art. 432 CT + Art. 66 CPC), suspensión por reclamo ante la Inspección del Trabajo con tope absoluto de **90 días hábiles** desde la separación, y recargos escalonados de **30%** (Art. 161), **50%** (Art. 159 / sin causal), **80%** (Art. 160) y **100%** (Art. 160 N° 1, 5 o 6 sin motivo plausible) son **exactos** (`data/corpus/207436.json`).
  2. **Art. 510 CT y distinción de la Corte Suprema:** La **Cuarta Sala de la Corte Suprema**, mediante reiterados recursos de unificación de jurisprudencia, ha fijado un criterio claro:
     - **Inc. 1° (2 años):** Aplica a acciones derivadas de **derechos mínimos e irrenunciables establecidos por ley** (v. gr., indemnizaciones legales, feriado, ingreso mínimo, gratificación legal), contados desde que se hicieron exigibles (en prestaciones de término, desde la separación).
     - **Inc. 2° (6 meses):** Aplica únicamente a acciones provenientes de **actos y contratos** (beneficios o remuneraciones de fuente exclusivamente convencional que exceden el piso legal), contados desde el término de los servicios.
     - **Inc. 4° (6 meses):** Regla especial para **horas extraordinarias**, contados desde que debieron pagarse.
     - **Matiz al ejemplo ciudadano:** En `docs/discrepancias-practicas.md`, el caso de *"diferencias de remuneraciones recientes"* solo cae en el acantilado de 6 meses si corresponde a una estipulación puramente contractual (o a horas extras bajo el inc. 4°), pero conserva el plazo de **2 años** si se trata de un mínimo legal irrenunciable.
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** El tope de 90 días del Art. 168, los porcentajes de recargo y la brecha numérica 24 vs. 6 meses en `CodigoTrabajo.lean` y `CasosPracticos.lean`.
  - **Límites:** El modelo formal no distingue si la prestación reclamada tiene fuente **legal irrenunciable** (inc. 1°) o **contractual** (inc. 2°), distinción jurisprudencial decisiva en litigación laboral.

---

### Caso 5: Menores e Incapaces Desprotegidos en lo Comercial vs. Civil (CCom Art. 822 vs CC Arts. 2509/2520)
- **Veredicto:** `REQUIERE CORRECCIÓN` *(en el ejemplo ciudadano; la regla general comparada es válida)*
- **Verificación normativa:**
  1. **Regla general CCom Art. 822 vs. CC Arts. 2509/2520:** El Art. 822 inc. 1° CCom (`data/corpus/1974.json`) establece una prescripción de **4 años** para las obligaciones del Libro II que no tengan plazo especial, y su inc. 2° dispone categóricamente: *"Las prescripciones establecidas en este Código corren contra toda clase de personas"*. En cambio, la prescripción ordinaria civil de **5 años** (Art. 2515 CC) se suspende a favor de menores e incapaces (Art. 2509 N° 1 CC) hasta un tope de **10 años** (Art. 2520 CC). *(Nota técnica: en lo civil, las prescripciones de corto tiempo del Art. 2524 CC tampoco se suspenden).*
  2. **Error en el ejemplo ciudadano:** El texto de `docs/discrepancias-practicas.md` señala: *"Un menor de 10 años hereda un **pagaré** o crédito mercantil regulado por el Libro II del Código de Comercio... **la acción prescribe irremisiblemente a los 4 años**"*. Esto es **incorrecto**: el **pagaré** está regulado por la **Ley N° 18.092** sobre Letra de Cambio y Pagaré, cuyo **Art. 98** (aplicable al pagaré por el Art. 107) fija una prescripción cambiaria de **1 año** desde el vencimiento, no de 4 años bajo el Art. 822 CCom. Debe corregirse el ejemplo sustituyendo "pagaré" por un crédito mercantil ordinario del Libro II sin plazo especial (ej. saldo de precio en compraventa mercantil o transporte).
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** Contrasta correctamente la regla general del Art. 822 CCom (4 años sin suspensión) con los Arts. 2509/2520 CC (5 años con suspensión hasta 10 años).
  - **Límites:** `prescripcionEfectivaIncapazAnios` asume que toda obligación mercantil dura 4 años, omitiendo que el propio Art. 822 inc. 1° exceptúa las obligaciones con plazo especial (como el pagaré de 1 año en Ley 18.092) y que en lo civil existen prescripciones de corto tiempo (Art. 2524 CC) que tampoco se suspenden.

---

### Caso 6: Estado con Ventaja Temporal — Invalidación Administrativa (Ley 19.880 Art. 53) vs. SII (CT Art. 200) y Silencio Fiscal (Arts. 64–65)
- **Veredicto:** `VÁLIDO` *(en `CasosPracticos.lean` y `docs/discrepancias-practicas.md`), pero `REQUIERE CORRECCIÓN` de consistencia en `Ley19880.lean` y `Discordancias.lean`.*
- **Verificación normativa:**
  1. **¿1 año o 2 años en el Art. 53 Ley 19.880?** Verificado tanto en `data/corpus/210676.json` como en BCN oficial: **NO existió error de parseo XML**. El **Art. 4 de la Ley N° 21.850** (Ley para la Reconstrucción Nacional y el Desarrollo Económico y Social, publicada en el DO el 17 de octubre de 2026) modificó el inciso 1° del Art. 53 de la Ley N° 19.880, **reduciendo el plazo de invalidación administrativa de 2 años a 1 año** contado desde la notificación o publicación del acto.
  2. **Inconsistencia interna del repositorio Lean:** Mientras [`CasosPracticos.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/CasosPracticos.lean#L166) usa correctamente `plazoInvalidacionLey19880BCNAnos := 1`, los archivos [`Ley19880.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Leyes/Ley19880.lean#L42-L90) (`s.anosDesdeNotificacion <= 2` y `art53_caduca_despues_de_2_anos`) y [`Discordancias.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/Discordancias.lean#L188-L197) (`tope 2 años`) conservan el texto derogado de 2 años.
  3. **Arts. 64 y 65 (silencio positivo vs. negativo):** Exactos conforme al texto vigente (`210676.json`).
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** Modela con exactitud la asimetría temporal `1 año < 3 años < 6 años` y las condiciones del silencio positivo vs. negativo por afectación del patrimonio fiscal.
  - **Límites:** En la práctica tributaria, la invalidación del SII suele ceder ante procedimientos especiales del Código Tributario (Art. 6° letra B N° 5 CT sobre corrección de vicios o errores manifiestos), y el silencio administrativo del Art. 64 requiere certificación expresa tras 5 días hábiles desde la denuncia.

---

### Caso 7: Brecha Etaria Sexuada en el Código Civil (Arts. 26 y 1447) vs. CT Art. 13 y CPR Art. 19 N° 2
- **Veredicto:** `VÁLIDO`
- **Verificación normativa:**
  - **Art. 26 y Art. 1447 CC:** Confirmado en `data/corpus/172986.json` y BCN: sigue plenamente vigente la definición de impúber como *"el varón que no ha cumplido catorce años y la mujer que no ha cumplido doce"*, lo que determina incapacidad absoluta vs. relativa (Art. 1447 CC) con consecuencias directas en nulidad absoluta vs. relativa, obligaciones naturales (Art. 1470 N° 1 CC) y cauciones.
  - **Reformas y proyectos:** La **Ley N° 21.515** (2022) elevó a 18 años la edad mínima para contraer matrimonio, pero **no modificó el Art. 26 CC**. Existen mociones en trámite (como el **Boletín N° 15.989-07**) para eliminar la distinción sexuada, aún no convertidas en ley.
  - **Art. 13 CT y Art. 19 N° 2 CPR:** El Art. 13 CT (`data/corpus/207436.json`) establece categorías neutras al sexo (`< 14` niño/niña, `14–15` adolescente sin edad para trabajar, `15–17` adolescente con edad para trabajar con autorización, `≥ 18` mayor de edad), contrastando frontalmente con el Art. 26 CC bajo el estándar de igualdad ante la ley del Art. 19 N° 2 CPR.
- **Evaluación de la formalización en Lean 4:**
  - **Qué captura bien:** Captura de forma limpia y verificable la vulneración de `respetaIgualdadSexo (clasificarEdad 13) = false` frente a la neutralidad de `capacidadLaboralArt13`.
  - **Límites:** `capacidadLaboralArt13` agrupa a menores de 15 años en `.prohibidoMenores15`, simplificando la distinción nominal del Art. 13 CT entre `< 14` y `14–15` y omitiendo la excepción artística/cultural del Art. 16 CT.

---

## Recomendaciones Concretas de Corrección en el Repositorio

1. **Para `@lexifina-researcher` ([`docs/discrepancias-practicas.md`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/docs/discrepancias-practicas.md)):**
   - **Caso 1:** Corregir el ejemplo ciudadano para reflejar que, si la pyme pagó **dentro de los 90 días**, el **Art. 124 inc. 3° CT** le amplía a **1 año** el plazo para reclamar ante el TTA (el cierre definitivo ocurre si pagó *después* de 90 días sin reclamar, o si dejó pasar el año). Actualizar también la referencia al interés penal de *"1,5% mensual"* indicando la reforma de la **Ley N° 21.713** (interés diario variable CMF + 3,5%).
   - **Caso 2:** Añadir nota expresa de límites legales (NGA Arts. 4 bis–quinquies CT, retiros desproporcionados Art. 14 A N° 9 / Art. 21 LIR con tasa única de 40%, requisitos efectivos de sociedades de profesionales y Art. 53 LIR).
   - **Caso 4:** Precisar que la prescripción de 6 meses del Art. 510 inc. 2° CT rige para estipulaciones contractuales (y horas extras en inc. 4°), mientras la **Corte Suprema** aplica los 2 años del inc. 1° a derechos mínimos legales irrenunciables.
   - **Caso 5:** Eliminar *"pagaré"* del ejemplo ciudadano (prescribe en **1 año** bajo los Arts. 98 y 107 de la **Ley N° 18.092**, no en 4 años bajo el Art. 822 CCom) y usar un crédito mercantil ordinario del Libro II sin plazo especial.
   - **Caso 6:** Citar expresamente el **Art. 4 de la Ley N° 21.850** (DO 17-oct-2026) como fuente de la reducción de 2 años a 1 año en el Art. 53 Ley 19.880.
2. **Para `@lean-architect`:**
   - **Caso 1 (`CasosPracticos.lean`):** Alinear `ventanaContribuyenteEfectivaDias` con `plazoReclamoAmpliadoDias` (`365`) ya existente en [`CodigoTributario.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Codigos/CodigoTributario.lean#L99) (distinguiendo si hubo pago oportuno dentro de 90 días o pago tardío) y evitar restar/dividir días hábiles judiciales (`90`) contra días corridos (`1095`/`2190`) sin conversión de calendario.
   - **Caso 6 (`Ley19880.lean` y `Discordancias.lean`):** Actualizar [`Ley19880.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Leyes/Ley19880.lean#L54-L90) (`s.anosDesdeNotificacion <= 1` y renombrar `art53_caduca_despues_de_1_ano`) y [`Discordancias.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/Discordancias.lean#L188-L197) (de `2 años` a `1 año`, ajustando el ejemplo del Caso 9 al año 2) para eliminar la contradicción con `CasosPracticos.lean` y con la Ley N° 21.850.
