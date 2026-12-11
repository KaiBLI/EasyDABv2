'use strict';
// EasyDAB v2 control panel - Help page: what the iFFT and FIR filter health tiles mean. Loaded last.
// ASCII only: the board sends this file without a charset, so use HTML entities for anything else.
// Facts checked against the SFN firmware: ovf_keeper.v (the latch), bus_20b18_to_16.v (FIR clamp),
// self_reset.v + eti_parser.cpp (what clears the latch), constFFT.v (iFFT scaling).

$('p-help').innerHTML = `
<style>
.hp p,.hp li{color:var(--mu);max-width:760px}.hp p b,.hp li b{color:var(--tx)}.hp h3{margin:18px 0 4px;font-size:15px}
.hp ul{padding-left:20px;margin:6px 0}.hp li{margin:4px 0}
.chain{display:flex;flex-wrap:wrap;align-items:center;gap:6px;margin:14px 0 4px}
.chain span{border:1px solid var(--ln);border-radius:8px;padding:7px 10px;font-size:12px;font-weight:700;color:var(--mu)}
.chain span.on{border-color:var(--or);color:#fff;background:rgba(255,122,0,.15)}.chain i{color:var(--mu);font-style:normal}
.lg{display:grid;grid-template-columns:max-content 1fr;gap:8px 16px;margin-top:10px;max-width:760px}
.lg b{white-space:nowrap}.lg span{color:var(--mu)}
</style>
<div class="card pad hp"><div class="hd"><h2>Signal health, in plain words</h2></div>
<p>Inside the board, the FPGA turns the data from your multiplexer into a radio signal in several steps.
Two of those steps, the <b>iFFT</b> and the <b>FIR filter</b>, work with numbers of a fixed size, like a calculator
with a fixed number of digits. Now and then a result is too big to fit. The two tiles on the Overview tell you when that has happened.</p>
<div class="chain"><span>ETI from the mux</span><i>&rarr;</i><span>Error coding</span><i>&rarr;</i><span class="on">iFFT</span>
<i>&rarr;</i><span class="on">FIR filter</span><i>&rarr;</i><span>DAC</span><i>&rarr;</i><span>RF out</span></div>
</div>

<div class="card pad hp"><div class="hd"><h2>iFFT</h2></div>
<p><b>What it does.</b> A DAB signal is about 1,500 carriers sent side by side at the same time.
The iFFT adds all of them together into one waveform, one symbol at a time, hundreds of times a second.</p>
<p><b>What an overflow is.</b> If many carriers happen to line up, their sum can be larger than the biggest number
the iFFT can hold. That result comes out wrong, so the symbol is sent garbled. Receivers can correct a few errors,
but repeated overflows can cause audio drop-outs.</p>
<p><b>Is it normal?</b> No. Later firmware builds run the iFFT at a slightly lower level so that this does not happen.
If you see it, note the time, check the firmware version on the System page, and report it.</p>
</div>

<div class="card pad hp"><div class="hd"><h2>FIR filter</h2></div>
<p><b>What it does.</b> It smooths the signal and keeps it inside its 1.5&nbsp;MHz channel, so it doesn't spill onto the neighbouring channels.</p>
<p><b>What clipping is.</b> The filter's output goes to the DAC as a number of fixed size. When a peak is bigger than the largest
number allowed, it is cut flat at the maximum, like a loud voice distorting a microphone.</p>
<p><b>Is it normal?</b> A little, yes. A DAB signal is noise-like with rare, tall peaks, so clipping a few peaks once in a while
is expected and harmless. Frequent clipping adds distortion and spreads energy into the neighbouring channels,
which a spectrum analyser shows as raised &quot;shoulders&quot; either side of the block.</p>
<p><b>Good to know.</b> <b>Transmit power</b> and <b>DAC current</b> act in the DAC, <i>after</i> the filter.
Changing them doesn't make clipping more or less likely.</p>
</div>

<div class="card pad hp"><div class="hd"><h2>Reading the tiles</h2></div>
<div class="lg">
<b class="ok">OK</b><span>Nothing has gone wrong since the last reset (see below).</span>
<b class="bad">Overflow / Clipping</b><span>Happening at the very moment the panel asked. You will rarely see this:
each event lasts one tick of the FPGA's clock, far less than a millionth of a second, and the panel only asks every 3 seconds.</span>
<b class="warn">Overflowed earlier / Clipped earlier</b><span>It happened at least once since the last reset.
The board doesn't say when, or how many times.</span>
</div>
<h3>When does a warning clear?</h3>
<ul><li>When the board restarts.</li>
<li>When the ETI input loses its frame lock and finds it again. That usually happens when the multiplexer restarts,
the input is stopped and started, or the stream arrives damaged.</li></ul>
<p>Nothing else clears it, not even time. While a warning is showing, a new event can't be seen, because the tile already shows it.
To find out whether it is still happening, restart the board and watch the tile.</p>
<h3>What to do</h3>
<ul>
<li><b>Clipped earlier, once in a while:</b> nothing. This is normal.</li>
<li><b>Clipped earlier, back within minutes of every restart:</b> the signal inside the board runs hot.
Check the spectrum for shoulders and compare with another firmware build.</li>
<li><b>Overflowed earlier:</b> restart and watch. If it comes back, update the firmware or report it with the version and time.</li>
</ul>
</div>`;

// Links such as href="#help" on other pages switch pages, and so do the browser's back and forward buttons.
window.addEventListener('hashchange', () => show(location.hash.slice(1)));
