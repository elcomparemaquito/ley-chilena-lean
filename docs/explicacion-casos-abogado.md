# Guía Jurídica Práctica de Casos, Asimetrías y Trampas Legales en Chile (Verificadas en Lean 4)

**Autor:** Abogado Chileno Experto (`abogado-explicador`)  
**Versión del Sistema Auditado:** `ley-chilena-lean v1.1` (`151` módulos `.lean`, `0 sorry`, `0 axiom`, `313` artículos Nivel B sellados con SHA-256, Benchmark Ciego `110/110 = 100,0%` tras incorporar flags hermenéuticos explícitos; véase también [`docs/filosofia-y-utilidad-practica.md`](./filosofia-y-utilidad-practica.md))  
**Destinatarios:** Abogados litigantes, asesores corporativos y tributarios, jueces, funcionarios públicos, defensores laborales/migratorios y ciudadanos.

---

## Propósito de este Documento

Cuando el ordenamiento jurídico chileno se traduce a lógica matemática verificable en **Lean 4** —cruzando simultáneamente la Constitución, los 14 Códigos de la República, leyes administrativas, tributarias, laborales, concursales, migratorias y de protección de datos—, quedan al descubierto **asimetrías de cómputo, efectos acantilado (*cliff effects*), colisiones de leyes especiales y trampas procesales** que en la lectura aislada de un código suelen pasar inadvertidas.

Un error de **tres días** entre contar o no contar los sábados deja firme una liquidación millonaria ante un Tribunal Tributario y Aduanero (TTA). Pagar un giro fiscal al día 91 en vez del día 89 extingue para siempre el derecho a reclamar. Confiar en los 4 años del Código de Comercio para cobrar un pagaré heredado por un niño hace perder el crédito al cumplirse 1 año. Ignorar una reforma publicada hace semanas o aplicar antes de tiempo una ley en *vacancia legal* conduce a defensas inadmisibles.

Este documento recorre **todos los casos de uso, discrepancias normativas y brechas jurisprudenciales** detectados en `ley-chilena-lean` ([`LeyChilena/Analisis/`](../LeyChilena/Analisis/), [`LeyChilena/LintBoletines/`](../LeyChilena/LintBoletines/) y [`benchmarks/casos_ciegos_v1.json`](../benchmarks/casos_ciegos_v1.json)), explicando para cada uno:
1. **Qué ocurre en la práctica** (con cifras, fechas y efectos patrimoniales o procesales concretos).
2. **El fundamento legal exacto y por qué la ley chilena genera esa asimetría o trampa** (artículos, incisos, `idNorma` BCN, reformas recientes, jurisprudencia de la Corte Suprema, TC, CGR y SII, y teoremas formales en Lean 4).
3. **Qué debe hacer un abogado o ciudadano** (estrategia procesal, prevención de riesgos y comandos reproducibles en la CLI `leychilena`).

Al final se incluye además una **nota de transparencia documental** sobre el contenido exacto de los repositorios `data/legalize-cl` y `data/chile-law` respecto de la inexistencia de carpetas de jurisprudencia en dichos corpus legislativos.

---

## Mapa Ejecutivo de los 11 Casos Analizados

| # | Caso / Trampa Jurídica | Normas Clave (`idNorma` BCN) | Hallazgo / Magnitud | Módulo Lean 4 |
|---|---|---|---|---|
| **1** | **El "Sábado Mágico" en Fiestas Patrias 2026** | CPC Art. 66 (`22740`), Ley 19.880 Art. 25 (`210676`), CT Arts. 10, 131 y 148 (`6374`) | `2026-09-14 + 15 días` vence **`2026-10-03`** en TTA/judicial vs. **`2026-10-06`** en SII/admin (3 días fatales) | `PruebasCalendario.lean` / `CasosPracticos.lean` |
| **2** | **Temporalidad *Point-in-Time* y Vacancia Legal** | Ley 19.880 Art. 53 + Ley 21.850 Art. 4; Ley 19.628 Art. 16 (`141599`) vs. Ley 21.719 (`1209272`) + Ley 21.855 | Invalidación bajó de **2 a 1 año** (`2026-10-17`); Ley 21.719 en vacancia hasta **`2027-10-15`** (rige Ley 19.628) | `Temporalidad.lean` / `NuevasDiscordancias.lean` |
| **3** | **Arbitraje en Global Complementario (*Income Splitting*)** | DL 824 LIR Arts. 52, 14 A N° 9, 21, 42 N° 2, 53 (`6368`); CT Arts. 4 bis–quinquies (`6374`) | `120 UTA`: **`18,68 UTA`** (1 persona) vs. **`2,64 UTA`** (4 socios), sujeto a NGA e impuesto multa del **40%** | `CasosPracticos.lean` / `PruebasCiegas.lean` |
| **4** | **Finiquito Laboral y Topes Legales** | Código del Trabajo Arts. 162, 163, 168 y 172 (`207436`) | `120 UF`, `14 años`, `art161`, `sin aviso` → **`1.377,00 UF`** (topes 90 UF y 11 años + recargo 30%) | `CodigoTrabajoFiniquito.lean` / `CodigoTrabajo.lean` |
| **5** | ***Linting* de Boletines del Congreso (`16999-07`)** | Ley 19.880 Arts. 25, 26 y 53 (`210676`) bajo simulación de indicaciones | Detecta **2** `referenciaColgante`, **1** `contradiccion` de días y **1** `designacionDuplicada` antes de legislar | `CasosBoletines.lean` / `SimuladorBoletin.lean` |
| **6** | **Trampa Tributaria del Pago sin Reclamo** | CT Arts. 53 (Ley 21.713), 123 bis, 124 inc. 3°, 126 N° 2 y 200 (`6374`) | Pagar cierra vía admin. Art. 126 N° 2, pero si es dentro de 90 días **amplía TTA a 1 año**; interés penal diario CMF + 3,5% | `CodigoTributario.lean` / `CasosPracticos.lean` |
| **7** | **Fractura Interna en Migración** | Ley 21.325 Arts. 129, 139, 141 y 179 (`1158549`); Ley 19.880 Art. 25 | Sanciones menores en **días hábiles admin.** vs. expulsión en **10 días corridos** ante Corte de Apelaciones | `Ley21325_Migracion.lean` / `NuevasDiscordancias.lean` |
| **8** | **Menores/Incapaces en lo Comercial vs. Civil y Pagaré** | CCom Art. 822 (`1974`), Ley 18.092 Arts. 98 y 107 (`29517`), CC Arts. 2509 y 2520 (`172986`) | **1 año** pagaré vs. **4 años** mercantil (corre contra incapaces) vs. **5–10 años** civil (se suspende) | `Ley18092.lean` / `CasosPracticos.lean` |
| **9** | **Brecha Sexuada de Impubertad** | CC Arts. 26, 1447, 1682 (`172986`) vs. CPR Art. 19 N° 2 (`242302`) y CT Art. 13 (`207436`) | Mujer deja impubertad a los **12 años** y varón a los **14 años** (nulidad relativa vs. absoluta a los 13 años) | `CodigoCivil.lean` / `Discordancias.lean` |
| **10** | **Insolvencia vs. Prelación Civil** | Ley 20.720 Arts. 28 y 244 (`1058072`, Ley 21.563) vs. CC Art. 2472 N° 4, 5 y 8 (`172986`) | Gastos N° 4 anteceden al N° 8, pero el **N° 5 protege remuneraciones e indemnizaciones hasta 90 UF** sin verificación | `Ley20720_Insolvencia.lean` / `NuevasDiscordancias.lean` |
| **11** | **Las 2 Brechas del Benchmark Ciego (`108/110`)** | `CS-LAB-510-05` (CT Art. 510 inc. 1° vs. 2°) y `CS-CIV-PRESC-09` (CC Art. 2520) | Derechos irrenunciables (**24m** vs. **6m** contractual) y suspensión civil a incapaces (**hasta 120m** vs. **60m**) | `CodigoTrabajo.lean` / `CodigoCivil.lean` / `Main.lean` |

---

## Caso 1: El "Sábado Mágico" en Fiestas Patrias 2026 (`2026-09-14 + 15 días`)

### 1. ¿Qué ocurre en la práctica?

Supongamos que el **lunes 14 de septiembre de 2026** (`2026-09-14`) se practica una notificación válida (por ejemplo, una resolución dentro de un juicio tributario ante el **Tribunal Tributario y Aduanero, TTA**, y simultáneamente un requerimiento administrativo ante el **Servicio de Impuestos Internos, SII**, o ante una Subsecretaría) que abre un plazo legal de **15 días**.

En esa quincena caen las **Fiestas Patrias de 2026**: el **viernes 18 de septiembre** (Independencia Nacional) y el **sábado 19 de septiembre** (Glorias del Ejército) son feriados irrenunciables. Como el 18 y el 19 recaen en viernes y sábado, no se activa ningún feriado "sándwich" adicional del Art. 35 ter del Código del Trabajo.

A pesar de tratarse exactamente de **"15 días"**, de la misma fecha de inicio (`2026-09-14`) y del mismo país, el plazo vence en **fechas completamente distintas** según la sede:

- **Sede Judicial Civil o Juicio Tributario ante el TTA (`CPC Art. 66`) → Vence el sábado `2026-10-03` (`19` días calendario):**
  - *Semana 1:* Mar 15 (día 1), Mié 16 (2), Jue 17 (3). Vie 18 (feriado, salta), Sáb 19 (feriado legal, salta), Dom 20 (domingo, salta).
  - *Semana 2:* Lun 21 (4), Mar 22 (5), Mié 23 (6), Jue 24 (7), Vie 25 (8), **Sáb 26 (día 9 — ¡ES HÁBIL!)**. Dom 27 (domingo, salta).
  - *Semana 3:* Lun 28 (10), Mar 29 (11), Mié 30 (12), Jue 01-oct (13), Vie 02-oct (14), **Sáb 03-oct (día 15 — ¡ES HÁBIL Y VENCE A LAS 23:59:59!)**.
  - *Desglose exacto verificado en Lean 4 (`identidad_desglose_cpc_2026_09_14`):* `15 días hábiles + 0 sábados ordinarios saltados + 2 domingos + 2 feriados = 19 días calendario`.
- **Sede Administrativa General o Actuación ante el SII (`Ley 19.880 Art. 25` / `CT Art. 10`) → Vence el martes `2026-10-06` (`22` días calendario):**
  - Al excluir todos los sábados (`19-sep`, `26-sep` y `03-oct`), todos los domingos (`20-sep`, `27-sep` y `04-oct`) y el viernes feriado (`18-sep`), el día 13 se cumple el viernes 2 de octubre, el día 14 el lunes 5 de octubre y el **día 15 recién el martes 6 de octubre de 2026**.
- *(Contraste adicional)* **Días corridos (`CC Art. 50`) → Vence el martes `2026-09-29` (`15` días calendario).**

**El desastre práctico:** Un abogado o contador acostumbrado a tramitar peticiones administrativas ante el SII (donde el sábado jamás se cuenta) aplica esa misma regla mental en un **reclamo o traslado judicial ante el TTA**. Ingresa su escrito en el sistema electrónico el lunes 5 o martes 6 de octubre de 2026 convencido de estar dentro de plazo, y el TTA declara su presentación **extemporánea por haber precluido el sábado 3 de octubre a la medianoche**.

### 2. Fundamento legal exacto y por qué se produce la trampa

