"use strict";
(() => {
  const $ = id => document.getElementById(id);
  const bcn = id => "https://www.bcn.cl/leychile/navegar?idNorma="+id;
  const leyes = {
    "ADM-59":["Reposición","¿Se acreditó el ingreso a tiempo?",
      "Usa una notificación eficaz ya establecida. Si solo conoces la fecha impresa en el acto, deja la notificación vacía. El modelo no decide admisibilidad.",
      "Régimen general confirmado", [["Ley 19.880 · arts. 1, 25, 45–47 y 59",bcn(210676)]]],
    "LAB-177":["Plazo del finiquito","¿Se acreditaron ambos actos a tiempo?",
      "Revisa por separado el otorgamiento y el acceso efectivo al pago. Una orden de nómina por sí sola no demuestra disponibilidad. Deriva contratos breves, cuotas y trámites electrónicos.",
      "Vía presencial ordinaria sin cuotas", [["Código del Trabajo · art. 177",bcn(207436)],["Dirección del Trabajo · Ord. 596, p. 2","https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2"]]],
    "LAB-AMT":["Montos","¿Cuadran las partidas del finiquito?",
      "Compara pesos chilenos por concepto. El ejemplo tiene dos diferencias que se compensan. Un cero es un importe explícito. Deja vacío lo desconocido.",
      "",[["Código del Trabajo · contexto del finiquito",bcn(207436)]]],
    "CON-21":["Garantía","¿Cuándo se presentó el reclamo?",
      "Hipótesis para un bien durable nuevo. La compra selecciona la versión y la recepción inicia el plazo. Deriva deterioro discutido, reparaciones, suspensiones, bienes perecibles y garantías concurrentes.",
      "Caso ordinario sin excepciones", [["Ley 19.496 · arts. 20 y 21",bcn(1160403)],["Ley 21.398 · quinto transitorio",bcn(1170464)],["Código Civil · art. 48",bcn(172986)]]],
    "TAX-123":["Reposición tributaria","¿Corresponde el plazo especial?",
      "Se presupone una clasificación independiente del acto bajo el artículo 124 y notificación eficaz. Un acto sin clasificar queda abierto. No se calculan plazos judiciales.",
      "Acto del artículo 124 confirmado", [["Código Tributario · arts. 10, 123 bis y 124",bcn(6374)],["SII · reposición administrativa voluntaria","https://www.sii.cl/servicios_online/docs/informacionRAV.pdf"]]],
    "TAX-52":["Escala tributaria","¿Cuánto da la escala ordinaria?",
      "Año tributario 2026. Introduce la base imponible ya determinada en UTA. Se excluyen créditos, regímenes especiales y el cálculo de la obligación final.",
      "",[["DL 824 · art. 52",bcn(6368)],["SII · tablas AT 2026","https://www.sii.cl/valores_y_fechas/renta/2026/personas_naturales.html"]]]
  };
  const estados = {
    acreditado:["Acto oportuno acreditado","Los respaldos confirmados sitúan el acto dentro del plazo. Verifica la clasificación del trámite y la autenticidad del respaldo."],
    excluido:["Ausencia acreditada al cierre","Un antecedente confirmado cubre la ausencia de un acto requerido hasta el vencimiento. Verifica su alcance antes de concluir."],
    pendiente:["Plazo en curso","El último día se incluye. Busca un comprobante del acto y revisa nuevamente después del cierre."],
    conflicto:["Respaldos contradictorios","Contrasta las fuentes indicadas. Revisa qué hecho cubre cada una y conserva ambas versiones."],
    insuficiente:["Falta evidencia","El plazo ya terminó. Busca un registro fechado del acto o una constancia que cubra su ausencia hasta el cierre."],
    viaIncierta:["Falta clasificar el caso","Confirma el procedimiento aplicable y las posibles excepciones con una persona especialista."],
    fuera:["Caso fuera del modelo","Se declaró una excepción. Revisa el régimen específico antes de calcular un plazo."],
    preferirEspecial:["Revisar vía tributaria","El supuesto declarado desplaza la vía general. Usa la pregunta de reposición tributaria."],
    sinVersion:["Fecha sin versión habilitada","Usa cortes hasta el 12 de diciembre de 2026 e inicios en 2026. Para garantía, compras desde 2022."],
    faltaCompra:["Falta la compra","Busca el comprobante de compra para seleccionar la versión."],
    faltaInicio:["Falta el hecho inicial","Confirma la fecha que inicia el plazo con su respaldo."],
  };
  const motivos = {sinConfirmar:"Sin confirmar",acreditado:"Dentro del plazo",tardio:"Posterior al vencimiento. No descarta otro acto previo",pendiente:"Cierre aún pendiente",excluido:"Ausencia hasta el cierre",parcial:"No cubre el cierre"};
  const nombres = {ingreso:"Ingreso",otorgamiento:"Otorgamiento",disponibilidad:"Disponibilidad del pago",reclamo:"Reclamo"};
  const regiones = {nacional:"Nacional",arica:"Arica y Parinacota",chillan:"Chillán","chillan-viejo":"Chillán Viejo","resto-nuble":"Resto de Ñuble"};
  const edicion = typeof Edicion === "undefined" ? {version:"desarrollo",retiradas:[]} : Edicion;
  const habilitadas = Object.keys(leyes).filter(k=>!edicion.retiradas.includes(k));
  let q = habilitadas[0], salida;
  const input = (id,label,value,type="date") => `<label>${label}<input id="${id}" type="${type}" value="${value}" autocomplete="off"></label>`;
  const select = (id,label,opts,val) => `<label>${label}<select id="${id}">${Object.entries(opts).map(([k,v])=>`<option value="${k}" ${k===val?"selected":""}>${v}</option>`).join("")}</select></label>`;
  const check = (id,label,on=false) => `<label><input type="checkbox" id="${id}" ${on?"checked":""}>${label}</label>`;
  const tabla = (head,rows)=>`<table><thead><tr>${head.map(s=>"<th>"+s+"</th>").join("")}</tr></thead><tbody>${rows.map(row=>"<tr>"+row.map(s=>"<td>"+s+"</td>").join("")+"</tr>").join("")}</tbody></table>`;
  function paso(titulo,detalle,abierto=false) {
    return `<li class="${abierto?"abierto":""}"><b>${titulo}</b><span>${detalle}</span></li>`;
  }
  const fmt = s => s.split("-").reverse().join("/");
  function presentar(estado,titulo,explicacion,detalle,h) {
    $("resumen").dataset.estado = estado;
    $("resumen").innerHTML = '<p class="eyebrow">Resultado del ejemplo</p><h3 class="resultado"></h3><p></p>';
    $("resumen").querySelector("h3").textContent = titulo;
    $("resumen").lastElementChild.textContent = explicacion;
    const abierto = $("detalle").querySelector("details")?.open;
    $("detalle").innerHTML = detalle;
    if (abierto && $("detalle").querySelector("details")) $("detalle").querySelector("details").open = true;
    salida = h ? {edicion, motor:"JavaScript", validacionJuridica:"pendiente",fuentes:leyes[q][4],hallazgo:h} : null;
    $("descargar").disabled = $("imprimir").disabled = !salida;
  }
  const val = id => $(id).value;
  let secuencia;
  function agregar(acto,fecha,conocido,tipo="consta",confirmado=false) {
    const i = ++secuencia;
    const opciones = q==="LAB-177" ? {otorgamiento:nombres.otorgamiento, disponibilidad:nombres.disponibilidad} : {[acto]:nombres[acto]};
    const fila = document.createElement("fieldset");
    fila.dataset.numero=i;
    fila.innerHTML = `<legend>Respaldo ${i}</legend>
    <div class="fila">${select("a"+i,"Acto",opciones,acto)}${select("t"+i,"Qué documenta",{consta:"Ocurrió el día",ausente:"Ausencia hasta el día"},tipo)}</div>
    <div class="fila">${input("f"+i,"Fecha del hecho o límite",fecha)}${input("k"+i,"Se conoció el",conocido)}</div>
    <div class="fila trio">${input("s"+i,"Fuente",i,"number")}${input("p"+i,"Página",1,"number")}${input("o"+i,"Origen",i,"number")}</div>
    <div class="entre">${check("c"+i,"Confirmado",confirmado)}<button>Quitar</button></div>`;
    fila.querySelector("button").onclick = () => {fila.remove(); actualizar(); $("agregar").focus();};
    $("filas").append(fila);
  }
  function fechas() {
    const con = q==="CON-21", lab=q==="LAB-177", tax=q==="TAX-123";
    const via = tax ? "art124" : "ordinaria";
    const opciones = {[via]:leyes[q][3],incierta:"Falta confirmar la vía",excluida:"Hay una excepción"};
    if (q==="ADM-59") opciones.art124="Acto tributario del art. 124";
    const evento = lab?"Separación":con?"Recepción":"Notificación eficaz";
    $("editor").innerHTML = `<h3>Supuestos de revisión</h3>${select("via","Procedimiento al corte",opciones,via)}
      ${con?input("compra","Compra","2022-03-24"):select("region","Calendario declarado",regiones,"nacional")}
      <div class="fila">${input("inicio",evento,con?"2022-04-01":"2026-03-06")}${input("corte","Revisar al",con?"2022-10-02":lab?"2026-03-20":tax?"2026-04-21":"2026-03-14")}</div>
      <div class="entre"><h3>Antecedentes</h3><button id="agregar">+ Agregar respaldo</button></div>
      <p class="ayuda">Usa números del 1 al 9999. Repite el origen si dos respaldos derivan del mismo documento. Confirma solo lo que revisaste.</p><div id="filas"></div>`;
    secuencia=0;
    const acto = lab?"otorgamiento":con?"reclamo":"ingreso";
    agregar(acto,con?"2022-10-01":"2026-03-13",con?"2022-10-02":"2026-03-16","consta",true);
    if(lab) agregar("disponibilidad","2026-03-18","2026-03-19","consta",true);
    $("agregar").onclick=()=>{agregar(acto,"",""); actualizar(); $("a"+secuencia).focus();};
  }
  function plazo() {
    const antecedentes = [...$("filas").children].map(el=>{
      const i=el.dataset.numero;
      return {acto:val("a"+i),tipo:val("t"+i),fecha:val("f"+i),conocido:val("k"+i),
        fuente:+val("s"+i),pagina:+val("p"+i),origen:+val("o"+i),confirmado:$("c"+i).checked};
    });
    const x={formato:"CL-1",pregunta:q,via:val("via"),inicio:val("inicio"),corte:val("corte"),
      region:$("region")?.value||"nacional",compra:$("compra")?.value||"",antecedentes};
    const h=Expediente.revisar(x);
    if(h.error) throw Error(({cronologia:"Comprueba el orden de compra, inicio, hecho, incorporación y corte.",fecha:"Completa las fechas de revisión y de cada respaldo.",referencia:"Usa referencias enteras entre 1 y 9999."})[h.error]||"Revisa los campos del expediente.");
    let [titulo,texto]=estados[h.estado];
    if(!h.vence) return presentar(h.estado,titulo,texto,"",h);
    const con=q==="CON-21", lab=q==="LAB-177";
    if(lab && h.estado==="acreditado") titulo="Ambos actos acreditados";
    const dias=Expediente.calendario(q,h.inicio,h.region,h.cantidad).dias;
    const regla=con?"Meses desde la recepción. Compra del "+fmt(h.compra):lab?"Incluye sábados. Excluye domingos y feriados.":"Desde el día siguiente. Excluye sábados, domingos y feriados.";
    let pasos=paso("Inicio · "+fmt(h.inicio),regla)+paso("Vencimiento · "+fmt(h.vence),h.cantidad+(con?" meses":" días hábiles · "+regiones[h.region]));
    for(const a of h.actos) {
      const refs=h.antecedentes.filter(r=>r.acto===a.acto).map(r=>`F${r.fuente} · p. ${r.pagina} · origen ${r.origen} · ${fmt(r.fecha)} · conocido el ${fmt(r.conocido)}. ${motivos[Expediente.aporte(r,h)]}.`);
      pasos+=paso(nombres[a.acto]+" · "+({insuficiente:"sin acreditar",acreditado:"en plazo",excluido:"ausencia respaldada",conflicto:"conflicto"})[a.resultado],refs.join("<br>")||"Sin respaldo disponible al corte.",a.resultado!=="acreditado");
    }
    let detalle='<ol class="pasos">'+pasos+paso("Corte · "+fmt(h.corte),"Solo se considera lo conocido y confirmado a esa fecha.")+"</ol>";
    if(h.antecedentes.length<antecedentes.length) detalle+='<p class="ayuda">Hay respaldos posteriores al corte. Quedan fuera del cálculo y del archivo. Para comparar, mueve el corte a la fecha en que se conocieron.</p>';
    if(new Set(h.antecedentes.map(r=>r.origen)).size<h.antecedentes.length) detalle+='<p class="ayuda">Hay antecedentes con origen compartido. No son confirmaciones independientes.</p>';
    if(!con) detalle+="<details><summary>Ver cómputo día por día</summary>"+tabla(["Fecha","Cómputo"],dias.map(d=>[fmt(d.dia),d.razon||"Día "+d.cuenta]))+"</details>";
    presentar(h.estado,titulo,texto,detalle,h);
  }
  const lineas = [["Remuneración pendiente","haber",180000,200000],["Feriado proporcional","haber",60000,60000],["Descuento","descuento",10000,30000]];
  function montos() {
    $("editor").innerHTML = "<h3>Partidas en pesos</h3>"+lineas.map(([nombre,,p,r],i)=>
      `<fieldset><legend>${nombre}</legend><div class="fila">${input("p"+i,"Finiquito",p,"text")}${input("r"+i,"Respaldo",r,"text")}</div></fieldset>`).join("")+
      input("liquido","Líquido declarado",230000,"text")+check("completa","Confirmo la transcripción completa",true)+
      check("origen","Los documentos tienen un origen común",true);
  }
  function cotejar() {
    const partidas=lineas.map(([nombre,tipo],i)=>({nombre,tipo,propuesta:val("p"+i),respaldo:val("r"+i)}));
    const transcripcionCompleta=$("completa").checked, origenComun=$("origen").checked;
    const liquidoDeclarado=RevisorFiniquito.pesos(val("liquido"),"líquido");
    const r=RevisorFiniquito.revisar({partidas,transcripcionCompleta,liquidoDeclarado});
    const pesos=n=>n===null?"Sin dato":"$"+n.toLocaleString("es-CL");
    const alertas=r.resultados.filter(x=>x.diferencia!==null && x.diferencia!==0).length;
    const abiertos=r.resultados.filter(x=>x.diferencia===null||x.estado==="ausenteConCero").length;
    const texto=(origenComun?"Los documentos comparten origen. Una coincidencia no aporta confirmación independiente. ":"")+"El efecto muestra cuánto cambia el neto ofrecido frente al respaldo.";
    let detalle=tabla(["Concepto","Efecto en el neto"],r.resultados.map(x=>[x.nombre+"<br>"+({sinRespaldo:"Falta respaldo",sinTranscribir:"Falta transcribir",ausenteConCero:"Omisión con respaldo cero",coincide:"Coincide",omitido:"Omitido",diferencia:"Diferencia"})[x.estado],pesos(x.diferencia)]));
    detalle+="<p>"+(transcripcionCompleta?"Neto transcrito":"Neto parcial")+" · "+pesos(r.neto)+"</p><p>Descuadre con el líquido · "+pesos(r.descuadre)+"</p>";
    presentar("montos",alertas+" diferencia"+(alertas===1?"":"s")+" · "+abiertos+" sin cerrar",texto,detalle,
      {pregunta:q,formato:"CL-1",origenComun,transcripcionCompleta,liquidoDeclarado,unidad:"CLP",...r});
  }
  function escala() {
    const valor=val("uta").trim();
    if (!/^\d{1,6}([.,]\d{1,3})?$/.test(valor)) throw Error("Usa de 0 a 999999,999 UTA, con hasta tres decimales y sin separador de miles.");
    const [entero,fraccion=""]=valor.split(/[.,]/);
    const n=Number(entero+fraccion.padEnd(3,"0"));
    const tasa=tasaMarginalIGC(n), impuesto=calcularIGCEscalaExacta(n);
    const tramos=TRAMOS_ART52.map(t=>calcularIGCEscalaExacta(n,[t]));
    const decimal=x=>(x/1e7).toLocaleString("es-CL",{maximumFractionDigits:7});
    const porcentaje=t=>(t/100).toLocaleString("es-CL")+" %";
    const detalle=tabla(["Desde UTA","Tasa","Aporte UTA"],TRAMOS_ART52.map((t,i)=>[(t.desdeMilliUTA/1000).toLocaleString("es-CL"),porcentaje(t.tasaDiezmilesimos),decimal(tramos[i])]));
    presentar("escala",decimal(impuesto)+" UTA","Tasa marginal de "+porcentaje(tasa)+". Suma exacta por tramos antes de créditos y redondeos en pesos.",detalle,
      {pregunta:q,formato:"CL-1",miliUTA:n,anioTributario:2026,unidad:"10^-7 UTA",tasaDiezmilesimos:tasa,impuesto,tramos});
  }
  function actualizar() {
    try {
      if (q==="LAB-AMT") cotejar();
      else if (q==="TAX-52") escala();
      else plazo();
    } catch(e) {
      presentar("error","Revisa los datos",e.message,"",null);
    }
  }
  function iniciar(id) {
    if(!habilitadas.includes(id)) return;
    q=id;
    const [,titulo,limite,,fuentes]=leyes[q];
    for(const b of $("opciones").children) b.setAttribute("aria-pressed",String(b.dataset.q===q));
    $("id").textContent=q;
    $("titulo").textContent=titulo;
    $("limite").textContent=limite;
    $("fuentes").innerHTML=fuentes.map(([nombre,url])=>`<a target="_blank" rel="noopener noreferrer" href="${url}">${nombre} ↗</a>`).join("");
    if (q==="TAX-52") $("editor").innerHTML="<h3>Escala ordinaria</h3>"+input("uta","Base imponible en UTA","120","text")+'<p class="ayuda">Hasta tres decimales. Prueba 13,500 y luego 13,501 para ver el primer cambio de tramo.</p>';
    else if(q==="LAB-AMT") montos();
    else fechas();
    actualizar();
  }
  for(const id of habilitadas) {
    const b=document.createElement("button");
    b.dataset.q=id;
    b.textContent=leyes[id][0];
    b.onclick=()=>iniciar(id);
    $("opciones").append(b);
  }
  $("editor").addEventListener("input",actualizar);
  $("reiniciar").onclick=()=>iniciar(q);
  $("imprimir").onclick=()=>window.print();
  $("descargar").onclick=()=>{
    if(!salida) return;
    const url=URL.createObjectURL(new Blob([JSON.stringify(salida,null,2)],{type:"application/json"}));
    const a=document.createElement("a");
    a.href=url;
    a.download=q+"-ejemplo.json";
    a.click();
    setTimeout(()=>URL.revokeObjectURL(url),2000);
  };
  iniciar(q);
})();
