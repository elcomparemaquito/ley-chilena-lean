import Lean.Data.Json
import LeyChilena.Codigos.Plazo177
import LeyChilena.Codigos.Premisa168
import LeyChilena.Leyes.Reposicion
import LeyChilena.Codigos.ReposicionTributaria
import LeyChilena.Leyes.Garantia

/- Interfaz de investigación CL-1. Sólo datos estructurados, sin nombres ni
   documentos. Las fechas de inicio y la vía se declaran conocidas al corte. -/
namespace LeyChilena.Expediente
open Lean Kernel Kernel.PruebaTemporal

structure Registro where
  acto : String
  tipo : String
  fecha : String
  conocido : String
  fuente : Nat
  pagina : Nat
  origen : Nat
  confirmado : Bool
  deriving FromJson, ToJson

structure Caso where
  formato : String
  pregunta : String
  via : String
  inicio : String
  compra : String
  corte : String
  region : String
  antecedentes : List Registro
  supuestos : Option Codigos.Premisa168.Supuestos := none
  deriving FromJson

structure Acto where
  acto : String
  resultado : String
  deriving ToJson

structure Hallazgo where
  formato : String := "CL-1"
  pregunta : String
  via : String
  inicio : String
  compra : String
  corte : String
  region : String
  estado : String
  vence : String := ""
  cantidad : Nat := 0
  actos : List Acto := []
  antecedentes : List Registro := []
  aportes : List String := []
  supuestos : Option Codigos.Premisa168.Supuestos := none
  escenarios : Option Codigos.Premisa168.Comparacion := none
  deriving ToJson

private def fecha (s : String) : Except String Fecha := do
  let some f := Fecha.parseISO? s | throw "fecha"
  unless f.formatISO == s do throw "fecha"
  return f

private def zona : String → Except String (Option AmbitoFeriado)
  | "nacional" | "resto-nuble" => .ok none
  | "arica" => .ok (some .regionalArica)
  | "chillan" | "chillan-viejo" => .ok (some .chillanYChillanViejo)
  | _ => .error "region"

def combinado (es : List Estado) (v c : Nat) : String :=
  if .conflicto ∈ es then "conflicto"
  else if .excluido ∈ es then "excluido"
  else if .insuficiente ∈ es then (if c ≤ v then "pendiente" else "insuficiente")
  else "acreditado"

theorem prioridad_conflicto (es : List Estado) (v c : Nat) :
    combinado (.conflicto :: es) v c = "conflicto" := by simp [combinado]

private def nombre : Estado → String
  | .acreditado => "acreditado"
  | .excluido => "excluido"
  | .conflicto => "conflicto"
  | .insuficiente => "insuficiente"

private def aporte (v c : Nat) (d : Dato) : String :=
  match leer v c d with
  | .si => "acreditado"
  | .no => "excluido"
  | .abierto => match d.hecho with
    | .desconocida => "sinConfirmar"
    | .consta _ => "tardio"
    | .sinActoHasta _ => if c ≤ v then "pendiente" else "parcial"

private def verificarDatos (a : Registro) (inicio : String) : Except String Fecha := do
  if [a.fuente,a.origen,a.pagina].any (fun i => i == 0 || i > 9999) then throw "referencia"
  let d ← fecha a.fecha
  if a.fecha < inicio || a.fecha > a.conocido then throw "cronologia"
  return d

private def judicial (x : Caso) (base : Hallazgo) (corte : Fecha) : Except String Hallazgo := do
  let some s := x.supuestos | throw "supuestos"
  unless Codigos.Premisa168.admitidos s do throw "supuestos"
  let mut ds : List (Registro × Codigos.Premisa168.Lectura) := []
  for a in x.antecedentes do
    let k ← fecha a.conocido
    if a.conocido > x.corte then continue
    if a.acto != "fallo" || !["acoge","rechaza"].contains a.tipo then throw "acto"
    let d ← verificarDatos a x.inicio
    ds := (a, ⟨a.tipo == "acoge", a.confirmado, Plazo177.clave d, Plazo177.clave k⟩) :: ds
  let c := Plazo177.clave corte
  let e := nombre (Codigos.Premisa168.premisa c (ds.map Prod.snd))
  let aportes := ds.reverse.map fun r =>
    match Codigos.Premisa168.voto c r.2 with
    | .si => "acoge"
    | .no => "rechaza"
    | .abierto => "sinConfirmar"
  return {base with
    estado := e, actos := [⟨"fallo",e⟩], antecedentes := ds.reverse.map Prod.fst
    aportes, supuestos := some s, escenarios := some (Codigos.Premisa168.comparar s)}

