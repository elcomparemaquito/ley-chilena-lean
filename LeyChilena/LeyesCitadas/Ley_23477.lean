/-
  LeyChilena/LeyesCitadas/Ley_23477.lean
  Cuerpo normativo completo de DISPONE QUE LA CONTRIBUCION DE TONELAJE, ESTABLECIDA A BENEFICIO DE LOS HOSPITALES, SE PAGARA EN PUNTA ARENAS UNICAMENTE POR LAS NAVES QUE NO DEBAN TOCAR EN OTRO PUERTO DE LA REPUBLICA, I CONCEDE A LA JUNTA DE BENEFICENCIA DE ESA CIUDAD EL 5 % DEL VALOR TOTAL DE ESTOS DERECHOS QUE SE PERCIBAN EN LAS ADUANAS DE VALPARAISO AL SUR. (idNorma BCN: 23477).
  Total: 2 artículos (vigentes: 2, derogados: 0, transitorios: 0).
  Generado automáticamente desde `data/corpus/23477.json`.
-/

import LeyChilena.Kernel.NormaCompleta

namespace LeyChilena.LeyesCitadas.Ley_23477

open LeyChilena.Kernel

/-- Referencia oficial BCN para DISPONE QUE LA CONTRIBUCION DE TONELAJE, ESTABLECIDA A BENEFICIO DE LOS HOSPITALES, SE PAGARA EN PUNTA ARENAS UNICAMENTE POR LAS NAVES QUE NO DEBAN TOCAR EN OTRO PUERTO DE LA REPUBLICA, I CONCEDE A LA JUNTA DE BENEFICENCIA DE ESA CIUDAD EL 5 % DEL VALOR TOTAL DE ESTOS DERECHOS QUE SE PERCIBAN EN LAS ADUANAS DE VALPARAISO AL SUR.. -/
def refNorma : ReferenciaBCN :=
  { idNorma := some 23477
    nombreNorma := "DISPONE QUE LA CONTRIBUCION DE TONELAJE, ESTABLECIDA A BENEFICIO DE LOS HOSPITALES, SE PAGARA EN PUNTA ARENAS UNICAMENTE POR LAS NAVES QUE NO DEBAN TOCAR EN OTRO PUERTO DE LA REPUBLICA, I CONCEDE A LA JUNTA DE BENEFICENCIA DE ESA CIUDAD EL 5 % DEL VALOR TOTAL DE ESTOS DERECHOS QUE SE PERCIBAN EN LAS ADUANAS DE VALPARAISO AL SUR."
    articulo := "completo"
    jerarquia := .leyOrdinaria }

private def bloque0 : Array ArticuloFormal := #[
  { numero := "primero", tituloLibro := "", estado := .vigente, resumen := "Artículo primero.- El impuesto establecido por la lei de 15 de Setiembre de 1865 será pagado en Punta Arenas únicamente por las naves que no deban hacer escala", citasNormas := [] },
  { numero := "2", tituloLibro := "", estado := .vigente, resumen := "Art. 2.°- Los administradores de las aduanas de los puertos situados de Valparaiso inclusive al sur, abonarán mensualmente a la Aduana de Punta Arenas, para que", citasNormas := [] }
]

/-- Arreglo completo de los 2 artículos de DISPONE QUE LA CONTRIBUCION DE TONELAJE, ESTABLECIDA A BENEFICIO DE LOS HOSPITALES, SE PAGARA EN PUNTA ARENAS UNICAMENTE POR LAS NAVES QUE NO DEBAN TOCAR EN OTRO PUERTO DE LA REPUBLICA, I CONCEDE A LA JUNTA DE BENEFICENCIA DE ESA CIUDAD EL 5 % DEL VALOR TOTAL DE ESTOS DERECHOS QUE SE PERCIBAN EN LAS ADUANAS DE VALPARAISO AL SUR.. -/
def articulos : Array ArticuloFormal :=
  bloque0

/-- Instancia de `CuerpoNormativoCompleto` para DISPONE QUE LA CONTRIBUCION DE TONELAJE, ESTABLECIDA A BENEFICIO DE LOS HOSPITALES, SE PAGARA EN PUNTA ARENAS UNICAMENTE POR LAS NAVES QUE NO DEBAN TOCAR EN OTRO PUERTO DE LA REPUBLICA, I CONCEDE A LA JUNTA DE BENEFICENCIA DE ESA CIUDAD EL 5 % DEL VALOR TOTAL DE ESTOS DERECHOS QUE SE PERCIBAN EN LAS ADUANAS DE VALPARAISO AL SUR.. -/
def cuerpo : CuerpoNormativoCompleto :=
  { ref := refNorma
    totalArticulos := 2
    articulos := articulos }

theorem total_articulos_declarado :
    cuerpo.totalArticulos = 2 := rfl

theorem referencia_id :
    cuerpo.ref.idNorma = some 23477 := rfl

end LeyChilena.LeyesCitadas.Ley_23477
