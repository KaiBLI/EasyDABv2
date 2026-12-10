'use strict';
// EasyDAB v2 control panel - settings pages, built from the field list below.
// Field: [key, label, type, options, hint]. Keys match decodeConfig()/encodeConfig().

const PAGES = {
  eti: ['ETI input', 'Where the board gets its ensemble from, normally ODR-DabMux. Takes effect after a restart.', [
    ['mode', 'Connection mode', 'seg', { o: [['client', 'TCP client'], ['server', 'TCP server'], ['off', 'Off']] }],
    ['rip', 'Multiplexer address', 'ip', 0, 'IP address of the ETI source'],
    ['rport', 'Multiplexer port', 'port'],
    ['zmq', 'ZeroMQ handshake', 'chk', 0, 'For an ODR-DabMux ZeroMQ output'],
    ['lport', 'Local port', 'port', 0, 'Port the board listens on (not 80)'],
    ['nodelay', 'No delayed TCP ACK', 'chk']]],
  rf: ['RF output', 'Frequency and output level. Takes effect after a restart, except Apply now.', [
    ['block', 'DAB channel', 'block'],
    ['freq', 'Frequency', 'num', { min: 1, max: 307200000, u: 'Hz' }],
    ['ampl', 'Transmit power', 'range', { min: 0, max: 255, now: 1 }, 'Output amplitude: the digital level into the DAC'],
    ['dc', 'DAC current', 'range', { min: 0, max: 255 }, 'Sets the RF output level together with the amplitude'],
    ['src', 'Reference oscillator', 'sel', { o: ['12.288 MHz', '19.2 MHz', '24.576 MHz', '30.72 MHz'] }, 'The oscillator fitted to the board'],
    ['pll', 'PLL charge pump', 'sel', { o: '212 237 262 287 312 337 363 387'.split(' ').map(v => v + ' uA') }],
    ['pps', 'Frequency correction', 'range', { min: -32768, max: 32767 }, 'Only used without GPSDO and SFN']]],
  proc: ['Processing', 'Buffering, synchronisation and transmitter identification. Takes effect after a restart.', [
    ['spibuf', 'External SPI RAM buffers', 'chk', 0, 'Needed for SFN'],
    ['sfn', 'Single Frequency Network', 'chk'],
    ['gpsok', 'Transmit only when GPS-synced', 'chk'],
    ['gpsdo', 'Internal GPSDO', 'chk', 0, 'Discipline the oscillator from GPS'],
    ['gpsd1', 'ETI-GPS delay', 'num', { min: 0, max: 15999, u: 'ms' }],
    ['gpsd2', 'Fine delay', 'num', { min: 0, max: 999.8, step: 0.163, u: 'us' }],
    ['tii', 'TII', 'chk', 0, 'Transmitter Identification Information'],
    ['tmain', 'TII main ID', 'num', { min: 0, max: 69 }],
    ['tsub', 'TII sub ID', 'num', { min: 0, max: 23 }]]],
  net: ['Network', 'The board\'s own address. Takes effect after a restart; the page then moves to the new address.', [
    ['ip', 'IP address', 'ip'], ['mask', 'Netmask', 'ip'], ['gw', 'Gateway', 'ip'],
    ['mac', 'MAC address', 'mac', 0, 'Must start with 00']]],
  sec: ['Security', 'Login for this page and the update scripts. The board uses plain HTTP, so it isn\'t encrypted on the network.', [
    ['login', 'Login', 'text'], ['pass', 'Password', 'pass']]]
};
const F = {};

