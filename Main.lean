/-
  Main.lean
  Interfaz de línea de comandos (CLI) ejecutable de `ley-chilena-lean` (`lake exe leychilena`).
  Subcomandos:
    - `igc --uta <N> [--socios <K>] [--json]`
    - `prescripcion --materia <civil|comercial|laboral|tributario|penal|cambiaria> --meses <M> [--json]`
    - `plazo --regimen <corridos|judicial|admin> --dias <D> [--json]`
    - `silencio-admin [--patrimonio-fiscal] [--json]`
    - `auditar [--json]`
-/

import LeyChilena
import LeyChilena.Analisis.Expediente
import LeyChilena.Codigos.Cotejo

open LeyChilena.Kernel
open LeyChilena.Kernel.Lint
open LeyChilena.Leyes.DL824_LIR
open LeyChilena.Leyes.Ley19880
open LeyChilena.Codigos.CodigoCivil
open LeyChilena.Codigos.CodigoComercio
open LeyChilena.Codigos.CodigoTrabajo
open LeyChilena.Codigos.Finiquito
open LeyChilena.Codigos.CodigoTributario
open LeyChilena.Codigos.CodigoPenal
open LeyChilena.Leyes.Ley18092
open LeyChilena.Analisis.CasosPracticos
open LeyChilena.Analisis.AuditoriaCompleta
open LeyChilena.LintBoletines

private def jsonEsc (s : String) : String :=
  s.replace "\\" "\\\\" |>.replace "\"" "'"

private def jsonStrArr (items : List String) : String :=
  let quoted := items.map (fun s => s!"\"{jsonEsc s}\"")
  s!"[{String.intercalate ", " quoted}]"

private def getOpt (args : List String) (flag : String) : Option String :=
  match args with
  | [] => none
  | k :: v :: rest => if k == flag then some v else getOpt (v :: rest) flag
  | [_] => none

private def hasFlag (args : List String) (flag : String) : Bool :=
  args.contains flag

private def formatDiezMilesimasUTA (val : Nat) : String :=
  -- val está en diezmilésimos de MilliUTA (1 UTA = 10_000_000)
  let entero := val / 10000000
  let frac := (val % 10000000) / 100000 -- 2 decimales
  let fracStr := if frac < 10 then s!"0{frac}" else s!"{frac}"
  s!"{entero}.{fracStr}"

private def runEscala52 (args : List String) : IO UInt32 := do
  let ["--mili-uta", s] := args | return 2
  let some r := s.toNat? | return 2
  let aportes := tramosArt52.map (aporteArt52 r)
  IO.println s!"\{\"impuesto\":{calcularIGCArt52Escala r},\"tasa\":{tasaMarginalArt52 r},\"tramos\":{aportes}}"
  return 0

private def runIgc (args : List String) : IO UInt32 := do
  let some uta := (getOpt args "--uta").bind String.toNat? | return 2
  let some socios := if hasFlag args "--socios" then (getOpt args "--socios").bind String.toNat?
                     else some 1 | return 2
  if socios == 0 then return 2
  let json := hasFlag args "--json"
  let totalMilli := uta * 1000
  let igcTotal := calcularIGCArt52Escala totalMilli
  let tasa := tasaMarginalArt52 totalMilli
  let porSocioMilli := totalMilli / socios
  let igcSplit := socios * calcularIGCArt52Escala porSocioMilli
  let ahorro := igcTotal - igcSplit
  if json then
    let herm := "Escala progresiva Art. 52 DL 824 aplicada asumiendo cumplimiento sustantivo (sin NGA ni retiro desproporcionado)."
    let walton := jsonStrArr
      [ "¿Existe sustancia económica y razón de negocios no elusiva (NGA Arts. 4 bis–quinquies CT)?"
      , "¿Hay retiros desproporcionados entre socios relacionados (Art. 14 A N° 9 / Art. 21 LIR 40%)?"
      , "¿Aplica régimen especial de sociedad de profesionales (Art. 42 N° 2) o cónyuges (Art. 53 LIR)?" ]
    IO.println s!"\{\"uta\": {uta}, \"socios\": {socios}, \"impuesto_individual_uta\": {formatDiezMilesimasUTA igcTotal}, \"impuesto_split_uta\": {formatDiezMilesimasUTA igcSplit}, \"ahorro_uta\": {formatDiezMilesimasUTA ahorro}, \"tasa_marginal_diezmilesimos\": {tasa}, \"norma\": \"DL 824 Art. 52 (idNorma 6368)\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
  else
    IO.println s!"IGC DL 824 Art. 52 | Renta: {uta} UTA | Socios: {socios}"
    IO.println s!"  Impuesto individual: {formatDiezMilesimasUTA igcTotal} UTA (tasa marginal {tasa / 100}.{tasa % 100}%)"
    if socios > 1 then
      IO.println s!"  Impuesto con {socios} socios: {formatDiezMilesimasUTA igcSplit} UTA (ahorro: {formatDiezMilesimasUTA ahorro} UTA; requiere NGA y Art. 14 A N° 9)"
  return 0

