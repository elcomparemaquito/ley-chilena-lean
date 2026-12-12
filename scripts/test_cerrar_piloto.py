"""Controles sin personas, respuestas del estudio ni predicciones privadas."""
import unittest
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch
import cerrar_piloto as piloto
from copy import deepcopy
from cerrar_piloto import DECLARACIONES, SIN, medir, validar

def control():
    fila=dict(id="DEMO",campo="acto",a="sí",b="no",acuerdo=False)
    original=dict(area="administrativo",huellas=["demo1","demo2"],lote="PRUEBA",
                  acuerdos=0,total=1,comparaciones=[fila])
    m=deepcopy(original)
    m.update({k:True for k in DECLARACIONES})
    m["comparaciones"][0].update(revisor="C03",fundamento="prueba",referencia="abierto",arbitrajeIndependiente=True)
    return original,m

class Pruebas(unittest.TestCase):
    def test_integridad(self):
        base,m=control()
        revisores={"A01","A02"}
        validar(base,m,revisores)
        for k in DECLARACIONES:
            with self.assertRaises(ValueError):
                validar(base,{**m,k:False},revisores)
        for k,v in [("a","no"),("revisor","a01"),("referencia",""),("referencia","etiqueta inventada"),
                    ("fundamento"," "),("arbitrajeIndependiente",False)]:
            d=deepcopy(m)
            d["comparaciones"][0][k]=v
            with self.assertRaises(ValueError):
                validar(base,d,revisores)

    def test_conteos(self):
        _,m=control()
        m["comparaciones"]=[]
        pred={}
        for i,(p,v) in enumerate([("sí","abierto"),("no","sí"),("abierto","no"),("sí",SIN),
                                  ("no","no"),("abierto","abierto"),("sí","fuera")]):
            m["comparaciones"].append(dict(id=i,campo="acto",referencia=v,acuerdo=True))
            pred[i]=dict(leanExperimento=p,vence="2026-03-13")
        m["comparaciones"].extend([dict(id=90,campo="via",referencia="sí",acuerdo=False),
                                   dict(id=90,campo="acto",referencia="sí",acuerdo=False),
                                   dict(id=1,campo="vence",referencia="2026-03-14",acuerdo=False),
                                   dict(id=1,campo="estado",referencia="insuficiente",acuerdo=True)])
        pred[90]={"filtro":"simulado"}
        r=medir(m,pred)
        g=r["porCampo"]["acto"]
        self.assertEqual((g["elegibles"],g["definidas"],g["decidibles"]),(5,3,3))
        self.assertEqual((g["favorablesSinApoyo"],g["adversasSinApoyo"],g["aciertosDefinidos"]),(1,1,1))
        self.assertEqual((g["sinConsenso"],g["pronunciamientosSinConsenso"],g["fueraDeAlcance"]),(1,1,1))
        self.assertEqual((g["abstencionesInnecesarias"],g["abstencionesCoincidentes"]),(1,1))
        self.assertEqual(r["casosFiltroManual"],1)
        self.assertEqual(r["porCampo"]["vence"]["fechaSinApoyo"],1)
        self.assertEqual(r["porCampo"]["estado"]["sinSalidaOriginal"],1)

    def test_cierre_conjunto(self):
        # Todas las respuestas y predicciones se construyen en una raíz temporal.
        with TemporaryDirectory() as folder:
            root=Path(folder)
            trabajo=root/"output/coordinacion"
            trabajo.mkdir(parents=True)
            def crear(nombre,datos):
                path=trabajo/nombre
                path.write_text(json.dumps(datos),encoding="utf8")
                return path
            def simular(area):
                datos=piloto.leer(piloto.BASE/"casos.json")
                lote=piloto.leer(piloto.BASE/"registro.json")["lotes"][area]["lote"]
                info={}
                for cid,*_ in datos[area]:
                    info[cid]=dict(via="dudoso",acto="abierto",vence="abierto",estado="insuficiente",
                                  respuesta="prueba",conteo="prueba",fuente="prueba",soporte="prueba")
                    if area=="laboral":
                        info[cid]["pago"]="abierto"
                if area=="laboral":
                    for cid,_,filas in datos["partidas"]:
                        info[cid]=dict(respuesta="prueba",calculo="prueba",limites="prueba",
                            **{f"linea{i}":"otra" for i in range(len(filas))})
                archivos=[crear(area+n+".json",dict(area=area,lote=lote,datos=info,final=True,
                          codigo=n,declaracion="Prueba ficticia")) for n in ["XX1","XX2"]]
                matriz=piloto.comparar(*archivos)
                matriz.update({k:True for k in DECLARACIONES})
                for r in matriz["comparaciones"]:
                    r.update(referencia=r["a"],revisor="XX3",fundamento="prueba")
                ruta=crear(area+".json",matriz)
                sello,_=piloto.sellar(archivos,ruta)
                return (archivos,ruta,sello),info

            a,x=simular("administrativo")
            b,y=simular("laboral")
            salida=trabajo/"nuevo.json"
            with patch.object(piloto,"ROOT",root):
                # Aún no existe un archivo de hipótesis. Abrirlo haría fallar estas pruebas.
                with self.assertRaisesRegex(ValueError,"misma especialidad"):
                    piloto.contrastar_cierres(a,a,salida)
                with self.assertRaisesRegex(ValueError,"no coincide"):
                    piloto.contrastar_cierres(a,(*b[:2],"0"*64),salida)
                fuente=crear("hipotesis.json",{"casos":{k:{"filtro":"simulado"} for k in [*x,*y]}})
                crear("registro.json",{"huellas_privadas":{"hipotesis.json":piloto.dig(fuente)},"base":"prueba"})
                with patch.object(piloto,"BASE",trabajo):
                    piloto.contrastar_cierres(a,b,salida)
                    areas=piloto.leer(salida)["areas"]
                    self.assertEqual((areas["laboral"]["casosFiltroManual"],areas["administrativo"]["casosFiltroManual"]),(16,4))
                    self.assertEqual(areas["laboral"]["cierre"],b[2])
                    self.assertEqual(areas["administrativo"]["lecturas"],[piloto.dig(p) for p in a[0]])
                    with self.assertRaisesRegex(ValueError,"ya existe"):
                        piloto.contrastar_cierres(a,b,salida)
                    fuente.write_text("{}",encoding="utf8")
                    with self.assertRaisesRegex(ValueError,"Predicciones distintas"):
                        piloto.contrastar_cierres(a,b,trabajo/"otro.json")
                    self.assertFalse((trabajo/"otro.json").exists())

    def test_partidas_y_actos(self):
        _,m=control()
        m["area"]="laboral"
        m["comparaciones"]=[dict(id=i,campo=k,referencia=ref,acuerdo=True) for i,k,ref in [
            (1,"acto","sí"),(1,"pago","abierto"),(1,"estado","insuficiente"),(2,"linea0","sin respaldo")]]
        pred={1:{"leanCLI":dict(vence="2026-03-13",otorgamiento="si",disponibilidad="abierto",fase="faltaEvidencia")},
              2:{"javascript":{"resultados":[{"estado":"sinRespaldo"}]}}}
        r=medir(m,pred)
        for k in ("acto","pago","estado","partida"):
            self.assertEqual(r["porCampo"][k]["coincidencias"],1)

if __name__=="__main__":
    unittest.main()
