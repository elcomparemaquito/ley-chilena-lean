/-
  LeyChilena/LeyesCitadas/Ley_1082114.lean
  Cuerpo normativo completo de REGULA EL ALZAMIENTO DE HIPOTECAS Y PRENDAS QUE CAUCIONEN CRÉDITOS (idNorma BCN: 1082114).
  Total: 4 artículos (vigentes: 4, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/1082114.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1082114

open LeyChilena.Kernel

/-- Referencia oficial BCN para REGULA EL ALZAMIENTO DE HIPOTECAS Y PRENDAS QUE CAUCIONEN CRÉDITOS. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1082114
    nombreNorma := "REGULA EL ALZAMIENTO DE HIPOTECAS Y PRENDAS QUE CAUCIONEN CRÉDITOS"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- Introdúcense las siguientes modificaciones en el artículo 17 D de la ley Nº19.496: 1) Suprímese, en su inciso quinto, la oración que sigue al pun", citasNormas := [19496, 16250] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Reemplázase el artículo 27 de las Normas sobre Prenda sin Desplazamiento y Registro de Prendas sin Desplazamiento, contenidas en el artículo 14 de", citasNormas := [20190, 16250, 19496] },
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- La presente ley entrará en vigencia ciento veinte días después de su publicación en el Diario Oficial y se aplicará a todos los créditos ínte", citasNormas := [19496, 20190] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- Los proveedores de créditos garantizados con hipotecas o prendas que deban ser alzadas de conformidad a esta ley deberán desarrollar un plan", citasNormas := [] }
]

/-- Arreglo completo de los 4 artículos de REGULA EL ALZAMIENTO DE HIPOTECAS Y PRENDAS QUE CAUCIONEN CRÉDITOS. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para REGULA EL ALZAMIENTO DE HIPOTECAS Y PRENDAS QUE CAUCIONEN CRÉDITOS. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 4
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 4 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1082114 := rfl

end LeyChilena.LeyesCitadas.Ley_1082114
