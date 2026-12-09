const filters = document.querySelector(".filters");
const verdict = document.querySelector("#verdict");
const source = document.querySelector("#document");
const rows = [...document.querySelectorAll("[data-finding]")];
const count = document.querySelector("#match-count");

function applyFilters() {
  let shown = 0;
  for (const row of rows) {
    const matches = (!verdict.value || row.dataset.verdict === verdict.value) &&
      (!source.value || row.dataset.document === source.value);
    row.hidden = !matches;
    if (matches) shown++;
  }
  count.textContent = shown === 0
    ? "No findings match these filters."
    : `${shown} ${shown === 1 ? "finding" : "findings"}`;
}

filters.addEventListener("change", applyFilters);
filters.hidden = false;
applyFilters();