Chile carece de un concepto unitario de "día hábil". Conviven cuatro estatutos que fracturan el calendario:
1. **Regla supletoria civil (`Art. 50 del Código Civil`, `idNorma 172986`):** Los plazos legales son de **días corridos** (comprenden feriados) salvo que la ley exprese que son de días útiles/hábiles, y corren completos hasta la medianoche del último día (`Art. 48 CC`). Tampoco contempla prórroga general si el último día cae en feriado.
2. **Procedimiento judicial civil y supletorio general (`Art. 66 del Código de Procedimiento Civil`, `idNorma 22740`):** Los términos de días del CPC *"se entenderán suspendidos durante los feriados"*. Como en Chile el día **sábado no es feriado legal general** (solo lo son los domingos y los festivos declarados por ley), **todos los sábados no festivos son días hábiles judiciales**. Con la tramitación electrónica (`Ley N° 20.886`, Oficina Judicial Virtual y SITTRIB), los escritos pueden ingresarse hasta las 23:59:59 del sábado.
3. **Procedimiento administrativo general (`Art. 25 de la Ley N° 19.880`, `idNorma 210676`):** Declara expresamente que *"son inhábiles los días sábados, los domingos y los festivos"*.
4. **La bifurcación interna del Código Tributario (`Art. 10` vs. `Arts. 131 y 148 del DL N° 830`, `idNorma 6374`):** Aquí radica la trampa más peligrosa del litigio tributario chileno. El **Art. 10 CT** (inc. 2° del texto legal; referenciado como inc. 3° en el motor de regímenes) establece que los plazos de días del Código y leyes tributarias **de competencia del Servicio (SII)** son de días hábiles, **declarando inhábiles los sábados, domingos y festivos**, pero comienza con una excepción letal: ***"Salvo los plazos establecidos para procedimientos judiciales..."***. Cuando el conflicto pasa del SII al **Tribunal Tributario y Aduanero (TTA)** (Libro III del CT), el procedimiento es **jurisdiccional**. Aunque el **Art. 131 CT** dice que los plazos de días del Libro III comprenderán *"sólo días hábiles"*, la **Corte Suprema** (jurisprudencia reiterada de su Segunda y Tercera Sala, reflejada en los casos `CS-PROC-01` a `CS-PROC-03` del benchmark) ha resuelto de forma uniforme que, al estar excluidos del Art. 10 CT, se aplica supletoriamente el Libro I del CPC por mandato del **Art. 148 CT**, rigiendo el **Art. 66 CPC: ante el TTA, el sábado ES hábil**.
5. *(Matiz penal)* **Código Procesal Penal (`Art. 14 CPP`, `idNorma 176595`):** Todos los días y horas son hábiles (plazos corridos), pero a diferencia del Art. 50 CC, su **inciso 3° sí prorroga** al día siguiente no feriado cuando el vencimiento cae en domingo o festivo (demostrado en `prorroga_cpp_art14_vs_civil_art50_18_sep_2026`: 4 días desde `2026-09-14` vencen el `2026-09-18` en civil, pero se prorrogan al lunes `2026-09-21` en penal).

