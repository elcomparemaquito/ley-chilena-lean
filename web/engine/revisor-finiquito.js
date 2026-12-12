// Script clásico para que el revisor se pueda abrir directamente desde el disco.
"use strict";

const RevisorFiniquito = (() => {
  const conceptos = [
    ["sueldo", "Remuneración pendiente", "haber", "Coteja días pagados y pendientes con la última liquidación y el comprobante de pago."],
    ["comisiones", "Comisiones pendientes", "haber", "Coteja el detalle de ventas, las condiciones del contrato y las comisiones ya liquidadas."],
    ["horasExtra", "Horas extraordinarias", "haber", "Revisa el registro de asistencia, las horas pactadas y lo ya pagado."],
    ["bonos", "Bonos o gratificaciones", "haber", "Usa las liquidaciones y el pacto aplicable. Agrega una fila por beneficio si hay más de uno."],
    ["feriado", "Feriado pendiente o proporcional", "haber", "Revisa el saldo de vacaciones, la base diaria y los días indemnizables al término."],
    ["aviso", "Indemnización por aviso previo", "haber", "Compara causal, carta y fecha de aviso con la fecha de término."],
    ["anios", "Indemnización por años de servicio", "haber", "Coteja antigüedad, base del art. 172, topes aplicables y pacto individual o colectivo."],
    ["obra", "Indemnización por término de obra o faena", "haber", "Coteja el tipo y la fecha del contrato, la causal invocada y el tiempo servido."],
    ["otraIndemnizacion", "Indemnización pactada o voluntaria", "haber", "Revisa la cláusula, el monto y su eventual imputación a otras indemnizaciones."],
    ["recargo", "Recargo por despido", "haber", "Contrasta el monto con la sentencia o el acuerdo que lo reconoce."],
    ["cotizaciones", "Cotizaciones de cargo del trabajador", "descuento", "Usa el desglose de la liquidación. La coincidencia del monto no acredita el entero de las cotizaciones."],
    ["impuesto", "Impuesto retenido", "descuento", "Coteja la retención con la liquidación del período."],
    ["afc", "Imputación del aporte del empleador al seguro de cesantía", "descuento", "Comprueba causal, procedencia y certificado AFC. Distingue este monto de la cotización del trabajador."],
    ["otrosDescuentos", "Otros descuentos", "descuento", "Revisa anticipos, retenciones y su respaldo. Agrega una fila por concepto si hay varios."],
  ].map(([id, nombre, tipo, ayuda]) => ({ id, nombre, tipo, ayuda }));

  function pesos(valor, nombre) {
    if (valor == null || (typeof valor === "string" && !valor.trim())) return null;
    let monto = valor;
    if (typeof valor === "string") {
      const texto = valor.trim().replace(/^\$\s*/, "");
      if (!/^(?:\d+|\d{1,3}(?:\.\d{3})+)$/.test(texto)) {
        throw new Error(`${nombre} debe expresarse en pesos enteros. Ejemplo: $180.000.`);
      }
      monto = Number(texto.replaceAll(".", ""));
    } else if (typeof valor !== "number") {
      throw new Error(`${nombre} debe expresarse en pesos enteros positivos o cero.`);
    }
    if (!Number.isSafeInteger(monto) || monto < 0) {
      throw new Error(`Revisa el monto de ${nombre}. Usa pesos enteros positivos o cero.`);
    }
    return monto;
  }

  function sumar(a, b) {
    const suma = a + b;
    if (!Number.isSafeInteger(suma)) throw new Error("La suma de los montos excede el rango admitido.");
    return suma;
  }

  // 'diferencia' expresa el efecto en el líquido: propuesta menos respaldo.
  function revisar({ partidas, transcripcionCompleta = false, liquidoDeclarado = null }) {
    const declarado = pesos(liquidoDeclarado, "líquido de la propuesta");
    let haberes = 0;
    let descuentos = 0;
    const resultados = partidas.map(({ nombre, tipo, propuesta, respaldo }) => {
      if (!nombre.trim()) throw new Error("Escribe el nombre de cada partida agregada.");
      if (!["haber", "descuento"].includes(tipo)) throw new Error("Tipo de partida desconocido.");
      const ofertado = pesos(propuesta, nombre);
      const referencia = pesos(respaldo, nombre);
      if (tipo === "haber") haberes = sumar(haberes, ofertado ?? 0);
      else descuentos = sumar(descuentos, ofertado ?? 0);

      const faltaEnPropuesta = ofertado === null && transcripcionCompleta;
      const montoComparable = faltaEnPropuesta ? 0 : ofertado;
      let diferencia = null;
      let estado;
      if (montoComparable === null) estado = "sinTranscribir";
      else if (referencia === null) estado = "sinRespaldo";
      else {
        diferencia = (tipo === "haber" ? 1 : -1) * (montoComparable - referencia) || 0;
        if (faltaEnPropuesta) estado = referencia > 0 ? "omitido" : "ausenteConCero";
        else estado = diferencia === 0 ? "coincide" : "diferencia";
      }
      return { nombre, tipo, ofertado, referencia, estado, diferencia };
    });
    const neto = haberes - descuentos;
    const descuadre = transcripcionCompleta && declarado !== null ? sumar(neto, -declarado) : null;
    return { resultados, haberes, descuentos, neto, descuadre };
  }

  function estimarFeriadoFijo(baseMensual, diasIndemnizables) {
    const base = pesos(baseMensual, "remuneración mensual para feriado");
    const dias = String(diasIndemnizables ?? "").trim().replace(",", ".");
    if (!base || !/^\d+(\.\d{1,4})?$/.test(dias)) {
      throw new Error("Ingresa una base mensual fija mayor a cero y días indemnizables con hasta cuatro decimales.");
    }
    // Conservar fracciones de día y redondear al peso una sola vez, al final.
    const [enteros, fraccion = ""] = dias.split(".");
    const unidades = BigInt(enteros + fraccion.padEnd(4, "0"));
    const importe = (BigInt(base) * unidades + 150000n) / 300000n;
    return pesos(importe.toString(), "feriado estimado");
  }

  return { conceptos, revisar, estimarFeriadoFijo, pesos };
})();

if (typeof module !== "undefined" && module.exports) module.exports = RevisorFiniquito;
