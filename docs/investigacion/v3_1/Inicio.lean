import LeyChilena.Analisis.Expediente

/- Anexo ADM-1 al experimento CL-1. Ley 21.806 arts. 76 y 77.
   La selección sólo distingue si interviene la reforma de julio.
   La eficacia es una premisa revisada por una persona. No se calcula la
   fecha de notificación a partir del envío, la firma o la fecha impresa. -/
set_option autoImplicit false
open Lean LeyChilena.Kernel
namespace InicioAdministrativo

inductive Regimen where
  | incierto | anterior | reformado
  deriving DecidableEq

inductive Tipo where
  | impreso | pendiente | eficaz
  deriving DecidableEq

structure Constancia where
  tipo : Tipo
  fecha : Nat
  conocido : Nat

def seleccionar : Option Nat → Regimen
  | none => .incierto
  | some i => if i < 20260701 then .anterior else .reformado

def observar (c : Nat) (r : Option Constancia) : Option Constancia :=
  r.filter fun x => decide (x.conocido ≤ c)

def activar (i : Option Nat) (c : Nat) (r : Option Constancia) : Option Nat := do
  let d ← i
  let a ← observar c r
  if a.tipo = .eficaz ∧ d ≤ a.fecha ∧ a.fecha ≤ a.conocido then some a.fecha else none

theorem anterior_iff (d : Nat) :
    seleccionar (some d) = .anterior ↔ d < 20260701 := by
  by_cases h : d < 20260701 <;> simp [seleccionar, h]

theorem reforma_iff (d : Nat) :
    seleccionar (some d) = .reformado ↔ 20260701 ≤ d := by
  by_cases h : d < 20260701 <;> simp [seleccionar, h] <;> omega

theorem sin_procedimiento (c : Nat) (r : Option Constancia) :
    activar none c r = none := by rfl

theorem fecha_impresa (i : Option Nat) (c f k : Nat) :
    activar i c (some ⟨.impreso, f, k⟩) = none := by
  cases i <;> by_cases h : k ≤ c <;> simp [activar, observar, Option.filter, h]

theorem futuro (i : Option Nat) (c : Nat) (a : Constancia) (h : c < a.conocido) :
    observar c (some a) = none ∧ activar i c (some a) = activar i c none := by
  simp [activar, observar, Option.filter, Nat.not_le.mpr h]

theorem exige_respaldo (i : Option Nat) (c v : Nat) (r : Option Constancia)
    (h : activar i c r = some v) :
    ∃ d a, i = some d ∧ r = some a ∧ a.tipo = .eficaz ∧ d ≤ a.fecha ∧
      a.fecha = v ∧ v ≤ a.conocido ∧ a.conocido ≤ c := by
  cases i with
  | none => contradiction
  | some d =>
    cases r with
    | none => contradiction
    | some a =>
      by_cases hk : a.conocido ≤ c
      · by_cases he : a.tipo = .eficaz ∧ d ≤ a.fecha ∧ a.fecha ≤ a.conocido
        · simp [activar, observar, Option.filter, hk, he] at h
          exact ⟨d,a,rfl,rfl,he.1,he.2.1,h,h ▸ he.2.2,hk⟩
        · simp [activar, observar, Option.filter, hk, he] at h
      · simp [activar, observar, Option.filter, hk] at h

-- Límite de confianza. El adaptador valida fechas civiles, procedencia y forma.
structure Respaldo where
  tipo : String
  fecha : String
  conocido : String
  fuente : Nat
  pagina : Nat
  origen : Nat
  deriving FromJson, ToJson

def clave (f : Fecha) := 10000*f.anio + 100*f.mes + f.dia

def fecha (s : String) : Except String Nat := do
  let some f := Fecha.parseISO? s | throw "fecha"
  if f.formatISO != s || f.anio == 0 then throw "fecha"
  return clave f

def lectura (corte : Nat) (j : Json) : Except String (Option (Respaldo × Constancia)) := do
  if j == Json.null then return none
  let k ← fecha (← j.getObjVal? "conocido" >>= Json.getStr?)
  if corte < k then return none
  let a : Respaldo ← fromJson? j
  let t ← match a.tipo with
    | "impreso" => pure Tipo.impreso
    | "pendiente" => pure Tipo.pendiente
    | "eficaz" => pure Tipo.eficaz
    | _ => throw "tipo"
  if [a.fuente,a.pagina,a.origen].any (fun n => n == 0 || n > 9999) then throw "referencia"
  let f ← fecha a.fecha
  if k < f then throw "cronologia"
  return some (a, ⟨t, f, k⟩)

def procesar (j : Json) : Except String Json := do
  let caso ← j.getObjVal? "caso"
  unless (← j.getObjVal? "formato") == toJson "ADM-1" &&
         (← caso.getObjVal? "pregunta") == toJson "ADM-59" &&
         (← caso.getObjVal? "inicio") == toJson "" do throw "adaptador"
  let c ← fecha (← caso.getObjVal? "corte" >>= Json.getStr?)
  let proc ← j.getObjVal? "procedimiento" >>= Json.getStr?
  let inicio ← if proc == "" then pure none else some <$> fecha proc
  if inicio.any (· > c) then throw "cronologia"
  let a ← lectura c (← j.getObjVal? "notificacion")
  let d := activar inicio c (a.map Prod.snd)
  if inicio.isSome && (a.any fun p => p.2.tipo == .eficaz) && d.isNone then throw "cronologia"
  let regla := match seleccionar inicio with
    | .anterior => "anterior"
    | .reformado => "reformado"
    | .incierto => "incierto"
  let desde := if d.isSome then a.map (·.1.fecha) |>.getD "" else ""
  let h := LeyChilena.Expediente.procesar (caso.setObjVal! "inicio" (toJson desde)).compress
  if (h.getObjVal? "error").isOk then return h
  return Json.mkObj [("controlInicio",Json.mkObj [("formato", toJson "ADM-1"),
    ("procedimiento",toJson proc), ("regimen",toJson regla), ("notificacion",toJson (a.map Prod.fst))]),
    ("hallazgo",h)]

def resolver (s : String) : Json :=
  match Json.parse s >>= procesar with
  | .ok j => j
  | .error e =>
    let ok := ["adaptador","fecha","tipo","cronologia","referencia"]
    Json.mkObj [("error", toJson (if ok.contains e then e else "estructura"))]

end InicioAdministrativo

def main : IO Unit := do
  let stdin ← IO.getStdin
  repeat
    let s ← stdin.getLine
    if s.isEmpty then break
    IO.println (InicioAdministrativo.resolver s).compress
