/-
  Kernel/Calendario.lean
  Motor formal de calendario gregoriano y cómputo real de plazos legales en Chile
  (2020–2030), integrado con `FeriadosChileData.lean`.
  Soporta:
  - Validación gregoriana (`esBisiesto`, `diasEnMes`, `esFechaValida`, `parseISO?`, `formatISO`).
  - Día de la semana exacto (algoritmo de Sakamoto: `diaSemanaDeFecha`).
  - Notificaciones (`ModoNotificacion`, `fechaInicioPorNotificacion`, Art. 46 Ley 19.880).
  - Cómputo de plazos sin truncamiento `fuel := 60`, con prórroga legal (`prorrogarSiInhabil`)
    y conteo de sábados, domingos y feriados saltados (`calcularVencimientoPlazo`).
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Reglas
import LeyChilena.Kernel.FeriadosChileData

namespace LeyChilena.Kernel

/-! ## Validación y aritmética del calendario gregoriano -/

/-- Determina si un año es bisiesto en el calendario gregoriano. -/
def esBisiesto (anio : Nat) : Bool :=
  (anio % 4 == 0 && anio % 100 != 0) || (anio % 400 == 0)

/-- Cantidad de días de un mes dado (`1..12`) en un año determinado. -/
def diasEnMes (anio mes : Nat) : Nat :=
  match mes with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if esBisiesto anio then 29 else 28
  | _ => 0

/-- Verifica si una `Fecha` corresponde a una fecha válida del calendario gregoriano. -/
def esFechaValida (f : Fecha) : Bool :=
  f.anio >= 1 && f.mes >= 1 && f.mes <= 12 &&
    f.dia >= 1 && f.dia <= diasEnMes f.anio f.mes

/-- Alias en el namespace `Fecha`. -/
def Fecha.esValida (f : Fecha) : Bool :=
  esFechaValida f

private def pad2 (n : Nat) : String :=
  if n < 10 then s!"0{n}" else toString n

private def pad4 (n : Nat) : String :=
  if n < 10 then s!"000{n}"
  else if n < 100 then s!"00{n}"
  else if n < 1000 then s!"0{n}"
  else toString n

/-- Formatea una fecha en formato ISO-8601 (`YYYY-MM-DD`). -/
def Fecha.formatISO (f : Fecha) : String :=
  s!"{pad4 f.anio}-{pad2 f.mes}-{pad2 f.dia}"

/-- Parsea una cadena ISO-8601 (`YYYY-MM-DD`) validando el calendario gregoriano. -/
def Fecha.parseISO? (s : String) : Option Fecha :=
  match s.trim.splitOn "-" with
  | [yStr, mStr, dStr] =>
    if yStr.length == 4 && mStr.length == 2 && dStr.length == 2 then
      match yStr.toNat?, mStr.toNat?, dStr.toNat? with
      | some y, some m, some d =>
        let f : Fecha := { anio := y, mes := m, dia := d }
        if esFechaValida f then some f else none
      | _, _, _ => none
    else
      none
  | _ => none

private def sakamotoOffset : Nat → Nat
  | 1  => 0
  | 2  => 3
  | 3  => 2
  | 4  => 5
  | 5  => 0
  | 6  => 3
  | 7  => 5
  | 8  => 1
  | 9  => 4
  | 10 => 6
  | 11 => 2
  | 12 => 4
  | _  => 0

private def diaSemanaDeIdx : Nat → Fecha.DiaSemana
  | 0 => .domingo
  | 1 => .lunes
  | 2 => .martes
  | 3 => .miercoles
  | 4 => .jueves
  | 5 => .viernes
  | _ => .sabado

/--
  Calcula el día de la semana exacto de una fecha mediante el algoritmo de Sakamoto
  (`0 = domingo .. 6 = sábado`).
-/
def diaSemanaDeFecha (f : Fecha) : Fecha.DiaSemana :=
  let y := if f.mes < 3 then f.anio - 1 else f.anio
  let idx := (y + y / 4 - y / 100 + y / 400 + sakamotoOffset f.mes + f.dia) % 7
  diaSemanaDeIdx idx

