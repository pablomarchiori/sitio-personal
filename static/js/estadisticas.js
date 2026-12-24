(() => {
  const root = document.getElementById("mn-stats");
  if (!root) return;

  const body = document.getElementById("mn-stats-body");
  const order = document.getElementById("mn-stats-order");
  const section = document.getElementById("mn-stats-section");
  const status = document.getElementById("mn-stats-status");
  const empty = document.getElementById("mn-stats-empty");
  const format = new Intl.NumberFormat("es-AR");
  const entries = Array.from(body.rows).map(row => ({
    row,
    path: new URL(row.querySelector("a").href).pathname,
    title: row.querySelector("a").textContent.trim(),
    section: row.dataset.section,
    date: Number(row.dataset.date),
    views: null
  }));

  let loading = true;
  let local = ["localhost", "127.0.0.1", "[::1]"].includes(location.hostname);

  function compare(a, b) {
    const mode = order.value;
    if (mode.startsWith("views")) {
      if (a.views === null && b.views !== null) return 1;
      if (b.views === null && a.views !== null) return -1;
      if (a.views !== null && b.views !== null && a.views !== b.views) {
        return mode === "views-desc" ? b.views - a.views : a.views - b.views;
      }
    }
    if (a.date !== b.date) {
      return mode === "date-asc" ? a.date - b.date : b.date - a.date;
    }
    return a.title.localeCompare(b.title, "es");
  }

  function render() {
    const selected = entries
      .filter(entry => !section.value || entry.section === section.value)
      .sort(compare);
    const shown = new Set(selected);
    const fragment = document.createDocumentFragment();

    selected.forEach((entry, index) => {
      entry.row.hidden = false;
      entry.row.querySelector("[data-rank]").textContent =
        order.value.startsWith("views") && entry.views === null ? "—" : index + 1;
      entry.row.querySelector("[data-views]").textContent =
        entry.views === null ? "—" : format.format(entry.views);
      fragment.append(entry.row);
    });

    entries.forEach(entry => {
      if (!shown.has(entry)) entry.row.hidden = true;
    });
    body.append(fragment);
    empty.hidden = selected.length !== 0;

    const known = selected.filter(entry => entry.views !== null);
    const total = known.reduce((sum, entry) => sum + entry.views, 0);
    const pieces = [
      format.format(selected.length) +
        (selected.length === 1 ? " publicación" : " publicaciones")
    ];

    if (known.length) {
      pieces.push(format.format(total) +
        (total === 1 ? " lectura acumulada" : " lecturas acumuladas") +
        (known.length < selected.length ? " (parcial)" : ""));
    }

    if (local) {
      pieces.push("Lecturas disponibles en el sitio publicado");
    } else if (loading && selected.length) {
      pieces.push("Consultando lecturas…");
    } else if (known.length < selected.length) {
      pieces.push(format.format(selected.length - known.length) + " sin datos de lecturas");
    }

    status.textContent = pieces.join(" · ");
  }

  // Limitamos cantidad de rutas y longitud de URL por petición.
  function batches() {
    const groups = [];
    let params = new URLSearchParams();
    for (const path of new Set(entries.map(entry => entry.path))) {
      const next = new URLSearchParams(params);
      next.append("paths", path);
      if (params.size && (next.size > 50 || next.toString().length > 4500)) {
        groups.push(params);
        params = new URLSearchParams();
      }
      params.append("paths", path);
    }
    if (params.size) groups.push(params);
    return groups;
  }

  async function loadViews() {
    for (const group of batches()) {
      try {
        const response = await fetch("/api/views?" + group.toString(), {
          method: "GET",
          cache: "no-store",
          signal: AbortSignal.timeout(10000)
        });

        if (!response.ok) continue;
        const data = await response.json();
        if (!data.counts || typeof data.counts !== "object") continue;

        const paths = new Set(group.getAll("paths"));
        for (const entry of entries) {
          if (!paths.has(entry.path) ||
              !Object.prototype.hasOwnProperty.call(data.counts, entry.path)) continue;
          const value = data.counts[entry.path];
          if (typeof value === "number" && Number.isSafeInteger(value) && value >= 0) {
            entry.views = value;
          }
        }
      } catch (error) {
        // Si falla un grupo, sus lecturas quedan sin datos.
      }
      render();
    }
    loading = false;
    render();
  }

  if (local) {
    loading = false;
    order.value = "date-desc";
  }
  order.addEventListener("change", render);
  section.addEventListener("change", render);
  document.getElementById("mn-stats-controls").hidden = false;
  render();
  if (!local) loadViews();
})();