def resolver (x : Caso) : Except String Hallazgo := do
  unless x.formato == "CL-1" do throw "formato"
  let z ← zona x.region
  let corte ← fecha x.corte
  let con := x.pregunta == "CON-21"
  let tax := x.pregunta == "TAX-123"
  let lab := x.pregunta == "LAB-177"
  let requeridos ← match x.pregunta with
    | "LAB-177" => pure ["otorgamiento","disponibilidad"]
    | "ADM-59" | "TAX-123" => pure ["ingreso"]
    | "CON-21" => pure ["reclamo"]
    | "LAB-168" => pure ["fallo"]
    | _ => throw "pregunta"
  if !con && x.compra != "" then throw "compra"
  if x.pregunta != "LAB-168" && x.supuestos.isSome then throw "supuestos"
  -- Ninguna vía permite reflejar texto arbitrario como si fuera una fecha.
  for s in [x.inicio, x.compra] do
    if s != "" then discard (fecha s)
  let base : Hallazgo := {
    pregunta := x.pregunta, via := x.via, inicio := x.inicio,
    compra := x.compra, corte := x.corte, region := x.region, estado := "sinVersion" }
  if x.via == "incierta" then return {base with estado := "viaIncierta"}
  if x.via == "excluida" then return {base with estado := "fuera"}
  if x.via == "art124" && x.pregunta == "ADM-59" then return {base with estado := "preferirEspecial"}
  if x.via != (if tax then "art124" else "ordinaria") then throw "via"
  if x.inicio == "" then return {base with estado := "faltaInicio"}
  let f ← fecha x.inicio
  if x.inicio > x.corte then throw "cronologia"
  if con && x.compra == "" then return {base with estado := "faltaCompra"}
  let seleccion ← if con then fecha x.compra else pure f
  if x.compra > x.inicio then throw "cronologia"
  if seleccion.anio < (if con then 2022 else 2026) || x.corte > "2026-12-12" then return base
  if x.pregunta == "LAB-168" then return ← judicial x base corte
  let some n := (if con then Leyes.Garantia.meses seleccion
    else some (if lab then 10 else if tax then 30 else 5)) | return base
  let vencimiento := match x.pregunta with
    | "LAB-177" => Plazo177.vencimiento f z
    | "ADM-59" => Leyes.Reposicion.vencimiento .general (some f) z
    | "TAX-123" => Codigos.ReposicionTributaria.vencimiento (some true) f z
    | _ => some (Leyes.Garantia.sumarMeses f n)
  let some fin := vencimiento | return {base with estado := "sinCobertura"}
  let v := Plazo177.clave fin
  let c := Plazo177.clave corte
  let mut datos : List (Registro × Dato) := []
  for a in x.antecedentes do
    let k ← fecha a.conocido
    if a.conocido > x.corte then continue
    if !(requeridos.contains a.acto) || !["consta","ausente"].contains a.tipo then throw "acto"
    let d ← verificarDatos a x.inicio
    let h := if !a.confirmado then Evidencia.desconocida
      else if a.tipo == "consta" then .consta (Plazo177.clave d)
      else .sinActoHasta (Plazo177.clave d)
    datos := (a, ⟨h, Plazo177.clave k⟩) :: datos
  let estados := requeridos.map fun s => verificar v c ((datos.filter (·.1.acto == s)).map Prod.snd)
  let actos := requeridos.zipWith (fun s e => Acto.mk s (nombre e)) estados
  return {base with
    estado := combinado estados v c, vence := fin.formatISO, cantidad := n,
    actos, antecedentes := datos.reverse.map Prod.fst
    aportes := datos.reverse.map fun r => aporte v c r.2}

/-- Proyectar antes de decodificar los registros. Si la fecha de conocimiento
    es válida y posterior, ni siquiera se inspecciona el resto de esa fila. -/
private def alCorte (j : Json) : Except String Caso := do
  let c ← (j.getObjVal? "corte" >>= Json.getStr?)
  let ds ← (j.getObjVal? "antecedentes" >>= Json.getArr?)
  let mantener := fun (r : Json) =>
    match (r.getObjValD "conocido").getStr? with
    | .ok k => !((fecha c).isOk && (fecha k).isOk && k > c)
    | .error _ => true
  fromJson? (j.setObjVal! "antecedentes" (.arr (ds.filter mantener)))

def procesar (s : String) : Json :=
  match Json.parse s >>= alCorte >>= resolver with
  | .ok h => toJson h
  | .error e =>
    let permitidos := ["formato","region","fecha","pregunta","compra","via","cronologia","acto","referencia","supuestos"]
    Json.mkObj [("error", toJson (if permitidos.contains e then e else "estructura"))]

end LeyChilena.Expediente