private def validatePrescripcionFlags (args : List String) : IO (Option String) := do
  let rec go : List String → IO (Option String)
    | [] => pure none
    | "--materia" :: _ :: rest => go rest
    | "--meses" :: _ :: rest => go rest
    | "--derecho-minimo-legal" :: rest => go rest
    | "--acreedor-incapaz" :: rest => go rest
    | "--json" :: rest => go rest
    | flag :: _ => pure (some flag)
  go args

private def runPrescripcion (args : List String) : IO UInt32 := do
  if let some badFlag ← validatePrescripcionFlags args then
    IO.eprintln s!"Error: flag desconocido '{badFlag}' en prescripcion (válidos: --materia, --meses, --derecho-minimo-legal, --acreedor-incapaz, --json)."
    return 1
  let materia := (getOpt args "--materia").getD "civil"
  let meses ← match getOpt args "--meses" with
    | none => pure 0
    | some s =>
      match s.toNat? with
      | some m => pure m
      | none =>
        IO.eprintln s!"Error: --meses inválido '{s}' (debe ser un entero no negativo)."
        return 1
  let derechoMinimoLegal := hasFlag args "--derecho-minimo-legal"
  let acreedorIncapaz := hasFlag args "--acreedor-incapaz"
  let json := hasFlag args "--json"
  let (prescrito, plazoBase, cita) ←
    match materia with
    | "civil" =>
      if acreedorIncapaz then
        pure (decide (meses >= 120), 120, "CC Arts. 2509 y 2520 (suspensión a favor de incapaces hasta 10 años / 120 meses)")
      else
        let p := plazoPrescripcionCivilAnios .ordinaria * 12
        pure (decide (meses >= p), p, "CC Art. 2515 (5 años / 60 meses)")
    | "comercial" =>
      let p := plazoPrescripcionComercialAnios * 12
      let c := if acreedorIncapaz then
        "CCom Art. 822 inc. 2° (4 años / 48 meses; corre contra incapaces sin suspensión)"
      else
        "CCom Art. 822 (4 años / 48 meses; corre contra toda persona)"
      pure (decide (meses >= p), p, c)
    | "laboral" =>
      if derechoMinimoLegal then
        let p := plazoPrescripcionLaboralMeses .derechoGeneralCT
        pure (decide (meses >= p), p, "CT Art. 510 inc. 1° / Cuarta Sala CS (24 meses derechos mínimos legales)")
      else
        let p := plazoPrescripcionLaboralMeses .accionContratoTerminado
        pure (decide (meses >= p), p, "CT Art. 510 inc. 2° (6 meses acciones post-término; 24 meses derechos mínimos)")
    | "tributario" =>
      pure (decide (meses >= 36), 36, "CT Art. 200 (3 años / 36 meses ordinario; 6 años / 72 meses sin declaración/maliciosa)")
    | "penal" =>
      pure (estaPrescritaAccionPenal .simpleDelito meses,
            plazoPrescripcionMeses .simpleDelito,
            "CP Art. 94 (5 años / 60 meses simple delito)")
    | "cambiaria" =>
      pure (decide (meses >= 12), 12, "Ley 18.092 Arts. 98 y 107 (1 año / 12 meses pagaré/letra)")
    | other =>
      IO.eprintln s!"Error: --materia desconocida '{other}' (válidos: civil, comercial, laboral, tributario, penal, cambiaria)."
      return 1
  if json then
    let herm :=
      match materia with
      | "laboral" =>
        if derechoMinimoLegal then
          "Tesis Cuarta Sala CS: derechos mínimos legales irrenunciables prescriben en 2 años (Art. 510 inc. 1° CT)."
        else
          "Regla Art. 510 inc. 2° CT: acciones provenientes de actos y contratos prescriben en 6 meses desde el término."
      | "civil" =>
        if acreedorIncapaz then
          "Suspensión de prescripción extintiva ordinaria a favor de incapaces hasta 10 años (Arts. 2509 y 2520 CC)."
        else
          "Prescripción extintiva ordinaria de 5 años sin causal de suspensión o interrupción (Art. 2515 CC)."
      | "comercial" =>
        "Regla especial mercantil de 4 años que corre contra toda persona sin suspensión a incapaces (Art. 822 CCom)."
      | "tributario" =>
        "Plazo ordinario SII de 3 años (Art. 200 inc. 1° CT; ampliable a 6 años sin declaración o declaración maliciosamente falsa)."
      | "cambiaria" =>
        "Lex specialis cambiaria de 1 año desde el vencimiento (Arts. 98 y 107 Ley N° 18.092; interrupción personal Art. 100)."
      | _ =>
        "Plazo base de prescripción penal de 5 años para simples delitos desde comisión (Arts. 94 y 95 CP)."
    let walton := jsonStrArr
      [ "¿Hubo interrupción civil o natural, o suspensión administrativa (ej. reclamo ante Inspección del Trabajo)?"
      , "¿La pretensión versa sobre un derecho mínimo legal irrenunciable o un beneficio contractual?"
      , "¿Existen hechos que amplíen el plazo (ej. declaración maliciosamente falsa Art. 200 inc. 2° CT)?" ]
    IO.println s!"\{\"materia\": \"{materia}\", \"meses\": {meses}, \"plazo_base_meses\": {plazoBase}, \"prescrito\": {prescrito}, \"derecho_minimo_legal\": {derechoMinimoLegal}, \"acreedor_incapaz\": {acreedorIncapaz}, \"cita\": \"{jsonEsc cita}\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
  else
    IO.println s!"Prescripción ({materia}) | Meses: {meses} / Plazo: {plazoBase} -> prescrito={prescrito} [{cita}]"
  return 0