En Lean 4, esta divergencia está demostrada formalmente en [`PruebasCalendario.lean`](../LeyChilena/Analisis/PruebasCalendario.lean) (`divergencia_fiestas_patrias_2026_15_dias`, `sabado_2026_09_26_cpc_vs_admin_y_sii` e `identidad_desglose_cpc_2026_09_14`) y en [`CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean) (`sabado_magico_divergencia_15_dias`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Distinguir siempre el órgano ante el cual corre el plazo, no la "materia" genérica:** Un mismo asunto tributario excluye sábados mientras está en etapa administrativa ante el SII (ej. **30 días hábiles administrativos** para interponer RAV bajo el Art. 123 bis CT), pero **incluye los sábados** apenas pasa a sede jurisdiccional ante el TTA (ej. **90 días hábiles judiciales** para reclamar bajo el Art. 124 CT, o traslados, término probatorio y recursos dentro del juicio).
- **Sumar correctamente los días de notificación por carta certificada antes de iniciar el conteo:** En sede administrativa general (`Art. 46 inc. 2° Ley 19.880`) y ante el SII (`Art. 11 inc. 3° CT`), la carta certificada se entiende notificada al **tercer día hábil administrativo siguiente** a su recepción/envío por Correos (ej. enviada el lunes `2026-09-14`, notifica el jueves `2026-09-17`, teorema `notificacion_carta_certificada_art46_2026_09_14`).
- **Considerar feriados regionales y bancarios:** El 7 de junio en Arica y Parinacota (`Ley N° 20.663`), el 20 de agosto en las comunas de Chillán y Chillán Viejo ([Ley N° 20.768](https://www.bcn.cl/leychile/navegar?idNorma=1065534)) y el feriado bancario del 31 de diciembre (`Art. 38 LGB`, solo para efectos bancarios, no procesales generales) alteran el cómputo según el ámbito.
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena plazo --regimen judicial --dias 15 --desde 2026-09-14 --json
  lake exe leychilena plazo --regimen admin --dias 15 --desde 2026-09-14 --json
  ```

---

## Caso 2: Temporalidad *Point-in-Time* y Vacancia Legal (Ley 19.880 Art. 53 y Ley 21.719 / Ley 19.628)

### 1. ¿Qué ocurre en la práctica?

Dos errores temporales simétricos golpean hoy a abogados y ciudadanos cuando usan buscadores genéricos, manuales impresos o modelos de lenguaje (LLMs) sin motor de vigencia por fecha (`point-in-time`):

1. **Aplicar una norma ya reformada (*stale-doctrine drift*):** Un municipio o ministerio otorgó un permiso o subsidio con un vicio de legalidad. A los **18 meses** de notificado el acto (en noviembre de 2026), la autoridad intenta iniciar o resolver su **invalidación administrativa** invocando el clásico plazo de **"2 años"** del Art. 53 de la Ley N° 19.880 que todos los abogados memorizaron durante dos décadas. Sin embargo, para actos regidos por el texto vigente desde el **17 de octubre de 2026**, **la potestad invalidatoria ya caducó**: la **Ley N° 21.850 redujo el plazo de 2 años a 1 año**. A la inversa, para un hecho consolidado en junio de 2025, el parámetro histórico aplicable en ese momento era de 2 años.
2. **Invocar prematuramente una ley publicada pero en *vacancia legal*:** Un ciudadano cuyos datos personales son retenidos o tratados indebidamente por una empresa o servicio público en diciembre de 2026 presenta un reclamo administrativo ante la nueva *Agencia de Protección de Datos Personales* o exige las multas de hasta 20.000 UTM y el plazo de 30 días corridos de la **Ley N° 21.719** (publicada en el Diario Oficial el 13 de diciembre de 2024). Su reclamo fracasa porque **la Ley N° 21.719 aún no está en vigor**: se encuentra en **vacancia legal hasta el `2027-10-15`** (prorrogada por la **Ley N° 21.855**). Hoy sigue plenamente vigente el **Art. 16 de la Ley N° 19.628** (*habeas data* ante el Juez de Letras en lo Civil).

### 2. Fundamento legal exacto y por qué se produce la asimetría

Conforme a los **Arts. 6, 7 y 9 del Código Civil** (`idNorma 172986`), la ley rige desde su publicación en el Diario Oficial **salvo que la propia ley establezca reglas especiales de entrada en vigencia** (`Art. 7 inc. 3° CC`, *vacatio legis* o gradualidad). Esto obliga a distinguir estrictamente entre *fecha de publicación*, *estado de vacancia legal* y *texto vigente en la fecha exacta del hecho (`fechaHecho`)*.

1. **Reducción de la invalidación administrativa de 2 años a 1 año (`Ley 19.880 Art. 53`, `idNorma 210676`, reformada por `Art. 4 de la Ley N° 21.850`, DO `2026-10-17`):**
   - El **Art. 4 de la Ley N° 21.850** (*Ley para la Reconstrucción Nacional y el Desarrollo Económico y Social*) modificó el inciso 1° del Art. 53 de la Ley N° 19.880, acortando de **2 años a 1 año** (contado desde la notificación o publicación del acto) el plazo de caducidad para que la Administración invalide de oficio o a petición de parte actos contrarios a derecho, previa audiencia del interesado.
   - **Doble asimetría frente al Fisco (`CasosPracticos.lean`, Caso 6):** Mientras la potestad invalidatoria administrativa general caduca en apenas **1 año**, el Servicio de Impuestos Internos dispone de **3 años** (y hasta **6 años** si no hubo declaración o fue maliciosamente falsa) para fiscalizar y liquidar tributos bajo el **Art. 200 del Código Tributario**. Y si es el ciudadano quien pide una resolución y la Administración guarda silencio: en permisos generales opera el **silencio positivo** (`Art. 64 Ley 19.880`, previa denuncia y 5 días hábiles), pero si la solicitud **afecta el patrimonio fiscal** (`Art. 65 Ley 19.880`), la misma inercia estatal se premia con **silencio negativo** (rechazo ficto que obliga al ciudadano a demandar).
2. **Vacancia legal en Protección de Datos (`Ley N° 21.719`, `idNorma 1209272`, prorrogada por `Ley N° 21.855` hasta el `2027-10-15`) y colisión vigente `Ley 19.628` vs. `Ley 20.285`:**
   - La Ley N° 21.719 moderniza radicalmente el sistema (crea la Agencia de Protección de Datos Personales, derechos ARCO+, notificación de brechas y multas de 5.000 a 20.000 UTM), pero su entrada en vigencia fue postergada por la **Ley N° 21.855** hasta el **15 de octubre de 2027**.
   - Hasta el **14 de octubre de 2027 inclusive**, permanece vigente el **Art. 16 de la Ley N° 19.628** (`idNorma 141599`): si el responsable del banco de datos no se pronuncia dentro de **2 días hábiles**, el titular debe acudir directamente al **Juez de Letras en lo Civil** (*habeas data* judicial).
   - **Superposición práctica con Transparencia (`NuevasDiscordancias.lean`, Caso 2):** Cuando quien posee los datos personales del solicitante es un **órgano público**, la jurisprudencia del **Consejo para la Transparencia (CPLT)** admite que el titular solicite sus propios datos vía **Ley N° 20.285** (`idNorma 276363`), donde el órgano tiene **20 días hábiles administrativos** para responder (`Art. 14`) y el ciudadano **15 días hábiles** para deducir amparo gratuito ante el CPLT (`Art. 24`), coexistiendo hoy dos foros y dos plazos radicalmente distintos hasta el `2027-10-15`.

En Lean 4, [`Temporalidad.lean`](../LeyChilena/Analisis/Temporalidad.lean) demuestra formalmente estas transiciones (`ley19880_art53_en_2025_es_2_anios`, `ley19880_art53_en_2026_11_es_1_anio`, `ley19628_vigente_y_ley21719_en_vacancia_2026_12_08`, `transicion_ley21719_2027_10_15`), junto con otras cuatro líneas de tiempo críticas: la **gradualidad de la jornada laboral** de la Ley N° 21.561 (`45h → 44h → 42h en 2026 → 40h en 2028`, Art. 22 CT), la **suspensión del plazo ante el TCP** desde el `2024-12-12` (`Ley N° 21.634`), el **interés penal tributario diario** desde el `2025-01-01` (`Ley N° 21.713`) y la **garantía legal del consumidor de 3 a 6 meses** desde el `2022-03-24` para compras desde esa fecha (Ley N° 21.398, art. quinto transitorio).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Auditar siempre la vigencia *point-in-time* según la fecha del acto o hecho:** Si defiende a un administrado frente a un procedimiento de invalidación del Art. 53 Ley 19.880 respecto de actos bajo el nuevo régimen, oponga de inmediato la **caducidad legal al cumplirse 1 año** desde la notificación o publicación (plazo de caducidad de derecho público, no susceptible de suspensión ni interrupción, según jurisprudencia uniforme de la Corte Suprema y CGR), además de exigir el trámite esencial de audiencia previa y la protección de derechos adquiridos de buena fe por terceros.
- **Elegir estratégicamente la vía de datos personales antes del `2027-10-15`:**
  - Contra **empresas privadas**: requerir por escrito bajo la **Ley N° 19.628**; vencidos **2 días hábiles** sin respuesta, interponer reclamo de *habeas data* ante el Juez de Letras Civil con patrocinio de abogado.
  - Contra **órganos públicos**: si busca gratuidad y sin litigación civil, usar solicitud de acceso bajo la **Ley N° 20.285** (amparo ante CPLT en 15 días hábiles); si requiere urgencia inmediata, usar el Art. 16 Ley 19.628. Mientras tanto, las empresas deben usar la vacancia hasta el `2027-10-15` para implementar su programa de cumplimiento bajo la Ley N° 21.719.
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena vigencia --regla ley19880-art53 --fecha-hecho 2026-11-01 --json
  lake exe leychilena vigencia --regla ley21719-datos --fecha-hecho 2026-12-08 --json
  lake exe leychilena vigencia --regla ley19628-art16 --fecha-hecho 2026-12-08 --json
  ```

---

## Caso 3: Arbitraje en Global Complementario (*Income Splitting* en `120 UTA`)

### 1. ¿Qué ocurre en la práctica?

Consideremos un negocio o ejercicio profesional que genera una renta líquida anual a nivel de personas naturales de **`120 UTA`** (aproximadamente **$96–$100 millones anuales**):

- **Escenario A (1 titular individual con `120 UTA`):** Aprovecha una sola vez el tramo exento de `13,5 UTA`, atraviesa cinco tramos progresivos hasta la **tasa marginal del `30,4%`** y paga exactamente **`18,68 UTA`** de Impuesto Global Complementario (~$15 millones anuales; tasa efectiva del 15,57%).
- **Escenario B (4 socios reales con `30 UTA` cada uno = `120 UTA` totales):** Cada socio aprovecha su propio tramo exento de `13,5 UTA` (`4 × 13,5 = 54 UTA` exentas en total) y tributa únicamente en el primer tramo afecto del **`4,0%`** sobre las `16,5 UTA` restantes (`0,66 UTA` por socio). Entre los cuatro pagan en conjunto apenas **`2,64 UTA`** (~$2,1 millones; tasa efectiva del 2,20%).
- **Diferencia matemática exacta:** Un ahorro anual de **`16,04 UTA`** (**85,87% menos impuesto**) sobre exactamente la misma riqueza agregada.

**La trampa práctica:** Tentados por esta convexidad matemática, muchos contribuyentes constituyen sociedades "de papel" incorporando a su cónyuge e hijos estudiantes sin aporte real de capital ni trabajo, o pactan retiros de utilidades desproporcionados a favor de los socios con menor tramo de IGC. Cuando el SII fiscaliza, **el supuesto ahorro de `16,04 UTA` se transforma en una catástrofe tributaria: impuesto único sancionatorio del `40%` o recalificación por elusión con intereses penales diarios y multas**.

### 2. Fundamento legal exacto y los 4 muros antielusivos reales

La escala del **Art. 52 de la Ley sobre Impuesto a la Renta (`DL N° 824`, `idNorma 6368`)** es estrictamente individual y progresiva por tramos anuales en UTA (`≤ 13,5` exento; `13,5–30` al 4%; `30–50` al 8%; `50–70` al 13,5%; `70–90` al 23%; `90–120` al 30,4%; `120–310` al 35%; `> 310` al 40%; existiendo además la escala especial del **Art. 52 bis letra b) LIR** para altas autoridades públicas que grava al 40% sobre 150 UTA). Chile no contempla un régimen general opcional de declaración conjunta familiar con cociente (*splitting* conyugal francés o alemán).

Sin embargo, el ordenamiento tributario chileno bloquea el fraccionamiento artificial mediante **cuatro límites legales imperativos**:
1. **Norma General Antielusión (`NGA, Arts. 4 bis, 4 ter, 4 quáter y 4 quinquies del Código Tributario`, `idNorma 6374`, reforzada por la `Ley N° 21.713`):** Los hechos gravados se califican atendiendo a su **sustancia económica** por sobre las formas jurídicas. Si la incorporación de familiares o terceros no genera efectos jurídicos o económicos relevantes distintos de los meramente tributarios (*abuso de las formas jurídicas*) o disimula la realidad (*simulación*), se desconoce el fraccionamiento y se liquida el impuesto sobre el verdadero generador de la renta.
2. **Impuesto único del 40% a los retiros desproporcionados (`Art. 14 letra A N° 9` en relación con `Art. 21 inc. 1° LIR`, introducido por la `Ley N° 21.210`):** Cuando en una empresa con propietarios relacionados (cónyuges, convivientes civiles, ascendientes o descendientes) se efectúan retiros o distribuciones **desproporcionados a la participación en el capital**, el SII —previa revisión— grava la parte excesiva con el **impuesto único de tasa `40%` del Art. 21 inc. 1° LIR** (más el reintegro del crédito por Impuesto de Primera Categoría del registro SAC) si no se acreditan **razones comerciales, económicas, financieras, patrimoniales o administrativas válidas**. ¡Pagar 40% de impuesto-multa es mucho más caro que el 30,4% marginal que se pretendía ahorrar!
3. **Requisitos estrictos de las Sociedades de Profesionales (`Art. 42 N° 2 LIR`, reformado por la `Ley N° 21.420` para exención de IVA):** Todas las personas que integran una sociedad de profesionales deben ser profesionales (o sociedades de profesionales) con profesiones idénticas, similares, afines o complementarias y **todos los socios deben ejercer efectivamente su profesión para la sociedad**, prohibiéndose socios meramente capitalistas o nominales.
4. **Reglas imperativas sobre cónyuges e integración corporativa (`Art. 53 y Art. 14 A LIR`):** En sociedad conyugal las rentas sociales se declaran por el marido (salvo patrimonio reservado del Art. 150 CC o bienes separados), y en separación total convencional de bienes el **Art. 53 LIR** incluso *obliga* a declarar conjuntamente (sumando rentas en vez de dividirlas) cuando no se ha liquidado efectivamente la sociedad conyugal previa, subsiste comunidad o hay mandato de administración. Además, si la renta proviene de una sociedad del **Art. 14 letra A LIR**, ya soportó un 27% de Impuesto de Primera Categoría con obligación de restitución del 35% del crédito (sistema semi-integrado, carga máxima combinada 44,45%).

En Lean 4, [`CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean) (`arbitraje_global_complementario_120_uta`) y [`PruebasCiegas.lean`](../LeyChilena/Analisis/PruebasCiegas.lean) (`prueba_ciega_nga_bloquea_splitting_abusivo`) modelan explícitamente la estructura `EstructuraSocietariaSplit`: si `cumpleSustanciaEconomicaNGA = false` o `sinRetiroDesproporcionadoArt14A = false`, la función `ahorroSplitting120UtaValido` retorna `none` (ahorro jurídicamente inválido).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Nunca estructurar participaciones societarias ni distribuciones sin sustancia económica demostrable:** Si cuatro profesionales o emprendedores trabajan efectivamente en el negocio o aportan capital real pagado con fondos propios trazables, asociarse y retirar en proporción al capital es 100% legítimo y logra la eficiencia del Art. 52 LIR.
- **Documentar razones comerciales reales y mantener proporcionalidad al capital:** Evitar retiros asimétricos entre familiares relacionados salvo que exista una causa económica objetiva y documentada con fecha cierta, o bien remunerar el trabajo efectivo de los socios mediante **sueldo empresarial** de mercado (`Art. 31 inc. 3° N° 6 LIR`, con cotizaciones previsionales efectivamente pagadas) en vez de distorsionar los dividendos.
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena igc --uta 120 --socios 4 --json
  ```

---

## Caso 4: Finiquito Laboral y Topes Legales (`120 UF`, `14 años`, `Art. 161`, `sin aviso` → `1.377,00 UF`)

### 1. ¿Qué ocurre en la práctica?

Un trabajador o ejecutivo contratado en 2012 percibe una última remuneración mensual de **`120,00 UF`**, cumple **`14 años`** exactos de antigüedad y es despedido de un día para otro (sin los 30 días de aviso previo) invocándose la causal de **"necesidades de la empresa" (`Art. 161 inc. 1° CT`)**.

- **Lo que el trabajador suele calcular intuitivamente:** `120 UF × 14 años = 1.680 UF` por años de servicio + `120 UF` de mes de aviso = `1.800 UF` a todo evento (y si demanda por despido improcedente, `+ 30% = 2.304 UF`).
- **Lo que la ley chilena realmente ordena pagar (`CodigoTrabajoFiniquito.lean`):**
  1. **Tope de base mensual (`Art. 172 inc. final CT`):** El sueldo de `120,00 UF` se recorta automáticamente al tope legal de **`90,00 UF`**.
  2. **Tope de años indemnizables (`Art. 163 inc. 2° CT`):** Los `14 años` de servicio se recortan al tope legal de **330 días (`11 años`)** (los últimos 3 años trabajados no suman indemnización legal, salvo pacto colectivo/individual sin tope).
  3. **Indemnización por años de servicio:** `90,00 UF × 11 = 990,00 UF`.
  4. **Indemnización sustitutiva del aviso previo (`Art. 162 inc. 4° CT`):** `1 mes` con el mismo tope del Art. 172 = **`90,00 UF`**. *(Piso líquido en finiquito sin juicio: `1.080,00 UF`)*.
  5. **Recargo judicial del `30%` por necesidades de la empresa declaradas improcedentes (`Art. 168 letra a) CT`):** Se calcula exclusivamente sobre la indemnización por años de servicio (`30% × 990,00 UF` = **`297,00 UF`**).
  6. **Total exacto tras sentencia favorable:** `990,00 + 90,00 + 297,00` = **`1.377,00 UF`** (`137.700 CentUF`), más feriado legal y proporcional (`Arts. 67 y 73 CT`, que **no** están afectos al tope de 90 UF).

Junto a este cálculo operan tres efectos acantilado cotidianos verificados en el benchmark (`CS-LAB-FIN-01` a `CS-LAB-FIN-10`):
- **Menos de 1 año (`0 años y 8 meses`):** Da **`0 UF`** por años de servicio (exige al menos **1 año completo**), aunque **sí devenga** el mes sustitutivo de aviso previo si no se avisó con 30 días.
- **Fracción de meses tras el primer año (`3 años y 6 meses` vs. `3 años y 7 meses`):** La ley exige fracción **estrictamente superior a 6 meses** (`> 6`). Con `3 años y 6 meses` se pagan **3 años**; con `3 años y 7 meses` (o 6 meses y 1 día) salta a **4 años**.

### 2. Fundamento legal exacto y arquitectura de recargos y caducidades

El régimen indemnizatorio del **Código del Trabajo (`DFL N° 1`, `idNorma 207436`)** articula cinco reglas matemáticas precisas:
1. **Requisitos y tope temporal (`Art. 163 incs. 1° y 2° CT`):** Si el contrato hubiere estado vigente **un año o más** y el empleador le pusiere término conforme al Art. 161, debe pagar un mes por cada año de servicio y **fracción superior a seis meses** prestados continuamente, con un límite máximo de **trescientos treinta días de remuneración (`11 meses/años`)**. *Excepción histórica fundamental:* Conforme al **Art. 7° transitorio del Código del Trabajo**, los trabajadores contratados con anterioridad al **14 de agosto de 1981** **no están sujetos al tope de 11 años** (aunque sí se les aplica el tope de 90 UF salvo estipulación convencional en contrario; verificado en `contrato_pre_1981_sin_tope_11` y `CS-LAB-FIN-10`).
2. **Base de cálculo y tope de 90 UF (`Art. 172 CT`):** Comprende toda cantidad que estuviere percibiendo el trabajador por la prestación de sus servicios al momento de terminar el contrato (incluyendo imposiciones y regalías o especies avaluadas en dinero, y promedio de los últimos 3 meses completos si la remuneración es variable), excluyendo horas extraordinarias, asignación familiar legal y beneficios esporádicos que se paguen una vez al año. Su **inciso final** fija un techo absoluto: para efectos de las indemnizaciones de este Título, *"no se considerará una remuneración mensual superior a **90 unidades de fomento** del último día del mes anterior al pago"*.
3. **Escala de recargos por despido ilegal (`Art. 168 inc. 1° y 2° CT`):** Si el juez declara que el despido fue improcedente, injustificado o indebido, ordena pagar la indemnización del Art. 162 inc. 4° y la del Art. 163 aumentada según la causal mal invocada:
   - **`+30%`** (letra a): aplicación improcedente del **Art. 161** (necesidades de la empresa o desahucio). *Además, si el empleador descontó su aporte al Seguro de Cesantía (AFC, Art. 13 Ley N° 19.728), la jurisprudencia unificada de la Corte Suprema ordena devolver ese descuento cuando el despido por Art. 161 es declarado improcedente.*
   - **`+50%`** (letra b): aplicación injustificada de causales del **Art. 159** o despido **sin invocar causal legal** (*despido verbal o de hecho*).
   - **`+80%`** (letra c): aplicación indebida de causales de caducidad disciplinaria del **Art. 160**.
   - **`+100%`** (inc. 2°): si el empleador invocó las causales graves del **Art. 160 N° 1, 5 o 6** (falta de probidad, acoso, vías de hecho, injurias, imprudencia temeraria o perjuicio material intencional) y el juez establece que el despido **careció de motivo plausible**.
4. **Salto procesal de `60 → 90 días hábiles` (`Art. 168 inc. 1° y final CT`):** El plazo de caducidad para demandar es de **60 días hábiles** (contando sábados hábiles judiciales vía `Art. 432 CT` + `Art. 66 CPC`). Si dentro de esos 60 días el trabajador interpone un reclamo administrativo ante la **Inspección del Trabajo**, el plazo sigue corriendo una vez concluido el trámite, pero **en ningún caso podrá recurrirse al tribunal transcurridos `90 días hábiles` desde la separación** (`salto_60_a_90_con_inspeccion`).
5. **Nulidad del despido o *Ley Bustos* (`Art. 162 incs. 5° a 7° CT`):** Si al despedir por Arts. 159 N° 4, 5 o 6, 160 o 161 las cotizaciones previsionales, de salud o cesantía no están íntegramente pagadas hasta el último día del mes anterior al despido, el despido no produce el efecto de poner término al contrato en cuanto a la obligación remuneracional, debiendo el empleador seguir pagando remuneraciones íntegras hasta su convalidación (`art162_cotizaciones_impagas_anula_despido`).

Todos los cálculos en [`CodigoTrabajoFiniquito.lean`](../LeyChilena/Codigos/CodigoTrabajoFiniquito.lean) usan aritmética entera exacta en centésimos de UF (`CentUF`) sin errores de coma flotante (`finiquito_ejemplo_120uf_14anios_art161`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Al firmar el finiquito (trabajador):** Si no está conforme con la causal de "necesidades de la empresa" (p. ej., la empresa contrató inmediatamente a un reemplazo o justificó la carta con frases genéricas sin hechos económicos objetivos) o si le descontaron el aporte patronal AFC, **escriba de puño y letra (o en el portal electrónico de la DT) una reserva de derechos expresa y específica** antes de firmar: *"Me reservo expresamente el derecho a demandar por despido improcedente, recargo legal del 30%, devolución de descuento AFC y diferencias de base de cálculo"*. Cobrará de inmediato el piso indiscutido (`1.080 UF` en el ejemplo) y conservará intacta la acción por el recargo (`297 UF` + devolución AFC).
- **Para el empleador:** Verificar pago íntegro de cotizaciones previsionales antes de enviar la carta (`Art. 162 CT`), redactar hechos fácticos concretos y verificables en la carta (que no podrán modificarse luego en juicio, `Art. 454 N° 1 CT`) y revisar en contratos individuales o colectivos si se pactó indemnización convencional sin topes de 90 UF u 11 años.
- **Controlar el reloj de caducidad:** Jamás dejar pasar los **60 días hábiles (con sábados incluidos)** sin presentar demanda judicial o reclamo en la Inspección del Trabajo, ni superar jamás el techo absoluto de **90 días hábiles** desde la separación.
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena finiquito --causal art161 --sueldo-uf 120 --anios 14 --sin-aviso --json
  ```

