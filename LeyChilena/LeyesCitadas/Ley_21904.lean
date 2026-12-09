/-
  LeyChilena/LeyesCitadas/Ley_21904.lean
  Cuerpo normativo completo de MULTA DE MUNICIPALES QUE NO CONCURRIEREN A CIERTAS SESIONES (idNorma BCN: 21904).
  Total: 3 artículos (vigentes: 3, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/21904.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_21904

open LeyChilena.Kernel

/-- Referencia oficial BCN para MULTA DE MUNICIPALES QUE NO CONCURRIEREN A CIERTAS SESIONES. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 21904
    nombreNorma := "MULTA DE MUNICIPALES QUE NO CONCURRIEREN A CIERTAS SESIONES"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "1", tituloLibro := "", estado := .vigente, resumen := "ART. 1.º Desde la fecha de la promulgación de esta lei, rejirá como inciso 2.° del artículo 18 de la lei de 12 de Setiembre de 1887, en los casos en que se trat", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ART. 2.° Cuando se trate de la designacion de personas, en caso de empate, decidirá la suerte.", citasNormas := [] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "ART. 3.° El plazo de sesenta dias, a que alude el artículo 13 de la lei de 12 de Setiembre de 1892, correrá para las municipalidades que no se hayan reunido has", citasNormas := [] }
]

/-- Arreglo completo de los 3 artículos de MULTA DE MUNICIPALES QUE NO CONCURRIEREN A CIERTAS SESIONES. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para MULTA DE MUNICIPALES QUE NO CONCURRIEREN A CIERTAS SESIONES. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 3
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 3 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 21904 := rfl

end LeyChilena.LeyesCitadas.Ley_21904
