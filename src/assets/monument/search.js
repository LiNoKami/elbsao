const input = document.querySelector('#player-query');
const body = document.querySelector('#players');
const rows = Array.from(body.rows);
const status = document.querySelector('#player-count');
const pager = document.querySelector('.roster-pager');
const previous = document.querySelector('#previous');
const next = document.querySelector('#next');
const range = document.querySelector('#range');
const size = 50;
let selected = rows;
let page = 0;
const graphs = new WeakMap();

// Each position lists plausible letter shapes and their widths on the photographed board.
function visuallyMatches(row, query) {
  let graph = graphs.get(row);
  if (!graph) {
    graph = row.dataset.graph.split('.').map(part =>
      Array.from(part.matchAll(/([A-Z])([a-z0-9_]+)/g), m => [m[1].charCodeAt(0) - 65, m[2]]));
    graphs.set(row, graph);
  }
  let positions = graph.keys();
  for (const letter of query) {
    const ends = new Set();
    for (const start of positions) {
      for (const [width, letters] of graph[start] || []) {
        if (letters.includes(letter)) ends.add(start + width);
      }
    }
    if (!ends.size) return false;
    positions = ends;
  }
  return true;
}

function render() {
  const start = page * size;
  body.replaceChildren(...selected.slice(start, start + size));
  range.textContent = selected.length ? (start + 1) + '–' + Math.min(start + size, selected.length) + ' of ' + selected.length : '';
  previous.disabled = page === 0;
  next.disabled = start + size >= selected.length;
  pager.hidden = selected.length <= size;
}

function search() {
  const query = input.value.trim().toLowerCase();
  page = 0;
  if (!query) {
    selected = rows;
    status.textContent = rows.length.toLocaleString('en-US') + ' entries · 24 Monument pages';
  } else {
    const exact = [], partial = [], possible = [];
    for (const row of rows) {
      const name = row.dataset.name;
      if (name === query) exact.push(row);
      else if (name.includes(query)) partial.push(row);
      else if (row.dataset.aliases.split('|').some(alias => alias.includes(query)) || visuallyMatches(row, query)) possible.push(row);
    }
    selected = [...exact, ...partial, ...possible];
    status.textContent = selected.length ? (exact.length + partial.length) + ' matching transcriptions · ' + possible.length + ' possible spelling matches' : 'No matching entries. Try a shorter part of the name.';
  }
  render();
}

input.value = new URLSearchParams(location.search).get('q') || '';
input.addEventListener('input', search);
previous.addEventListener('click', () => { page--; render(); });
next.addEventListener('click', () => { page++; render(); });
const dialog = document.querySelector('#board-entry');
body.addEventListener('click', event => {
  const link = event.target.closest('a[data-row]');
  if (!link || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
  event.preventDefault();
  const image = document.querySelector('#board-image');
  image.setAttribute('href', link.href);
  image.setAttribute('y', String(-30 * Number(link.dataset.row)));
  image.setAttribute('height', String(30 * (link.dataset.page === '24' ? 55 : 66)));
  document.querySelector('#entry-title').textContent = link.closest('tr').cells[0].textContent + ' · Page ' + link.dataset.page;
  document.querySelector('#whole-page').href = link.href;
  dialog.showModal();
});
search();
