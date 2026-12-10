'use strict';
// EasyDAB v2 control panel - core: board I/O, config and status codecs, helpers.
// Byte layouts match the original firmware UI exactly (ODCC and ha-dabtx rely on them).
// ASCII only: the board sends this file without a charset.

const $ = id => document.getElementById(id);
const el = (tag, cls, text) => {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text != null) e.textContent = text;
  return e;
};
const sleep = ms => new Promise(r => setTimeout(r, ms));
const hx = n => n.toString(16).padStart(2, '0');
const App = { cfg: null, raw: null, st: null, saving: false };

// ---- Board I/O. The board handles ONE connection at a time, so every request
// goes through this queue and runs strictly after the previous one finished.
let queue = Promise.resolve();
function board(path, opt = {}) {
  const { body, timeout = 8000, retry = !body } = opt;
  const run = async () => {
    for (let n = 0; ; n++) {
      const ac = new AbortController(), t = setTimeout(() => ac.abort(), timeout);
      try {
        const r = await fetch(path, { method: body ? 'POST' : 'GET', body, cache: 'no-store', signal: ac.signal });
        if (!r.ok) throw new Error('HTTP ' + r.status);
        return new Uint8Array(await r.arrayBuffer());
      } catch (e) {
        if (!retry || n >= 1) throw e.name === 'AbortError' ? new Error('no answer from the board') : e;
        await sleep(400);
      } finally {
        clearTimeout(t);
      }
    }
  };
  const p = queue.then(run, run);
  queue = p.catch(() => {});
  return p;
}

// ---- Constants
// Band III blocks (EN 300 401), kHz. Same table as ODCC.
const BLOCKS = ('5A174928 5B176640 5C178352 5D180064 6A181936 6B183648 6C185360 6D187072 ' +
  '7A188928 7B190640 7C192352 7D194064 8A195936 8B197648 8C199360 8D201072 9A202928 9B204640 ' +
  '9C206352 9D208064 10A209936 10N210096 10B211648 10C213360 10D215072 11A216928 11N217088 ' +
  '11B218640 11C220352 11D222064 12A223936 12N224096 12B225648 12C227360 12D229072 13A230784 ' +
  '13B232496 13C234208 13D235776 13E237488 13F239200').split(' ')
  .map(s => { const m = s.match(/^(\d+[A-Z])(\d+)$/); return { n: m[1], hz: m[2] * 1000 }; });
const blockOf = hz => BLOCKS.find(b => Math.abs(b.hz - hz) <= 50);

const TII = [240, 232, 216, 184, 120, 228, 212, 180, 116, 204, 172, 108, 156, 92, 60, 226, 210, 178, 114, 202, 170,
  106, 154, 90, 58, 198, 166, 102, 150, 86, 54, 142, 78, 46, 30, 225, 209, 177, 113, 201, 169, 105, 153, 89, 57, 197,
  165, 101, 149, 85, 53, 141, 77, 45, 29, 195, 163, 99, 147, 83, 51, 139, 75, 43, 27, 135, 71, 39, 23, 15];

// Reference oscillator choices: config byte 53 (PLL multiplier) and frequency in kHz.
const SRC_N = [0x64, 0x40, 0x32, 0x28];
const SRC_KHZ = [12288, 19200, 24576, 30720];

// Factory config, byte for byte the original UI's default_config (222 bytes).
const DEFAULT = Uint8Array.from(('80c0a80101ffffff000008dc715927c0a801020146a0c0a801141f40040e6480000050dc28f6ff01' +
  '00400c200300007fff020b1f4132020000000000ffffffff5957527461573436595752746157343d00' + 'ff'.repeat(48) +
  '00000000000000017f03004e554c4c' + '00'.repeat(48) + '04190552454144590b536f636b65742d5479706500000003535542000101')
  .match(/../g), b => parseInt(b, 16));

const b64enc = s => btoa(unescape(encodeURIComponent(s)));
const b64dec = s => { try { return decodeURIComponent(escape(atob(s))); } catch (e) { return ''; } };

// ---- Config block <-> settings object
function decodeConfig(d) {
  const ip = i => Array.from(d.slice(i, i + 4)).join('.');
  const c = {};
  const m = d[28] & 0xDF;
  c.mode = m === 2 ? 'server' : m === 4 ? 'client' : 'off';  // old UI wrote 0x00 for off, read 0x10
  c.rip = ip(22); c.rport = d[26] * 256 + d[27];
  c.zmq = d[38] === 1;
  c.lport = d[20] * 256 + d[21];
  c.nodelay = (d[19] & 0x20) !== 0;
  const s = SRC_N.indexOf(d[53]);
  c.src = s < 0 ? 2 : s;
  const ftw = ((d[34] * 256 + d[35]) * 256 + d[36]) * 256 + d[37];
  c.freq = Math.round(ftw * (SRC_KHZ[c.src] * 1000 * SRC_N[c.src] / 2) / 4294967296);
  c.ampl = d[31]; c.dc = d[48];
  c.pll = (d[51] >> 3) & 7;
  c.pps = ((d[56] << 8) + d[57]) - 32768;
  c.spibuf = !!(d[54] & 0x80); c.sfn = !!(d[54] & 0x40); c.gpsok = !!(d[54] & 0x08); c.gpsdo = !!(d[54] & 0x10);
  c.gpsd1 = (((d[54] & 7) << 1) + (d[55] >> 7)) * 1000 + (((d[55] & 0x7F) << 3) + (d[56] >> 5));
  c.gpsd2 = +((((d[56] & 0x1F) << 8) + d[57]) * 1000 / 6144).toFixed(3);
  c.tii = d[59] > 0;
  const t = TII.indexOf(d[59]);
  c.tmain = t < 0 ? 0 : t;
  c.tsub = d[58] < 24 ? d[58] : 0;
  c.ip = ip(15); c.mask = ip(5); c.gw = ip(1);
  c.mac = Array.from(d.slice(9, 15), hx).join(':');
  c.login = ''; c.pass = '';
  if (d[0x40] !== 0xFF) {
    let a = '';
    for (let i = 0x40; i < 0x80 && d[i]; i++) a += String.fromCharCode(d[i]);
    a = b64dec(a);
    const k = a.indexOf(':');
    if (k >= 0) { c.login = a.slice(0, k); c.pass = a.slice(k + 1); }
  }
  return c;
}

