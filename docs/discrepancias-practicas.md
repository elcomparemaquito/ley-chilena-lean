# 7 Discrepancias Prácticas, Efectos Acantilado y Arbitrajes en la Ley Chilena (Verificados en Lean 4)

Al formalizar el derecho chileno en **Lean 4** —siguiendo la metodología de Lexifina de tratar las leyes como código verificable— emergen asimetrías matemáticas, *cliff effects* (efectos acantilado) y ventanas de arbitraje que afectan directamente a ciudadanos, pymes y contribuyentes.

Todos los cálculos y umbrales de este documento están demostrados formalmente (sin `sorry` ni axiomas adicionales) en [`LeyChilena/Analisis/CasosPracticos.lean`](../LeyChilena/Analisis/CasosPracticos.lean).

---

## 1. La Trampa Tributaria del Pago sin Reclamo: Vía Administrativa (Art. 126 N° 2) vs. Vía Judicial TTA (Art. 124 inc. 3°)

### Normas exactas
- **Código Tributario** (`DL 830`, `idNorma BCN: 6374`): **Arts. 53 inc. 3°** (interés penal diario, reformado por **Ley N° 21.713**), **123 bis** (Reposición Administrativa Voluntaria, RAV), **124 inc. 1° y 3°** (Reclamo ante TTA), **126** (Petición de devolución) y **200** (Prescripción fiscalizadora del SII).

### Falla o asimetría matemática
- Si un contribuyente comete un **error propio** al declarar y paga de más, el **Art. 126** le otorga **3 años corridos (1.095 días corridos)** para pedir devolución por vía administrativa.
- Pero si el SII emite una **liquidación o giro**, el **Art. 126 N° 2** prohíbe pedir devolución administrativa salvo *"error manifiesto"* de la liquidación o giro. El contribuyente solo tiene **90 días hábiles judiciales** para reclamar ante el TTA (**Art. 124**) o **30 días hábiles administrativos** para RAV (**Art. 123 bis**, con silencio negativo a los 90 días).
- **Matiz clave del Art. 124 inc. 3° CT**: si el contribuyente **paga el giro dentro de los 90 días hábiles**, cierra igualmente la vía administrativa del Art. 126 N° 2, pero la ley **amplía el plazo del reclamo judicial ante el TTA a 1 año corrido (365 días corridos)** —lo que sigue siendo **730 días corridos menos** que el plazo de 3 años por error propio, y **6 veces menor** que los **6 años corridos (2.190 días)** de fiscalización del SII bajo el **Art. 200** si no hubo declaración o fue maliciosamente falsa.

### Ejemplo práctico ciudadano
Una pyme recibe una liquidación del SII por **$8.000.000**. Para evitar el **interés penal diario** (tasa corriente CMF para operaciones reajustables de un año o más ≤ 2.000 UF incrementada en **3,5%**, vigente tras la **Ley N° 21.713** que derogó el antiguo 1,5% mensual) y embargos mientras reúne antecedentes:
- Si paga **después de vencidos los 90 días hábiles** sin haber reclamado, pierde **ambas** vías (administrativa Art. 126 N° 2 y judicial Art. 124) y no puede discutir el fondo.
- Si paga **dentro de los 90 días hábiles** y al día 105 presenta una solicitud administrativa bajo el Art. 126, ésta será **rechazada de plano** por el Art. 126 N° 2; su única salida es interponer **reclamo judicial ante el TTA** aprovechando la ampliación a **1 año** del Art. 124 inc. 3° (con los costos de litigación asociados).

### Oportunidad de mejora legislativa
Permitir que el pago oportuno dentro de los 90 días habilite también una revisión administrativa simplificada (sin forzar litigio judicial ante el TTA), y armonizar las unidades de cómputo entre plazos corridos, hábiles judiciales y hábiles administrativos.

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `trampa_pago_sin_reclamo_cierra_via_admin_y_amplia_tta` (`viaAdminArt126Disponible true = false`, `plazoJudicialTTACorridoSiPaga true = some 365`, diferencia `730` días corridos).
- `asimetria_sii_vs_contribuyente` (`2190` corridos SII vs `365` corridos TTA ampliado [razón `6`], `90` hábiles judiciales y `30` hábiles administrativos).

---

## 2. Arbitraje de Tramos en el Impuesto Global Complementario (*Income Splitting*)