private def parseRegimenReal? (s : String) : Option RegimenPlazoReal :=
  match s with
  | "corridos"   => some .corridosCivilArt50
  | "cpp"        => some .corridosPenalCPPArt14
  | "judicial"   => some .habilesJudicialesCPCArt66
  | "admin"      => some .habilesAdminLey19880Art25
  | "tributario" => some .habilesTributarioSIIArt10
  | "migracion"  => some .migracionExpulsionArt141
  | _            => none

private def parseModoNotif? (s : String) : Option ModoNotificacion :=
  match s with
  | "directa"     => some .directaEstadoDiario
  | "carta-admin" => some .cartaCertificadaAdminArt46
  | "carta-sii"   => some .cartaCertificadaSIIArt11
  | _             => none

private def parseAmbitoRegion? (s : String) : Option (Option AmbitoFeriado) :=
  match s with
  | "nacional" | "resto-nuble" => some none
  | "arica"    => some (some .regionalArica)
  | "chillan" | "chillan-viejo" => some (some .chillanYChillanViejo)
  | "bancario" => some (some .bancario)
  | _          => none

private def runPlazo (args : List String) : IO UInt32 := do
  let regStr := (getOpt args "--regimen").getD "admin"
  let diasStr? := getOpt args "--dias"
  let dias : Nat ← match diasStr? with
    | none => pure 15
    | some s =>
      match s.toNat? with
      | some d => pure d
      | none =>
        IO.eprintln s!"Error: --dias inválido '{s}' (debe ser un entero no negativo)."
        return 1
  let reg ← match parseRegimenReal? regStr with
    | some r => pure r
    | none =>
      IO.eprintln s!"Error: --regimen desconocido '{regStr}' (válidos: corridos, cpp, judicial, admin, tributario, migracion)."
      return 1
  let notifStr := (getOpt args "--notificacion").getD "directa"
  let modo ← match parseModoNotif? notifStr with
    | some m => pure m
    | none =>
      IO.eprintln s!"Error: --notificacion desconocida '{notifStr}' (válidos: directa, carta-admin, carta-sii)."
      return 1
  let regionStr := (getOpt args "--region").getD "nacional"
  let ambito ← match parseAmbitoRegion? regionStr with
    | some a => pure a
    | none =>
      IO.eprintln s!"Error: ámbito desconocido o ambiguo '{regionStr}'. Use --region nacional, arica, chillan, chillan-viejo, resto-nuble o bancario."
      return 1
  let json := hasFlag args "--json"
  match getOpt args "--desde" with
  | some desdeStr =>
    match Fecha.parseISO? desdeStr with
    | none =>
      IO.eprintln s!"Error: fecha inválida '{desdeStr}' (use formato YYYY-MM-DD)."
      return 1
    | some fActo =>
      if !fActo.esValida then
        IO.eprintln s!"Error: fecha calendario inexistente '{desdeStr}'."
        return 1
      let some res := plazoConCobertura reg dias fActo ambito modo
        | IO.eprintln "Error: calendario fuera de cobertura (2020–2030), incluida notificación y prórroga."
          return 1
      let cita := s!"{res.referencia.nombreNorma} Art. {res.referencia.articulo}"
      if json then
        let herm := s!"Cómputo bajo régimen '{regStr}' con notificación '{notifStr}' en ámbito '{regionStr}' sobre calendario oficial 2020–2030."
        let walton := jsonStrArr
          [ "¿El tribunal decretó habilitación de feriados o días inhábiles por motivos justificados (Art. 60/66 CPC)?"
          , "¿La notificación por carta certificada se practicó en comuna distinta o existe feriado comunal ad-hoc?"
          , "¿El plazo es fatal de parte o propio del tribunal (Art. 64 CPC)?" ]
        IO.println s!"\{\"regimen\": \"{regStr}\", \"notificacion\": \"{notifStr}\", \"region\": \"{regionStr}\", \"fecha_acto\": \"{fActo.formatISO}\", \"fecha_inicio\": \"{res.fechaInicio.formatISO}\", \"fecha_vencimiento\": \"{res.fechaVencimiento.formatISO}\", \"dias_plazo\": {res.diasPlazoSolicitados}, \"dias_calendario_totales\": {res.diasCalendarioTotales}, \"sabados_saltados\": {res.sabadosSaltados}, \"domingos_saltados\": {res.domingosSaltados}, \"feriados_saltados\": {res.feriadosSaltados}, \"aplico_prorroga\": {res.aplicoProrroga}, \"cita\": \"{jsonEsc cita}\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
      else
        IO.println s!"Plazo ({regStr}, {regionStr}, notif={notifStr}) | {dias} días desde {res.fechaInicio.formatISO} -> vence {res.fechaVencimiento.formatISO} ({res.diasCalendarioTotales} días cal., sáb={res.sabadosSaltados}, dom={res.domingosSaltados}, fer={res.feriadosSaltados}, prórroga={res.aplicoProrroga}) [{cita}]"
      return 0
  | none =>
    let (regLegacy, cita) : RegimenPlazo × String :=
      match regStr with
      | "corridos" | "cpp" | "migracion" => (.cppCorridos, "CC Art. 50 / CPP Art. 14")
      | "judicial" => (.cpcJudicial, "CPC Art. 66 (sábado hábil)")
      | _          => (.ley19880Admin, "Ley 19.880 Art. 25 / CT Art. 10 inc. 3° (sábado inhábil)")
    let diasCal := diasCalendarioParaPlazo regLegacy dias (fun _ => false)
    if json then
      let herm := s!"Cómputo teórico sin feriados calendario bajo régimen '{regStr}'."
      let walton := jsonStrArr [ "¿Cuál es la fecha exacta de inicio (--desde) para descontar feriados oficiales de Chile?" ]
      IO.println s!"\{\"regimen\": \"{regStr}\", \"dias_habiles_objetivo\": {dias}, \"dias_calendario_sin_feriados\": {diasCal}, \"cita\": \"{jsonEsc cita}\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
    else
      IO.println s!"Plazo ({regStr}) | {dias} días -> {diasCal} días calendario (sin feriados adicionales) [{cita}]"
    return 0

