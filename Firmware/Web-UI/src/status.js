'use strict';
// EasyDAB v2 control panel - Overview page: live status, buffer gauge, controls.

const HIST = [];            // buffer fullness, one sample per poll (3 s): 60 = 3 minutes
let polling = false, liveAmpl = null;

const ETI_TXT = {
  connected: ['Connected', 'ok'], listening: ['Listening', 'warn'], connecting: ['Connecting', 'warn'],
  stopped: ['Stopped', 'idle'], disabled: ['Disabled', 'idle'], unknown: ['Unknown', 'bad']
};

function card(id, cls, main, sub) {
  $('c-' + id).className = 'card st ' + cls;
  $('s-' + id).textContent = main;
  $('s-' + id + '2').textContent = sub || '';
}
function pill(text, cls) { const p = $('pill'); p.textContent = text; p.className = 'pill ' + cls; }

function etiTarget(c) {
  if (!c) return '';
  return c.mode === 'client' ? 'from ' + c.rip + ':' + c.rport + (c.zmq ? ' (ZeroMQ)' : '')
    : c.mode === 'server' ? 'listening on port ' + c.lport : 'turned off in settings';
}

function renderStatus(st) {
  const c = App.cfg, f = st.flags;
  pill(st.state, st.air ? 'ok' : st.rf === 'off' ? 'idle' : 'warn');
  card('air', st.air ? 'ok' : st.rf === 'off' ? 'idle' : 'warn', st.state,
    st.air ? 'Transmitting the ensemble' : st.rf === 'off' ? 'RF frontend is off' :
      st.eti !== 'connected' ? 'Waiting for ETI input' : (c && c.sfn && c.gpsok && !(f & 0x20)) ? 'Waiting for GPS' : '');
  const e = ETI_TXT[st.eti];
  card('eti', e[1], e[0], st.eti === 'stopped' ? 'Turned off from this page' : etiTarget(c));
  card('rf', st.rf === 'on' ? 'ok' : st.rf === 'off' ? 'idle' : 'bad',
    st.rf === 'on' ? 'Active' : st.rf === 'off' ? 'Off' : 'Unknown', c ? mhz(c.freq) : '');
  const needGps = c && (c.sfn || c.gpsdo);
  if (f & 0x20) card('gps', 'ok', 'Locked', 'Reference and time OK');
  else if (f & 0x10) card('gps', 'warn', 'Time only', 'Reference not ready');
  else card('gps', needGps ? 'warn' : 'idle', 'No GPS', needGps ? 'Needed for SFN / GPSDO' : 'Not needed by settings');

  // ETI buffer gauge and history
  const pct = Math.round(st.fill * 100 / 255);
  const don = $('o-don');
  don.style.setProperty('--pct', pct);
  don.style.setProperty('--ring', pct < 10 || pct > 95 ? 'var(--rd)' : pct < 25 || pct > 85 ? 'var(--yl)' : 'var(--gr)');
  $('o-pct').textContent = pct;
  HIST.push(st.fill);
  if (HIST.length > 60) HIST.shift();
  // Newest sample at the right edge; a single sample is drawn as a short flat line.
  const pts = HIST.length > 1 ? HIST : [HIST[0], HIST[0]];
  $('o-spk').setAttribute('points', pts.map((v, i) =>
    (100 - (pts.length - 1 - i) * (HIST.length > 1 ? 100 / 59 : 2)).toFixed(1) + ',' + (39 - v * 37 / 255).toFixed(1)).join(' '));

  // Health tiles
  const tile = (name, cls, val) => '<div><span>' + name + '</span><b class="' + cls + '">' + val + '</b></div>';
  $('o-hl').innerHTML =
    tile('iFFT', f & 1 ? 'bad' : f & 4 ? 'warn' : 'ok', f & 1 ? 'Overflow' : f & 4 ? 'Overflowed earlier' : 'OK') +
    tile('FIR filter', f & 2 ? 'bad' : f & 8 ? 'warn' : 'ok', f & 2 ? 'Clipping' : f & 8 ? 'Clipped earlier' : 'OK') +
    tile('GPS time', f & 0x10 ? 'ok' : 'idle', f & 0x10 ? 'Received' : 'Not yet') +
    tile('GPS reference', f & 0x20 ? 'ok' : 'idle', f & 0x20 ? 'Locked' : 'Not ready') +
    tile('SPI SRAM', f & 0x80 ? 'ok' : 'idle', f & 0x80 ? 'Detected' : 'Not detected');

  // Controls
  const be = $('b-eti'), br = $('b-rf');
  const etiOn = ['connected', 'listening', 'connecting'].includes(st.eti);
  be.disabled = !etiOn && (!c || c.mode === 'off');
  be.textContent = etiOn ? 'Stop ETI input' : 'Start ETI input';
  be.className = 'btn ' + (etiOn ? 'r' : 'g');
  br.disabled = st.rf === 'unknown';
  br.textContent = st.rf === 'on' ? 'Turn RF off' : 'Turn RF on';
  br.className = 'btn ' + (st.rf === 'on' ? 'r' : 'g');
}