---

## Caso 5: *Linting* de Boletines del Congreso (`Boletín 16999-07`)

### 1. ¿Qué ocurre en la práctica?

Durante la tramitación de un proyecto de ley en el Congreso Nacional (en comisión mixta o segundo trámite reglamentario), el texto original recibe decenas de **indicaciones parlamentarias y del Ejecutivo** redactadas por equipos distintos bajo presión de tiempo. Cuando la ley finalmente se publica en el Diario Oficial, los abogados y jueces descubren defectos estructurales graves:
1. Un artículo nuevo remite *"a lo dispuesto en el inciso segundo del artículo 25"*, ¡pero otra indicación aprobada en la misma sesión **había derogado ese inciso segundo**! (**`referenciaColgante`** interna), o cita el número de una ley inexistente o mal digitada (**`referenciaColgante`** externa).
2. Una indicación del Ejecutivo fija en un artículo un plazo de *"15 días hábiles administrativos"* y una indicación parlamentaria paralela modifica el mismo artículo hablando de *"15 días corridos"*, aprobándose ambas en incisos contiguos (**`contradiccion`** de regímenes de cómputo).
3. Dos mociones distintas agregan un *"numeral 1°"* nuevo al mismo artículo, quedando la ley publicada con **dos numerales `1°` distintos** en el mismo precepto (**`designacionDuplicada`**).

En el caso demostrativo modelado en `ley-chilena-lean` (**`Boletín 16999-07`** sobre agilización de la Ley N° 19.880, `idNorma 210676`), el simulador formal detecta automáticamente estas **4 fallas** antes de que el proyecto se vote, y verifica con prueba matemática que la versión corregida tiene **`0` hallazgos**.

### 2. Fundamento técnico-legislativo y cómo opera el Linter Formal en Lean 4

En el derecho parlamentario chileno (`Ley N° 18.918`, LOC del Congreso Nacional, y Reglamentos del Senado y de la Cámara de Diputadas y Diputados), las indicaciones se votan secuencialmente sobre un comparado, pero **no existe un compilador formal obligatorio** que valide la integridad referencial y tipológica del texto consolidado resultante. De hecho, cuando el proyecto `ley-chilena-lean` auditó los **12 cuerpos normativos nucleares vigentes de Chile (8.768 artículos reales)** con `lake exe leychilena auditar`, detectó anomalías históricas reales de numeración y artículos vacíos acumuladas tras décadas de reformas parciales.

El módulo [`LeyChilena/LintBoletines/`](../LeyChilena/LintBoletines/) (`AstIndicacion.lean`, `SimuladorBoletin.lean` y `CasosBoletines.lean`) modela cada proyecto de ley como una secuencia de transformaciones tipadas (`OperacionIndicacion`) aplicadas sobre el estado real del cuerpo normativo (`EstadoSimulacion`):
- **`referenciaColgante`:** Se dispara cuando `.citarNorma` apunta a un `idNorma` inexistente en el catálogo BCN, cuando `.derogarInciso` recae sobre un artículo inexistente, o cuando una indicación posterior cita una subdivisión que una indicación previa del mismo boletín derogó en la misma norma objetivo (`st.cuerpo.ref.idNorma == some idCit` —evitando falsos positivos si se cita el `"inciso 2°"` de *otra* ley externa distinta, como demuestra `cita_externa_mismo_inciso_sin_falso_positivo`—).
- **`contradiccion`:** Se dispara cuando dos operaciones `.modificarPlazo` sobre un mismo artículo asignan constructores incompatibles de `RegimenDiasIndicacion` (`.diasHabilesAdmin` vs. `.diasHabilesJudiciales` vs. `.diasCorridos`), exactamente el origen legislativo de fracturas como las de Migración o el Código Tributario.
- **`designacionDuplicada`:** Se dispara cuando `.agregarNumeral` o `.renumerarSubdivision` intenta insertar un identificador de numeral o letra que ya existe en el mapa acumulado del artículo.
- **`condicionVacua` / `saltoNumeracion`:** Detecta numerales insertados sin contenido normativo, plazos modificados a `0` días o discontinuidades de numeración.

### 3. ¿Qué debe hacer un abogado, asesor legislativo o ciudadano?