private def runSilencioAdmin (args : List String) : IO UInt32 := do
  let fiscal := hasFlag args "--patrimonio-fiscal"
  let json := hasFlag args "--json"
  let res := evaluarSilencioAdmin
    { plazoVencidoSinResolucion := true
      denunciaIncumplimientoRealizada := true
      diasHabilesTrasDenuncia := 5
      afectaPatrimonioFiscal := fiscal }
  let resStr := match res with
    | .positivo => "positivo"
    | .negativo => "negativo"
    | .sinSilencio => "sinSilencio"
  if json then
    IO.println s!"\{\"afecta_patrimonio_fiscal\": {fiscal}, \"resultado\": \"{resStr}\", \"cita\": \"Ley 19.880 Arts. 64-65 (idNorma 210676)\"}"
  else
    IO.println s!"Silencio Administrativo (afectaPatrimonioFiscal={fiscal}) -> {resStr} [Ley 19.880 Arts. 64-65]"
  return 0

private def estadoVigenciaStr : EstadoVigencia → String
  | .vigente         => "vigente"
  | .derogada        => "derogada"
  | .enVacanciaLegal => "enVacanciaLegal"
  | .noPromulgada    => "noPromulgada"

private def runVigencia (args : List String) : IO UInt32 := do
  let regla ← match getOpt args "--regla" with
    | some r => pure r
    | none =>
      IO.eprintln "Error: debe especificar --regla <id> (ej. ley19880-art53, ctrab-art22-jornada)."
      return 1
  let fechaStr ← match getOpt args "--fecha-hecho" with
    | some f => pure f
    | none =>
      IO.eprintln "Error: debe especificar --fecha-hecho <YYYY-MM-DD>."
      return 1
  let fecha ← match Fecha.parseISO? fechaStr with
    | some f =>
      if f.esValida then pure f
      else
        IO.eprintln s!"Error: fecha calendario inexistente '{fechaStr}'."
        return 1
    | none =>
      IO.eprintln s!"Error: fecha inválida '{fechaStr}' (use formato YYYY-MM-DD)."
      return 1
  let json := hasFlag args "--json"
  match evaluarReglaHistorica regla fecha with
  | none =>
    IO.eprintln s!"Error: regla desconocida '{regla}'."
    return 1
  | some (estado, rt) =>
    let estStr := estadoVigenciaStr estado
    let modStr := rt.intervalo.normaModificatoria.getD ""
    let cita := if regla == "ley19496-art21" then
      "Ley 19.496 art. 21 y Ley 21.398 art. quinto transitorio. La fecha consultada corresponde a la compra. El plazo general se cuenta desde la recepción."
      else s!"{rt.referencia.nombreNorma} Art. {rt.referencia.articulo}"
    if json then
      let herm := s!"Evaluación temporal point-in-time según intervalos de promulgación, vacancia legal y vigencia en '{fecha.formatISO}'."
      let walton := jsonStrArr
        [ "¿La regla depende de la fecha del hecho/acto o de la fecha del pago efectivo (ej. Art. 53 CT / Circular SII 1/2025)?"
        , "¿Existe disposición transitoria posterior que prorrogue la vacancia legal (ej. Ley N° 21.855)?" ]
      IO.println s!"\{\"regla\": \"{regla}\", \"fecha_hecho\": \"{fecha.formatISO}\", \"estado\": \"{estStr}\", \"valor\": \"{jsonEsc rt.valorParametro}\", \"vigencia_desde\": \"{rt.intervalo.vigenciaDesde.formatISO}\", \"norma_modificatoria\": \"{jsonEsc modStr}\", \"cita\": \"{jsonEsc cita}\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
    else
      IO.println s!"Vigencia ({regla} @ {fecha.formatISO}): {estStr} | valor={rt.valorParametro} [{cita}]"
    return 0