function renderSummary() {
  const c = App.cfg;
  if (!c) return;
  const b = blockOf(c.freq);
  $('o-blk').textContent = b ? 'Block ' + b.n : 'Custom';
  $('o-freq').textContent = mhz(c.freq);
  $('o-sub').textContent = (c.sfn ? 'Single Frequency Network' : 'Single transmitter') + (c.gpsdo ? ' - GPSDO' : '');
  const amp = liveAmpl != null && liveAmpl !== c.ampl ? liveAmpl + ' now (saved ' + c.ampl + ')' : c.ampl;
  const rows = [
    ['Transmit power', amp + ' / 255'], ['DAC current', c.dc + ' / 255'],
    ['TII', c.tii ? 'Main ' + c.tmain + ', Sub ' + c.tsub : 'Off'],
    ['ETI input', c.mode === 'off' ? 'Off' : (c.mode === 'client' ? 'Client, ' : 'Server, ') + etiTarget(c)],
    ['Address', c.ip + '  (' + c.mac + ')']
  ];
  $('o-kv').innerHTML = rows.map(r => '<div><span>' + r[0] + '</span><b>' + esc(r[1]) + '</b></div>').join('');
}

function offline(msg) {
  pill('Unreachable', 'bad');
  card('air', 'bad', 'Unreachable', msg);
  ['eti', 'rf', 'gps'].forEach(k => card(k, 'idle', '-', ''));
  $('b-eti').disabled = $('b-rf').disabled = true;
}

// cmd: an s_ request; all of them return the same 14-byte status block.
async function readStatus(cmd = 's_000000') {
  try {
    App.st = decodeStatus(await board(cmd));
    renderStatus(App.st);
    return App.st;
  } catch (e) {
    offline(e.message);
    throw e;
  }
}

async function readAmplitude() {
  try { liveAmpl = (await board('s_000e00'))[2]; } catch (e) { liveAmpl = null; }
  renderSummary();
}

// Poll every 3 s while Live is on, the tab is visible and nothing else is running.
setInterval(async () => {
  if (polling || App.saving || App.restarting || document.hidden || !$('auto').checked || !App.cfg) return;
  polling = true;
  try { await readStatus(); } catch (e) { /* shown by offline() */ }
  polling = false;
}, 3000);

$('b-eti').onclick = async () => {
  const st = App.st, c = App.cfg;
  const on = ['connected', 'listening', 'connecting'].includes(st.eti);
  if (on && st.air && !await ask('Stop the ETI input?', '<p>The transmitter goes off air until the input is started again or the board restarts.</p>', 'Stop input', 'r')) return;
  await readStatus(on ? 's_010000' : c.mode === 'server' ? 's_010200' : 's_010400').catch(() => {});
};

$('b-rf').onclick = async () => {
  const on = App.st.rf === 'on';
  if (on && !await ask('Turn the RF frontend off?', '<p>The transmitter goes off air until RF is turned back on or the board restarts.</p>', 'Turn RF off', 'r')) return;
  await readStatus(on ? 's_025000' : 's_020000').catch(() => {});
};