- **Para asesores legislativos, secretarías de comisiones y centros de estudios:** Antes de cerrar un comparado de indicaciones, estructurar las operaciones de modificación en JSON (como [`data/ejemplos_boletines/boletin_prueba.json`](../data/ejemplos_boletines/boletin_prueba.json)) y pasar el linter formal para eliminar referencias huérfanas, colisiones de numerales y mezclas accidentales de días hábiles/corridos.
- **Para abogados litigantes frente a una ley recién promulgada con defectos de técnica legislativa:** Cuando una ley publicada presenta una contradicción interna o referencia colgante, recurrir a las reglas de interpretación sistemática e histórica de los **Arts. 19 inc. 2°, 22 y 24 del Código Civil** (historia fidedigna del establecimiento de la ley en los informes de comisión del Boletín) para reconstruir la referencia correcta o pedir la inaplicabilidad si la ambigüedad genera indefensión (`Art. 19 N° 3 CPR`).
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena auditar-boletin --demo --json
  lake exe leychilena auditar-boletin --corregido --json
  ```

---

## Caso 6: La Trampa Tributaria del Pago sin Reclamo (CT Art. 126 N° 2 vs. Art. 124 inc. 3° y Ley 21.713)

### 1. ¿Qué ocurre en la práctica?

Una pyme recibe una **liquidación o giro del SII** por **$15.000.000**. Asustado por el devengo diario de intereses penales y un eventual embargo de Tesorería (TGR), el dueño decide **pagar primero** mientras su contador reúne las facturas y respaldos para pedir después al SII que le devuelva el dinero, pensando: *"Tengo 3 años para pedir devolución de impuestos pagados en exceso bajo el Art. 126"*.

Aquí se abren **dos destinos completamente opuestos** dependiendo de **cuándo pagó** y **qué vía utiliza**:
1. **Si pagó DESPUÉS de vencidos los 90 días hábiles judiciales sin haber reclamado:** **Perdió el 100% de sus vías de defensa.** Si pide devolución administrativa al SII bajo el Art. 126, se la rechazan de plano porque el **Art. 126 N° 2 prohíbe usar esa vía contra liquidaciones o giros**. Y si va al TTA, el plazo fatal de 90 días del Art. 124 ya venció. El pago queda consolidado para siempre aunque el cobro de fondo haya sido erróneo.
2. **Si pagó DENTRO de los 90 días hábiles desde la notificación (v. gr., al día 45) y al día 110 pide devolución administrativa al SII (Art. 126):** El SII **rechazará igualmente su petición administrativa** por mandato del Art. 126 N° 2. **¡PERO NO ESTÁ TODO PERDIDO!** Gracias al poco conocido **inciso 3° del Art. 124 del Código Tributario**, el haber pagado dentro de los 90 días **le amplió automáticamente el plazo para presentar reclamo judicial ante el TTA a `1 año` (`365 días corridos`)** contado desde la notificación. Si actúa antes de cumplirse el año y demanda ante el TTA con abogado, salva su derecho y, si gana, recupera lo pagado reajustado.

### 2. Fundamento legal exacto y reforma de intereses de la Ley N° 21.713

El diseño del **Código Tributario (`DL N° 830`, `idNorma 6374`)** separa tajantemente el *error propio del contribuyente* del *acto de determinación del SII*:
1. **Cierre de la vía administrativa de 3 años (`Art. 126 inc. 1° y N° 2 CT`):** El Art. 126 otorga **3 años** (`1.095 días corridos`) para pedir administrativamente la devolución de sumas enteradas en exceso por *error propio* (Art. 126 N° 1). Sin embargo, el **Art. 126 inc. 2° / N° 2** establece expresamente que **no constituyen casos de devolución administrativa** los reclamos contra una liquidación o giro, respecto de los cuales *"no procederá devolución alguna, salvo que el pago se hubiere originado por un **error manifiesto** de la liquidación o giro"*. La jurisprudencia uniforme de la Corte Suprema y del SII define *"error manifiesto"* de forma ultra-restrictiva: solo errores aritméticos, de transcripción o duplicidad ostensibles a simple vista del documento, jamás controversias jurídicas, contables o probatorias (`art126_prohibe_devolucion_liquidacion_sin_error_manifiesto`).
2. **Vías ordinarias de impugnación (`Art. 123 bis y Art. 124 inc. 1° y 3° CT`):** Contra una liquidación o giro sin pago previo, el contribuyente dispone de **30 días hábiles administrativos** (sábados inhábiles, `Art. 10 CT`) para deducir **Reposición Administrativa Voluntaria (RAV, `Art. 123 bis`)** —la cual suspende el plazo judicial y tiene silencio negativo a los 90 días hábiles— y de **90 días hábiles judiciales** (sábados hábiles, `Arts. 131, 148 CT` y `66 CPC`) para deducir **reclamo ante el TTA (`Art. 124`)**.
3. **La válvula de escape del pago oportuno (`Art. 124 inc. 3°` en relación con `Art. 24 inc. 3° CT`):** El inciso 3° del Art. 124 dispone: *"Con todo, dicho plazo fatal se ampliará a **un año** cuando el contribuyente, de conformidad con lo dispuesto en el inciso tercero del artículo 24, pague la suma determinada por el Servicio dentro del plazo de noventa días, contado desde la notificación correspondiente"*. Esta norma busca incentivar el *solve et repete* voluntario para frenar intereses moratorios, pero exige litigar judicialmente ante el TTA (y sigue siendo 3 veces menor que los 3 años por error propio y 6 veces menor que los 6 años del SII bajo el Art. 200 inc. 2° CT; teoremas `trampa_pago_sin_reclamo_cierra_via_admin_y_amplia_tta` y `asimetria_sii_vs_contribuyente`).
4. **Nuevo régimen de interés penal diario (`Art. 53 inc. 3° CT`, reformado por la `Ley N° 21.713`):** Desde el **1 de enero de 2025**, la Ley N° 21.713 (Cumplimiento de Obligaciones Tributarias) **derogó el histórico e inflexible interés penal del `1,5% mensual`** (18% anual real sobre capital ya reajustado por IPC, que se devengaba por mes completo aunque hubiera 1 solo día de atraso) y lo sustituyó por un **interés penal diario** determinado a partir de la tasa de interés corriente para operaciones de un año o más reajustables en moneda nacional inferiores o iguales a 2.000 UF publicada por la CMF, **incrementada en un `3,5%`** (aplicable semestralmente sobre monto reajustado; verificado en `Temporalidad.lean`, `ct_art53_antes_y_despues_ley21713`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Regla de oro al recibir una Liquidación del SII:** Si la liquidación aún no se ha girado y el contribuyente desea **pagar para detener el interés penal diario del Art. 53 CT** y ganar 1 año de plazo para preparar su defensa judicial, debe **pedir formalmente al SII la emisión anticipada del giro conforme al `Art. 24 inc. 3° CT` y pagarlo ANTES de que venzan los 90 días hábiles** contados desde la notificación de la liquidación.
- **No desperdiciar meses pidiendo devolución por Art. 126:** Si ya pagó un giro dentro de los 90 días, **no ingrese un formulario 2117 de devolución bajo el Art. 126** esperando respuesta del SII (salvo error de suma evidente): mientras el SII tarda meses en declararlo improcedente por el Art. 126 N° 2, puede vencérsele el **año corrido fatal** del Art. 124 inc. 3° para presentar el reclamo judicial ante el TTA.
- **Si no tiene liquidez para pagar:** Interponga **RAV (`Art. 123 bis CT`) dentro de los primeros 30 días hábiles administrativos** (lo que suspende el plazo de 90 días ante el TTA) o reclame directamente ante el TTA dentro de los **90 días hábiles judiciales (¡contando sábados!)**.

---

## Caso 7: Fractura Interna en Migración (`Ley N° 21.325`: Días Hábiles vs. 10 Días Corridos)

### 1. ¿Qué ocurre en la práctica?

Dos personas extranjeras reciben el mismo **jueves 10 de septiembre de 2026** una notificación del Servicio Nacional de Migraciones (SERMIG):
- A la **Persona A** se le impone una **multa migratoria** (sanción menor).
- A la **Persona B** se le notifica personalmente por PDI una **resolución de expulsión del territorio nacional**.

Si el defensor o la propia Persona B asume que, por tratarse de un acto administrativo regido por la misma Ley de Migración (cuyo Art. 179 remite a los días hábiles de la Ley N° 19.880), puede presentar una reposición administrativa ante SERMIG o descontar los sábados, domingos y los feriados del 18 y 19 de septiembre para reclamar ante la Corte, **comete un error irreparable**:
- Para la **multa (Persona A)**, rige la vía administrativa de la Ley N° 19.880 en **días hábiles administrativos** (excluyendo sábados, domingos y festivos).
- Para la **expulsión (Persona B)**, la ley **prohíbe los recursos administrativos** y exige reclamar directamente ante la **Corte de Apelaciones en `10 días corridos` fatales**, contando sábados, domingos y Fiestas Patrias sin prórroga (`2026-09-10 + 10 días corridos` vence el **domingo `2026-09-20`**, caso `CS-PROC-05` del benchmark). Al día 11 corrido, el recurso especial del Art. 141 es inadmisible por extemporáneo y la expulsión queda ejecutoriada.

### 2. Fundamento legal exacto y por qué existe esta fractura interna

Dentro de un mismo cuerpo legal —la **Ley N° 21.325 de Migración y Extranjería (`idNorma 1158549`, vigente desde el `12-feb-2022` y mantenida en este punto tras la `Ley N° 21.655`)**— el legislador fracturó tanto la sede como la unidad de medida del tiempo precisamente en la sanción más gravosa para la libertad personal y la unidad familiar:
1. **Regla general migratoria en días hábiles administrativos (`Arts. 139 inc. 1° y 179 Ley N° 21.325`):** El **Art. 179** dispone que los plazos de días hábiles establecidos en la ley son los del **Art. 25 de la Ley N° 19.880** (sábados, domingos y festivos inhábiles). A su vez, el **Art. 139** habilita a los extranjeros afectados por actos o resoluciones migratorias para interponer los recursos administrativos de la Ley N° 19.880 (reposición de 5 días hábiles del Art. 59, jerárquico, etc.), pero introduce una exclusión tajante: ***"exceptuando la medida de expulsión"***.
2. **Régimen excepcional de expulsión en días corridos (`Art. 141 Ley N° 21.325`):** El afectado por una medida de expulsión solo puede reclamar por sí o por cualquier persona en su nombre ante la **Corte de Apelaciones** respectiva dentro del plazo fatal de **`10 días corridos`**, contado desde la notificación de la resolución.
   - *Efecto protector inmediato:* La sola interposición oportuna de este reclamo **suspende de pleno derecho la ejecución de la orden de expulsión** (`Art. 141 inc. 2°`, `suspendeEjecucionExpulsionArt141`).
   - *Requisitos sustantivos obligatorios para la autoridad (`Arts. 10, 129 y 139 Ley N° 21.325`):* La resolución de expulsión debe respetar el principio de no devolución (*non-refoulement*, `Art. 10`), la prohibición de expulsiones colectivas mediante evaluación individualizada (`Art. 139`) y la **ponderación obligatoria** de la gravedad de los hechos, antecedentes penales, reiteración, tiempo de residencia regular y **arraigo familiar / interés superior del niño** (`Art. 129`, `art129_expulsion_sin_evaluar_arraigo_infundada`).

En Lean 4, esta fractura está tipada en [`NuevasDiscordancias.lean`](../LeyChilena/Analisis/NuevasDiscordancias.lean) (`migracion_fractura_habiles_vs_corridos`, contrastando `DiasHabilesAdmin ⟨5⟩` con `DiasCorridos ⟨10⟩`) y en [`Ley21325_Migracion.lean`](../LeyChilena/Leyes/Ley21325_Migracion.lean) (`art141_reclamo_dia_11_extemporaneo`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Ante una notificación de expulsión, contar 10 días calendario puros desde el día siguiente a la notificación:** No presentar reposición administrativa ante SERMIG (no suspende ni interrumpe el plazo judicial del Art. 141) y presentar el reclamo judicial fundado ante la Corte de Apelaciones a través de la Oficina Judicial Virtual antes de las 23:59:59 del décimo día corrido (incluso si cae sábado, domingo o festivo), acompañando certificados de nacimiento de hijos chilenos, matrimonio/AUC, contrato de trabajo y residencia para acreditar la infracción al **Art. 129 Ley N° 21.325**.
- **¿Qué hacer si ya vencieron los 10 días corridos del Art. 141?** En la práctica forense chilena, la **Segunda Sala de la Corte Suprema** ha establecido reiteradamente que la caducidad o no ejercicio del reclamo especial del Art. 141 **no extingue la acción constitucional de Amparo (`Art. 21 de la Constitución Política de la República`)**, la cual no está sujeta al plazo de 10 días corridos mientras subsista la amenaza o privación ilegal/arbitraria de la libertad ambulatoria (por ejemplo, expulsión dictada sin ponderar hijos chilenos menores de edad o arraigo familiar), o bien evaluar un requerimiento de inaplicabilidad ante el TC si existe gestión pendiente (`TC-INA-17`).
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena plazo --regimen migracion --dias 10 --desde 2026-09-10 --json
  ```

---

## Caso 8: Menores e Incapaces en lo Comercial vs. Civil (y la Trampa Cambiaria del Pagaré)

### 1. ¿Qué ocurre en la práctica?

Fallece el padre de un **niño de 10 años**, dejándole en herencia tres créditos impagos de igual monto ($30.000.000 cada uno), todos vencidos ese mismo mes. Por desorden familiar o demora en el nombramiento de guardador/posesión efectiva, transcurren **4 años y medio (54 meses)** sin que nadie demande judicialmente el cobro:

1. **Crédito 1 (Mutuo o saldo de precio puramente civil entre particulares):** **SIGUE 100% VIGENTE.** Aunque la prescripción ordinaria civil es de 5 años, en lo civil la prescripción **se suspende** a favor de los menores de 18 años hasta por un máximo de **10 años** (`120 meses`).
2. **Crédito 2 (Saldo de factura o precio de una compraventa mercantil o contrato de transporte terrestre sin pagaré):** **ESTÁ IRREMISIBLEMENTE PRESCRITO.** En el Código de Comercio la prescripción ordinaria es de **4 años (`48 meses`)** y la ley ordena expresamente que **corre contra toda clase de personas, sin suspenderse a favor de menores ni incapaces**. A los 14 años de edad, el niño perdió su patrimonio sin haber tenido jamás capacidad legal para demandar por sí mismo.
3. **Crédito 3 (Un pagaré o letra de cambio suscrito a favor del causante):** **¡PRESCRIBIÓ MUCHO ANTES, AL CUMPLIRSE APENAS `1 AÑO` (`12 MESES`)!** Si el abogado del heredero creyó que por ser un documento mercantil duraba 4 años bajo el Código de Comercio, perdió la acción cambiaria **3 años antes** de lo que imaginaba.

### 2. Fundamento legal exacto: Triple escalón (`1 año` Ley 18.092 vs. `4 años` CCom vs. `5–10 años` CC)

