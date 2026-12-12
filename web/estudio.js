"use strict";
(() => {
  const $ = id => document.getElementById(id);
  const bcn = id => "https://www.bcn.cl/leychile/navegar?idNorma="+id;
  const leyes = {
    "ADM-59":["Reposición","¿Se acreditó el ingreso a tiempo?",
      "El inicio del procedimiento determina qué cambio legal revisar. Solo una notificación declarada eficaz permite contar los días. La aplicación no establece por sí misma la eficacia ni la admisibilidad.",
      "Régimen general confirmado", [["Ley 19.880 · arts. 1, 25, 45–47 y 59",bcn(210676)],["Ley 21.806 · arts. 76 y 77",bcn(1221118)]]],
    "LAB-177":["Plazo del finiquito","¿Se acreditaron ambos actos a tiempo?",
      "Revisa por separado el otorgamiento y el acceso efectivo al pago. Una orden de nómina por sí sola no demuestra disponibilidad. Deriva contratos breves, cuotas y trámites electrónicos.",
      "Vía presencial ordinaria sin cuotas", [["Código del Trabajo · art. 177",bcn(207436)],["Dirección del Trabajo · Ord. 596, p. 2","https://www.dt.gob.cl/legislacion/1624/articles-124097_recurso_pdf.pdf#page=2"]]],
    "LAB-AMT":["Montos","¿Cuadran las partidas del finiquito?",
      "Compara pesos chilenos por concepto. El ejemplo tiene dos diferencias que se compensan. Un cero es un importe explícito. Deja vacío lo desconocido.",
      "",[["Código del Trabajo · contexto del finiquito",bcn(207436)]]],
    "LAB-168":["Recargo judicial","¿Qué cambia si se acredita el fallo?",
      "Escenario ordinario del artículo 161 con topes de 90 UF y 11 años. Solo se contrasta el recargo sobre años de servicio. La pertinencia y eficacia del fallo requieren revisión humana.",
      "Artículo 161 con topes ordinarios", [["Código del Trabajo · arts. 162, 163, 168 a) y 172",bcn(207436)]]],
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
    conflicto:["Respaldos contradictorios","Un documento sitúa el acto dentro del período en que otro niega su ocurrencia. Contrasta sus fechas, fuentes y alcance antes de decidir."],
    insuficiente:["Falta evidencia","El plazo ya terminó. Busca un registro fechado del acto o una constancia que cubra su ausencia hasta el cierre."],
    viaIncierta:["Falta clasificar el caso","Confirma el procedimiento aplicable y las posibles excepciones con una persona especialista."],
    fuera:["Caso fuera del modelo","Se declaró una excepción. Revisa el régimen específico antes de calcular un plazo."],
    preferirEspecial:["Revisar vía tributaria","El supuesto declarado desplaza la vía general. Usa la pregunta de reposición tributaria."],
    sinVersion:["Fecha sin versión habilitada","Usa cortes hasta el 12 de diciembre de 2026 e inicios en 2026. Para garantía, compras desde 2022."],
    faltaCompra:["Falta la compra","Busca el comprobante de compra para seleccionar la versión."],
    faltaInicio:["Falta el hecho inicial","Confirma la fecha que inicia el plazo con su respaldo."],
  };
  const motivos = {sinConfirmar:"Sin confirmar",acreditado:"Dentro del plazo",tardio:"Posterior al vencimiento. No descarta otro acto previo",pendiente:"Cierre aún pendiente",excluido:"Ausencia hasta el cierre",parcial:"No cubre el cierre"};
  const nombres = {ingreso:"Ingreso",otorgamiento:"Otorgamiento",disponibilidad:"Disponibilidad del pago",reclamo:"Reclamo",fallo:"Sentencia"};
  const fallo = {
    insuficiente:["Falta acreditar la sentencia","La causal del despido por sí sola no acredita el incremento. Busca la decisión judicial y confirma su alcance y eficacia."],
    acreditado:["Premisa respaldada","La lectura confirmada respalda la hipótesis del recargo. Verifica que la sentencia sea aplicable y que los importes de base estén respaldados."],
    excluido:["Premisa descartada","Según la lectura confirmada, la sentencia rechaza la pretensión simulada. Revisa si existen decisiones posteriores."],
    conflicto:["Lecturas contradictorias","Un respaldo acoge la pretensión y otro la rechaza. Verifica cuál es la decisión aplicable y conserva ambas referencias."]
  };
  const regiones = {nacional:"Nacional",arica:"Arica y Parinacota",chillan:"Chillán","chillan-viejo":"Chillán Viejo","resto-nuble":"Resto de Ñuble"};
  const edicion = typeof Edicion === "undefined" ? {version:"desarrollo",retiradas:[]} : Edicion;
  // Un ZIP incompleto jamás debe convertirse en la vista de desarrollo.
  const sello=document.documentElement.dataset.edicion;
  const perfil=sello && edicion && edicion.version===sello && Array.isArray(edicion.retiradas)
    && document.documentElement.dataset.retiro===edicion.retiradas.join(",")
    && edicion.preguntas && Object.keys(leyes).every(k=>edicion.retiradas.includes(k)
      ? !Object.hasOwn(edicion.preguntas,k) : edicion.preguntas[k]?.revisionJuridica==="pendiente");
  if ((sello && !perfil) || (sello && !Object.keys(edicion.preguntas).length)
      || (!sello && typeof Edicion!=="undefined")) {
    document.querySelector("main").innerHTML="<h1>Copia incompleta</h1><p>Se suspendieron los cálculos. Vuelve a extraer el paquete íntegro y verifica sus huellas antes de usarlo.</p>";
    return;
  }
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
  function presentar(estado,titulo,explicacion,detalle,h,control=null) {
    $("resumen").dataset.estado = estado;
    $("resumen").innerHTML = '<p class="eyebrow">Resultado del ejemplo</p><h3 class="resultado"></h3><p></p>';
    $("resumen").querySelector("h3").textContent = titulo;
    $("resumen").lastElementChild.textContent = explicacion;
    const abierto = $("detalle").querySelector("details")?.open;
    $("detalle").innerHTML = detalle;
    if (abierto && $("detalle").querySelector("details")) $("detalle").querySelector("details").open = true;
    salida = h ? {edicion, motor:"JavaScript", validacionJuridica:"pendiente",fuentes:leyes[q][4],
      explicacion:{titulo,orientacion:explicacion,limites:leyes[q][2]},hallazgo:h} : null;
    if (salida && control) salida.controlInicio=control;
    if (salida && h.vence) salida.explicacion.calendario = Expediente.calendario(q,h.inicio,h.region,h.cantidad);
    $("descargar").disabled = $("imprimir").disabled = !salida;
  }
  const val = id => $(id).value;
  let secuencia;
  function agregar(acto,fecha,conocido,tipo="consta",confirmado=false) {
    const i = ++secuencia;
    const opciones = q==="LAB-177" ? {otorgamiento:nombres.otorgamiento, disponibilidad:nombres.disponibilidad} : {[acto]:nombres[acto]};
    const tipos = acto==="fallo" ? {acoge:"Acoge la pretensión",rechaza:"Rechaza la pretensión"}
      : {consta:"Ocurrió el día",ausente:"Ausencia hasta el día"};
    const fila = document.createElement("fieldset");
    fila.dataset.numero=i;
    fila.innerHTML = `<legend>Respaldo ${i}</legend>
    <div class="fila">${select("a"+i,"Acto",opciones,acto)}${select("t"+i,"Qué documenta",tipos,tipo)}</div>
    <div class="fila">${input("f"+i,"Fecha del hecho o límite",fecha)}${input("k"+i,"Se conoció el",conocido)}</div>
    <div class="fila trio">${input("s"+i,"Fuente",i,"number")}${input("p"+i,"Página",1,"number")}${input("o"+i,"Origen",i,"number")}</div>
    <div class="entre">${check("c"+i,"Confirmado",confirmado)}<button>Quitar</button></div>`;
    fila.querySelector("button").onclick = () => {fila.remove(); actualizar(); $("agregar").focus();};
    $("filas").append(fila);
  }
  function juicio() {
    $("editor").innerHTML=`<h3>Supuestos del cálculo</h3>
      ${select("via","Causal y topes",{ordinaria:leyes[q][3],incierta:"Pendiente de clasificación",excluida:"Régimen especial"},"ordinaria")}
      ${input("sueldo","Última remuneración mensual en UF","120","text")}
      <div class="fila">${input("anios","Años completos",14,"number")}${input("meses","Meses adicionales",0,"number")}</div>
      ${check("dias","Hay días adicionales a los meses completos")}${check("sinAviso","Sin aviso previo suficiente",true)}
      <div class="fila">${input("inicio","Separación","2026-03-06")}${input("corte","Revisar al","2026-12-01")}</div>
      <div class="entre"><h3>Lecturas de la sentencia</h3><button id="agregar">+ Agregar lectura</button></div>
      <p class="ayuda">El expediente inicial no contiene un fallo. Agrega una lectura ficticia y confírmala para observar qué cambia. Usa referencias numéricas locales.</p>
      <div id="filas"></div>`;
    secuencia=0;
    $("agregar").onclick=()=>{agregar("fallo","2026-11-02","2026-11-04","acoge");actualizar();$("t"+secuencia).focus();};
  }
  function supuestos() {
    const sueldo=val("sueldo").trim().replace(",",".");
    if (!/^\d{1,6}(\.\d{1,2})?$/.test(sueldo) || !/^\d{1,2}$/.test(val("anios")) || !/^\d{1,2}$/.test(val("meses")))
      throw Error("Usa una remuneración positiva sin separador de miles y hasta dos decimales. Completa los años y meses.");
    const [entero,cent=""]=sueldo.split(".");
    return {sueldoCentUF:Number(entero+cent.padEnd(2,"0")),anios:+val("anios"),meses:+val("meses"),
      diasAdicionales:$("dias").checked,sinAviso:$("sinAviso").checked};
  }
  function presentarJuicio(h) {
    const uf=n=>(n/10000).toLocaleString("es-CL",{minimumFractionDigits:0,maximumFractionDigits:4})+" UF";
    const s=h.supuestos, r=h.escenarios, base=Math.min(s.sueldoCentUF,9000)*100;
    const a=s.anios===0?0:Math.min(11,s.anios+Number(s.meses>6||(s.meses===6&&s.diasAdicionales)));
    const filas = [
      ["Años de servicio · "+a+" × "+uf(base),uf(a*base)],
      ["Aviso previo",uf(s.sinAviso?base:0)],
      ["Subtotal base",uf(r.base)],
      ["Recargo simulado · 30 % sobre años",uf(r.diferencia)],
      ["Subtotal con simulación",uf(r.simulacion)]
    ];
    const refs=h.antecedentes.map((d,i)=>paso("F"+d.fuente+" · p. "+d.pagina+" · origen "+d.origen,
      "Fallo del "+fmt(d.fecha)+", conocido el "+fmt(d.conocido)+". "+({acoge:"Acoge",rechaza:"Rechaza",sinConfirmar:"Sin confirmar"})[h.aportes[i]],!d.confirmado));
    const detalle=tabla(["Escenarios en UF","Monto"],filas)+'<p class="ayuda">Los dos subtotales son condicionales. El cálculo no determina una deuda exigible ni el total del finiquito.</p>'+
      '<ol class="pasos">'+paso("Corte · "+fmt(h.corte),refs.length?"Lecturas registradas al corte":"Sin sentencias incorporadas al corte",!refs.length)+refs.join("")+"</ol>";
    presentar(h.estado,...fallo[h.estado],detalle,h);
  }
  function notificacion() {
    return `<div class="entre"><h3>Inicio del plazo</h3>
    <button id="julio">Cargar ejemplo de julio</button></div>
    <p class="ayuda">Este botón reemplaza el ejemplo actual. En el caso de julio, compara un procedimiento iniciado el 30 de junio con otro iniciado el 1 de julio.</p>
    ${input("procedimiento","Inicio del procedimiento conocido al corte","2026-03-02")}
    <fieldset><legend>Documento inicial</legend>
    ${select("tipoInicio","Qué puedes confirmar",{eficaz:"Notificación eficaz verificada",impreso:"Solo fecha impresa en el acto",pendiente:"Eficacia aún por verificar",ninguno:"Sin constancia"},"eficaz")}
    <div id="datosInicio">
    <div class="fila">${input("inicio","Fecha documentada","2026-03-06")}${input("conocidoInicio","Se conoció el","2026-03-06")}</div>
    <div class="fila trio">${input("fuenteInicio","Fuente",9,"number")}${input("paginaInicio","Página",1,"number")}${input("origenInicio","Origen",9,"number")}</div>
    </div></fieldset>${input("corte","Revisar al","2026-03-14")}`;
  }
  function cargarJulio() {
    fechas();
    $("procedimiento").value="2026-06-30";
    $("inicio").value=$("conocidoInicio").value="2026-07-06";
    $("f1").value="2026-07-13";
    $("k1").value=$("corte").value="2026-07-14";
    actualizar();
    $("procedimiento").focus();
  }
  function controlarInicio(caso) {
    const tipo=val("tipoInicio");
    $("datosInicio").hidden=tipo==="ninguno";
    const notificacion=tipo==="ninguno" ? null :
      {tipo,fecha:val("inicio"),conocido:val("conocidoInicio"),
       fuente:+val("fuenteInicio"),pagina:+val("paginaInicio"),origen:+val("origenInicio")};
    return InicioAdministrativo.resolver({formato:"ADM-1",procedimiento:val("procedimiento"),
      notificacion,caso:{...caso,inicio:""}});
  }
  function trazaInicio(ctrl) {
    const a=ctrl.notificacion;
    const rama=({anterior:"Se conserva el régimen anterior a la reforma del 1 de julio.",
      reformado:"Inicio desde el 1 de julio. Revisar el régimen reformado si rige la vía general.",
      incierto:"Falta determinar la fecha de inicio del procedimiento."})[ctrl.regimen];
    const lectura=({impreso:"Solo fecha impresa",pendiente:"Eficacia pendiente",eficaz:"Eficacia declarada"})[a?.tipo];
    const documento=a ? lectura+" · "+fmt(a.fecha)+". Conocido el "+fmt(a.conocido)+". F"+a.fuente+" · p. "+a.pagina+" · origen "+a.origen : "No consta un documento inicial al corte.";
    return '<ol class="pasos inicio">'+paso("Procedimiento"+(ctrl.procedimiento?" · "+fmt(ctrl.procedimiento):""),
      rama+" Ley 21.806, arts. 76 y 77.",!ctrl.procedimiento)+paso("Documento inicial",documento,a?.tipo!=="eficaz")+"</ol>";
  }
  function fechas() {
    const con = q==="CON-21", lab=q==="LAB-177", tax=q==="TAX-123";
    const via = tax ? "art124" : "ordinaria";
    const opciones = {[via]:leyes[q][3],incierta:"Falta confirmar la vía",excluida:"Hay una excepción"};
    if (q==="ADM-59") opciones.art124="Acto tributario del art. 124";
    const evento = lab?"Separación":con?"Recepción":"Notificación eficaz";
    $("editor").innerHTML = `<h3>Supuestos de revisión</h3>${select("via","Procedimiento al corte",opciones,via)}
      ${con?input("compra","Compra","2022-03-24"):select("region","Calendario declarado",regiones,"nacional")}
      ${q==="ADM-59"?notificacion():`<div class="fila">${input("inicio",evento,con?"2022-04-01":"2026-03-06")}${input("corte","Revisar al",con?"2022-10-02":lab?"2026-03-20":"2026-04-21")}</div>`}
      <div class="entre"><h3>Antecedentes</h3><button id="agregar">+ Agregar respaldo</button></div>
      <p class="ayuda">Usa números del 1 al 9999. Repite el origen si dos respaldos derivan del mismo documento. Confirma solo lo que revisaste.</p><div id="filas"></div>`;
    secuencia=0;
    if(q==="ADM-59") $("julio").onclick=cargarJulio;
    const acto = lab?"otorgamiento":con?"reclamo":"ingreso";
    agregar(acto,con?"2022-10-01":"2026-03-13",con?"2022-10-02":"2026-03-16","consta",true);
    if(lab) agregar("disponibilidad","2026-03-18","2026-03-19","consta",true);
    $("agregar").onclick=()=>{agregar(acto,"",""); actualizar(); $("a"+secuencia).focus();};
  }
  function mapa(h) {
    // Mostrar la bifurcación mínima que llevó al estado actual de cada acto.
    const marcas={acreditado:"En plazo",excluido:"Ausencia al cierre",insuficiente:"Sin acreditar",conflicto:"Contradicción"};
    const finales={acreditado:"Cumplimiento acreditado en el ejemplo",excluido:"Falta un acto al cierre",
      pendiente:"Queda tiempo",insuficiente:"Pedir más evidencia",conflicto:"Resolver contradicción"};
    const ramas=h.actos.map(a=>`<li data-voto="${a.resultado}">${nombres[a.acto]}<b>${marcas[a.resultado]}</b></li>`).join("");
    return `<figure class="mapa"><figcaption>Situación al ${fmt(h.corte)}</figcaption>
      <div>Vencimiento · ${fmt(h.vence)}</div>
      <ul>${ramas}</ul><div data-final="${h.estado}">${finales[h.estado]}</div></figure>`;
  }
  function plazo() {
    const antecedentes = [...$("filas").children].map(el=>{
      const i=el.dataset.numero;
      return {acto:val("a"+i),tipo:val("t"+i),fecha:val("f"+i),conocido:val("k"+i),
        fuente:+val("s"+i),pagina:+val("p"+i),origen:+val("o"+i),confirmado:$("c"+i).checked};
    });
    const x={formato:"CL-1",pregunta:q,via:val("via"),inicio:val("inicio"),corte:val("corte"),
      region:$("region")?.value||"nacional",compra:$("compra")?.value||"",antecedentes};
    if(q==="LAB-168" && x.via==="ordinaria") x.supuestos=supuestos();
    const previo=q==="ADM-59"?controlarInicio(x):null;
    const h=previo ? previo.hallazgo||previo : Expediente.revisar(x);
    const ctrl=previo?.controlInicio;
    if(h.error==="supuestos") throw Error("Revisa la remuneración, los años de servicio y los meses adicionales de 0 a 11.");
    if(h.escenarios) return presentarJuicio(h);
    if(h.error) throw Error(({cronologia:"Comprueba el orden de compra, inicio, hecho, incorporación y corte.",fecha:"Completa las fechas de revisión y de cada respaldo.",referencia:"Usa referencias enteras entre 1 y 9999."})[h.error]||"Revisa los campos del expediente.");
    let [titulo,texto]=estados[h.estado];
    if(ctrl && h.estado==="faltaInicio") {
      if(!ctrl.procedimiento) {
        titulo="Falta el inicio del procedimiento";
        texto="Busca el antecedente de inicio para verificar qué versión rige. El corte permanece sin cómputo.";
      } else if(ctrl.notificacion?.tipo==="impreso") {
        titulo="La fecha impresa no inicia el plazo";
        texto="Busca una constancia de notificación y verifica desde cuándo produce efectos.";
      } else {
        titulo="Falta acreditar la notificación";
        texto="Revisa el medio utilizado, la fecha en que la notificación fue eficaz y cuándo se incorporó el respaldo.";
      }
    }
    if(!h.vence) return presentar(h.estado,titulo,texto,
      (ctrl?trazaInicio(ctrl):"")+'<p class="ayuda">Corte · '+fmt(h.corte)+' · Sin vencimiento calculado.</p>',h,ctrl);
    const con=q==="CON-21", lab=q==="LAB-177";
    if(lab && h.estado==="acreditado") titulo="Ambos actos acreditados";
    const dias=Expediente.calendario(q,h.inicio,h.region,h.cantidad).dias;
    const regla=con?"Meses desde la recepción. Compra del "+fmt(h.compra):lab?"Incluye sábados. Excluye domingos y feriados.":"Desde el día siguiente. Excluye sábados, domingos y feriados.";
    let pasos=paso("Inicio · "+fmt(h.inicio),regla)+paso("Vencimiento · "+fmt(h.vence),h.cantidad+(con?" meses":" días hábiles · "+regiones[h.region]));
    for(const a of h.actos) {
      const refs=h.antecedentes.flatMap((r,i)=>r.acto===a.acto?[
        `F${r.fuente} · p. ${r.pagina} · origen ${r.origen} · ${r.tipo==="consta"?"acto del":"ausencia hasta el"} ${fmt(r.fecha)} · conocido el ${fmt(r.conocido)}. ${motivos[h.aportes[i]]}.`]:[]);
      pasos+=paso(nombres[a.acto]+" · "+({insuficiente:"sin acreditar",acreditado:"en plazo",excluido:"ausencia respaldada",conflicto:"conflicto"})[a.resultado],refs.join("<br>")||"Sin respaldo disponible al corte.",a.resultado!=="acreditado");
    }
    let detalle='<ol class="pasos">'+pasos+paso("Corte · "+fmt(h.corte),"Solo se considera lo conocido y confirmado a esa fecha.")+"</ol>";
    if(h.antecedentes.length<antecedentes.length) detalle+='<p class="ayuda">Hay respaldos posteriores al corte. Quedan fuera del cálculo y del archivo. Para comparar, mueve el corte a la fecha en que se conocieron.</p>';
    if(ctrl) detalle=trazaInicio(ctrl)+detalle;
    detalle=mapa(h)+detalle;
    const origenes=h.antecedentes.map(r=>r.origen);
    if(ctrl?.notificacion) origenes.push(ctrl.notificacion.origen);
    if(new Set(origenes).size<origenes.length) detalle+='<p class="ayuda">Hay antecedentes con origen compartido. No son confirmaciones independientes.</p>';
    if(!con) detalle+="<details><summary>Ver cómputo día por día</summary>"+tabla(["Fecha","Cómputo"],dias.map(d=>[fmt(d.dia),d.razon||"Día "+d.cuenta]))+"</details>";
    presentar(h.estado,titulo,texto,detalle,h,ctrl);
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
    const liquidacion=r.descuadre===null ? "Líquido pendiente de cotejo"
      : r.descuadre===0 ? (alertas ? "El líquido cuadra pese a las diferencias" : "El líquido cuadra con lo transcrito")
      : "Descuadre del líquido de "+pesos(r.descuadre);
    presentar("montos",liquidacion,alertas+" diferencia"+(alertas===1?"":"s")+" por partida · "+abiertos+" sin cerrar. "+texto,detalle,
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
    else if(q==="LAB-168") juicio();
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
  $("editor").addEventListener("input",e=>{
    if(q==="ADM-59" && ["inicio","procedimiento","conocidoInicio","fuenteInicio","paginaInicio","origenInicio"].includes(e.target.id)
      && val("tipoInicio")==="eficaz") $("tipoInicio").value="pendiente";
    actualizar();
  });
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
