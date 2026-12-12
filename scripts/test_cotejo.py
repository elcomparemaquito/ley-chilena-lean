"""Diferencia firmada en pesos, sobre datos ya normalizados y confirmados."""
from itertools import product
import json
from test_expediente import CLI, run

JS = """
const {revisar} = require('./web/engine/revisor-finiquito.js');
for(const {descuento,completa,oferta,referencia} of JSON.parse(require("node:fs").readFileSync(0,"utf8"))){
 const r = revisar({transcripcionCompleta:completa,partidas:[{
    nombre:"Partida", tipo:descuento?"descuento":"haber", propuesta:oferta,respaldo:referencia}]});
 console.log(JSON.stringify(r.resultados[0].diferencia));
}
"""

if __name__ == "__main__":
    valores = [None,0,1,180000,9007199254740991]
    xs = [dict(descuento=d,completa=c,oferta=p,referencia=r)
          for d,c,p,r in product([True,False],[True,False],valores,valores)]
    lean = run([CLI, "cotejo"], "".join(json.dumps(x)+"\n" for x in xs))
    js = run(["node","-e",JS],json.dumps(xs))
    for x,l,j in zip(xs,lean,js,strict=True):
        d,c,p,r = x.values()
        esperado = None if r is None or (not c and p is None) else ((p or 0)-r)*(-1 if d else 1)
        if l != j or l != esperado:
            raise ValueError((x,l,j,esperado))
    print(f"LAB-AMT · {len(xs)} diferencias firmadas verificadas en CLP.")
