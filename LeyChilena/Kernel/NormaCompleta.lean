/-
  Kernel/NormaCompleta.lean
  Representación compacta y eficiente en Lean 4 para cuerpos normativos completos
  (artículo por artículo), optimizada para compilación rápida en cuerpos extensos
  (e.g., Código Civil con >2.800 artículos) y verificación de integridad estructural.
-/

import LeyChilena.Kernel.TiposBasicos
import LeyChilena.Kernel.Jerarquia
import LeyChilena.Kernel.Reglas

namespace LeyChilena.Kernel

/-- Estado de vigencia de un artículo dentro de un cuerpo normativo. -/
inductive EstadoArticulo where
  | vigente
  | derogado
  | transitorio
  deriving Repr, DecidableEq, BEq

/-- Representación formal compacta de un artículo individual. -/
structure ArticuloFormal where
  numero : String
  tituloLibro : String := ""
  estado : EstadoArticulo := .vigente
  resumen : String := ""
  citasNormas : List Nat := []
  deriving Repr, DecidableEq, BEq

/-- Cuerpo normativo completo con su referencia BCN y arreglo de artículos. -/
structure CuerpoNormativoCompleto where
  ref : ReferenciaBCN
  totalArticulos : Nat
  articulos : Array ArticuloFormal
  deriving Repr, BEq

namespace CuerpoNormativoCompleto

/-- Verifica que el tamaño del arreglo coincida con `totalArticulos`. -/
def coincideTotal (c : CuerpoNormativoCompleto) : Bool :=
  c.articulos.size == c.totalArticulos

/-- Cuenta los artículos cuyo estado coincide con `e`. -/
def contarPorEstado (c : CuerpoNormativoCompleto) (e : EstadoArticulo) : Nat :=
  c.articulos.foldl (fun acc a => if a.estado == e then acc + 1 else acc) 0

/-- Cantidad de artículos vigentes. -/
def contarVigentes (c : CuerpoNormativoCompleto) : Nat :=
  c.contarPorEstado .vigente

/-- Cantidad de artículos derogados. -/
def contarDerogados (c : CuerpoNormativoCompleto) : Nat :=
  c.contarPorEstado .derogado

/-- Cantidad de artículos transitorios. -/
def contarTransitorios (c : CuerpoNormativoCompleto) : Nat :=
  c.contarPorEstado .transitorio

/--
  Artículos marcados como `.vigente` o `.transitorio` cuyo `resumen` está vacío
  (posible falla de ingesta o artículo sin contenido).
-/
def articulosSinCuerpo (c : CuerpoNormativoCompleto) : Array ArticuloFormal :=
  c.articulos.filter (fun a => a.estado != .derogado && a.resumen.trim.isEmpty)

/--
  Lista de identificadores de normas citadas externamente por los artículos del cuerpo
  (excluyendo la propia norma si `c.ref.idNorma` está presente).
-/
def citasExternas (c : CuerpoNormativoCompleto) : List Nat :=
  let propio := c.ref.idNorma
  c.articulos.foldl
    (fun acc a =>
      a.citasNormas.foldl
        (fun acc2 idN =>
          if propio == some idN || acc2.contains idN then acc2 else idN :: acc2)
        acc)
    []

/--
  Detecta artículos que citan normas pertenecientes a `normasDerogadas`,
  retornando pares `(numeroArticulo, idNormaCitada)`.
-/
def detectarCitasDerogadas
    (c : CuerpoNormativoCompleto) (normasDerogadas : List Nat) : List (String × Nat) :=
  c.articulos.foldl
    (fun acc a =>
      a.citasNormas.foldl
        (fun acc2 idN =>
          if normasDerogadas.contains idN then (a.numero, idN) :: acc2 else acc2)
        acc)
    []

end CuerpoNormativoCompleto

end LeyChilena.Kernel