### Normas exactas
- **Ley sobre Impuesto a la Renta** (`DL 824`, `idNorma BCN: 6368`): **Art. 52** (escala progresiva del Impuesto Global Complementario en UTA) y **Art. 14** (regímenes de integración y tope combinado de 44,45%).

### Falla o asimetría matemática
La escala del **Art. 52 LIR** grava por tramos anuales en Unidades Tributarias Anuales (UTA): `≤ 13,5 UTA` (**0%**), `13,5–30` (**4%**), `30–50` (**8%**), `50–70` (**13,5%**), `70–90` (**23%**), `90–120` (**30,4%**), `120–310` (**35%**) y `> 310` (**40%**).

Al tributar de forma **estrictamente individual** sin opción de declaración familiar conjunta ni atenuación de saltos marginales:
- **1 persona con 120 UTA** aprovecha solo **13,5 UTA exentas**, cae en el tramo del **30,4%** y paga exactamente **18,68 UTA** (`1.868.000` cienmilésimas de UTA).
- **4 socios/familiares con 30 UTA cada uno** (mismos **120 UTA** totales) multiplican el tramo exento a **54 UTA** (`4 × 13,5`), quedan en tasa marginal máxima del **4,0%** y pagan en conjunto solo **2,64 UTA** (`264.000` cienmilésimas).

### Ejemplo práctico ciudadano
Un profesional independiente o dueño único de una sociedad de servicios retira **120 UTA** (~$96 millones al año) y paga **18,68 UTA** (~$14,9 millones) de Global Complementario. Si esa misma renta bruta se distribuye legítimamente entre **4 socios** con participación y actividad efectiva equivalente a **30 UTA** cada uno, el impuesto total conjunto cae a **2,64 UTA** (~$2,1 millones): un **ahorro tributario de 16,04 UTA (~$12,8 millones, 85,9% menos impuesto)** sin cambiar el ingreso total generado.

> **Límites legales determinantes (matices reales):** El *income splitting* puramente artificial no es libre en Chile. Está restringido por: (i) la **Norma General Antielusión (NGA, Arts. 4 bis–4 quinquies CT)**, reformada por la **Ley N° 21.713**, que permite recalificar estructuras sin sustancia económica; (ii) la norma sobre **retiros desproporcionados** entre propietarios relacionados (**Art. 14 letra A N° 9 y Art. 21 inc. 1° LIR**, Ley N° 21.210), sancionados con el **impuesto único del 40%** si carecen de razones comerciales válidas; (iii) los requisitos de **sociedades de profesionales** (**Art. 42 N° 2 LIR**, Ley N° 21.420), donde todos los socios deben ejercer efectivamente su profesión; y (iv) las reglas especiales para **cónyuges** (**Art. 53 LIR**).

### Oportunidad de mejora legislativa
Introducir un régimen opcional de declaración conjunta familiar (o *income splitting* acotado con cociente familiar, como en Francia o Alemania) y suavizar el salto abrupto entre el tramo 13,5% → 23% → 30,4%.

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `arbitraje_global_complementario_120_uta` (`1868000` vs `264000`, ahorro exacto `1604000`, tasa marginal `3040` vs `400` diezmilésimas).

---

## 3. El "Sábado Mágico": Cuatro Calendarios Distintos para el Mismo Plazo de 15 Días

### Normas exactas
- **Código Procesal Penal** (`Ley 19.696`, `idNorma BCN: 176595`): **Art. 14**.
- **Código de Procedimiento Civil** (`Ley 1.552`, `idNorma BCN: 22740`): **Art. 66**.
- **Ley de Procedimientos Administrativos** (`Ley 19.880`, `idNorma BCN: 210676`): **Art. 25**.
- **Código Tributario** (`DL 830`, `idNorma BCN: 6374`): **Art. 10** (inc. 1° vs inc. 3°).

### Falla o asimetría matemática
Un mismo plazo legal de **15 días** iniciado un **lunes** (con 1 feriado el segundo miércoles) produce **tres vencimientos reales distintos** según la materia:
1. **Penal (`CPP Art. 14`)**: días **corridos** (incluye sábados, domingos y feriados) → vence en **15 días calendario**.
2. **Civil y juicio tributario ante TTA (`CPC Art. 66`)**: suspende solo en domingos y feriados; **el sábado SÍ cuenta como día hábil** → vence en **18 días calendario**.
3. **Administrativo y sede SII (`Ley 19.880 Art. 25` / `CT Art. 10 inc. 3°`)**: excluye sábados, domingos y festivos (**el sábado NO cuenta**) → vence en **22 días calendario**.

