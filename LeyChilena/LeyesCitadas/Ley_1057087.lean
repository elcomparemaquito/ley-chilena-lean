/-
  LeyChilena/LeyesCitadas/Ley_1057087.lean
  Cuerpo normativo completo de SOBRE PROTECCIÓN A DEUDORES DE CRÉDITOS EN DINERO (idNorma BCN: 1057087).
  Total: 11 artículos (vigentes: 11, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/1057087.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_1057087

open LeyChilena.Kernel

/-- Referencia oficial BCN para SOBRE PROTECCIÓN A DEUDORES DE CRÉDITOS EN DINERO. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 1057087
    nombreNorma := "SOBRE PROTECCIÓN A DEUDORES DE CRÉDITOS EN DINERO"
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "#1", tituloLibro := "", estado := .vigente, resumen := "\"Artículo 1º.- Introdúcense las siguientes modificaciones en la ley Nº 18.010, que establece normas para las operaciones de crédito y otras obligaciones de dine", citasNormas := [18010, 18833, 20379, 18045, 19496, 19628] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Artículo 2º.- Reemplázase el inciso segundo del artículo 85 del Código Tributario, contenido en el artículo 1º del decreto ley Nº 830, del Ministerio de Haciend", citasNormas := [830, 18010] },
  { numero := "3", tituloLibro := "", estado := .vigente, resumen := "Artículo 3º.- Introdúcense las siguientes modificaciones en la ley Nº 19.496, que establece normas sobre protección de los derechos de los consumidores: 1) En e", citasNormas := [19496] },
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- Las modificaciones que esta ley introduce en la ley Nº 18.010, en el decreto ley Nº 830, de 1974, y en la ley Nº 19.496 se aplicarán respecto", citasNormas := [18010, 830, 19496] },
  { numero := "segundo", tituloLibro := "", estado := .vigente, resumen := "Artículo segundo.- La fiscalización del cumplimiento de la ley Nº 18.010 respecto a las instituciones identificadas en su artículo 31 que no son bancos se aplic", citasNormas := [18010] },
  { numero := "tercero", tituloLibro := "", estado := .vigente, resumen := "Artículo tercero.- Sin perjuicio de lo señalado en el artículo 31 de la ley Nº 18.010, hasta que entre en vigencia el decreto a que se refiere el mencionado pre", citasNormas := [18010] },
  { numero := "cuarto", tituloLibro := "", estado := .vigente, resumen := "Artículo cuarto.- Una vez concluido el período mensual de aplicación de la tasa máxima convencional vigente al día anterior al de la publicación de esta ley, la", citasNormas := [18010] },
  { numero := "quinto", tituloLibro := "", estado := .vigente, resumen := "Artículo quinto.- Una vez concluido el período mensual de aplicación de la tasa máxima convencional vigente al día anterior al de la publicación de esta ley, la", citasNormas := [18010] },
  { numero := "sexto", tituloLibro := "", estado := .vigente, resumen := "Artículo sexto.- El factor de protección ante contracciones del volumen de crédito, definido para cada período trimestral a que se refieren los artículos cuarto", citasNormas := [18010] },
  { numero := "s", tituloLibro := "", estado := .vigente, resumen := "Artículo séptimo.- El artículo 19 bis que la presente ley introduce en la ley Nº 18.010 entrará en vigencia transcurridos seis meses desde su publicación en el", citasNormas := [18010] },
  { numero := "octavo", tituloLibro := "", estado := .vigente, resumen := "Artículo octavo.- Durante los primeros tres años contados desde la entrada en vigencia de la presente ley, la Superintendencia de Bancos e Instituciones Financi", citasNormas := [18010] }
]

/-- Arreglo completo de los 11 artículos de SOBRE PROTECCIÓN A DEUDORES DE CRÉDITOS EN DINERO. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para SOBRE PROTECCIÓN A DEUDORES DE CRÉDITOS EN DINERO. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 11
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 11 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 1057087 := rfl

end LeyChilena.LeyesCitadas.Ley_1057087