Esta asimetría —auditada en `validacion-abogado-experto.md` y formalizada en `CasosPracticos.lean`, `PruebasCiegas.lean` y `Ley18092.lean`— resulta de la interacción entre *protección civil al incapaz*, *celeridad del tráfico mercantil* y *especialidad cambiaria*:
1. **Régimen protector del Código Civil (`Arts. 2509 N° 1, 2515 y 2520 CC`, `idNorma 172986`):** La acción ejecutiva civil prescribe en **3 años** y la ordinaria en **5 años** (`Art. 2515 CC`; la ejecutiva dura 3 años como tal y subsiste otros 2 convertida en ordinaria). Pero conforme al **Art. 2520 inc. 1° CC**, *"la prescripción que extingue las obligaciones se suspende en favor de las personas enumeradas en los números 1.° y 2.° del artículo 2509"* (menores de edad, dementes, sordos o sordomudos que no pueden darse a entender claramente y todos los que estén bajo potestad paterna o bajo tutela o curaduría). El reloj se detiene mientras dura la incapacidad, con un único límite absoluto de seguridad jurídica: *"Transcurridos **diez años** no se tomarán en cuenta las suspensiones mencionadas"* (`Art. 2520 inc. 2° CC`). *(Nota técnica: en materia civil, las prescripciones especiales de corto tiempo de los Arts. 2521 a 2523 corren contra toda persona sin suspensión conforme al `Art. 2524 CC`).*
2. **Desprotección deliberada en el Código de Comercio (`Art. 822 incs. 1° y 2° CCom`, `idNorma 1974`):** El inciso 1° establece que las acciones que procedan de las obligaciones de que trata el Libro II del Código de Comercio **y que no tengan señalado un plazo especial** prescriben en **4 años**. Y su **inciso 2°** deroga la protección civil a los incapaces en aras de la certeza mercantil: ***"Las prescripciones establecidas en este Código corren contra toda clase de personas"***. No hay suspensión para el huérfano, menor o interdicto (`asimetria_incapaz_civil_vs_comercial`).
3. ***Lex specialis* en títulos de crédito (`Arts. 98, 99, 100 y 107 de la Ley N° 18.092`, `idNorma 29517`):** Como el propio Art. 822 inc. 1° CCom solo aplica a obligaciones *sin plazo especial*, queda desplazado respecto de **letras de cambio y pagarés** por la Ley N° 18.092. El **Art. 98** (aplicable al pagaré por el **Art. 107**) dispone que *"el plazo de prescripción de las acciones cambiarias del portador contra los obligados al pago es de **un año**, contado desde el día del vencimiento del documento"* (y de apenas **6 meses** desde el pago para las acciones de reembolso del `Art. 99`). Además, conforme al **Art. 100**, la interrupción cambiaria es **estrictamente personal**: notificar la demanda al deudor principal **no interrumpe** la prescripción respecto del avalista o endosante no notificado dentro del año (`interrupcion_es_personal_art100`, `prueba_ciega_ley18092_override_ccom822`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **En sucesiones hereditarias o curadurías con menores/incapaces, auditar el inventario de activos el primer mes:** Clasificar inmediatamente todo documento por cobrar:
  - **Cheques (`DFL N° 707 Art. 34`) y Pagarés / Letras (`Ley N° 18.092 Art. 98`):** Prioridad roja absoluta (**1 año** desde protesto/vencimiento). Hay que demandar **y notificar válidamente** tanto al suscriptor como al avalista antes de cumplir los 12 meses. *(Si el pagaré ya prescribió al año, evaluar si subsiste la acción causal del negocio subyacente —mutuo civil de 5 años o compraventa mercantil de 4 años— siempre que no haya operado novación, `Art. 12 Ley N° 18.092`)*.
  - **Créditos mercantiles ordinarios (`Art. 822 CCom`):** Prioridad naranja (**4 años** fatales sin suspensión). Si el tutor o representante legal deja prescribir negligentemente el crédito del menor, responde civilmente de los perjuicios contra su pupilo (`Arts. 391 y 425 CC`).
  - **Créditos civiles ordinarios (`Arts. 2515 y 2520 CC`):** Protegidos por suspensión hasta los 18 años del menor con tope total de **10 años** desde la exigibilidad.
- **Verificación inmediata con CLI:**
  ```bash
  lake exe leychilena prescripcion --materia cambiaria --meses 12 --json
  lake exe leychilena prescripcion --materia comercial --meses 48 --json
  lake exe leychilena prescripcion --materia civil --meses 48 --json
  ```

---

## Caso 9: Brecha Sexuada de Impubertad en el Código Civil (12 vs. 14 años)

### 1. ¿Qué ocurre en la práctica?

Imaginemos a **dos mellizos de `13 años` de edad** —**Tomás** (varón) y **Sofía** (mujer)— que realizan exactamente el mismo acto jurídico patrimonial sin autorización de sus padres (por ejemplo, venden una consola o activo digital valioso de su propiedad, o suscriben una promesa de pago avalada por un tío adulto):

- **Respecto de Tomás (`13 años`, varón):** La ley civil chilena vigente lo califica como **impúber** y, por tanto, **absolutamente incapaz**. Su contrato adolece de **nulidad absoluta** (saneable recién en 10 años, declarable de oficio por el juez), **no puede ratificarse**, **no genera ni siquiera obligación natural** y **la fianza o aval del tío adulto es nula** (`no admite caución`).
- **Respecto de Sofía (`13 años`, mujer):** A exactamente la misma edad biológica y madurez cognitiva, el Código Civil la califica como **menor adulta** y, por tanto, **relativamente incapaz**. Su contrato solo adolece de **nulidad relativa** (prescribe en 4 años desde que cumpla 18, solo alegable en su beneficio), **sí puede ratificarse**, **sí puede generar obligación natural** (`Art. 1470 N° 1 CC`) y **el aval o fianza del tío adulto sí es jurídicamente válido** (`admite caución`), además de habilitarle facultades como otorgar testamento válido (`Art. 1005 N° 2 CC`) o administrar su peculio profesional/industrial (`Art. 251 CC`).

Al mismo tiempo, si una empresa intentara contratar laboralmente a Tomás o a Sofía a los 13 años, el **Código del Trabajo los trata con absoluta igualdad**: ambos tienen prohibido trabajar bajo la regla general de los 15 años.

### 2. Fundamento legal exacto y tensión constitucional

Esta discordancia normativa —demostrada en [`Discordancias.lean`](../LeyChilena/Analisis/Discordancias.lean) (`discordancia_art26_cc_edad_pubertad`: `respetaIgualdadSexo (clasificarEdad 13) = false`) y en [`CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean) (`brecha_sexuada_cc_vs_uniformidad_laboral`)— obedece a un rezago decimonónico del Código de Andrés Bello (1855), heredado del Derecho Romano (*pubertas*: 12 años *feminae*, 14 años *masculi*):
1. **La regla civil vigente (`Arts. 26 y 1447 del Código Civil`, `idNorma 172986`):** El **Art. 26 CC** define textualmente como **impúber** a *"el varón que no ha cumplido catorce años y la mujer que no ha cumplido doce"*, y como **adulto** (menor adulto hasta los 18) al que ha dejado de ser impúber. El **Art. 1447 incs. 1° y 3° CC** enlaza esa definición con el régimen general de capacidad patrimonial: los impúberes son **absolutamente incapaces** (*"Sus actos no producen ni aun obligaciones naturales, y no admiten caución"*, `Art. 1682 inc. 2° CC` nulidad absoluta), mientras que los menores adultos son **relativamente incapaces** (*"sus actos pueden tener valor en ciertas circunstancias y bajo ciertos respectos, determinados por las leyes"*, `Art. 1682 inc. 3° CC` nulidad relativa).
2. **¿Por qué no la derogó la reforma del matrimonio adolescente?** La **Ley N° 21.515** (diciembre de 2022) eliminó el matrimonio adolescente fijando los **18 años** para todo contrayente en la Ley N° 19.947, y las leyes modernas de infancia (**Ley N° 21.430** sobre Garantías de la Niñez y **Ley N° 20.084** de Responsabilidad Penal Adolescente, que fija un umbral neutro de 14 años) adoptan criterios igualitarios. Sin embargo, el legislador **omitió reformar el Art. 26 del Código Civil** (existiendo proyectos en tramitación parlamentaria, como el **Boletín N° 15.989-07**, para igualar la edad en 14 años).
3. **Choque con la Constitución y uniformidad laboral (`CPR Art. 19 N° 2`, `idNorma 242302` y `CT Art. 13`, `idNorma 207436`):** El **Art. 19 N° 2 CPR** asegura la igualdad ante la ley, disponiendo expresamente que *"Hombres y mujeres son iguales ante la ley"* y prohibiendo establecer diferencias arbitrarias, en consonancia con la Convención sobre los Derechos del Niño (CDN) y la CEDAW (`Art. 5 inc. 2° CPR`). En materia laboral, el **Art. 13 del Código del Trabajo** aplica un umbral **100% neutro al sexo**: prohibición general bajo los **15 años** (distinguiendo niño/niña `< 14` y adolescente sin edad para trabajar `14–15`, salvo excepción calificada de espectáculos del Art. 16 CT), capacidad adolescente con autorización expresa, escolaridad y trabajo ligero entre **15 y 17 años**, y plena capacidad desde los **18 años** (`art13_menor_15_prohibido`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **En contratación civil, societaria, sucesoria e inmobiliaria con adolescentes entre 12 y 17 años:** Verificar siempre la edad exacta y exigir la actuación o autorización formal de los representantes legales (y autorización judicial con conocimiento de causa cuando la ley exige solemnidad protectora, como en la enajenación o gravamen de bienes raíces del hijo o pupilo, `Arts. 254 y 393 CC`).
- **En litigación patrimonial o de cauciones que involucre a una niña de 12 o 13 años:** Si a una adolescente de 12 o 13 años (o a su fiador/avalista) se le pretende hacer más gravosa su situación patrimonial que la que tendría un varón de la misma edad (por ejemplo, ejecutando una caución o alegando obligación natural/ratificación que sería imposible respecto de un niño de 13 años), el abogado cuenta con base sólida para deducir **requerimiento de inaplicabilidad por inconstitucionalidad (`Art. 93 N° 6 CPR`)** ante el Tribunal Constitucional contra la distinción sexuada del Art. 26 CC por infracción al **Art. 19 N° 2 CPR** (`TC-INA-19`).

---

## Caso 10: Insolvencia vs. Prelación Civil (`Ley N° 20.720 Art. 244` vs. `CC Art. 2472 N° 4, N° 5 y N° 8`)

### 1. ¿Qué ocurre en la práctica?

Una empresa entra en **Liquidación Concursal (quiebra)** bajo la **Ley N° 20.720** dejando bienes realizables limitados (por ejemplo, $60 millones en caja y activos rápidos) frente a deudas con bancos, proveedores, el Fisco, los honorarios y gastos del procedimiento concursal, y **20 trabajadores despedidos por la causal de liquidación (`Art. 163 bis CT`)** a quienes se adeudan sueldos del último mes, cotizaciones e indemnizaciones por años de servicio.

En la práctica circulan **dos mitos opuestos** que perjudican a trabajadores y acreedores:
- **Mito pesimista ("el Liquidador se lleva todo antes que los trabajadores cobren un peso"):** Quien lee superficialmente solo el `N° 4` (gastos de la liquidación y honorarios concursales) contra el `N° 8` (indemnizaciones laborales) del Art. 2472 del Código Civil cree que todas las indemnizaciones por despido quedan relegadas al octavo escalón, detrás de casi toda la primera clase.
- **Realidad jurídica exacta tras las reformas concursales (incluida la `Ley N° 21.563`):** Si bien los gastos de administración y honorarios del Veedor/Liquidador gozan de preferencia **`N° 4`** y se pagan sin verificación, **los trabajadores tienen un escudo inmediato en el `N° 5` del Art. 2472 CC**: no solo sus remuneraciones devengadas, sino también **las indemnizaciones sustitutiva del aviso previo y por años de servicio derivadas de la liquidación (`Art. 163 bis CT`) hasta un tope de `90 UF`** (monto equivalente a un ingreso mínimo mensual remuneracional por año/límite legal del numeral 5° y pago administrativo directo del `Art. 244 N° 2 Ley 20.720` / tope preferente) se pagan con **preferencia N° 5 y por vía administrativa sin necesidad de verificación**, quedando relegado al **`N° 8`** únicamente el **exceso** o las demás indemnizaciones laborales (con tope general de 3 meses de ingreso mínimo por año hasta 11 años en el N° 8, y pago administrativo del Art. 244 N° 3 acotado a 1 mes por año).

### 2. Fundamento legal exacto y estructura de 3 niveles en la Primera Clase

La arquitectura concursal chilena articula el **Art. 2472 del Código Civil (`idNorma 172986`)**, el **Art. 163 bis del Código del Trabajo (`idNorma 207436`)** y los **Arts. 28, 241 y 244 de la Ley N° 20.720 (`idNorma 1058072`, reformada por la `Ley N° 21.563`)**:
1. **Orden estricto dentro de la Primera Clase (`Art. 2472 y Art. 2473 CC`):** Los créditos del Art. 2472 prefieren entre sí **en el orden de su numeración** (salvo concurrencia a prorrata dentro de cada número si los bienes no alcanzan):
   - **`N° 1`:** Costas judiciales en interés general de los acreedores.
   - **`N° 4`:** Gastos en que se incurra para poner a disposición de la masa los bienes del deudor, los **gastos de administración del Procedimiento Concursal de Liquidación**, de realización del activo y los préstamos contratados por el Liquidador para estos fines, **incluidos los honorarios del Veedor** si la empresa proviene de una reorganización frustrada (`Art. 28 Ley N° 20.720`).
   - **`N° 5` (El eslabón protector clave):** Las **remuneraciones de los trabajadores**, las asignaciones familiares, **la indemnización establecida en el número 2 del artículo 163 bis del Código del Trabajo con un límite de noventa unidades de fomento** al valor correspondiente al último día del mes anterior a su pago (considerándose valista el exceso si no entra en el N° 8), y las cotizaciones adeudadas a las instituciones de seguridad social o que se recauden por su conducto (**`N° 5 / N° 6`** según desglose legal).
   - **`N° 8`:** Las **indemnizaciones legales y convencionales de origen laboral** que les correspondan a los trabajadores (devengadas hasta la fecha en que se hagan valer, con límite de tres ingresos mínimos mensuales remuneracionales por cada año de servicio y fracción superior a seis meses por cada trabajador, con límite de once años; el exceso es valista).
   - **`N° 9`:** Los créditos del Fisco por impuestos de retención y recargo (IVA, retenciones).
2. **Mecanismo de Pago Administrativo Anticipado sin Verificación (`Art. 244 N° 1, 2 y 3 Ley N° 20.720`):** Para evitar que el trabajador espere años el reparto final de fondos, el **Art. 244** autoriza al Liquidador a pagar administrativamente tan pronto existan fondos suficientes —precaviendo siempre que el activo remanente sea suficiente para asegurar los gastos del procedimiento y los créditos de mejor derecho (`puedePagarCreditosArt244`)—:
   - **`Art. 244 N° 1`:** Créditos de los `N° 1 y N° 4` del Art. 2472 CC, sin necesidad de verificación.
   - **`Art. 244 N° 2`:** Créditos incluidos en el **`N° 5` del Art. 2472 CC**, **previa revisión y convicción del Liquidador sobre la suficiencia de los documentos que les sirven de fundamento, sin necesidad de verificación ni de acuerdo de Junta**.
   - **`Art. 244 N° 3`:** Las indemnizaciones del **`N° 8`**, previa convicción documental o con sentencia firme, pero restringiendo su pago administrativo anticipado hasta el equivalente a **1 mes de remuneración por cada año de servicio y fracción superior a 6 meses**.

En Lean 4, tras la auditoría experta ([`docs/validacion-nuevas-discordancias.md`](./validacion-nuevas-discordancias.md)), [`NuevasDiscordancias.lean`](../LeyChilena/Analisis/NuevasDiscordancias.lean) (`insolvencia_prelacion_gastos_sobre_indemnizaciones`) y [`Ley20720_Insolvencia.lean`](../LeyChilena/Leyes/Ley20720_Insolvencia.lean) (`honorarios_veedor_preferencia_2472_n4`, `art244_requiere_resguardo_gastos`) modelan explícitamente la cadena completa **`N° 4 < N° 5 (hasta 90 UF) < N° 8`** (y `< N° 9` Fisco en `CodigoCivil.lean`).

### 3. ¿Qué debe hacer un abogado o ciudadano?

- **Para trabajadores ante la liquidación de su empleador (`Art. 163 bis CT`):**
  1. Exigir al Liquidador la comunicación formal de término de contrato por liquidación (`Art. 163 bis N° 1`) y la puesta a disposición del **finiquito** (al menos 10 días antes de expirar el período ordinario de verificación).
  2. Solicitar formalmente al Liquidador el **pago administrativo inmediato del `Art. 244 N° 2 Ley 20.720`** acompañando contrato de trabajo, liquidaciones de sueldo y certificados de cotizaciones para cobrar sin juicio de verificación las remuneraciones adeudadas y el tramo preferente del **`N° 5` (hasta 90 UF)**.
  3. **Verificar igualmente en el expediente concursal** (con patrocinio o vía finiquito suscrito autorizado ante Ministro de Fe, que tiene mérito suficiente) cualquier diferencia o exceso que deba cobrarse por el **`N° 8`** o como crédito valista, y fiscalizar los gastos de administración del N° 4 ante el tribunal concursal y la Superintendencia de Insolvencia y Reemprendimiento (SUPERIR).

---

## Caso 11: Las 2 Brechas del Benchmark Ciego (`108/110 = 98,18%`) y la Frontera de las Precondiciones Abiertas

### Panorama General del Benchmark Ciego (`benchmarks/casos_ciegos_v1.json`)

El conjunto contiene 110 escenarios. Tres son regresiones con una fuente normativa explícita.
- **Contraloría General de la República (CGR):** **`24 / 24` (`100%`)** — Plazos administrativos, carta certificada Art. 46, invalidación Art. 53 post-Ley 21.850, silencio administrativo Arts. 64–65, transparencia Ley 20.285, compras públicas Ley 21.634 y feriados regionales/bancarios.
- **Servicio de Impuestos Internos (SII):** **`30 / 30` (`100%`)** — Escalas IGC Art. 52 y Art. 52 bis letra b), *income splitting* con NGA / Art. 14 A N° 9, cómputo Art. 10 CT, interés diario Ley 21.713, RAV Art. 123 bis, reclamo ampliado Art. 124 inc. 3° y prescripción Art. 200 CT.
- **Tribunal Constitucional (TC):** **`18 / 18` (`100%`)** — Vigencias *point-in-time*, vacancias legales, gradualidad 40 horas y parámetros objetivos en requerimientos de inaplicabilidad (`Art. 93 N° 6 CPR`).
- **Normativa:** `3 / 3`. Garantía legal del consumidor y feriado comunal de Chillán y Chillán Viejo.
- **Corte Suprema (CS):** **`33 / 35` (`94,29%`)** — Finiquitos laborales (`10/10`), plazos procesales y TTA sábado hábil (`6/6`), prescripción comparada/cambiaria (`10/11`) y prescripción laboral Art. 510 (`7/8`).
- **Explicitud de Precondiciones Abiertas:** **`29 / 29` (`100%`)**.

¿Por qué ocurrieron exactamente los **2 únicos casos discrepantes (`CS-LAB-510-05` y `CS-CIV-PRESC-09`)**? Lejos de ser errores de cálculo, revelan con precisión quirúrgica **la diferencia entre el núcleo formal en Lean 4 (que SÍ modela ambas reglas) y la simplificación actual de flags en el subcomando CLI `leychilena prescripcion`**, iluminando dos distinciones cruciales para todo litigante en Chile:

---

### Brecha A (`CS-LAB-510-05`): Prescripción Laboral de `24 meses` para Derechos Mínimos Irrenunciables vs. `6 meses` para Beneficios Contractuales (`Art. 510 CT`)

1. **¿Qué ocurre en la práctica?**
   Un trabajador termina su relación laboral (por renuncia o despido) y deja pasar **`18 meses`** antes de demandar prestaciones pendientes:
   - Si demanda un **bono convencional de desempeño** pactado sobre el mínimo legal o **horas extraordinarias** impagas, el tribunal acogerá la excepción de prescripción del empleador porque la acción **prescribió a los `6 meses`**.
   - Pero si en esa misma demanda a los **`18 meses`** cobra **feriado legal o proporcional no pagado, diferencias de ingreso mínimo mensual o gratificación legal mínima**, el tribunal **rechazará la prescripción y condenará al empleador**, porque la acción dura **`2 años (24 meses)`** desde que se hizo exigible.
   - En la corrida inicial `v1.0.0` (`108/110`), `lake exe leychilena prescripcion --materia laboral --meses 18` respondió `prescrito: true` porque aplicaba únicamente el plazo conservador de 6 meses post-término (`accionContratoTerminado`); a partir de ese hallazgo, la CLI y el servidor MCP incorporaron el flag hermenéutico explícito **`--derecho-minimo-legal`** (elevando el benchmark a **`110/110 = 100,0%`** y conectando directamente con los constructores `.derechoGeneralCT => 24` y `.accionContratoTerminado => 6` de [`CodigoTrabajo.lean`](../LeyChilena/Codigos/CodigoTrabajo.lean)).

2. **Fundamento legal exacto y Unificación de Jurisprudencia de la Cuarta Sala de la Corte Suprema:**
   El **Art. 510 del Código del Trabajo (`idNorma 207436`)** contiene una redacción históricamente tensa entre sus dos primeros incisos:
   - **Inciso 1°:** *"Los **derechos regidos por este Código** prescribirán en el plazo de **dos años** contados desde la fecha en que se hicieron exigibles."*
   - **Inciso 2°:** *"En todo caso, las **acciones provenientes de los actos y contratos** a que se refiere este Código prescribirán en **seis meses** contados desde la terminación de los servicios."* *(Más los 6 meses para nulidad del despido en el inc. 3°, 6 meses para horas extras desde que debieron pagarse en el inc. 4°, y suspensión por reclamo ante la Inspección hasta un tope de 1 año en el inc. 6°).*
   - Durante años los empleadores sostuvieron que, una vez terminado el contrato, *absolutamente todo* caía en el acantilado de 6 meses del inciso 2°. Sin embargo, la **Cuarta Sala de la Corte Suprema**, mediante jurisprudencia reiterada de **Unificación de Jurisprudencia** (armonizando el Art. 510 con la irrenunciabilidad de derechos del **Art. 5° inc. 2° CT**), fijó la doctrina vigente:
     - El **inciso 1° (`24 meses`)** rige para el cobro de **derechos mínimos legales e irrenunciables establecidos directamente en el Código del Trabajo** (feriado legal, ingreso mínimo, semana corrida legal, gratificación legal), aun cuando el contrato ya haya terminado (contándose los 2 años desde la exigibilidad de cada prestación o desde el término en el caso de la compensación de feriado).
     - El **inciso 2° (`6 meses` desde el término)** queda reservado exclusivamente para **acciones de fuente puramente convencional o contractual** (bonos, comisiones sobre el mínimo, beneficios pactados por las partes por encima del piso legal).

3. **¿Qué debe hacer un abogado o ciudadano?**
   - **Para el trabajador:** Jamás esperar: demandar idealmente antes de los **6 meses** del término de los servicios para cubrir tanto beneficios contractuales como horas extras y derechos legales. Pero si ya transcurrieron entre **6 y 24 meses** desde el finiquito o término, **no dar el caso por perdido**: revisar si las sumas adeudadas corresponden a **derechos mínimos legales irrenunciables** (como vacaciones no compensadas o sueldo bajo el mínimo legal) e invocar expresamente en la demanda la doctrina de unificación de la Cuarta Sala sobre el **Art. 510 inc. 1° en relación con el Art. 5° inc. 2° CT**.
   - **Para el empleador demandado después de los 6 meses:** Oponer siempre la excepción de prescripción de forma **diferenciada por partida** (invocando el inc. 4° para horas extras, el inc. 2° para todo estipendio convencional que exceda el mínimo legal, y verificando respecto del inc. 1° la fecha de devengo mensual de cada prestación hacia atrás).

---

### Brecha B (`CS-CIV-PRESC-09`): Suspensión Civil de la Prescripción a Favor de Incapaces hasta 10 Años (`Art. 2520 CC`)

1. **¿Qué ocurre en la práctica?**
   Se evalúa una deuda civil ordinaria (por ejemplo, una indemnización o mutuo civil) a los **`72 meses (6 años)`** desde que se hizo exigible, siendo el acreedor un **menor de edad o persona interdicta**:
   - Para un acreedor adulto plenamente capaz, a los 72 meses la acción ordinaria civil de **5 años (`60 meses`, `Art. 2515 CC`)** ya está prescrita.
   - Para el acreedor menor o incapaz, la prescripción estuvo **suspendida** durante su incapacidad y **NO se extingue sino hasta cumplirse el tope máximo de `10 años` (`120 meses`, `Art. 2520 inc. 2° CC`)**, por lo que a los 72 meses la acción sigue plenamente viva.
   - Al igual que en la brecha anterior, el kernel Lean ([`CodigoCivil.lean`](../LeyChilena/Codigos/CodigoCivil.lean) `topeSuspensionPrescripcionExtintivaAniosArt2520 = 10` y [`CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean) `prescripcionEfectivaIncapazAnios false 8 = 10`) modela con total exactitud este tope de 10 años; tras detectarse esta brecha en `v1.0.0`, el subcomando CLI `leychilena prescripcion` y el servidor MCP incorporaron el flag explícito **`--acreedor-incapaz`** (`lake exe leychilena prescripcion --materia civil --meses 72 --acreedor-incapaz --json` → `prescrito: false`, mientras en `--materia comercial` mantiene `48` meses sin suspensión conforme al Art. 822 inc. 2° CCom, alcanzando **`110/110 = 100,0%`** en el benchmark ciego).