### Ejemplo práctico ciudadano
Un contribuyente recibe una resolución del SII un lunes. Su abogado calcula 15 días hábiles contando de lunes a viernes (como en la Ley 19.880 o en la etapa administrativa del SII, **CT Art. 10 inc. 3°**), pero la acción corresponde a un **juicio ante el Tribunal Tributario y Aduanero (TTA)** donde rige supletoriamente el **Art. 66 CPC** (sábados hábiles). Al presentar el escrito el día 21 calendario creyendo que aún le quedaba 1 día, el plazo había vencido **3 días antes** (día 18) y pierde el juicio por extemporaneidad.

### Oportunidad de mejora legislativa
Unificar el concepto de "día hábil" en todo el ordenamiento procesal y administrativo chileno (declarando el día sábado inhábil en el Art. 66 CPC, tal como ya rige en la Administración y en el Art. 10 inc. 3° CT).

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `sabado_magico_divergencia_15_dias` (`15` días en `.cppCorridos`, `18` en `.cpcJudicial`, `22` en `.ley19880Admin`).

---

## 4. Laboral: El Salto 60 → 90 Días y el Acantilado de Prescripción (2 años → 6 meses)

### Normas exactas
- **Código del Trabajo** (`DFL 1`, `idNorma BCN: 207436`): **Art. 168** (reclamación por despido y recargos) y **Art. 510** (prescripción de derechos y acciones).

### Falla o asimetría matemática
- **Salto estratégico (Art. 168)**: el plazo judicial para reclamar un despido es de **60 días hábiles**, pero interponer un reclamo ante la Inspección del Trabajo lo suspende hasta un tope absoluto de **90 días hábiles** (+50% de tiempo). Además, la indemnización por años de servicio sufre recargos escalonados del **30%** (Art. 161), **50%** (Art. 159/sin causal), **80%** (Art. 160) o **100%** (Art. 160 N° 1, 5 o 6 sin motivo plausible).
- **Acantilado de prescripción (Art. 510)**: mientras la relación laboral está vigente, los derechos prescriben en **2 años (24 meses)** desde que se hicieron exigibles; pero **al terminar el contrato**, las acciones derivadas de actos o contratos del trabajo caen abruptamente a **6 meses** (con tope de **12 meses** si hubo reclamo administrativo): una caída de **18 meses** en el umbral de extinción.

### Ejemplo práctico ciudadano
Un trabajador despedido por "necesidades de la empresa" (Art. 161) acude a la Inspección del Trabajo al día 55 hábil y el trámite dura 25 días hábiles: gracias a la suspensión del Art. 168, su plazo total útil llega a **85 días hábiles** (dentro del tope de 90) y puede demandar el recargo del 30%. En cambio, un excompañero que renunció y dejó pasar **7 meses** sin demandar **bonos o beneficios puramente contractuales** (o bien **horas extraordinarias** bajo el Art. 510 inc. 4°) descubre que su acción cayó en el acantilado de los **6 meses** del Art. 510 inc. 2°. *(Matiz jurisprudencial: la **Cuarta Sala de la Corte Suprema**, vía unificación de jurisprudencia, ha precisado que el plazo de **2 años** del inc. 1° subsiste para **derechos mínimos legales irrenunciables** —como ingreso mínimo o feriado legal—, mientras el de **6 meses** del inc. 2° rige para estipulaciones contractuales).*

### Oportunidad de mejora legislativa
Clarificar y armonizar en el Art. 510 CT la distinción entre prescripción de derechos (2 años) y prescripción de acciones post-término (6 meses), evitando que el término del contrato acorte plazos para prestaciones ya devengadas.

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `salto_60_a_90_con_inspeccion` (`60` sin reclamo vs `85` / tope `90` con reclamo).
- `acantilado_prescripcion_laboral_art510` (`24` meses derechos vs `6` meses acción post-término, brecha `18` meses).

---

## 5. Menores e Incapaces Desprotegidos en lo Comercial frente a lo Civil (4 años vs. tope 10 años)