/-- Alias en el namespace `Fecha`. -/
def Fecha.diaSemana (f : Fecha) : Fecha.DiaSemana :=
  diaSemanaDeFecha f

/-- Avanza exactamente un día calendario en el calendario gregoriano. -/
def Fecha.siguienteDia (f : Fecha) : Fecha :=
  let dim := diasEnMes f.anio f.mes
  if f.dia < dim then
    { f with dia := f.dia + 1 }
  else if f.mes < 12 then
    { anio := f.anio, mes := f.mes + 1, dia := 1 }
  else
    { anio := f.anio + 1, mes := 1, dia := 1 }

/-- Suma `n` días calendario a una fecha dada. -/
def sumarDiasCalendario (f : Fecha) : Nat → Fecha
  | 0 => f
  | n + 1 => sumarDiasCalendario f.siguienteDia n

/-! ## Feriados oficiales y regímenes legales de cómputo -/

/-- Verifica si una fecha es feriado según ámbito (nacional + eventual regional/bancario). -/
def esFeriadoEnAmbito (ambito : Option AmbitoFeriado) (f : Fecha) : Bool :=
  esFeriadoNacional f ||
  match ambito with
  | none => false
  | some .nacional => false
  | some .regionalArica =>
    feriadosChile.any (fun h => h.ambito == .regionalArica && h.fecha == f)
  | some .chillanYChillanViejo =>
    feriadosChile.any (fun h => h.ambito == .chillanYChillanViejo && h.fecha == f)
  | some .bancario =>
    esFeriadoBancario f

/-- Regímenes reales de cómputo de plazos de días en la legislación chilena. -/
inductive RegimenPlazoReal where
  | corridosCivilArt50        -- Art. 50 CC: días corridos, sin prórroga por feriado final
  | corridosPenalCPPArt14     -- Art. 14 CPP: días corridos, con prórroga inc. 3° si vence en feriado
  | finiquitoArt177          -- Art. 177 CT. Incluye sábados salvo festivos.
  | habilesJudicialesCPCArt66 -- Art. 66 CPC / TTA: sábado hábil; excluye domingos y feriados
  | habilesAdminLey19880Art25 -- Art. 25 Ley 19.880: excluye sábados, domingos y feriados + prórroga
  | habilesTributarioSIIArt10 -- Art. 10 inc. 3° CT: excluye sábados, domingos y feriados + prórroga
  | migracionExpulsionArt141  -- Art. 141 Ley 21.325: 10 días corridos
  deriving Repr, DecidableEq, BEq

/-- Referencia normativa BCN asociada a cada régimen de cómputo. -/
def referenciaRegimen : RegimenPlazoReal → ReferenciaBCN
  | .corridosCivilArt50 =>
    { idNorma := some 172986, nombreNorma := "Código Civil", articulo := "50", jerarquia := .leyOrdinaria }
  | .corridosPenalCPPArt14 =>
    { idNorma := some 176595, nombreNorma := "Código Procesal Penal", articulo := "14", jerarquia := .leyOrdinaria }
  | .finiquitoArt177 =>
    { idNorma := some 207436, nombreNorma := "Código del Trabajo", articulo := "177", inciso := some "1", jerarquia := .leyOrdinaria }
  | .habilesJudicialesCPCArt66 =>
    { idNorma := some 22740, nombreNorma := "Código de Procedimiento Civil", articulo := "66", jerarquia := .leyOrdinaria }
  | .habilesAdminLey19880Art25 =>
    { idNorma := some 210676, nombreNorma := "Ley N° 19.880", articulo := "25", jerarquia := .leyOrdinaria }
  | .habilesTributarioSIIArt10 =>
    { idNorma := some 6374, nombreNorma := "Código Tributario", articulo := "10", inciso := some "3", jerarquia := .leyOrdinaria }
  | .migracionExpulsionArt141 =>
    { idNorma := some 1158549, nombreNorma := "Ley N° 21.325 (Migración y Extranjería)", articulo := "141", jerarquia := .leyOrdinaria }

