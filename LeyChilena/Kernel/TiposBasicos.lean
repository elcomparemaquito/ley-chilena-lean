/-
  Kernel/TiposBasicos.lean
  Tipos fundamentales compartidos para la formalización del Derecho Chileno:
  fechas de vigencia, moneda (CLP/UF/UTM), plazos y sujetos de derecho.
-/

namespace LeyChilena.Kernel

/-- Fecha calendario para vigencia normativa, promulgación y cómputo de plazos. -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq, BEq

namespace Fecha

/-- Comparación cronológica (a ≤ b). -/
def le (a b : Fecha) : Bool :=
  if a.anio != b.anio then a.anio < b.anio
  else if a.mes != b.mes then a.mes < b.mes
  else a.dia <= b.dia

/-- Comparación cronológica estricta (a < b). -/
def lt (a b : Fecha) : Bool :=
  le a b && !(a == b)

/-- Día de la semana simplificado (0 = Lunes .. 6 = Domingo). -/
inductive DiaSemana where
  | lunes | martes | miercoles | jueves | viernes | sabado | domingo
  deriving Repr, DecidableEq, BEq

/-- Determina si un día corresponde a fin de semana (sábado o domingo). -/
def DiaSemana.esFinDeSemana : DiaSemana → Bool
  | .sabado | .domingo => true
  | _ => false

end Fecha

/-- Unidad monetaria o tributaria utilizada en la legislación chilena. -/
inductive UnidadMonetaria where
  | clp  -- Pesos chilenos
  | uf   -- Unidad de Fomento
  | utm  -- Unidad Tributaria Mensual
  | uta  -- Unidad Tributaria Anual
  deriving Repr, DecidableEq, BEq

/-- Monto expresado en una unidad monetaria (en centésimos o enteros según unidad). -/
structure Monto where
  cantidad : Int
  unidad : UnidadMonetaria
  deriving Repr, DecidableEq, BEq

/-- Tipo de días para el cómputo de un plazo legal o administrativo. -/
inductive TipoDias where
  | corridos          -- Regla general del Código Civil (Art. 50)
  | habilesJudiciales -- Días hábiles judiciales (excluye domingos y feriados, CPC)
  | habilesAdmin      -- Días hábiles administrativos (excluye sábados, domingos y festivos, Ley 19.880 Art. 25)
  deriving Repr, DecidableEq, BEq

/-- Envoltorio tipado para días corridos (impide mezclar con días hábiles sin conversión explícita). -/
structure DiasCorridos where
  valor : Nat
  deriving Repr, DecidableEq, BEq

/-- Envoltorio tipado para días hábiles judiciales (CPC Art. 66: incluye sábados, excluye domingos/feriados). -/
structure DiasHabilesJudiciales where
  valor : Nat
  deriving Repr, DecidableEq, BEq

/-- Envoltorio tipado para días hábiles administrativos (Ley 19.880 Art. 25 / CT Art. 10 inc. 3°: excluye sábados, domingos y festivos). -/
structure DiasHabilesAdmin where
  valor : Nat
  deriving Repr, DecidableEq, BEq

/-- Representación formal de un plazo legal. -/
structure Plazo where
  cantidad : Nat
  tipoDias : TipoDias
  deriving Repr, DecidableEq, BEq

/-- Clasificación básica de sujetos de derecho (Art. 54 y ss. del Código Civil). -/
inductive TipoPersona where
  | natural
  | juridicaDerechoPublico
  | juridicaDerechoPrivado
  deriving Repr, DecidableEq, BEq

/-- Datos mínimos de una persona para evaluación normativa. -/
structure Persona where
  id : String
  tipo : TipoPersona
  edad : Nat
  nacionalidadChilena : Bool := true
  domicilioEnChile : Bool := true
  deriving Repr, DecidableEq, BEq

end LeyChilena.Kernel
