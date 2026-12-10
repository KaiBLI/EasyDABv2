'use strict';
// EasyDAB v2 control panel - validation, change tracking and saving settings to the board.

const IPRE = /^((25[0-5]|2[0-4]\d|1?\d?\d)\.){3}(25[0-5]|2[0-4]\d|1?\d?\d)$/;
function check(k) {
  const f = F[k], v = getv(k), int = (lo, hi) => Number.isInteger(v) && v >= lo && v <= hi;
  if (f.t === 'ip') return IPRE.test(v) ? '' : 'Enter an address like 192.168.1.2';
  if (f.t === 'mac') return !/^([0-9a-f]{2}[:-]){5}[0-9a-f]{2}$/i.test(v) ? 'Six hex pairs, like 00:08:dc:71:59:27'
    : /^00/.test(v) ? '' : 'The first byte must be 00';
  if (f.t === 'port') return !int(1, 65535) ? 'A port from 1 to 65535' : k === 'lport' && v === 80 ? 'Port 80 is used by this page' : '';
  if (f.t === 'text' || f.t === 'pass') return !v.length ? 'Required' : k === 'login' && v.includes(':') ? 'Can\'t contain ":"' : '';
  if (k === 'freq') return int(1, 307200000) ? '' : 'From 1 Hz to 307.2 MHz';
  if (k === 'gpsd1') return int(0, 15999) ? '' : 'From 0 to 15999 ms';
  if (k === 'gpsd2') return v >= 0 && v < 1000 ? '' : 'From 0 to 999.8 us';
  if (k === 'tmain') return int(0, 69) ? '' : 'From 0 to 69';
  if (k === 'tsub') return int(0, 23) ? '' : 'From 0 to 23';
  return '';
}
function validate() {
  const bad = [];
  for (const k in F) {
    const e = check(k);
    F[k].err.textContent = e;
    F[k].row.classList.toggle('err', !!e);
    if (e) bad.push(F[k].label);
  }
  return bad;
}

function changed(k) {
  if (k === 'block' && getv('block')) setv('freq', BLOCKS.find(b => b.n === getv('block')).hz);
  if (k === 'freq') syncBlock();
  outputs(); sync(); validate();
  if (!App.base) return;
  const cur = readForm(), pages = new Set();
  let n = 0;
  for (const key in cur) {
    const ch = cur[key] !== App.base[key] && !(Number.isNaN(cur[key]) && Number.isNaN(App.base[key]));
    F[key].row.classList.toggle('chg', ch);
    if (ch) { n++; pages.add(F[key].pg); }
  }
  for (const a of $('nav').children) a.classList.toggle('dirty', pages.has(a.dataset.p));
  $('bar').hidden = !n;
  $('bar-t').textContent = n + ' unsaved change' + (n > 1 ? 's' : '');
}

async function applyNow() {
  const v = getv('ampl');
  if (!(v > 0)) return toast('Use Turn RF off on the Overview instead of an amplitude of 0', 'warn');
  try {
    await board('s_000e' + hx(v));
    await readAmplitude();
    toast('Transmit power is now ' + liveAmpl + ' (not saved: Save to board keeps it)', 'ok');
  } catch (e) { toast('The board didn\'t answer: ' + e.message, 'bad'); }
}

async function save() {
  const bad = validate();
  if (bad.length) return toast('Fix these first: ' + bad.join(', '), 'bad', 6000);
  const c = readForm(), o = App.cfg, moved = c.ip !== o.ip || c.mac !== o.mac;
  const list = Object.keys(c).filter(k => c[k] !== App.base[k]).map(k => F[k].label);
  const ok = await ask('Save settings to the board?',
    '<p>Changed: <b>' + esc(list.join(', ')) + '</b></p><p>The ETI input stops while saving (the transmitter goes off air). ' +
    'The new settings take effect after a restart.</p>' +
    (moved ? '<p class="wt">After the restart the board will be at ' + esc(c.ip) + '.</p>' : ''), 'Save', '');
  if (!ok) return;
  App.saving = true;
  $('b-save').disabled = true;
  const bytes = encodeConfig(c);
  try {
    $('bar-t').textContent = 'Stopping ETI input...';
    await board('s_010000');
    $('bar-t').textContent = 'Erasing the settings sector...';
    await board('e_070000', { timeout: 15000, retry: false });
    $('bar-t').textContent = 'Writing (about 10 seconds)...';
    await board('_070000', { body: bytes, timeout: 40000 });
    $('bar-t').textContent = 'Checking...';
    const back = await board('b_070000');
    if (bytes.some((b, i) => back[i] !== b)) throw new Error('the board holds different data than was sent');
    App.raw = back; App.cfg = decodeConfig(back);
    fillForm(App.cfg);
    renderSummary();
    toast('Settings saved and checked', 'ok');
    if (await ask('Restart now?', '<p>The new settings take effect after a restart. The transmitter is off air for a few seconds.</p>' +
      '<p>If you restart later, the ETI input stays stopped until then (start it from the Overview).</p>', 'Restart', 'a')) {
      restart(moved ? c.ip : null);
    }
  } catch (e) {
    await ask('Saving failed', '<p>' + esc(e.message) + '.</p><p class="wt">The settings sector may now be empty. ' +
      'Don\'t restart the board: press Save to board again.</p>', 'OK', '', false);
    changed();
  } finally {
    App.saving = false;
    $('b-save').disabled = false;
  }
}

$('b-save').onclick = save;
$('b-undo').onclick = () => fillForm(App.cfg);