// Port of the original setUIConfig(): starts from the factory block, like the old UI.
function encodeConfig(c) {
  const d = Uint8Array.from(DEFAULT);
  const put = (i, str, sep, base) => str.split(sep).forEach((v, k) => { d[i + k] = parseInt(v, base); });
  put(1, c.gw, '.', 10); put(5, c.mask, '.', 10); put(9, c.mac, /[:-]/, 16); put(15, c.ip, '.', 10);
  d[19] = 0x01 | (c.mode !== 'off' && c.nodelay ? 0x20 : 0);
  d[20] = c.lport >> 8; d[21] = c.lport & 255;
  put(22, c.rip, '.', 10);
  d[26] = c.rport >> 8; d[27] = c.rport & 255;
  d[28] = c.mode === 'server' ? 2 : c.mode === 'client' ? 4 : 0;
  if (c.mode === 'client' && c.zmq) d[38] = 1;
  d[31] = c.ampl; d[48] = c.dc;
  d[49] = 2; d[53] = SRC_N[c.src]; d[30] = 0x64;
  d[51] = (c.pll << 3) | 7;
  let f = (c.spibuf ? 0x80 : 0) | (c.sfn ? 0x40 : 0) | (c.gpsok ? 0x08 : 0);
  const sec = Math.floor(c.gpsd1 / 1000), ms = Math.floor(c.gpsd1 % 1000), p = Math.round(c.gpsd2 * 6144 / 1000);
  f |= (sec >> 1) & 7;
  d[55] = ((sec & 1) << 7) | ((ms >> 3) & 0x7F);
  d[56] = ((ms & 7) << 5) | ((p >> 8) & 0x1F);
  d[57] = p & 255;
  if (c.gpsdo) f |= 0x10;
  else if (!c.sfn) { const v = Math.floor(c.pps) + 32768; d[56] = (v >> 8) & 255; d[57] = v & 255; }
  d[54] = f;
  d[58] = c.tsub & 0x1F;
  d[59] = c.tii ? TII[c.tmain] : 0;
  const ftw = Math.round(c.freq * 4294967296 / (SRC_KHZ[c.src] * 1000 * SRC_N[c.src] / 2));
  for (let i = 0; i < 4; i++) d[34 + i] = Math.floor(ftw / 2 ** (24 - 8 * i)) & 255;
  const a = b64enc(c.login + ':' + c.pass);
  for (let i = 0; i < a.length; i++) d[0x40 + i] = a.charCodeAt(i);
  d[0x40 + a.length] = 0;
  return d;
}

// ---- 14-byte status block (s_ requests)
function decodeStatus(s) {
  const st = { fill: s[12], flags: s[13] };
  st.rf = s[4] & 0x50 ? 'off' : s[4] === 0x02 ? 'on' : 'unknown';
  const cmd = s[9], mr = s[10], sr = s[11];
  if ((cmd === 2 || cmd === 4) && sr === 0x17) st.eti = 'connected';
  else if (cmd === 0 || cmd === 1) st.eti = (mr & 0x0F) === 1 ? 'stopped' : 'disabled';
  else if (cmd === 2 && sr === 0x14) st.eti = 'listening';
  else if (cmd === 4 && (sr === 0x13 || sr === 0)) st.eti = 'connecting';
  else st.eti = 'unknown';
  st.etiCmd = cmd;
  st.air = !!(s[13] & 0x40);
  st.state = st.air ? 'On air' : st.rf === 'off' ? 'RF off' : 'Not broadcasting';
  return st;
}

// ---- Small UI helpers
function toast(msg, kind = 'info', ms = 4000) {
  const t = el('div', 'toast ' + kind, msg);
  $('toasts').append(t);
  setTimeout(() => t.remove(), ms);
}

// Styled confirm dialog. body may contain HTML built from trusted strings only.
// cancel=false shows a single button (a notice rather than a question).
function ask(title, body, yes = 'OK', kind = '', cancel = true) {
  const d = $('dlg');
  $('dlg-t').textContent = title;
  $('dlg-b').innerHTML = body;
  $('dlg-y').textContent = yes;
  $('dlg-y').className = 'btn ' + kind;
  $('dlg-n').hidden = !cancel;
  return new Promise(res => {
    const done = v => { d.close(); $('dlg-y').onclick = $('dlg-n').onclick = d.oncancel = null; res(v); };
    $('dlg-y').onclick = () => done(true);
    $('dlg-n').onclick = () => done(false);
    d.oncancel = e => { e.preventDefault(); done(false); };
    d.showModal();
  });
}
const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);
const mhz = hz => (hz / 1e6).toFixed(3) + ' MHz';
