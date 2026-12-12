"use strict";

// Documento de una página con contenido fijo. Ningún campo editable llega al PDF.
function propuestaFicticia() {
  const operaciones = ["0.06 0.22 0.24 rg 0 392 440 88 re f"];
  function texto(x,y,contenido,tam=12,fuente="F1",color="0.07 0.2 0.22"){
    // Las cadenas fijas usan WinAnsi. La representación escapada mantiene los offsets en ASCII.
    const literal=contenido.replace(/[^\x20-\x7e]|[()\\]/g,c=>"\\"+c.charCodeAt(0).toString(8).padStart(3,"0"));
    operaciones.push(color+" rg BT /"+fuente+" "+tam+" Tf "+x+" "+y+" Td ("+literal+") Tj ET");
  }
  texto(26,448,"TALLER DE FINIQUITOS    /    EJEMPLO FICTICIO",9,"F2","0.74 0.94 0.85");
  texto(26,414,"Propuesta de finiquito",26,"F3","1 1 1");
  texto(26,363,"PARTIDA",9,"F2");
  texto(330,363,"PESOS CHILENOS",9,"F2");
  const filas=[
    ["Remuneración pendiente","$ 200.000"],
    ["Feriado proporcional","$ 353 257"],
    ["Descuento por anticipo","$ 30.000"],
    ["Total líquido a pagar","$ 523.257"],
  ];
  filas.forEach(([nombre,monto],i)=>{
    const y=316-55*i;
    operaciones.push("0.72 0.82 0.81 RG 0.7 w 26 "+(y+27)+" m 414 "+(y+27)+" l S");
    texto(26,y,nombre,13,i===3?"F2":"F1");
    texto(414-monto.length*7.8,y,monto,13,"F4");
  });
  operaciones.push("0.94 0.96 0.94 rg 26 30 388 72 re f");
  texto(40,78,"Simulación educativa",11,"F2");
  texto(40,58,"Los montos son inventados. Este documento carece de valor legal.",10);
  const contenido=operaciones.join("\n")+"\n";
  const objetos=[
    "<< /Type /Catalog /Pages 2 0 R >>",
    "<< /Type /Pages /Count 1 /Kids [3 0 R] >>",
    "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 440 480] /Resources << /Font << /F1 4 0 R /F2 5 0 R /F3 6 0 R /F4 7 0 R >> >> /Contents 8 0 R >>",
    ...["Helvetica","Helvetica-Bold","Times-Roman","Courier-Bold"].map(f=>"<< /Type /Font /Subtype /Type1 /BaseFont /"+f+" /Encoding /WinAnsiEncoding >>"),
    "<< /Length "+contenido.length+" >>\nstream\n"+contenido+"endstream",
  ];
  let pdf="%PDF-1.4\n",tabla="xref\n0 "+(objetos.length+1)+"\n0000000000 65535 f \n";
  objetos.forEach((o,i)=>{
    tabla+=String(pdf.length).padStart(10,"0")+" 00000 n \n";
    pdf+=(i+1)+" 0 obj\n"+o+"\nendobj\n";
  });
  pdf+=tabla+"trailer\n<< /Size "+(objetos.length+1)+" /Root 1 0 R >>\nstartxref\n"+pdf.length+"\n%%EOF\n";
  return new File([pdf],"propuesta-ficticia.pdf",{type:"application/pdf"});
}
