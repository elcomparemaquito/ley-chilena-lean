"use strict";

(() => {
  const id = name => document.getElementById(name);
  const form = id("form-177");
  const informe = id("informe-177");
  const titulos = {
    pendiente: "Plazo en curso",
    faltaEvidencia: "Evidencia insuficiente",
    acreditado: "Ambos actos acreditados en plazo",
    omisionAcreditada: "Omisión en plazo según los respaldos indicados",
  };
  const nombres = { otorgamiento: "Otorgamiento", disponibilidad: "Disponibilidad del pago" };
  const fecha = iso => iso.split("-").reverse().join("/");
  const texto = (tag, valor, destino = informe) => {
    const nodo = document.createElement(tag);
    nodo.textContent = valor;
    destino.append(nodo);
    return nodo;
  };

  function actualizar() {
    informe.replaceChildren();
    delete informe.dataset.fase;
    const ordinaria = id("via-177").value === "ordinaria";
    const zona = id("zona-177");
    const activo = ordinaria && zona.value !== "otra";
    id("antecedentes-177").hidden = !activo;
    for (const nombre of Object.keys(nombres)) {
      id(nombre + "-datos").hidden = id(nombre + "-tipo").value === "desconocida";
    }
    if (!activo) {
      texto("p", !id("via-177").value
        ? "Confirma la vía y la duración del contrato para empezar."
        : "Fuera del alcance de este cálculo. Revisa la vía, las prórrogas, el pacto de cuotas y los feriados especiales con la Dirección del Trabajo.");
      return;
    }
    const caso = {
      presencial: true, separacion: id("separacion-177").value,
      corte: id("corte-177").value, region: zona.value,
    };
    if (!caso.separacion || !caso.corte) {
      texto("p", "Indica el último día de servicios y la fecha de revisión.");
      return;
    }
    for (const [nombre, etiqueta] of Object.entries(nombres)) {
      const tipo = id(nombre + "-tipo").value;
      const dia = id(nombre + "-fecha").value;
      const fuente = id(nombre + "-fuente").value.trim();
      if (tipo !== "desconocida" && (!dia || !fuente)) {
        texto("p", etiqueta + " pendiente de confirmar. Completa la fecha y la referencia al respaldo.");
        return;
      }
      caso[nombre] = { tipo, fecha: dia, fuente };
    }
    let res;
    try {
      res = Plazo177.revisar(caso);
    } catch (error) {
      texto("p", error.message);
      return;
    }
    informe.dataset.fase = res.fase;
    texto("h3", titulos[res.fase]);
    texto("p", "Separación el " + fecha(caso.separacion) + " · Vencimiento el " + fecha(res.vence) + " · Revisión al " + fecha(caso.corte));
    texto("p", "Días hábiles desde el día siguiente, incluidos los sábados sin feriado. Calendario seleccionado · " + zona.selectedOptions[0].text);
    const dias = texto("ol", "");
    for (const iso of res.habiles) texto("li", fecha(iso).slice(0, 5), dias);
    for (const [nombre, etiqueta] of Object.entries(nombres)) {
      const e = caso[nombre];
      let razon;
      if (e.tipo === "desconocida") {
        razon = nombre === "otorgamiento" ? "Pendiente. Revisa la entrega y comunicación del finiquito." :
          "Pendiente. Busca la comunicación al trabajador y el medio de cobro. El egreso contable por sí solo no acredita la disponibilidad.";
      } else {
        razon = e.tipo === "consta" ? "Consta el " : "Consta que faltó hasta el cierre del ";
        razon += fecha(e.fecha) + " · " + e.fuente + ". ";
        if (res[nombre] === "si") razon += "Dentro de plazo.";
        else if (res[nombre] === "no") razon += "Faltó al vencimiento.";
        else razon += e.tipo === "consta" ? "La fecha posterior no descarta un acto anterior." :
          "No se ha establecido una omisión al vencimiento.";
      }
      texto("p", etiqueta + " · " + razon);
    }
  }
  form.addEventListener("input", actualizar);
  form.addEventListener("change", actualizar);
  form.addEventListener("submit", event => event.preventDefault());
  form.addEventListener("reset", () => {
    id("aviso-177").hidden = true;
    queueMicrotask(actualizar);
  });
  id("ejemplo-177").addEventListener("click", () => {
    window.open("?ejemplo=plazo#plazo-177", "_blank", "noopener");
  });
  if (new URLSearchParams(location.search).get("ejemplo") === "plazo") {
    id("via-177").value = "ordinaria";
    id("separacion-177").value = "2025-04-30";
    id("corte-177").value = "2025-05-14";
    id("otorgamiento-tipo").value = "consta";
    id("otorgamiento-fecha").value = "2025-05-09";
    id("otorgamiento-fuente").value = "Comunicación ficticia, pág. 1";
    id("aviso-177").hidden = false;
  }
  actualizar();
})();