/-- Determina si una fecha específica es hábil para avanzar el cómputo bajo `regimen`. -/
def esDiaHabilReal (regimen : RegimenPlazoReal) (ambito : Option AmbitoFeriado := none) (f : Fecha) : Bool :=
  match regimen with
  | .corridosCivilArt50 | .corridosPenalCPPArt14 | .migracionExpulsionArt141 =>
    true
  | .finiquitoArt177 | .habilesJudicialesCPCArt66 =>
    let dia := diaSemanaDeFecha f
    dia != .domingo && !esFeriadoEnAmbito ambito f
  | .habilesAdminLey19880Art25 | .habilesTributarioSIIArt10 =>
    let dia := diaSemanaDeFecha f
    !dia.esFinDeSemana && !esFeriadoEnAmbito ambito f

/--
  Prórroga de vencimiento cuando el último día recae en día inhábil o feriado según el régimen:
  - `corridosPenalCPPArt14`: Art. 14 inc. 3° CPP prorroga si el vencimiento coincide con feriado.
  - `habilesAdminLey19880Art25` / `habilesTributarioSIIArt10` / `habilesJudicialesCPCArt66`:
    prorrogan al siguiente día hábil del propio régimen si por cualquier razón recayese en inhábil.
  - `corridosCivilArt50` / `migracionExpulsionArt141`: no prorrogan.
-/
def prorrogarSiInhabil
    (regimen : RegimenPlazoReal)
    (ambito : Option AmbitoFeriado := none)
    (f : Fecha)
    (fuel : Nat := 30) : Fecha × Bool :=
  let debeProrrogar (cur : Fecha) : Bool :=
    match regimen with
    | .corridosCivilArt50 | .migracionExpulsionArt141 => false
    | .corridosPenalCPPArt14 =>
      let dia := diaSemanaDeFecha cur
      dia == .domingo || esFeriadoEnAmbito ambito cur
    | .finiquitoArt177 | .habilesJudicialesCPCArt66 | .habilesAdminLey19880Art25 | .habilesTributarioSIIArt10 =>
      !esDiaHabilReal regimen ambito cur
  let rec loop (cur : Fecha) (prorrogado : Bool) : Nat → Fecha × Bool
    | 0 => (cur, prorrogado)
    | n + 1 =>
      if debeProrrogar cur then
        loop cur.siguienteDia true n
      else
        (cur, prorrogado)
  loop f false fuel

/-! ## Modos de notificación y fecha de inicio del cómputo -/

/-- Modalidad de notificación que determina cuándo comienza a correr el plazo. -/
inductive ModoNotificacion where
  | directaEstadoDiario         -- Notificación personal / estado diario (día 0 = fecha acto)
  | cartaCertificadaAdminArt46  -- Art. 46 inc. 2° Ley 19.880 (+3 días hábiles admin desde envío)
  | cartaCertificadaSIIArt11    -- Art. 11 inc. 3° CT (+3 días desde envío en Correos)
  deriving Repr, DecidableEq, BEq

/-- Resultado estructurado del cómputo de un plazo legal sobre calendario real. -/
structure ResultadoComputoPlazo where
  fechaInicio : Fecha
  fechaVencimiento : Fecha
  diasPlazoSolicitados : Nat
  diasCalendarioTotales : Nat
  sabadosSaltados : Nat
  domingosSaltados : Nat
  feriadosSaltados : Nat
  aplicoProrroga : Bool
  regimen : RegimenPlazoReal
  referencia : ReferenciaBCN
  deriving Repr, DecidableEq, BEq

/--
  Calcula el vencimiento real de un plazo de `dias` días contados desde el día siguiente
  a `fechaInicio` (regla general de días completos desde la medianoche, Art. 48 CC),
  sin truncamiento arbitrario (`fuel := dias * 4 + 365`).