private def parseCausalFiniquito? (s : String) : Option CausalTermino :=
  match s with
  | "art159"       => some .art159
  | "art161"       => some .art161Necesidades
  | "art160"       => some .art160Injustificado
  | "art160-grave" => some .art160GraveSinMotivo
  | "sin-causal"   => some .sinCausal
  | "renuncia"     => some .renuncia
  | _              => none

private def formatCentUF (c : Nat) : String :=
  let ent := c / 100
  let dec := c % 100
  let decStr := if dec < 10 then s!"0{dec}" else s!"{dec}"
  s!"{ent}.{decStr}"

private def fecha177? (s : String) : Option Fecha := do
  let f ← Fecha.parseISO? s
  guard (f.esValida && f.formatISO == s)
  return f

private def evidencia177? (desde hasta : Fecha) (texto : String) :
    Option Plazo177.Evidencia := do
  if texto == "desconocida" then return .desconocida
  let [tipo, fecha] := texto.splitOn "/" | none
  let dia ← fecha177? fecha
  guard (desde.le dia && dia.le hasta)
  match tipo with
  | "consta" => return .consta (Plazo177.clave dia)
  | "ausente" => return .sinActoHasta (Plazo177.clave dia)
  | _ => none

private def estado177 (v : Plazo177.Valor) : String :=
  match v with
  | .si => "si"
  | .no => "no"
  | .abierto => "abierto"

