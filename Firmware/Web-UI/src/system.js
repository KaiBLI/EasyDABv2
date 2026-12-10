'use strict';
// EasyDAB v2 control panel - System page, navigation, restart and start-up. Loaded last.

$('p-sys').innerHTML =
  '<div class="card pad"><div class="hd"><h2>Settings</h2></div>' +
  '<p class="desc">Settings live in the board\'s flash. Changes on the other pages are only kept after Save to board.</p>' +
  '<div class="acts"><button class="btn o" id="y-load">Reload from board</button>' +
  '<button class="btn o" id="y-def">Load factory defaults</button>' +
  '<button class="btn o" id="y-dl">Download backup</button>' +
  '<button class="btn o" id="y-up">Restore from backup</button><input type="file" id="y-file" accept=".bin" hidden></div></div>' +
  '<div class="card pad"><div class="hd"><h2>Device</h2></div><div class="kv" id="y-kv"></div>' +
  '<div class="acts"><button class="btn a" id="y-rst">Restart device</button></div></div>' +
  '<div class="card pad"><div class="hd"><h2>About</h2></div><p class="desc">EasyDAB v2 DAB modulator, designed by Sergiy ' +
  '(tipok.org.ua) with Opendigitalradio. Control panel styled after ODCC; it uses the same board protocol as ODCC and ha-dabtx.</p></div>';

function renderDevice() {
  const c = App.cfg;
  const rows = [['Board address', location.host], ['Firmware', document.querySelector('.ver').textContent.replace('Firmware ', '')],
    ['Saved IP / MAC', c ? c.ip + ' / ' + c.mac : '-'], ['Login required', App.raw && App.raw[0] === 0x80 ? 'Yes' : 'No (settings sector empty)']];
  $('y-kv').innerHTML = rows.map(r => '<div><span>' + r[0] + '</span><b>' + esc(r[1]) + '</b></div>').join('');
}

async function loadConfig() {
  const d = await board('b_070000');
  App.raw = d;
  if (d[0] === 0xFF && d[15] === 0xFF && d[28] === 0xFF) {
    App.cfg = decodeConfig(DEFAULT);
    toast('No settings are stored on the board: showing factory defaults. Save to board to store them.', 'warn', 8000);
  } else {
    App.cfg = decodeConfig(d);
  }
  fillForm(App.cfg);
  renderSummary();
  renderDevice();
}

async function refresh() {
  try {
    await loadConfig();
    await readStatus();
    await readAmplitude();
  } catch (e) {
    toast('Can\'t reach the board: ' + e.message, 'bad');
  }
}

// Restart, then wait for the board to come back. newIp: the address it moves to, if changed.
async function restart(newIp) {
  App.restarting = true;
  pill('Restarting', 'warn');
  try { await board('r_000000', { retry: false, timeout: 4000 }); } catch (e) { /* it may drop the connection */ }
  if (newIp && newIp !== location.hostname) {
    await ask('Board restarting', '<p>It will come back at <b>' + esc(newIp) + '</b>. ' +
      '<a href="http://' + esc(newIp) + '/" style="color:var(--or)">Open the new address</a> in a few seconds ' +
      '(you may need to clear your ARP cache if the MAC address changed).</p>', 'OK', '', false);
    App.restarting = false;
    return;
  }
  for (let i = 0; i < 25; i++) {
    await sleep(i ? 1500 : 3000);
    try {
      await readStatus();
      App.restarting = false;
      toast('The board has restarted', 'ok');
      return refresh();
    } catch (e) { pill('Restarting', 'warn'); }
  }
  App.restarting = false;
  toast('The board hasn\'t come back after 40 seconds. Check its power and network.', 'bad', 10000);
}

async function askRestart() {
  if (await ask('Restart the board?', '<p>The transmitter is off air for a few seconds. Unsaved changes on this page are kept, but not applied.</p>', 'Restart', 'a')) restart();
}
$('b-rst').onclick = $('y-rst').onclick = askRestart;

$('y-load').onclick = async () => {
  if (!$('bar').hidden && !await ask('Discard unsaved changes?', '<p>The form is reloaded from the board.</p>', 'Reload', 'r')) return;
  refresh();
};
$('y-def').onclick = () => {
  const d = decodeConfig(DEFAULT), c = readForm();
  // Keep the board reachable: the network address and login stay as they are.
  for (const k of ['ip', 'mask', 'gw', 'mac', 'login', 'pass']) d[k] = c[k];
  for (const k in d) if (F[k]) setv(k, d[k]);
  syncBlock(); changed();
  toast('Factory defaults loaded into the form (network and login kept). Review, then Save to board.', 'info', 7000);
};
$('y-dl').onclick = () => {
  if (!App.raw) return;
  const a = el('a');
  a.href = URL.createObjectURL(new Blob([App.raw.slice(0, 256)], { type: 'application/octet-stream' }));
  a.download = 'easydab-settings-' + (App.cfg ? App.cfg.ip : 'board') + '.bin';
  a.click();
  setTimeout(() => URL.revokeObjectURL(a.href), 1000);
};
$('y-up').onclick = () => $('y-file').click();
$('y-file').onchange = async e => {
  const file = e.target.files[0];
  e.target.value = '';
  if (!file) return;
  const d = new Uint8Array(await file.arrayBuffer());
  if (d.length < 222 || d[29] !== 0x0E) return toast('That file isn\'t an EasyDAB settings backup', 'bad');
  const c = decodeConfig(d);
  for (const k in c) if (F[k]) setv(k, c[k]);
  syncBlock(); changed();
  toast('Backup loaded into the form. Review the pages, then Save to board.', 'info', 7000);
};

// ---- Navigation
function show(p) {
  if (!$('p-' + p)) p = 'ov';
  for (const a of $('nav').children) a.classList.toggle('on', a.dataset.p === p);
  for (const s of document.querySelectorAll('.pg')) s.classList.toggle('on', s.id === 'p-' + p);
  $('ttl').textContent = p === 'ov' ? 'Overview' : $('nav').querySelector('[data-p="' + p + '"]').textContent.slice(1);
  if (location.hash.slice(1) !== p) history.replaceState(null, '', '#' + p);
  if (p === 'sys') renderDevice();
}
$('nav').onclick = e => { const a = e.target.closest('a'); if (a) show(a.dataset.p); };
$('refresh').onclick = refresh;
window.addEventListener('beforeunload', e => { if (!$('bar').hidden) e.preventDefault(); });

// ---- Start
build();
fillForm(decodeConfig(DEFAULT));
App.base = null;
$('bar').hidden = true;
$('boot').remove();
$('app').hidden = false;
show(location.hash.slice(1));
refresh();