### Normas exactas
- **Código de Comercio** (`idNorma BCN: 1974`): **Art. 822** (prescripción mercantil de 4 años).
- **Código Civil** (`idNorma BCN: 172986`): **Arts. 2509 y 2520** (suspensión de la prescripción a favor de menores e incapaces hasta por 10 años) y **Art. 1866** (vicios redhibitorios: 6 meses muebles / 1 año inmuebles).
- **Ley de Protección al Consumidor** (`Ley 19.496`, `idNorma BCN: 1160403`): **Art. 21** (garantía legal de 6 meses de libre elección).

### Falla o asimetría matemática
- En materia **civil**, la prescripción ordinaria de **5 años** se **suspende** en favor de menores o incapaces hasta un tope máximo total de **10 años** (Art. 2520 CC).
- En materia **comercial**, el **Art. 822 inc. 2° CCom** dispone expresamente que *"las prescripciones establecidas en este Código corren contra toda clase de personas"*: **no se suspende** para menores ni incapaces, manteniéndose fija en **4 años**.

### Ejemplo práctico ciudadano
Un menor de 10 años hereda un **crédito mercantil ordinario regulado por el Libro II del Código de Comercio sin plazo especial** (por ejemplo, un saldo de precio de una compraventa mercantil o un crédito derivado de un contrato de transporte del Art. 3° CCom; *nota: un pagaré prescribe en 1 año bajo los Arts. 98 y 107 de la Ley N° 18.092, no en 4 años*) cuyo representante legal omite cobrar. Si fuera un crédito civil ordinario, el plazo estaría suspendido durante su minoría de edad (con tope de 10 años, Art. 2520 CC). Por ser una obligación mercantil ordinaria bajo el Art. 822 CCom, **la acción prescribe irremisiblemente a los 4 años** (cuando el menor cumple 14), perdiendo el patrimonio sin haber tenido capacidad jurídica para litigar por sí mismo.

### Oportunidad de mejora legislativa
Incorporar en el Art. 822 CCom una regla de suspensión excepcional para menores e incapaces absolutos sin representante legal activo, o al menos una acción subsidiaria de restitución equivalente a la civil.

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `asimetria_incapaz_civil_vs_comercial` (`4` años en mercantil vs tope de `10` años en civil con 8 años de suspensión).

---

## 6. Estado con Ventaja Temporal: Invalidación Administrativa (1 año en BCN) vs. Fiscalización SII (3/6 años) y Silencio Fiscal

### Normas exactas
- **Ley de Procedimientos Administrativos** (`Ley 19.880`, `idNorma BCN: 210676`): **Art. 53** (invalidación), **Art. 64** (silencio positivo) y **Art. 65** (silencio negativo).
- **Código Tributario** (`DL 830`, `idNorma BCN: 6374`): **Art. 200** (prescripción SII).

### Falla o asimetría matemática y textual
1. **Asimetría temporal**: El texto vigente del **Art. 53 inc. 1° de la Ley 19.880** (`idNorma 210676`) —tras la reforma introducida por el **Art. 4 de la Ley N° 21.850** (DO 17-oct-2026), que redujo el antiguo plazo de 2 años— fija el límite de invalidación administrativa en **1 año** contado desde la notificación o publicación, mientras el **Art. 200 CT** otorga al SII **3 años** (u **6 años**) para revisar y liquidar impuestos.
2. **Asimetría del silencio**: Si un ciudadano solicita un permiso general (**Art. 64**) y la Administración no responde tras vencerse el plazo y denunciarse el incumplimiento (5 días hábiles), la solicitud se entiende **aprobada (silencio positivo)**. Pero si la solicitud afecta el **patrimonio fiscal** (**Art. 65**), el mismo retardo estatal produce **rechazo automático (silencio negativo)**.

### Ejemplo práctico ciudadano
Un contribuyente pide al SII la devolución de un saldo a favor o un beneficio con impacto fiscal. Aunque la autoridad demore meses sin responder y el ciudadano realice la denuncia de incumplimiento, el **Art. 65** convierte la inactividad del Estado en **denegación ficta** (silencio negativo), obligándolo a litigar. En contraste, si el SII detecta un error favorable al fisco al año 2,5, su facultad fiscalizadora bajo el **Art. 200 CT** sigue plenamente vigente.

### Oportunidad de mejora legislativa
Establecer plazos máximos efectivos con incentivos reales para la Administración en solicitudes con contenido patrimonial (por ejemplo, devengo automático de reajustes e intereses o silencio positivo acotado en devoluciones ya verificables).

