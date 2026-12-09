/-
  LeyChilena/LeyesCitadas/Ley_1063104.lean
  Cuerpo normativo completo de REGULA LA VENTA Y ARRIENDO DE VIDEOJUEGOS EXCESIVAMENTE VIOLENTOS A MENORES DE 18 AÑOS Y EXIGE CONTROL PARENTAL A CONSOLAS (idNorma BCN: 1063104).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/1063104.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1063104

open LeyChilena.Kernel

/-- Referencia oficial BCN para REGULA LA VENTA Y ARRIENDO DE VIDEOJUEGOS EXCESIVAMENTE VIOLENTOS A MENORES DE 18 AÑOS Y EXIGE CONTROL PARENTAL A CONSOLAS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1063104
    nombreNorma := "REGULA LA VENTA Y ARRIENDO DE VIDEOJUEGOS EXCESIVAMENTE VIOLENTOS A MENORES DE 18 AÑOS Y EXIGE CONTROL PARENTAL A CONSOLAS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- Incorpórase en la ley Nº19.496, que Establece Normas sobre Protección de los Derechos de los Consumidores, el siguiente artículo 49 bis, nuevo: \"", citasNormas := [19496] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Modifícase la ley Nº 19.846, sobre Calificación de la Producción Cinematográfica, de la siguiente manera: a) Elimínase la letra d) del artículo 7º", citasNormas := [19846, 19496] }
]

/-- Arreglo completo de los 2 artículos de REGULA LA VENTA Y ARRIENDO DE VIDEOJUEGOS EXCESIVAMENTE VIOLENTOS A MENORES DE 18 AÑOS Y EXIGE CONTROL PARENTAL A CONSOLAS. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REGULA LA VENTA Y ARRIENDO DE VIDEOJUEGOS EXCESIVAMENTE VIOLENTOS A MENORES DE 18 AÑOS Y EXIGE CONTROL PARENTAL A CONSOLAS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1063104 := rfl

end LeyChilena.LeyesCitadas.Ley_1063104