private def runPlazo177 (args : List String) : IO UInt32 := do
  if !hasFlag args "--presencial-ordinario" then
    IO.eprintln "Confirme la aplicabilidad del art. 177 inc. 1, vía presencial sin cuotas, mediante --presencial-ordinario."
    return 1
  let some sep := getOpt args "--separacion" >>= fecha177?
    | IO.eprintln "Indique --separacion YYYY-MM-DD."; return 1
  let some corte := getOpt args "--corte" >>= fecha177?
    | IO.eprintln "Indique --corte YYYY-MM-DD."; return 1
  if corte.lt sep then
    IO.eprintln "El corte debe ser igual o posterior a la separación."
    return 1
  let zona := (getOpt args "--region").getD "nacional"
  let some ambito := parseAmbitoRegion? zona
    | IO.eprintln "Ámbito territorial desconocido."; return 1
  if zona == "bancario" then
    IO.eprintln "El calendario bancario no corresponde a este modelo."
    return 1
  let some plazo := Plazo177.vencimiento sep ambito
    | IO.eprintln "Calendario fuera de cobertura (2020–2030)."; return 1
  let leer := fun (flag : String) =>
    evidencia177? sep corte ((getOpt args flag).getD (if hasFlag args flag then "" else "desconocida"))
  let some otorgamiento := leer "--otorgamiento"
    | IO.eprintln "Evidencia de otorgamiento inválida o fuera del período."; return 1
  let some pago := leer "--disponibilidad"
    | IO.eprintln "Evidencia de disponibilidad inválida o fuera del período."; return 1
  let v := Plazo177.clave plazo
  let c := Plazo177.clave corte
  let fase := match Plazo177.fase v c otorgamiento pago with
    | .acreditado => "acreditado"
    | .pendiente => "pendiente"
    | .faltaEvidencia => "faltaEvidencia"
    | .omisionAcreditada => "omisionAcreditada"
  let a := estado177 (Plazo177.evaluar v c otorgamiento)
  let b := estado177 (Plazo177.evaluar v c pago)
  if hasFlag args "--json" then
    IO.println s!"\{\"vence\":\"{plazo.formatISO}\",\"fase\":\"{fase}\",\"otorgamiento\":\"{a}\",\"disponibilidad\":\"{b}\",\"regla\":\"CT-177-inc1-presencial-v1\"}"
  else
    IO.println s!"Art. 177 inc. 1, presencial sin cuotas. Vence {plazo.formatISO}. Otorgamiento en plazo: {a}. Disponibilidad en plazo: {b}. Estado: {fase}."
  return 0

private def runFiniquito (args : List String) : IO UInt32 := do
  let causalStr := (getOpt args "--causal").getD "art161"
  let causal ← match parseCausalFiniquito? causalStr with
    | some c => pure c
    | none =>
      IO.eprintln s!"Error: --causal desconocido '{causalStr}' (válidos: art159, art161, art160, art160-grave, sin-causal, renuncia)."
      return 1
  let sueldoCent : Nat ← match getOpt args "--sueldo-cent-uf", getOpt args "--sueldo-uf" with
    | some s, _ =>
      match s.toNat? with
      | some v => pure v
      | none => IO.eprintln s!"Error: --sueldo-cent-uf inválido '{s}'."; return 1
    | none, some s =>
      match s.toNat? with
      | some v => pure (v * 100)
      | none => IO.eprintln s!"Error: --sueldo-uf inválido '{s}'."; return 1
    | none, none =>
      IO.eprintln "Error: debe especificar --sueldo-uf <N> o --sueldo-cent-uf <C>."
      return 1
  let anios ← match (getOpt args "--anios").getD "0" |>.toNat? with
    | some a => pure a
    | none => IO.eprintln "Error: --anios inválido."; return 1
  let meses ← match (getOpt args "--meses").getD "0" |>.toNat? with
    | some m => pure m
    | none => IO.eprintln "Error: --meses inválido."; return 1
  if meses > 11 then
    IO.eprintln "Error: --meses debe estar entre 0 y 11."
    return 1
  let diasExtra := hasFlag args "--dias-adicionales"
  let escenario := if hasFlag args "--simular-art168" then Escenario.simulacionArt168 else .base
  if !escenarioAdmitido causal escenario then
    IO.eprintln "Error: escenario fuera de alcance. Para otras causales de despido use --simular-art168. En renuncia omita esa opción."
    return 1
  let conTope11 := !hasFlag args "--sin-tope-11"
  let sinAviso := hasFlag args "--sin-aviso"
  let json := hasFlag args "--json"
  let res := calcularFiniquitoCentUF causal sueldoCent anios meses escenario conTope11 sinAviso diasExtra
  let subtotal := res.subtotalIndemnizacionesCentUF
  let exacto := (res.indemnizacionAnios + res.avisoPrevio) * 100 + res.recargoDiezMilesimas
  let nombreEscenario := if escenario == .base then "base" else "simulacion_art168"
  let formatoExacto := fun (n : Nat) => s!"{n / 10000}.{(toString (10000 + n % 10000)).drop 1}"
  let alcance := "El subtotal incluye años de servicio, aviso previo y eventual recargo judicial. Los campos cent_uf se truncan al centésimo. Se asumen meses exactos salvo --dias-adicionales y aviso previo salvo --sin-aviso. Las remuneraciones pendientes, el feriado legal o proporcional, los pactos individuales o colectivos y los descuentos se revisan por separado."
  if json then
    let herm := if causal == .renuncia then
      "En la renuncia voluntaria, las tres indemnizaciones legales consideradas suman cero."
      else if escenario == .base then "Art. 161 bajo los supuestos ordinarios. Sin recargo judicial. No se evalúa la procedencia del despido."
      else "Simulación condicionada a una declaración judicial que habilite el recargo del art. 168. No acredita sentencia."
    let walton := jsonStrArr
      [ "¿El tribunal declaró efectivamente injustificado o improcedente el despido (Art. 168 CT)?"
      , "¿Procede imputación del aporte del empleador al seguro de cesantía AFC (Art. 13 Ley N° 19.728)?"
      , "¿Existe nulidad del despido por cotizaciones previsionales impagas (Ley Bustos, Art. 162 inc. 5° CT)?" ]
    IO.println s!"\{\"causal\": \"{causalStr}\", \"escenario\": \"{nombreEscenario}\", \"dias_adicionales\": {diasExtra}, \"sin_aviso\": {sinAviso}, \"subtotal_diezmilesimas_uf\": {exacto}, \"recargo_diezmilesimas_uf\": {res.recargoDiezMilesimas}, \"sueldo_base_uf\": {formatCentUF res.sueldoBaseCentUF}, \"anios_computables\": {res.aniosComputables}, \"indemnizacion_anios_uf\": {formatCentUF res.indemnizacionAnios}, \"aviso_previo_uf\": {formatCentUF res.avisoPrevio}, \"recargo_uf\": {formatoExacto res.recargoDiezMilesimas}, \"subtotal_indemnizaciones_uf\": {formatoExacto exacto}, \"subtotal_indemnizaciones_cent_uf\": {subtotal}, \"alcance\": \"{jsonEsc alcance}\", \"total_uf\": {formatoExacto exacto}, \"total_cent_uf\": {res.totalCentUF}, \"cita\": \"Código del Trabajo Arts. 162, 163, 168, 172 (idNorma 207436)\", \"eleccion_hermeneutica\": \"{jsonEsc herm}\", \"cuestiones_criticas_walton\": {walton}}"
  else
    IO.println s!"Subtotal de indemnizaciones ({causalStr}, {nombreEscenario}): {formatoExacto exacto} UF | Base={formatCentUF res.sueldoBaseCentUF} UF | Años={res.aniosComputables}"
    IO.println alcance
  return 0

