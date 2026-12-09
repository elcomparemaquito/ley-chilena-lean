# Auditoría Jurídica Experta: 5 Nuevas Discordancias Normativas (`NuevasDiscordancias.lean`)

**Auditor:** Abogado Chileno Experto / Auditor Jurídico (`abogado-experto`)  
**Alcance:** Revisión adversarial de los 5 nuevos casos propuestos en `#119` y formalizados en [`LeyChilena/Analisis/NuevasDiscordancias.lean`](file:///C:/Users/56989/.gemini/antigravity/scratch/ley-chilena-lean/LeyChilena/Analisis/NuevasDiscordancias.lean), contrastados con `data/corpus/*.json`, reformas vigentes (Leyes N° 21.563, 21.634, 21.655, 21.719 y 21.855) y jurisprudencia (CS, CPLT, TCP, SII).

---

## Resumen Ejecutivo de Veredictos

| # | Caso (`NuevasDiscordancias.lean`) | Veredicto | Hallazgo Principal |
|---|---|---|---|
| 1 | Insolvencia vs. Código Civil (`Ley 20.720` Arts. 28/244 vs `CC` Art. 2472 N° 4 y 8) | **VÁLIDO CON MATICES** | Regla vigente tras **Ley N° 21.563**, pero `NuevasDiscordancias.lean` omite el **Art. 2472 N° 5 CC** (y Art. 163 bis CT / Art. 244 N° 2), que protege remuneraciones, cotizaciones e indemnizaciones de liquidación hasta **90 UF** antes del N° 8. |
| 2 | Datos Personales vs. Transparencia (`Ley 19.628` Art. 16 vs `Ley 20.285` Arts. 14 y 24) | **VÁLIDO CON MATICES** | El Art. 16 Ley 19.628 **sigue vigente** hoy (la **Ley N° 21.855** postergó la entrada en vigencia de la **Ley N° 21.719** hasta el **15-oct-2027**). Además, el recurso del Art. 16 es ante un **Juez de Letras Civil** (plazos judiciales), no administrativo. |
| 3 | Compras Públicas vs. Ley 19.880 (`Ley 19.886` Art. 24 vs `Ley 19.880` Arts. 53 y 59) | **REQUIERE CORRECCIÓN** | La **Ley N° 21.634** estableció que la reposición administrativa **SÍ suspende** el plazo de 10 días hábiles ante el TCP (eliminando el riesgo de caducidad descrito en `#119`). Además, el plazo ante el TCP es **judicial**, no `DiasHabilesAdmin`. |
| 4 | IVA vs. Código Tributario (`DL 825` Arts. 27 bis y 64 vs `CT` Arts. 10 y 126) | **VÁLIDO CON MATICES** | Textos vigentes exactos, pero no son reglas antagónicas: Art. 27 bis es un **beneficio de devolución anticipada** (sujeto a restitución), no una devolución por error propio del Art. 126 CT. Art. 64 contempla además postergación de 2 meses para pymes (Art. 14 D LIR). |
| 5 | Migración: Fractura Interna Hábiles vs. Corridos (`Ley 21.325` Arts. 139, 141 y 179 vs `Ley 19.880` Art. 25) | **VÁLIDO** | Fractura real y vigente (no alterada por **Ley N° 21.655**): sanciones menores siguen `Ley 19.880` (días hábiles administrativos), mientras expulsión excluye la vía administrativa y fija **10 días corridos** ante Corte de Apelaciones. |

---

## Análisis Detallado Caso por Caso

### 1. Insolvencia vs. Código Civil (`Ley 20.720` Arts. 28 & 244 vs `CC` Art. 2472 N° 4 & 8)
- **Veredicto:** `VÁLIDO CON MATICES`
- **Verificación normativa (incluyendo Ley N° 21.563):**
  - Confirmado en `data/corpus/1058072.json`: el Art. 28 otorga preferencia del **N° 4 del Art. 2472 CC** a los honorarios del Veedor, y el Art. 244 N° 1 permite al Liquidador pagar los créditos de los **N° 1 y N° 4 sin verificación previa**. En contraste, el Art. 244 N° 3 restringe el pago administrativo inmediato de las indemnizaciones laborales del **N° 8** a la suficiencia documental y al tope de **1 mes de remuneración por cada año de servicio y fracción superior a 6 meses**.
  - La **Ley N° 21.563** (vigente desde agosto de 2023) mantuvo este esquema y reforzó los deberes de fiscalización y pago oportuno de prestaciones laborales/previsionales por el Liquidador.
- **Matices y límites de `NuevasDiscordancias.lean`:**
  - `ordenPrelacionArt2472` modela solo el `N° 4` y el `N° 8`, omitiendo una pieza central del sistema concursal laboral chileno: el **Art. 2472 N° 5 CC** (en relación con el **Art. 163 bis CT** y **Art. 244 N° 2 Ley 20.720**), que sitúa inmediatamente después del N° 4 (y antes del N° 8) a las remuneraciones, cotizaciones previsionales y la indemnización por años de servicio derivada de la liquidación hasta un tope de **90 UF**, pagaderas también **sin necesidad de verificación** (previa convicción documental del Liquidador).
  - Asimismo, el pago administrativo del Art. 244 está condicionado a la existencia de fondos suficientes y a precaver que el activo remanente cubra los gastos del procedimiento y los créditos de mejor derecho.

---

### 2. Datos Personales vs. Transparencia (`Ley 19.628` Art. 16 vs `Ley 20.285` Arts. 14 & 24)
- **Veredicto:** `VÁLIDO CON MATICES`
- **Verificación normativa y vacancia legal (Ley N° 21.719 y Ley N° 21.855):**
  - **Vigencia actual:** La **Ley N° 21.719** (publicada el 13-dic-2024) reemplaza este esquema creando la *Agencia de Protección de Datos Personales* y un procedimiento sancionatorio/reclamatorio unificado; **sin embargo**, la **Ley N° 21.855** postergó su entrada en vigencia general hasta el **15 de octubre de 2027**. Por lo tanto, a la fecha (diciembre de 2026), el **Art. 16 de la Ley N° 19.628** sigue plenamente vigente.
  - **Jurisprudencia CPLT:** En la práctica, el **Consejo para la Transparencia (CPLT)** ha admitido amparos bajo la Ley N° 20.285 cuando un ciudadano solicita sus propios datos personales a un órgano público (aplicando el principio de acceso a información pública y los estándares de derechos ARCO), existiendo una superposición real de vías entre el amparo administrativo ante el CPLT (20 + 15 días hábiles) y el *habeas data* judicial ante el Juez de Letras en lo Civil (2 días hábiles del responsable para pronunciarse, Art. 16 Ley 19.628).
- **Límites en `NuevasDiscordancias.lean`:**
  - El archivo no registra la **vacancia legal** de la Ley N° 21.719 (vigencia futura el 15-oct-2027), que derogará esta colisión procesal.
  - Si bien la respuesta del órgano público bajo el Art. 16 Ley 19.628 es de 2 días hábiles, el reclamo posterior se tramita ante un **Juez de Letras en lo Civil** (sede jurisdiccional), no en sede administrativa.

---

### 3. Compras Públicas vs. Ley 19.880 (`Ley 19.886` Art. 24 vs `Ley 19.880` Arts. 53 & 59)
- **Veredicto:** `REQUIERE CORRECCIÓN`
- **Verificación normativa (reforma de la Ley N° 21.634):**
  1. **Exclusión de acciones civiles (Válido):** Confirmado en `data/corpus/213004.json`: tras la **Ley N° 21.634**, el Art. 24 amplió la competencia del TCP a impugnaciones durante la **ejecución del contrato administrativo** (N° 2) y nulidad por probidad, pero mantiene la exclusión de las acciones civiles contractuales ordinarias.
  2. **Error sobre el riesgo de caducidad por reposición (Refutado por Ley N° 21.634):** La narrativa de `#119` sostiene que interponer primero la reposición administrativa del Art. 59 Ley 19.880 (5 días) genera un riesgo de caducidad frente al plazo fatal de **10 días hábiles** ante el TCP. Sin embargo, la **Ley N° 21.634** incorporó expresamente que **la interposición del recurso administrativo de reposición SUSPENDE el cómputo del plazo de 10 días hábiles para demandar ante el TCP** (corriendo los 10 días hábiles desde la notificación de lo resuelto o la certificación de silencio).
  3. **Error de tipado en `NuevasDiscordancias.lean`:** En la línea 82, `plazoImpugnacionTCPArt24` está tipado como **`DiasHabilesAdmin := ⟨10⟩`**. Al ser el TCP un tribunal jurisdiccional (Art. 24 bis remite a la Ley N° 20.886 y reglas procesales judiciales), su plazo de 10 días hábiles ante el tribunal **no es `DiasHabilesAdmin`** (que excluye sábados), sino de días hábiles judiciales (`DiasHabilesJudiciales`, Art. 66 CPC), a diferencia de `plazoReposicionArt59 : DiasHabilesAdmin := ⟨5⟩`.

---

### 4. IVA vs. Código Tributario (`DL 825` Arts. 27 bis & 64 vs `CT` Arts. 10 & 126)
- **Veredicto:** `VÁLIDO CON MATICES`
- **Verificación normativa:**
  - Confirmado en `data/corpus/6369.json`: el Art. 64 fija el pago mensual del IVA hasta el **día 12 de cada mes** (con regla especial de postergación de hasta 2 meses para pymes < 100.000 UF acogidas al Art. 14 D o régimen general en el inciso 3°, y prórroga administrativa al día 20 para facturadores electrónicos), y el Art. 27 bis exige acumular remanente de crédito fiscal de activo fijo durante **2 períodos tributarios consecutivos como mínimo**.
- **Matices:**
  - No existe una antinomia o contradicción jurídica entre el Art. 27 bis DL 825 y el Art. 126 CT: el Art. 27 bis regula un **mecanismo de financiamiento/devolución anticipada** de crédito fiscal legítimo (que luego debe restituirse al Fisco vía débito fiscal), mientras el Art. 126 CT regula la repetición de **pagos indebidos o por error propio**.
  - En `NuevasDiscordancias.lean`, comparar `periodosMinimosRemanenteArt27Bis = 2` (meses de acumulación para activar un beneficio) con `plazoDevolucionErrorPropioCTArt126 = 1095` (días corridos de caducidad) contrasta magnitudes de distinta naturaleza jurídica.

---

### 5. Migración — Fractura interna de cómputo de plazos (`Ley 21.325` Arts. 139, 141 & 179 vs `Ley 19.880` Art. 25)
- **Veredicto:** `VÁLIDO`
- **Verificación normativa (incluyendo Ley N° 21.655):**
  - Confirmado en `data/corpus/1158549.json` y legislación vigente:
    - **Art. 179 Ley 21.325:** Remite al Art. 25 de la Ley N° 19.880 para el cómputo de plazos de días hábiles (días hábiles administrativos: excluye sábados, domingos y festivos).
    - **Art. 139 Ley 21.325:** Permite interponer los recursos administrativos de la Ley N° 19.880 contra resoluciones migratorias, ***"exceptuando la medida de expulsión"***.
    - **Art. 141 Ley 21.325:** Fija para la expulsión un recurso judicial fundado ante la Corte de Apelaciones dentro de **10 días corridos** desde la notificación (con efecto suspensivo y vista preferente).
  - La **Ley N° 21.655** (febrero de 2024) modificó reglas de reconducción y plazos de refugio (p. ej. 7 días hábiles para formalizar solicitud), pero **mantuvo intacta** esta fractura procedimental del Art. 141.
- **Evaluación en `NuevasDiscordancias.lean`:** La formalización mediante `ViaYPlazoMigratorio` distinguiendo `DiasHabilesAdmin ⟨5⟩` frente a `DiasCorridos ⟨10⟩` es exacta y aprovecha correctamente los tipos diferenciados del kernel.

---

## Correcciones Recomendadas a `@lean-architect`

1. **Caso 3 (`NuevasDiscordancias.lean` líneas 82–96):**
   - Cambiar el tipo de `plazoImpugnacionTCPArt24` de `DiasHabilesAdmin` a **`DiasHabilesJudiciales`** (el TCP es un tribunal jurisdiccional, no un órgano administrativo).
   - Actualizar el comentario/modelo para reflejar que, tras la **Ley N° 21.634**, la reposición administrativa **suspende** el plazo de 10 días ante el TCP (no genera caducidad automática).
2. **Caso 1 (`NuevasDiscordancias.lean` líneas 30–45):**
   - Incorporar `"remuneracionesY90UFLiquidacionN5" => 5` en `ordenPrelacionArt2472` (Art. 2472 N° 5 CC / Art. 163 bis CT / Art. 244 N° 2 Ley 20.720) para no sobrerrepresentar la postergación laboral mostrando solo N° 4 vs. N° 8.
3. **Caso 2 (`NuevasDiscordancias.lean` líneas 47–78):**
   - Documentar explícitamente en el docstring la vacancia legal de la **Ley N° 21.719** (postergada por **Ley N° 21.855** hasta el **15-oct-2027**).