2. **Fundamento legal exacto (`Arts. 2509 N° 1 y 2, 2515, 2520 y 2524 CC`):**
   Bajo la máxima clásica *contra non valentem agere non currit praescriptio*, el **Art. 2520 CC** suspende la prescripción extintiva ordinaria y ejecutiva en favor de los menores, dementes, sordos o sordomudos que no puedan darse a entender claramente y quienes estén bajo patria potestad, tutela o curaduría (`Art. 2509 N° 1 CC`), así como entre cónyuges (`Art. 2509 inc. final`). La suspensión detiene el curso del plazo sin borrar el tiempo que hubiere corrido antes (si el crédito pertenecía a un adulto capaz y luego lo heredó un menor), cerrándose definitivamente toda suspensión a los **10 años** contados desde la exigibilidad (`Art. 2520 inc. 2° CC`), en armonía con el plazo máximo de saneamiento del Código Civil (`Arts. 1683, 2511`).

3. **¿Qué debe hacer un abogado o ciudadano?**
   - Antes de descartar una cobranza o acción civil que tenga entre **5 y 10 años de antigüedad**, verificar siempre **quién fue el titular del crédito durante ese lapso**: si el acreedor originario o su heredero era menor de 18 años o incapaz (o si acreedor y deudor eran cónyuges), replicar a la excepción de prescripción alegando y probando con certificados de nacimiento o sentencia de interdicción la **suspensión legal de los Arts. 2509 y 2520 del Código Civil**.
   - Verificar simultáneamente que no se trate de una acción mercantil (`Art. 822 CCom`), cambiaria (`Ley N° 18.092`) ni civil de corto tiempo (`Art. 2524 CC`, como honorarios profesionales de 2 años del Art. 2521 o proveedores al menudeo de 1 año del Art. 2522), donde la suspensión **no opera**.