private def runLintBoletin (args : List String) : IO UInt32 := do
  for a in args do
    if a != "--demo" && a != "--corregido" && a != "--json" then
      IO.eprintln s!"Error: flag desconocido '{a}' en auditar-boletin/lint-boletin (válidos: --demo, --corregido, --json)."
      return 1
  let corregido := hasFlag args "--corregido"
  let json := hasFlag args "--json"
  let bol := if corregido then boletinCorregido else boletinDefectuoso
  let hallazgos := simularBoletin cuerpoLey19880Base bol catalogoDemoBoletin
  if json then
    let items := hallazgos.map (fun h =>
      s!"\{\"tipo\": \"{h.tipo}\", \"articulo\": \"{h.articulo}\", \"detalle\": \"{h.detalle.replace "\"" "'"}\"}")
    let arr := String.intercalate ", " items
    let reqCorr := !hallazgos.isEmpty
    let estadoCbo := if reqCorr then "RECHAZADO_TECNICA_LEGISLATIVA" else "APROBADO_TECNICA_LEGISLATIVA"
    let cbo := s!"\{\"estado_aprobacion_borrador\": \"{estadoCbo}\", \"requiere_correccion_antes_de_votacion\": {reqCorr}, \"publicacion_previa_horas\": 72, \"nota_alcance\": \"Audita técnica legislativa (Normtext), no mérito político\"}"
    IO.println s!"\{\"boletin\": \"{bol.boletin}\", \"corregido\": {corregido}, \"total_hallazgos\": {hallazgos.length}, \"cbo_logico\": {cbo}, \"hallazgos\": [{arr}]}"
  else
    IO.println s!"Lint Boletín {bol.boletin} (corregido={corregido}) -> {hallazgos.length} hallazgos"
    for h in hallazgos do
      IO.println s!"  - [{h.tipo}] Art. {h.articulo}: {h.detalle}"
  return 0

