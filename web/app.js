import {
  calcularFiniquito,
  calcularPlazoChileno,
  simularIGC,
} from "./engine/calculadoras.js";

let lastCertificadoText = "";

function escapeHtml(str) {
  return String(str)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function renderOutput(metrics, certificado) {
  const summaryEl = document.getElementById("result-summary");
  const certEl = document.getElementById("certificado-box");

  summaryEl.innerHTML = metrics
    .map(
      (m) => `
      <div class="metric-card">
        <div class="metric-label">${escapeHtml(m.label)}</div>
        <div class="metric-value">${escapeHtml(m.value)}</div>
      </div>`
    )
    .join("");

  const pasosHtml = certificado.pasos.map((p) => `<li>${escapeHtml(p)}</li>`).join("");
  const waltonHtml = (certificado.cuestiones_criticas_walton || [])
    .map((q) => `<li>${escapeHtml(q)}</li>`)
    .join("");
  const warnsHtml = (certificado.advertencias || [])
    .map((w) => `<div class="alert-box">${escapeHtml(w)}</div>`)
    .join("");
  const linksHtml = (certificado.referencias || [])
    .map(
      (r) =>
        `<a href="${escapeHtml(r.url)}" target="_blank" rel="noopener noreferrer">${escapeHtml(r.label)} ↗</a>`
    )
    .join("");

  certEl.innerHTML = `
    <h3>${escapeHtml(certificado.titulo)}</h3>
    <div><strong>Norma principal:</strong> ${escapeHtml(certificado.normaPrincipal)}</div>
    <p><strong>Cálculo local (JavaScript):</strong> ${escapeHtml(certificado.justificacion_interna || "")}</p>
    <ol>${pasosHtml}</ol>
    <p><strong>Supuestos del cálculo:</strong> ${escapeHtml(certificado.eleccion_hermeneutica || "")}</p>
    ${waltonHtml ? `<div><strong>Preguntas pendientes:</strong><ul>${waltonHtml}</ul></div>` : ""}
    ${warnsHtml}
    <div class="cert-links">${linksHtml}</div>
  `;

  lastCertificadoText = [
    certificado.titulo,
    `Norma: ${certificado.normaPrincipal} (${certificado.bcnUrl})`,
    `Cálculo local (JavaScript): ${certificado.justificacion_interna || ""}`,
    ...certificado.pasos.map((p, idx) => `${idx + 1}. ${p}`),
    `Supuestos del cálculo: ${certificado.eleccion_hermeneutica || ""}`,
    "Cuestiones Críticas (Walton):",
    ...(certificado.cuestiones_criticas_walton || []).map((q) => `- ${q}`),
    ...(certificado.advertencias || []).map((w) => `[AVISO] ${w}`),
  ].join("\n");
}

function renderError(err) {
  const summaryEl = document.getElementById("result-summary");
  const certEl = document.getElementById("certificado-box");
  summaryEl.innerHTML = "";
  const msg = err instanceof Error ? err.message : String(err);
  certEl.innerHTML = `<div class="alert-box"><strong>Error de validación:</strong> ${escapeHtml(msg)}</div>`;
  lastCertificadoText = "";
}

function runPlazos() {
  try {
    const res = calcularPlazoChileno({
      desde: document.getElementById("plazo-desde").value,
      dias: Number(document.getElementById("plazo-dias").value),
      regimen: document.getElementById("plazo-regimen").value,
      notificacion: document.getElementById("plazo-notif").value,
      region: document.getElementById("plazo-region").value,
    });
    renderOutput(
      [
        { label: "Vencimiento", value: res.fecha_vencimiento },
        { label: "Inicio cómputo", value: res.fecha_inicio },
        { label: "Días calendario", value: `${res.dias_calendario_totales} d` },
        { label: "Prórroga", value: res.aplico_prorroga ? "Sí" : "No" },
      ],
      res.certificado
    );
  } catch (err) {
    renderError(err);
  }
}

function runIGC() {
  try {
    const res = simularIGC({
      uta: Number(document.getElementById("igc-uta").value),
      socios: Number(document.getElementById("igc-socios").value),
      valorUTACLP: Number(document.getElementById("igc-valor-uta").value),
      esAutoridadArt52Bis: document.getElementById("igc-art52bis").checked,
      rentaFuncionPublicaUTA: Number(document.getElementById("igc-func-pub").value),
    });
    renderOutput(
      [
        { label: "Impuesto individual", value: `${res.impuesto_individual_uta.toFixed(2)} UTA` },
        { label: "Tasa marginal", value: `${res.tasa_marginal_porcentaje}%` },
        { label: "Con splitting", value: `${res.impuesto_split_uta.toFixed(2)} UTA` },
        { label: "Ahorro teórico", value: `${res.ahorro_uta.toFixed(2)} UTA` },
      ],
      res.certificado
    );
  } catch (err) {
    renderError(err);
  }
}

function runFiniquito() {
  try {
    const res = calcularFiniquito({
      sueldoUF: Number(document.getElementById("fin-sueldo").value),
      aniosCompletos: Number(document.getElementById("fin-anios").value),
      mesesFraccion: Number(document.getElementById("fin-meses").value),
      causal: document.getElementById("fin-causal").value,
      valorUFCLP: Number(document.getElementById("fin-valor-uf").value),
      diasAdicionales: document.getElementById("fin-dias-extra").checked,
      conAvisoPrevio: document.getElementById("fin-aviso").checked,
      conTope11Anios: document.getElementById("fin-tope11").checked,
      despidoDeclaradoInjustificado: document.getElementById("fin-injustificado").checked,
    });
    renderOutput(
      [
        { label: "Subtotal de indemnizaciones", value: `${res.subtotal_indemnizaciones_uf.toFixed(4)} UF` },
        { label: "Años Art. 163", value: `${res.anios_computables} años` },
        { label: "Aviso previo", value: `${res.aviso_previo_uf.toFixed(2)} UF` },
        { label: "Recargo Art. 168", value: `${res.recargo_uf.toFixed(4)} UF (${res.recargo_porcentaje}%)` },
      ],
      res.certificado
    );
  } catch (err) {
    renderError(err);
  }
}

function setupUI() {
  const tabs = document.querySelectorAll(".tab");
  const forms = document.querySelectorAll(".calc-form");

  tabs.forEach((tab) => {
    tab.addEventListener("click", () => {
      const target = tab.dataset.tab;
      tabs.forEach((t) => {
        const active = t === tab;
        t.classList.toggle("active", active);
        t.setAttribute("aria-selected", String(active));
      });
      forms.forEach((f) => f.classList.toggle("active", f.dataset.panel === target));
      if (target === "plazos") runPlazos();
      if (target === "igc") runIGC();
      if (target === "finiquito") runFiniquito();
    });
  });

  document.getElementById("igc-art52bis").addEventListener("change", (e) => {
    document.getElementById("igc-func-pub-wrap").classList.toggle("hidden", !e.target.checked);
  });

  document.getElementById("form-plazos").addEventListener("submit", (e) => {
    e.preventDefault();
    runPlazos();
  });
  document.getElementById("form-igc").addEventListener("submit", (e) => {
    e.preventDefault();
    runIGC();
  });
  document.getElementById("form-finiquito").addEventListener("input", () => {
    lastCertificadoText = "";
    document.getElementById("result-summary").replaceChildren();
    document.getElementById("certificado-box").textContent = "Vuelve a calcular para aplicar los cambios.";
  });
  document.getElementById("form-finiquito").addEventListener("submit", (e) => {
    e.preventDefault();
    runFiniquito();
  });

  document.getElementById("btn-copy-cert").addEventListener("click", async () => {
    if (!lastCertificadoText || !navigator.clipboard) return;
    await navigator.clipboard.writeText(lastCertificadoText);
  });

  runPlazos();
}

setupUI();