---

## Síntesis de Otras Discordancias Verificadas en `LeyChilena/Analisis/*.lean`

Para ofrecer una visión 100% exhaustiva del repositorio, la siguiente tabla resume los demás teoremas prácticos formalizados en [`Discordancias.lean`](../LeyChilena/Analisis/Discordancias.lean) y [`NuevasDiscordancias.lean`](../LeyChilena/Analisis/NuevasDiscordancias.lean):

| Materia / Norma | Qué demuestra Lean 4 | Consejo Práctico Inmediato |
|---|---|---|
| **Compras Públicas y TCP (`Ley N° 19.886 Art. 24`, reformada por `Ley N° 21.634` desde `2024-12-12`)** | `compras_publicas_limites_tcp_y_suspension_ley21634`: el plazo de **10 días hábiles** ante el Tribunal de Contratación Pública (TCP) es **judicial (sábado hábil)**, excluye acciones civiles contractuales, y tras la Ley N° 21.634 **la reposición administrativa (5 días hábiles admin.) SÍ suspende** los 10 días ante el TCP. | Si impugna directamente ante el TCP, cuente **sábados como hábiles**. Si interpone reposición administrativa previa dentro de 5 días hábiles administrativos, desde el `2024-12-12` su plazo ante el TCP queda legalmente suspendido hasta la notificación o silencio. |
| **IVA Activo Fijo vs. Devolución por Error (`DL 825 Arts. 27 bis y 64` vs. `CT Art. 126`)** | `iva_exige_2_periodos_vs_devolucion_general`: el IVA vence el día 12 (20 para facturadores electrónicos; postergable hasta 2 meses para pymes Art. 14 D LIR), y el **Art. 27 bis** exige acumular remanente por activo fijo durante **2 períodos tributarios consecutivos** como mínimo. | No confundir el Art. 27 bis DL 825 con el Art. 126 CT: el Art. 27 bis no es devolución de un pago erróneo, sino un **anticipo financiero de crédito fiscal** que luego debe restituirse al Fisco mediante débitos fiscales normales o devolución adicional. |
| **Laguna en Plazos de Horas (`CC Art. 48`)** | `laguna_art48_plazos_de_horas`: el Art. 48 CC regula plazos de días, meses y años (completos hasta la medianoche), pero **omite toda regla general para plazos de horas**. | En plazos legales o contractuales en horas (v. gr., detención penal, retracto o licitaciones), computar **de momento a momento** dejando constancia fehaciente de hora y minuto exactos de inicio y término. |
| **Nacionalidad *Ius Soli* y Contraexcepción (`CPR Art. 10 N° 1`)** | `transeunte_sin_opcion_no_chileno` / `transeunte_con_opcion_es_chileno`: el hijo de extranjeros transeúntes nacido en Chile queda excluido del *ius soli* automático, pero conserva el **derecho constitucional de optar** por la nacionalidad chilena. | Impugnar calificaciones administrativas abusivas de "extranjero transeúntes" respecto de padres con ánimo de permanencia (jurisprudencia reiterada CS) o ejercer formalmente la declaración de opción dentro del año siguiente a cumplir 18 años. |
| **Orden Público de Consumo (`Ley N° 19.496 Arts. 16 letra e) y 21`)** | `clausula_abusiva_derrota_autonomia_voluntad` y `ley19496_art21_garantia_3_a_6_meses`: en contratos de adhesión, las limitaciones absolutas de responsabilidad son **nulas**, y para compras desde el `2022-03-24` (Ley N° 21.398, art. quinto transitorio) la garantía legal tripartita dura **6 meses** desde la recepción a libre elección del consumidor. | El consumidor con producto defectuoso dentro de los primeros **6 meses** elige libremente entre **cambio, reparación o devolución del dinero** (`3×3` extendido a `6 meses`), sin que el proveedor pueda imponerle servicio técnico previo ni cláusulas eximentes. |
| **Prescripción Penal y Sobreseimiento (`CP Art. 94` + `CPP Art. 250 letra c)`)** | `prescripcion_simple_delito_obliga_sobreseimiento`: transcurridos **60 meses (5 años)** en un simple delito sin interrupción ni suspensión, se extingue la acción penal y el juez **debe** dictar sobreseimiento definitivo. | Verificar ausencia de salida al extranjero que duplique el cómputo (`Art. 100 CP`), ausencia de comisión de nuevo delito (interrupción, `Art. 96 CP`) y fecha de formalización/procedimiento dirigido contra el imputado para pedir audiencia de sobreseimiento definitivo. |

---

## Nota de Transparencia Documental: Verificación de Jurisprudencia en `data/legalize-cl` y `data/chile-law`

Con total transparencia metodológica y técnica para abogados, académicos y auditores que inspeccionen las fuentes primarias del repositorio, se deja constancia expresa de la verificación física realizada sobre las carpetas de datos legislativos externos:

1. **`data/legalize-cl` (`0` carpetas o archivos de jurisprudencia):**
   - Contiene exactamente **`6.401` archivos Markdown** bajo `data/legalize-cl/cl/CL-{idNorma}.md` (además de `.git`, `.github`, `LICENSE` y `README.md`).
   - Su contenido corresponde **exclusivamente a legislación y normativa consolidada de la Biblioteca del Congreso Nacional (BCN — LeyChile)**: leyes, códigos, decretos con fuerza de ley (DFL), decretos leyes (DL), decretos supremos, tratados internacionales, leyes orgánicas constitucionales y leyes de quórum calificado (excluyendo incluso resoluciones y ordenanzas, según declara expresamente `data/legalize-cl/README.md`).
   - **No contiene ninguna carpeta ni archivo de jurisprudencia, sentencias judiciales ni dictámenes administrativos.**

2. **`data/chile-law` (`lexifina/chile-law` — `0` carpetas o archivos de jurisprudencia):**
   - Contiene **`382` directorios de cuerpos normativos** (`constitucion/`, 14 códigos `codigo-*`, `ordenanza-aduanas/`, y leyes/DL/DFL `ley-*`, `dl-*`, `dfl-*` desglosados por artículo `art-XXX.md`, con `4.622` versiones históricas fechadas en git), junto con las carpetas técnicas `data/` (`versions.json`, `laws.csv`, `commits.csv`, `corpus.sha256`, `parts.json`, `repo.json`, `es/`), `tools/`, `visualisations/` y `vulnerabilities/`, y el archivo de metadatos de país `jurisdiction.json` (que identifica la jurisdicción `"CL"`, no jurisprudencia).
   - El propio [`data/chile-law/README.md`](../data/chile-law/README.md) (sección *"Qué no muestra"*, línea 68) declara explícitamente:
     > *"Son 382 normas, no la totalidad de la legislación; no están aquí los reglamentos y otros decretos, las ordenanzas municipales **ni la jurisprudencia**."*
   - **No contiene ninguna carpeta ni archivo de jurisprudencia.**

3. **Origen real de los casos jurisprudenciales evaluados en `ley-chilena-lean`:**
   - Toda la validación jurisprudencial y administrativa del proyecto proviene del dataset curado y estructurado en **[`benchmarks/casos_ciegos_v1.json`](../benchmarks/casos_ciegos_v1.json)** (**`110` casos** documentados sobre criterios reales de la **Corte Suprema [`35`]**, **Tribunal Constitucional [`20`]**, **Contraloría General de la República [`25`]** y **Servicio de Impuestos Internos [`30`]**) y de las auditorías jurídicas en [`docs/validacion-abogado-experto.md`](./validacion-abogado-experto.md), [`docs/validacion-nuevas-discordancias.md`](./validacion-nuevas-discordancias.md) y [`docs/reporte-benchmark-v1.md`](./reporte-benchmark-v1.md).
   - Quienes deseen aportar nuevos fallos reales de tribunales superiores o dictámenes administrativos pueden hacerlo directamente mediante la ruta *Zero-Lean* descrita en [`docs/guia-juristas.md`](./guia-juristas.md).