private def runAuditar (args : List String) : IO UInt32 := do
  let json := hasFlag args "--json"
  let mut totalHallazgos : Nat := 0
  let mut dupTotal : Nat := 0
  let mut vacTotal : Nat := 0
  let mut saltoTotal : Nat := 0
  let mut vigTotal : Nat := 0
  let mut derTotal : Nat := 0
  for c in cuerposNucleares do
    vigTotal := vigTotal + c.contarVigentes
    derTotal := derTotal + c.contarDerogados
    let h := auditarCuerpoLint c
    totalHallazgos := totalHallazgos + h.length
    dupTotal := dupTotal + contarTipo h .designacionDuplicada
    vacTotal := vacTotal + contarTipo h .condicionVacua
    saltoTotal := saltoTotal + contarTipo h .saltoNumeracion
  if json then
    IO.println s!"\{\"cuerpos\": {cuerposNucleares.length}, \"total_articulos\": {totalArticulosNucleares}, \"vigentes\": {vigTotal}, \"derogados\": {derTotal}, \"lint_hallazgos\": {totalHallazgos}, \"duplicados\": {dupTotal}, \"vacios\": {vacTotal}, \"saltos_numeracion\": {saltoTotal}}"
  else
    IO.println s!"Auditoría Corpus ({cuerposNucleares.length} cuerpos, {totalArticulosNucleares} artículos; vigentes={vigTotal}, derogados={derTotal})"
    IO.println s!"  Hallazgos Lint: {totalHallazgos} (duplicados={dupTotal}, vacíos={vacTotal}, saltos={saltoTotal})"
  return 0

private def printHelp : IO Unit := do
  IO.println "leychilena — CLI formal del Derecho Chileno en Lean 4"
  IO.println "Subcomandos:"
  IO.println "  expediente | cotejo  (una línea JSON por caso desde stdin)"
  IO.println "  igc --uta <N> [--socios <K>] [--json]"
  IO.println "  escala52 --mili-uta <N>  (JSON exacto, impuesto y tramos en 10⁻⁷ UTA)"
  IO.println "  prescripcion --materia <civil|comercial|laboral|tributario|penal|cambiaria> --meses <M> [--derecho-minimo-legal] [--acreedor-incapaz] [--json]"
  IO.println "  plazo --regimen <corridos|cpp|judicial|admin|tributario|migracion> --dias <D> [--desde YYYY-MM-DD] [--notificacion <directa|carta-admin|carta-sii>] [--region <nacional|arica|chillan|chillan-viejo|resto-nuble|bancario>] [--json]"
  IO.println "  silencio-admin [--patrimonio-fiscal] [--json]"
  IO.println "  vigencia --regla <id> --fecha-hecho <YYYY-MM-DD> [--json]"
  IO.println "  plazo177 --presencial-ordinario --separacion YYYY-MM-DD --corte YYYY-MM-DD [--region <zona>] [--otorgamiento <consta/FECHA|ausente/FECHA|desconocida>] [--disponibilidad <evidencia>] [--json]"
  IO.println "  finiquito --causal <art159|art161|art160|art160-grave|sin-causal|renuncia> --sueldo-uf <N> --anios <A> [--meses <0-11>] [--dias-adicionales] [--simular-art168] [--sin-aviso] [--sin-tope-11] [--json]"
  IO.println "  auditar-boletin [--demo] [--corregido] [--json]  (alias: lint-boletin)"
  IO.println "  auditar [--json]"

def main (args : List String) : IO UInt32 := do
  match args with
  | [] | ["--help"] | ["-h"] => printHelp; return 0
  | ["expediente"] | ["cotejo"] =>
    let cmd := args.headD ""
    let entrada ← IO.getStdin
    repeat
      let linea ← entrada.getLine
      if linea.isEmpty then break
      let f := if cmd == "expediente" then LeyChilena.Expediente.procesar else LeyChilena.Codigos.Cotejo.procesar
      IO.println (f linea).compress
    return 0
  | "igc" :: rest => runIgc rest
  | "escala52" :: rest => runEscala52 rest
  | "prescripcion" :: rest => runPrescripcion rest
  | "plazo" :: rest => runPlazo rest
  | "silencio-admin" :: rest => runSilencioAdmin rest
  | "vigencia" :: rest => runVigencia rest
  | "plazo177" :: rest => runPlazo177 rest
  | "finiquito" :: rest => runFiniquito rest
  | "auditar-boletin" :: rest | "lint-boletin" :: rest => runLintBoletin rest
  | "auditar" :: rest => runAuditar rest
  | sub :: _ =>
    IO.eprintln s!"Error: subcomando desconocido '{sub}'. Use --help para ver los comandos válidos."
    return 1