-/
def calcularVencimientoPlazo
    (regimen : RegimenPlazoReal)
    (dias : Nat)
    (fechaInicio : Fecha)
    (ambito : Option AmbitoFeriado := none) : ResultadoComputoPlazo :=
  let rec avanzar
      (cur : Fecha)
      (restantes : Nat)
      (calTotales sabados domingos feriados : Nat) :
      Nat → Fecha × Nat × Nat × Nat × Nat
    | 0 => (cur, calTotales, sabados, domingos, feriados)
    | fuel' + 1 =>
      if restantes == 0 then
        (cur, calTotales, sabados, domingos, feriados)
      else
        let nxt := cur.siguienteDia
        let dia := diaSemanaDeFecha nxt
        let esFer := esFeriadoEnAmbito ambito nxt
        if esDiaHabilReal regimen ambito nxt then
          avanzar nxt (restantes - 1) (calTotales + 1) sabados domingos feriados fuel'
        else
          let sabadoHabil := regimen == .habilesJudicialesCPCArt66 || regimen == .finiquitoArt177
          let sab' := if dia == .sabado && !sabadoHabil then sabados + 1 else sabados
          let dom' := if dia == .domingo then domingos + 1 else domingos
          let fer' := if esFer && dia != .domingo && (dia != .sabado || sabadoHabil) then feriados + 1 else feriados
          avanzar nxt restantes (calTotales + 1) sab' dom' fer' fuel'
  let fuelTotal := dias * 4 + 365
  let (fechaBruta, calTot, sab, dom, fer) := avanzar fechaInicio dias 0 0 0 0 fuelTotal
  let (fechaFinal, prorrogado) := prorrogarSiInhabil regimen ambito fechaBruta
  let extraDias :=
    if prorrogado then
      let rec diffLoop (c : Fecha) (acc : Nat) : Nat → Nat
        | 0 => acc
        | n + 1 => if c == fechaFinal then acc else diffLoop c.siguienteDia (acc + 1) n
      diffLoop fechaBruta 0 30
    else 0
  { fechaInicio := fechaInicio
    fechaVencimiento := fechaFinal
    diasPlazoSolicitados := dias
    diasCalendarioTotales := calTot + extraDias
    sabadosSaltados := sab
    domingosSaltados := dom
    feriadosSaltados := fer
    aplicoProrroga := prorrogado
    regimen := regimen
    referencia := referenciaRegimen regimen }

/--
  Determina la fecha en que se entiende practicada la notificación (inicio del cómputo):
  - `directaEstadoDiario`: la misma `fechaActo`.
  - `cartaCertificadaAdminArt46`: 3 días hábiles administrativos siguientes (Art. 46 Ley 19.880).
  - `cartaCertificadaSIIArt11`: 3 días hábiles desde envío (Art. 11 CT).
-/
def fechaInicioPorNotificacion
    (modo : ModoNotificacion)
    (fechaActo : Fecha)
    (ambito : Option AmbitoFeriado := none) : Fecha :=
  match modo with
  | .directaEstadoDiario => fechaActo
  | .cartaCertificadaAdminArt46 =>
    (calcularVencimientoPlazo .habilesAdminLey19880Art25 3 fechaActo ambito).fechaVencimiento
  | .cartaCertificadaSIIArt11 =>
    (calcularVencimientoPlazo .habilesTributarioSIIArt10 3 fechaActo ambito).fechaVencimiento

/-- Cobertura temporal del catálogo distribuido. -/
def calendarioDisponible (f : Fecha) : Bool :=
  f.esValida && f.anio ≥ 2020 && f.anio ≤ 2030

/-- Interfaz para usuarios. La notificación y el avance son crecientes, por lo
    que verificar ambos extremos incluye prórrogas y todos los días recorridos.
    El catálogo cubre menos de 4.100 días incluso en el régimen corrido. -/
def plazoConCobertura (reg : RegimenPlazoReal) (dias : Nat) (acto : Fecha)
    (ambito : Option AmbitoFeriado) (modo : ModoNotificacion) : Option ResultadoComputoPlazo :=
  if !calendarioDisponible acto || dias > 4100 then none
  else
    let inicio := fechaInicioPorNotificacion modo acto ambito
    if !calendarioDisponible inicio then none
    else
      let resultado := calcularVencimientoPlazo reg dias inicio ambito
      if calendarioDisponible resultado.fechaVencimiento then some resultado else none

end LeyChilena.Kernel
