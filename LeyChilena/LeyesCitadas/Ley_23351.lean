/-
  LeyChilena/LeyesCitadas/Ley_23351.lean
  Cuerpo normativo completo de AUMENTA EL SUELDO DE LOS EMPLEADOS DE INSTRUCCIÓN PRIMARIA (idNorma BCN: 23351).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/23351.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_23351

open LeyChilena.Kernel

/-- Referencia oficial BCN para AUMENTA EL SUELDO DE LOS EMPLEADOS DE INSTRUCCIÓN PRIMARIA. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 23351
    nombreNorma := "AUMENTA EL SUELDO DE LOS EMPLEADOS DE INSTRUCCIÓN PRIMARIA"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "PRIMERO", tituloLibro := "", estado := .vigente, resumen := "ARTICULO PRIMERO.- Sustitúyese el artículo 1.° de la lei número 1,975 de 31 de Julio de 1907 por el siguiente: \"ARTICULO 1.° El Inspector Jeneral de Instrucci�n", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "ART. 2.°- La presente lei comenzará a rejir el 1.° de Enero de 1912\".", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de AUMENTA EL SUELDO DE LOS EMPLEADOS DE INSTRUCCIÓN PRIMARIA. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para AUMENTA EL SUELDO DE LOS EMPLEADOS DE INSTRUCCIÓN PRIMARIA. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 23351 := rfl

end LeyChilena.LeyesCitadas.Ley_23351
