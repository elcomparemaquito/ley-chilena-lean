"use strict";
(() => {
  const $ = id => document.getElementById(id);
  const modelo = [
    ["Remuneración pendiente","haber",180000,200000],
    ["Feriado proporcional","haber",60000,60000],
    ["Descuento por anticipo","descuento",10000,30000],
  ];
  const pesos=n=>"$"+Math.abs(n).toLocaleString("es-CL");
  const signo=n=>(n>0?"+":n<0?"−":"")+pesos(n);
  const valor=n=>n.toLocaleString("es-CL");
  modelo.forEach(([nombre,tipo],i)=>{
    const fila=document.createElement("div");
    fila.className="fila";
    fila.innerHTML='<strong>'+nombre+'<small>'+(tipo==="haber"?"Haber":"Descuento")+"</small></strong>"+
      ["Propuesta","Respaldo"].map((t,j)=>'<label>'+t+'<input type="text" autocomplete="off" inputmode="numeric" maxlength="22" id="m'+i+j+'" aria-label="'+t+' · '+nombre+'"></label>').join("")+
      '<output id="efecto'+i+'"></output>';
    $("filas").append(fila);
  });
  function calcular(){
    let vacios=0,mal=0,grupos=0;
    function leer(id,nombre){
      const el=$(id), v=el.value.trim();
      el.removeAttribute("aria-invalid");
      if(!v){vacios++;return null}
      try {
        const {filas}=ExtractorFiniquito.extraer([[nombre+" $ "+v]]);
        if(filas[0]?.motivo==="gruposNumericos") grupos++;
        const n=RevisorFiniquito.pesos(v,nombre);
        if(n>999999999999||filas.length!==1||filas[0].monto!==n||!["haber","descuento","liquido"].includes(filas[0].tipo)) throw Error();
        return n;
      } catch {
        el.setAttribute("aria-invalid","true");
        mal++;
        return null;
      }
    }
    const partidas=modelo.map(([nombre,tipo],i)=>({nombre,tipo,propuesta:leer("m"+i+"0",nombre),respaldo:leer("m"+i+"1",nombre)}));
    const declarado=leer("declarado","Total líquido a pagar");
    const faltan=vacios+mal>0;
    const {resultados,neto}=RevisorFiniquito.revisar({partidas});
    resultados.forEach(({diferencia:d},i)=>{
      const o=$("efecto"+i);
      o.dataset.cambio=d===0?"no":"si";
      o.innerHTML="<small>Efecto en líquido</small>"+(d===null?"Pendiente":d===0?"Coincide":signo(d));
    });
    const totales=$("sumas");
    totales.replaceChildren();
    function linea(nombre,importe){
      const p=document.createElement("p"), b=document.createElement("b");
      b.textContent=importe;p.append(nombre,b);totales.append(p);
    }
    const dif=resultados.filter(r=>r.diferencia!==0&&r.diferencia!==null).length;
    $("resultado").dataset.revisar=faltan?"si":"no";
    let titulo,mensaje;
    if(faltan){
      titulo="Falta revisar cifras";
      linea("Campos pendientes",String(vacios+mal));
      mensaje=grupos?"Hay dígitos separados. Comprueba si son miles o columnas distintas. Si confirmas un solo monto, escríbelo sin espacios y revisa el respaldo de esa partida.":mal?"Usa hasta 12 dígitos y puntos solo para separar miles. El total queda pendiente.":"Completa los campos vacíos antes de comparar el líquido. Evita reemplazar un dato desconocido por cero.";
    } else {
      const delta=resultados.reduce((s,r)=>s+r.diferencia,0);
      linea("Neto calculado",neto<0?signo(neto):pesos(neto));
      linea("Neto de los respaldos",neto-delta<0?signo(neto-delta):pesos(neto-delta));
      linea("Diferencias por partida",String(dif));
      linea("Calculado menos declarado",signo(neto-declarado));
      if(neto!==declarado){
        titulo="El líquido no cuadra";
        mensaje="Revisa primero el total declarado, las partidas omitidas y el signo de cada descuento.";
      }else if(dif){
        titulo=delta===0?"Las diferencias se compensan":"Hay partidas distintas";
        mensaje=delta===0?"El total coincide. Comprueba por separado el origen de las diferencias antes de dar por cerrado el cotejo.":"El neto propuesto difiere del respaldado en "+signo(delta)+". Revisa documentos y conceptos.";
      }else{
        titulo="Las tres partidas coinciden";
        mensaje="La coincidencia es aritmética. Aún falta comprobar la integridad y el origen de los respaldos y si el dinero estuvo disponible.";
      }
    }
    $("conclusion").textContent=titulo;
    $("orientacion").textContent=mensaje+" Este ejemplo no indica si debes firmar.";
  }
  const intro=document.querySelector(".intro");
  const inicio=intro.textContent;
  function restaurar(){
    if($("documento").hasAttribute("href")){
      URL.revokeObjectURL($("documento").href);
      $("documento").removeAttribute("href");
    }
    $("lectura").hidden=true;
    $("origen").hidden=true;
    $("origen").querySelector("details").open=false;
    intro.textContent=inicio;
    modelo.forEach(([, ,p,r],i)=>{
      $("m"+i+"0").value=valor(p);
      $("m"+i+"1").value=valor(r);
    });
    $("declarado").value=valor(230000);
    calcular();
  }
  async function leerEjemplo(){
    restaurar();
    $("lectura").hidden=false;
    $("estadoPdf").textContent="Leyendo la propuesta ficticia en tu navegador…";
    const controles=[...document.querySelectorAll("input,button")];
    controles.forEach(el=>el.disabled=true);
    try {
      const archivo=propuestaFicticia();
      const {paginas}=await LectorPDF.leer(archivo);
      const {filas}=ExtractorFiniquito.extraer(paginas);
      const hab=filas.find(f=>f.destino==="sueldo");
      const desc=filas.find(f=>f.destino==="otrosDescuentos");
      const total=filas.find(f=>f.tipo==="liquido");
      const pendiente=filas.find(f=>f.motivo==="gruposNumericos");
      const grupos=pendiente?.texto.match(/(\d+\s+\d+)$/);
      if(!grupos || ![hab,desc,total].every(f=>Number.isSafeInteger(f?.monto)) ||
          filas.filter(f=>f.tipo!=="ignorar").length!==4) throw Error("Lectura inesperada");
      $("lineas").textContent=filas.map(f=>f.texto).join("\n");
      $("documento").href=URL.createObjectURL(archivo);
      $("m00").value=valor(hab.monto);
      $("m10").value=grupos[1];
      $("m11").value=valor(353257);
      $("m20").value=valor(desc.monto);
      $("declarado").value=valor(total.monto);
      intro.textContent="En este segundo ejemplo el lector encontró dos grupos de números en una sola línea. La suma se reanuda cuando confirmas el importe.";
      $("estadoPdf").textContent="PDF ficticio · 3 cifras leídas y 1 para revisar en la lectura inicial";
      $("origen").hidden=false;
      calcular();
    } catch {
      $("estadoPdf").textContent="No fue posible leer el PDF ficticio. Se restauró el ejemplo inicial. Comprueba que hayas descomprimido toda la carpeta.";
    } finally {
      controles.forEach(el=>el.disabled=false);
      if(!$("origen").hidden) $("m10").focus({preventScroll:true});
    }
  }
  document.querySelector(".partidas").addEventListener("input",calcular);
  $("espacios").onclick=leerEjemplo;
  $("restaurar").onclick=restaurar;
  restaurar();
})();