### Teoremas Lean 4 (`CasosPracticos.lean`)
- `asimetria_invalidacion_admin_vs_sii` (`1` año Art. 53 Ley 19.880 reformado por Ley N° 21.850 vs `3` y `6` años CT Art. 200) y `art53_caduca_despues_de_1_ano` en `Ley19880.lean`.
- `silencio_positivo_vs_negativo_fiscal` (`.positivo` general vs `.negativo` cuando afecta patrimonio fiscal).

---

## 7. Brecha Etaria Sexuada en el Código Civil (12 vs. 14 años) frente a la Uniformidad Laboral e Igualdad Constitucional

### Normas exactas
- **Código Civil** (`idNorma BCN: 172986`): **Arts. 26 y 1447** (clasificación de impúberes e incapacidad absoluta).
- **Código del Trabajo** (`idNorma BCN: 207436`): **Art. 13** (capacidad laboral uniforme).
- **Constitución Política de la República** (`idNorma BCN: 242302`): **Art. 19 N° 2** (igualdad ante la ley entre hombres y mujeres).

### Falla o asimetría lógica
- Bajo los **Arts. 26 y 1447 del Código Civil**, la salida de la impubertad (y de la incapacidad absoluta hacia la incapacidad relativa) ocurre a los **14 años para el varón** y a los **12 años para la mujer**, generando una **brecha discriminatoria de 2 años** basada exclusivamente en el sexo.
- En contraste, el **Art. 13 del Código del Trabajo** fija una regla **neutra respecto al sexo**: trabajo prohibido bajo **15 años**, adolescente con autorización entre **15 y 17 años**, y plena capacidad desde los **18 años**.

### Ejemplo práctico ciudadano
Dos mellizos de **13 años** (un niño y una niña) ejecutan exactamente el mismo acto jurídico patrimonial sin autorización. Conforme al Art. 26 y Art. 1447 CC:
- El acto del **niño de 13 años** (impúber → **incapaz absoluto**) adolece de **nulidad absoluta**, no produce siquiera obligación natural ni admite caución.
- El acto de la **niña de 13 años** (menor adulta → **incapaz relativa**) solo adolece de **nulidad relativa**, puede ratificarse y sí admite caución.
A la misma edad, ambos tienen idéntica prohibición uniforme en el Art. 13 del Código del Trabajo y el mismo trato constitucional bajo el Art. 19 N° 2 CPR.

### Oportunidad de mejora legislativa
Reformar el **Art. 26 del Código Civil** para fijar un umbral único y neutro respecto al sexo (por ejemplo, **14 años** para toda persona, alineado con la Ley N° 20.084 de Responsabilidad Penal Adolescente y con el Art. 19 N° 2 CPR).

### Teoremas Lean 4 (`CasosPracticos.lean` y `Discordancias.lean`)
- `brecha_sexuada_cc_vs_uniformidad_laboral` (a los 13 años, varón `.impuber` vs mujer `.menorAdulto`, mientras `capacidadLaboralArt13` es idéntica para ambos).
- `discordancia_art26_cc_edad_pubertad` en `Discordancias.lean` (`respetaIgualdadSexo (clasificarEdad 13) = false`).

---

## 8. Validez y Límites de la Formalización Jurídica en Lean 4

Conforme a la auditoría jurídica experta ([`docs/validacion-abogado-experto.md`](./validacion-abogado-experto.md)):
- **Lo que Lean 4 captura con alta precisión:** Escalas progresivas por tramos (LIR Art. 52), cómputo discreto de calendarios y días hábiles/inhábiles (CPC, CT, CPP, Ley 19.880), umbrales etarios y de prescripción (Arts. 26 CC, 168/510 CT, 822 CCom), jerarquía normativa (`JerarquiaNormativa`) y consistencia frente a reformas recientes (como la Ley N° 21.850).
- **Límites estructurales fuera del núcleo deductivo puro:** El verificador de tipos no evalúa por sí solo cláusulas abiertas o fácticas como la **sustancia económica / simulación** (NGA Arts. 4 bis–quinquies CT), el **propósito comercial válido** en retiros desproporcionados (Art. 14 A N° 9 LIR), el **"error manifiesto"** (Art. 126 N° 2 CT), ni la calificación jurisprudencial sobre si una prestación laboral tiene fuente legal irrenunciable o contractual (Art. 510 CT). Estos elementos deben modelarse como **hipótesis explícitas** en el supuesto de hecho o quedar delimitados como frontera donde termina la deducción formal y comienza la apreciación judicial.
