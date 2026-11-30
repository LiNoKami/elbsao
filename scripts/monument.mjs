import { readFile } from 'node:fs/promises';

export async function monumentBody(escape) {
  const rows = JSON.parse(await readFile(new URL('../src/assets/monument/roster.json', import.meta.url), 'utf8'));
  const entries = rows.map(([name, page, row, floor, day, time, aliases, graph]) => {
    const source = '../assets/monument/page-' + String(page).padStart(2, '0') + '.png';
    return `<tr data-name="${escape(name.toLowerCase())}" data-aliases="${escape(aliases.toLowerCase())}" data-graph="${escape(graph)}">
      <th scope="row">${escape(name)}</th><td>${floor}</td><td>${day} Nov · ${escape(time)}</td>
      <td><a href="${source}" data-row="${row}" data-page="${page}" aria-label="View ${escape(name)} on Monument page ${page}">Page ${page}</a></td></tr>`;
  }).join('\n');
  return `<div class="frame page-shell monument">
    <div class="listing-heading"><h1 class="slash-title">Monument of Life</h1>
    <p>Dead players recorded on 30 November 2026. Search a full name or a few letters. Crossed-out letters can look alike. Select a page number to check the original entry.</p></div>
    <label for="player-query">Player name</label>
    <input id="player-query" type="search" placeholder="Search player names" autocomplete="off" spellcheck="false">
    <p id="player-count" role="status">${rows.length.toLocaleString('en-US')} entries · 24 Monument pages</p>
    <div class="roster-scroll"><table><thead><tr><th scope="col">Player</th><th scope="col">Death floor</th><th scope="col">Recorded</th><th scope="col">Source</th></tr></thead>
    <tbody id="players">${entries}</tbody></table></div>
    <div class="roster-pager" hidden><button type="button" id="previous">Previous</button><span id="range"></span><button type="button" id="next">Next</button></div>
    <dialog id="board-entry"><div class="dialog-heading"><h2 id="entry-title">Monument entry</h2><form method="dialog"><button aria-label="Close">Close</button></form></div>
    <svg viewBox="0 0 570 30" role="img" aria-label="Original board entry with name, death floor and timestamp"><image width="570" id="board-image"/></svg>
    <a id="whole-page">Open full Monument page</a></dialog>
    </div><script type="module" src="../assets/monument/search.js"></script>`;
}