function build() {
  for (const [pg, [title, desc, fields]] of Object.entries(PAGES)) {
    const box = el('div', 'card pad');
    box.append(el('div', 'hd'), el('p', 'desc', desc));
    box.firstChild.append(el('h2', '', title));
    for (const [k, label, t, opt, hint] of fields) {
      const o = opt || {};
      const row = el('div', 'row'), lab = el('label', '', label), f = el('div', 'f');
      if (hint) lab.append(el('small', '', hint));
      lab.htmlFor = 'f-' + k;
      let inp;
      if (t === 'seg') {
        inp = el('div', 'seg');
        for (const [v, txt] of o.o) {
          const b = el('button', '', txt);
          b.type = 'button'; b.dataset.v = v;
          b.onclick = () => { setv(k, v); changed(k); };
          inp.append(b);
        }
      } else if (t === 'sel' || t === 'block') {
        inp = el('select');
        const opts = t === 'block' ? [['', 'Custom frequency']].concat(BLOCKS.map(b => [b.n, b.n + ' - ' + mhz(b.hz)]))
          : o.o.map((v, i) => [i, v]);
        for (const [v, txt] of opts) { const op = el('option', '', txt); op.value = v; inp.append(op); }
      } else {
        inp = el('input');
        inp.type = { chk: 'checkbox', range: 'range', num: 'number', port: 'number', pass: 'password' }[t] || 'text';
        if (t === 'port') { o.min = 1; o.max = 65535; }
        for (const a of ['min', 'max', 'step']) if (o[a] != null) inp[a] = o[a];
        if (t === 'ip' || t === 'mac') inp.spellcheck = false;
        if (t === 'text' || t === 'pass') { inp.maxLength = 29; inp.autocomplete = 'off'; }
      }
      inp.id = 'f-' + k;
      f.append(inp);
      if (o.u) f.append(el('span', 'u', o.u));
      const out = t === 'range' ? el('output') : null;
      if (out) f.append(out);
      if (o.now) {
        const b = el('button', 'btn o', 'Apply now');
        b.type = 'button'; b.title = 'Set the amplitude on the running board (not saved)';
        b.onclick = applyNow;
        f.append(b);
      }
      if (t === 'pass') {
        const b = el('button', 'btn o', 'Show');
        b.type = 'button';
        b.onclick = () => { const s = inp.type === 'password'; inp.type = s ? 'text' : 'password'; b.textContent = s ? 'Hide' : 'Show'; };
        f.append(b);
      }
      const err = el('em');
      f.append(err);
      row.append(lab, f);
      box.append(row);
      F[k] = { t, row, inp, out, err, pg, label };
      if (t !== 'seg') inp.addEventListener('input', () => changed(k));
    }
    $('p-' + pg).append(box);
  }
}

function getv(k) {
  const f = F[k], i = f.inp;
  if (f.t === 'chk') return i.checked;
  if (f.t === 'seg') return f.val;
  if (f.t === 'sel') return i.selectedIndex;
  if (f.t === 'block') return i.value;
  if (['num', 'port', 'range'].includes(f.t)) return i.value === '' ? NaN : Number(i.value);
  return i.value.trim();
}
function setv(k, v) {
  const f = F[k], i = f.inp;
  if (f.t === 'chk') i.checked = v;
  else if (f.t === 'seg') { f.val = v; for (const b of i.children) b.classList.toggle('on', b.dataset.v === v); }
  else if (f.t === 'sel') i.selectedIndex = v;
  else i.value = v;
}

function readForm() {
  const c = {};
  for (const k in F) if (k !== 'block') c[k] = getv(k);
  return c;
}
function fillForm(c) {
  for (const k in c) if (F[k]) setv(k, c[k]);
  syncBlock();
  App.base = readForm();      // compare against the form's own view of the loaded values
  changed();
}

function syncBlock() { const b = blockOf(getv('freq')); setv('block', b ? b.n : ''); }
function outputs() {
  for (const k of ['ampl', 'dc']) F[k].out.textContent = getv(k) + ' (' + Math.floor(getv(k) * 100 / 127.5) + '%)';
  F.pps.out.textContent = (getv('pps') / 10).toFixed(1) + ' Hz';
}

// Show/disable rules, as in the original UI.
function sync() {
  const show = (k, v) => { F[k].row.hidden = !v; };
  const dis = (k, v) => { F[k].inp.disabled = v; };
  const m = getv('mode');
  show('rip', m === 'client'); show('rport', m === 'client'); show('zmq', m === 'client');
  show('lport', m === 'server'); show('nodelay', m !== 'off');
  const syn = getv('spibuf') && getv('sfn');
  dis('sfn', !getv('spibuf'));
  dis('gpsok', !syn); dis('gpsd1', !syn); dis('gpsd2', !syn);
  dis('pps', getv('gpsdo') || getv('sfn'));
  dis('tmain', !getv('tii')); dis('tsub', !getv('tii'));
}
