<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="in_tdata(7:0)" />
        <signal name="aclk" />
        <signal name="in_tvalid" />
        <signal name="in_tready" />
        <signal name="out_tready" />
        <signal name="out_tvalid" />
        <signal name="sram_databus(7:0)" />
        <signal name="out_tdata(15:0)" />
        <signal name="sram_noe" />
        <signal name="sram_nwe" />
        <signal name="sram_addr(16:0)" />
        <signal name="XLXN_551" />
        <signal name="XLXN_552" />
        <signal name="XLXN_554" />
        <signal name="XLXN_555" />
        <signal name="XLXN_557(31:0)" />
        <signal name="XLXN_558(0:0)" />
        <signal name="XLXN_567(0:0)" />
        <signal name="XLXN_568(0:0)" />
        <signal name="XLXN_569(7:0)" />
        <signal name="XLXN_570" />
        <signal name="XLXN_585" />
        <signal name="XLXN_586(7:0)" />
        <signal name="XLXN_587(0:0)" />
        <signal name="XLXN_604" />
        <signal name="puncturing_addr_bus(31:0)" />
        <signal name="puncturing_addr_bus(9:0)" />
        <signal name="XLXN_608(7:0)" />
        <signal name="XLXN_609(7:0)" />
        <signal name="XLXN_610(7:0)" />
        <signal name="XLXN_611(0:0)" />
        <signal name="XLXN_613" />
        <signal name="XLXN_605(0:0)" />
        <signal name="XLXN_614" />
        <signal name="XLXN_619(0:0)" />
        <signal name="XLXN_620(7:0)" />
        <signal name="XLXN_621" />
        <signal name="XLXN_622" />
        <signal name="XLXN_623" />
        <signal name="XLXN_624(7:0)" />
        <signal name="XLXN_625(0:0)" />
        <signal name="XLXN_626" />
        <signal name="aresetn_out" />
        <signal name="XLXN_631" />
        <signal name="XLXN_632" />
        <signal name="aresetn" />
        <signal name="XLXN_637" />
        <signal name="XLXN_639" />
        <signal name="XLXN_640(0:0)" />
        <signal name="eti_parser_addr(31:0)" />
        <signal name="eti_parser_addr(9:0)" />
        <signal name="XLXN_644(7:0)" />
        <signal name="XLXN_645(7:0)" />
        <signal name="XLXN_646(0:0)" />
        <signal name="XLXN_647(7:0)" />
        <signal name="XLXN_666" />
        <signal name="XLXN_667" />
        <signal name="XLXN_668" />
        <signal name="XLXN_669(7:0)" />
        <signal name="XLXN_670(0:0)" />
        <signal name="XLXN_671(0:0)" />
        <signal name="XLXN_672" />
        <signal name="XLXN_673" />
        <signal name="XLXN_674" />
        <signal name="XLXN_675(7:0)" />
        <signal name="XLXN_676(0:0)" />
        <signal name="XLXN_677(0:0)" />
        <signal name="XLXN_680" />
        <signal name="XLXN_742(31:0)" />
        <signal name="XLXN_743" />
        <signal name="XLXN_745" />
        <signal name="XLXN_754(31:0)" />
        <signal name="XLXN_755" />
        <signal name="XLXN_756" />
        <signal name="XLXN_757" />
        <signal name="fft_overflow_err" />
        <signal name="XLXN_758(39:0)" />
        <port polarity="Input" name="in_tdata(7:0)" />
        <port polarity="Input" name="aclk" />
        <port polarity="Input" name="in_tvalid" />
        <port polarity="Output" name="in_tready" />
        <port polarity="Input" name="out_tready" />
        <port polarity="Output" name="out_tvalid" />
        <port polarity="BiDirectional" name="sram_databus(7:0)" />
        <port polarity="Output" name="out_tdata(15:0)" />
        <port polarity="Output" name="sram_noe" />
        <port polarity="Output" name="sram_nwe" />
        <port polarity="Output" name="sram_addr(16:0)" />
        <port polarity="Output" name="aresetn_out" />
        <port polarity="Input" name="aresetn" />
        <port polarity="Output" name="fft_overflow_err" />
        <blockdef name="convolution_top">
            <timestamp>2015-6-10T10:56:59</timestamp>
            <rect width="432" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="560" y1="-352" y2="-352" x1="496" />
            <line x2="560" y1="-256" y2="-256" x1="496" />
            <rect width="64" x="496" y="-172" height="24" />
            <line x2="560" y1="-160" y2="-160" x1="496" />
            <rect width="64" x="496" y="-76" height="24" />
            <line x2="560" y1="-64" y2="-64" x1="496" />
        </blockdef>
        <blockdef name="framemux_top">
            <timestamp>2015-6-10T12:5:40</timestamp>
            <rect width="448" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="576" y1="-352" y2="-352" x1="512" />
            <line x2="576" y1="-272" y2="-272" x1="512" />
            <rect width="64" x="512" y="-204" height="24" />
            <line x2="576" y1="-192" y2="-192" x1="512" />
            <rect width="64" x="512" y="-124" height="24" />
            <line x2="576" y1="-112" y2="-112" x1="512" />
            <rect width="64" x="512" y="-44" height="24" />
            <line x2="576" y1="-32" y2="-32" x1="512" />
        </blockdef>
        <blockdef name="map_interleave_top">
            <timestamp>2015-6-5T16:27:18</timestamp>
            <rect width="448" x="64" y="-448" height="448" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="576" y1="-416" y2="-416" x1="512" />
            <line x2="576" y1="-320" y2="-320" x1="512" />
            <rect width="64" x="512" y="-236" height="24" />
            <line x2="576" y1="-224" y2="-224" x1="512" />
            <rect width="64" x="512" y="-140" height="24" />
            <line x2="576" y1="-128" y2="-128" x1="512" />
            <rect width="64" x="512" y="-44" height="24" />
            <line x2="576" y1="-32" y2="-32" x1="512" />
        </blockdef>
        <blockdef name="timeinterleave_wrapper">
            <timestamp>2015-6-16T10:58:16</timestamp>
            <rect width="416" x="64" y="-512" height="512" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-400" y2="-400" x1="64" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <line x2="0" y1="-240" y2="-240" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-92" height="24" />
            <line x2="0" y1="-80" y2="-80" x1="64" />
            <line x2="544" y1="-480" y2="-480" x1="480" />
            <line x2="544" y1="-416" y2="-416" x1="480" />
            <rect width="64" x="480" y="-364" height="24" />
            <line x2="544" y1="-352" y2="-352" x1="480" />
            <line x2="544" y1="-288" y2="-288" x1="480" />
            <line x2="544" y1="-224" y2="-224" x1="480" />
            <line x2="544" y1="-160" y2="-160" x1="480" />
            <rect width="64" x="480" y="-108" height="24" />
            <line x2="544" y1="-96" y2="-96" x1="480" />
            <rect width="64" x="480" y="-44" height="24" />
            <line x2="544" y1="-32" y2="-32" x1="480" />
        </blockdef>
        <blockdef name="puncturing_top">
            <timestamp>2015-8-15T20:1:56</timestamp>
            <rect width="672" x="64" y="-640" height="640" />
            <line x2="0" y1="-608" y2="-608" x1="64" />
            <line x2="0" y1="-512" y2="-512" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-140" height="24" />
            <line x2="0" y1="-128" y2="-128" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="800" y1="-608" y2="-608" x1="736" />
            <line x2="800" y1="-544" y2="-544" x1="736" />
            <line x2="800" y1="-480" y2="-480" x1="736" />
            <line x2="800" y1="-416" y2="-416" x1="736" />
            <line x2="800" y1="-352" y2="-352" x1="736" />
            <rect width="64" x="736" y="-300" height="24" />
            <line x2="800" y1="-288" y2="-288" x1="736" />
            <rect width="64" x="736" y="-236" height="24" />
            <line x2="800" y1="-224" y2="-224" x1="736" />
            <rect width="64" x="736" y="-172" height="24" />
            <line x2="800" y1="-160" y2="-160" x1="736" />
            <rect width="64" x="736" y="-108" height="24" />
            <line x2="800" y1="-96" y2="-96" x1="736" />
            <rect width="64" x="736" y="-44" height="24" />
            <line x2="800" y1="-32" y2="-32" x1="736" />
        </blockdef>
        <blockdef name="eti_parser_top">
            <timestamp>2015-8-15T18:2:50</timestamp>
            <rect width="496" x="64" y="-704" height="704" />
            <line x2="0" y1="-672" y2="-672" x1="64" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="624" y1="-672" y2="-672" x1="560" />
            <line x2="624" y1="-608" y2="-608" x1="560" />
            <line x2="624" y1="-544" y2="-544" x1="560" />
            <line x2="624" y1="-480" y2="-480" x1="560" />
            <line x2="624" y1="-416" y2="-416" x1="560" />
            <line x2="624" y1="-352" y2="-352" x1="560" />
            <rect width="64" x="560" y="-300" height="24" />
            <line x2="624" y1="-288" y2="-288" x1="560" />
            <rect width="64" x="560" y="-236" height="24" />
            <line x2="624" y1="-224" y2="-224" x1="560" />
            <rect width="64" x="560" y="-172" height="24" />
            <line x2="624" y1="-160" y2="-160" x1="560" />
            <rect width="64" x="560" y="-108" height="24" />
            <line x2="624" y1="-96" y2="-96" x1="560" />
            <rect width="64" x="560" y="-44" height="24" />
            <line x2="624" y1="-32" y2="-32" x1="560" />
        </blockdef>
        <blockdef name="prbs_top">
            <timestamp>2015-6-10T10:49:35</timestamp>
            <rect width="432" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="560" y1="-352" y2="-352" x1="496" />
            <line x2="560" y1="-256" y2="-256" x1="496" />
            <rect width="64" x="496" y="-172" height="24" />
            <line x2="560" y1="-160" y2="-160" x1="496" />
            <rect width="64" x="496" y="-76" height="24" />
            <line x2="560" y1="-64" y2="-64" x1="496" />
        </blockdef>
        <blockdef name="dqpsk_modulator_top">
            <timestamp>2015-6-5T19:32:36</timestamp>
            <rect width="448" x="64" y="-448" height="448" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="576" y1="-416" y2="-416" x1="512" />
            <line x2="576" y1="-320" y2="-320" x1="512" />
            <rect width="64" x="512" y="-236" height="24" />
            <line x2="576" y1="-224" y2="-224" x1="512" />
            <rect width="64" x="512" y="-140" height="24" />
            <line x2="576" y1="-128" y2="-128" x1="512" />
            <rect width="64" x="512" y="-44" height="24" />
            <line x2="576" y1="-32" y2="-32" x1="512" />
        </blockdef>
        <blockdef name="dual_port_9k_bram">
            <timestamp>2016-2-4T19:41:42</timestamp>
            <rect width="512" x="32" y="32" height="608" />
            <line x2="32" y1="80" y2="80" style="linewidth:W" x1="0" />
            <line x2="32" y1="112" y2="112" style="linewidth:W" x1="0" />
            <line x2="32" y1="144" y2="144" x1="0" />
            <line x2="32" y1="208" y2="208" style="linewidth:W" x1="0" />
            <line x2="32" y1="272" y2="272" x1="0" />
            <line x2="32" y1="432" y2="432" style="linewidth:W" x1="0" />
            <line x2="32" y1="464" y2="464" style="linewidth:W" x1="0" />
            <line x2="32" y1="496" y2="496" x1="0" />
            <line x2="32" y1="560" y2="560" style="linewidth:W" x1="0" />
            <line x2="32" y1="624" y2="624" x1="0" />
            <line x2="544" y1="80" y2="80" style="linewidth:W" x1="576" />
            <line x2="544" y1="368" y2="368" style="linewidth:W" x1="576" />
        </blockdef>
        <blockdef name="deinterleave_samples_top">
            <timestamp>2015-12-28T14:56:39</timestamp>
            <rect width="464" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="592" y1="-288" y2="-288" x1="528" />
            <line x2="592" y1="-160" y2="-160" x1="528" />
            <rect width="64" x="528" y="-44" height="24" />
            <line x2="592" y1="-32" y2="-32" x1="528" />
        </blockdef>
        <blockdef name="fifo_32bit">
            <timestamp>2016-2-4T19:42:45</timestamp>
            <rect width="768" x="32" y="676" height="196" />
            <line x2="32" y1="688" y2="688" x1="0" />
            <line x2="32" y1="720" y2="720" x1="0" />
            <line x2="800" y1="784" y2="784" x1="832" />
            <line x2="800" y1="816" y2="816" x1="832" />
            <line x2="800" y1="848" y2="848" style="linewidth:W" x1="832" />
            <line x2="32" y1="784" y2="784" x1="0" />
            <line x2="32" y1="816" y2="816" x1="0" />
            <line x2="32" y1="848" y2="848" style="linewidth:W" x1="0" />
        </blockdef>
        <blockdef name="ifft">
            <timestamp>2016-2-4T19:39:32</timestamp>
            <rect width="864" x="32" y="32" height="608" />
            <line x2="32" y1="80" y2="80" style="linewidth:W" x1="0" />
            <line x2="32" y1="112" y2="112" x1="0" />
            <line x2="32" y1="144" y2="144" x1="0" />
            <line x2="32" y1="208" y2="208" style="linewidth:W" x1="0" />
            <line x2="32" y1="240" y2="240" x1="0" />
            <line x2="32" y1="272" y2="272" x1="0" />
            <line x2="32" y1="304" y2="304" x1="0" />
            <line x2="32" y1="400" y2="400" x1="0" />
            <line x2="32" y1="432" y2="432" x1="0" />
            <line x2="896" y1="80" y2="80" x1="928" />
            <line x2="896" y1="112" y2="112" x1="928" />
            <line x2="896" y1="144" y2="144" style="linewidth:W" x1="928" />
            <line x2="896" y1="208" y2="208" style="linewidth:W" x1="928" />
            <line x2="896" y1="240" y2="240" style="linewidth:W" x1="928" />
            <line x2="896" y1="272" y2="272" x1="928" />
            <line x2="896" y1="304" y2="304" x1="928" />
            <line x2="896" y1="336" y2="336" x1="928" />
            <line x2="896" y1="400" y2="400" x1="928" />
            <line x2="896" y1="432" y2="432" x1="928" />
            <line x2="896" y1="464" y2="464" x1="928" />
            <line x2="896" y1="496" y2="496" x1="928" />
            <line x2="896" y1="528" y2="528" x1="928" />
            <line x2="896" y1="560" y2="560" x1="928" />
            <line x2="896" y1="592" y2="592" x1="928" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="pre_ifft_reord_top">
            <timestamp>2016-2-1T11:53:35</timestamp>
            <rect width="496" x="64" y="-512" height="512" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="624" y1="-480" y2="-480" x1="560" />
            <line x2="624" y1="-400" y2="-400" x1="560" />
            <line x2="624" y1="-320" y2="-320" x1="560" />
            <rect width="64" x="560" y="-252" height="24" />
            <line x2="624" y1="-240" y2="-240" x1="560" />
            <rect width="64" x="560" y="-172" height="24" />
            <line x2="624" y1="-160" y2="-160" x1="560" />
            <rect width="64" x="560" y="-92" height="24" />
            <line x2="624" y1="-80" y2="-80" x1="560" />
        </blockdef>
        <block symbolname="convolution_top" name="XLXI_22">
            <blockpin signalname="XLXN_622" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_623" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_624(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_625(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_621" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_626" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_620(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_619(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="framemux_top" name="XLXI_25">
            <blockpin signalname="XLXN_667" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_585" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_586(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_587(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_673" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_674" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_675(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_676(0:0)" name="M_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_677(0:0)" name="M_AXIS_TDEST(0:0)" />
        </block>
        <block symbolname="timeinterleave_wrapper" name="XLXI_52">
            <blockpin signalname="XLXN_674" name="m_axis_tready" />
            <blockpin signalname="XLXN_680" name="s_axis_tvalid" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_610(7:0)" name="s_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_611(0:0)" name="s_axis_tlast(0:0)" />
            <blockpin signalname="XLXN_585" name="m_axis_tvalid" />
            <blockpin signalname="XLXN_613" name="s_axis_tready" />
            <blockpin signalname="XLXN_586(7:0)" name="m_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_587(0:0)" name="m_axis_tlast" />
            <blockpin signalname="sram_noe" name="sram_noe" />
            <blockpin signalname="sram_nwe" name="sram_nwe" />
            <blockpin signalname="sram_addr(16:0)" name="sram_addr(16:0)" />
            <blockpin signalname="sram_databus(7:0)" name="sram_databus_io(7:0)" />
        </block>
        <block symbolname="puncturing_top" name="XLXI_67">
            <blockpin signalname="XLXN_613" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_621" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_609(7:0)" name="packed_data_ext_V_Din_A(7:0)" />
            <blockpin signalname="XLXN_620(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_619(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_614" name="packed_data_ext_V_Clk_A" />
            <blockpin name="packed_data_ext_V_Rst_A" />
            <blockpin signalname="XLXN_604" name="packed_data_ext_V_EN_A" />
            <blockpin signalname="XLXN_680" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_622" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_605(0:0)" name="packed_data_ext_V_WEN_A(0:0)" />
            <blockpin signalname="puncturing_addr_bus(31:0)" name="packed_data_ext_V_Addr_A(31:0)" />
            <blockpin signalname="XLXN_608(7:0)" name="packed_data_ext_V_Dout_A(7:0)" />
            <blockpin signalname="XLXN_610(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_611(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="eti_parser_top" name="XLXI_75">
            <blockpin signalname="XLXN_631" name="M_AXIS_TREADY" />
            <blockpin signalname="in_tvalid" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_647(7:0)" name="stc_buff_V_Din_A(7:0)" />
            <blockpin signalname="in_tdata(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_637" name="stc_buff_V_Clk_A" />
            <blockpin name="stc_buff_V_Rst_A" />
            <blockpin signalname="XLXN_639" name="stc_buff_V_EN_A" />
            <blockpin signalname="XLXN_632" name="M_AXIS_TVALID" />
            <blockpin signalname="in_tready" name="S_AXIS_TREADY" />
            <blockpin signalname="aresetn_out" name="out_aresetn" />
            <blockpin signalname="XLXN_640(0:0)" name="stc_buff_V_WEN_A(0:0)" />
            <blockpin signalname="eti_parser_addr(31:0)" name="stc_buff_V_Addr_A(31:0)" />
            <blockpin signalname="XLXN_644(7:0)" name="stc_buff_V_Dout_A(7:0)" />
            <blockpin signalname="XLXN_645(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_646(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="prbs_top" name="XLXI_78">
            <blockpin signalname="XLXN_626" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_632" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_645(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_646(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_623" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_631" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_624(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_625(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="dqpsk_modulator_top" name="XLXI_79">
            <blockpin signalname="XLXN_672" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_668" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_669(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_670(0:0)" name="S_AXIS_TDEST(0:0)" />
            <blockpin signalname="XLXN_671(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_570" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_666" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_569(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_568(0:0)" name="M_AXIS_TDEST(0:0)" />
            <blockpin signalname="XLXN_567(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="map_interleave_top" name="XLXI_80">
            <blockpin signalname="XLXN_666" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_673" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_675(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_677(0:0)" name="S_AXIS_TDEST(0:0)" />
            <blockpin signalname="XLXN_676(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_668" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_667" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_669(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_670(0:0)" name="M_AXIS_TDEST(0:0)" />
            <blockpin signalname="XLXN_671(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
        <block symbolname="dual_port_9k_bram" name="XLXI_82">
            <blockpin signalname="eti_parser_addr(9:0)" name="addra(9:0)" />
            <blockpin signalname="XLXN_644(7:0)" name="dina(7:0)" />
            <blockpin signalname="XLXN_639" name="ena" />
            <blockpin signalname="XLXN_640(0:0)" name="wea(0:0)" />
            <blockpin signalname="XLXN_637" name="clka" />
            <blockpin signalname="puncturing_addr_bus(9:0)" name="addrb(9:0)" />
            <blockpin signalname="XLXN_608(7:0)" name="dinb(7:0)" />
            <blockpin signalname="XLXN_604" name="enb" />
            <blockpin signalname="XLXN_605(0:0)" name="web(0:0)" />
            <blockpin signalname="XLXN_614" name="clkb" />
            <blockpin signalname="XLXN_647(7:0)" name="douta(7:0)" />
            <blockpin signalname="XLXN_609(7:0)" name="doutb(7:0)" />
        </block>
        <block symbolname="deinterleave_samples_top" name="XLXI_83">
            <blockpin signalname="out_tready" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_745" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_742(31:0)" name="S_AXIS_TDATA(31:0)" />
            <blockpin signalname="out_tvalid" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_743" name="S_AXIS_TREADY" />
            <blockpin signalname="out_tdata(15:0)" name="M_AXIS_TDATA(15:0)" />
        </block>
        <block symbolname="fifo_32bit" name="XLXI_85">
            <blockpin signalname="aclk" name="s_aclk" />
            <blockpin signalname="aresetn_out" name="s_aresetn" />
            <blockpin signalname="XLXN_745" name="m_axis_tvalid" />
            <blockpin signalname="XLXN_743" name="m_axis_tready" />
            <blockpin signalname="XLXN_742(31:0)" name="m_axis_tdata(31:0)" />
            <blockpin signalname="XLXN_755" name="s_axis_tvalid" />
            <blockpin signalname="XLXN_756" name="s_axis_tready" />
            <blockpin signalname="XLXN_754(31:0)" name="s_axis_tdata(31:0)" />
        </block>
        <block symbolname="ifft" name="XLXI_86">
            <blockpin signalname="XLXN_758(39:0)" name="s_axis_config_tdata(39:0)" />
            <blockpin signalname="XLXN_552" name="s_axis_config_tvalid" />
            <blockpin signalname="XLXN_555" name="s_axis_config_tready" />
            <blockpin signalname="XLXN_557(31:0)" name="s_axis_data_tdata(31:0)" />
            <blockpin signalname="XLXN_551" name="s_axis_data_tvalid" />
            <blockpin signalname="XLXN_558(0:0)" name="s_axis_data_tlast" />
            <blockpin signalname="XLXN_554" name="s_axis_data_tready" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin name="m_axis_status_tvalid" />
            <blockpin signalname="XLXN_757" name="m_axis_status_tready" />
            <blockpin name="m_axis_status_tdata(7:0)" />
            <blockpin signalname="XLXN_754(31:0)" name="m_axis_data_tdata(31:0)" />
            <blockpin name="m_axis_data_tuser(7:0)" />
            <blockpin signalname="XLXN_755" name="m_axis_data_tvalid" />
            <blockpin name="m_axis_data_tlast" />
            <blockpin signalname="XLXN_756" name="m_axis_data_tready" />
            <blockpin name="event_frame_started" />
            <blockpin name="event_tlast_unexpected" />
            <blockpin name="event_tlast_missing" />
            <blockpin signalname="fft_overflow_err" name="event_fft_overflow" />
            <blockpin name="event_data_in_channel_halt" />
            <blockpin name="event_status_channel_halt" />
            <blockpin name="event_data_out_channel_halt" />
        </block>
        <block symbolname="constant" name="XLXI_87">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_757" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_88">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin name="O" />
        </block>
        <block symbolname="pre_ifft_reord_top" name="XLXI_89">
            <blockpin signalname="XLXN_554" name="M_AXIS_TREADY" />
            <blockpin signalname="XLXN_555" name="M_CONFIG_TREADY" />
            <blockpin signalname="XLXN_570" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_569(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="XLXN_568(0:0)" name="S_AXIS_TDEST(0:0)" />
            <blockpin signalname="XLXN_567(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_551" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_552" name="M_CONFIG_TVALID" />
            <blockpin signalname="XLXN_672" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_557(31:0)" name="M_AXIS_TDATA(31:0)" />
            <blockpin signalname="XLXN_558(0:0)" name="M_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_758(39:0)" name="M_CONFIG_TDATA(39:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="5440" height="3520">
        <branch name="in_tdata(7:0)">
            <wire x2="368" y1="448" y2="448" x1="208" />
            <wire x2="368" y1="448" y2="704" x1="368" />
            <wire x2="480" y1="704" y2="704" x1="368" />
        </branch>
        <branch name="in_tvalid">
            <wire x2="368" y1="256" y2="256" x1="144" />
            <wire x2="480" y1="192" y2="192" x1="368" />
            <wire x2="368" y1="192" y2="256" x1="368" />
        </branch>
        <iomarker fontsize="28" x="208" y="448" name="in_tdata(7:0)" orien="R180" />
        <iomarker fontsize="28" x="96" y="384" name="aclk" orien="R180" />
        <iomarker fontsize="28" x="144" y="256" name="in_tvalid" orien="R180" />
        <branch name="out_tvalid">
            <wire x2="5232" y1="2704" y2="2704" x1="4880" />
            <wire x2="5232" y1="2704" y2="3232" x1="5232" />
            <wire x2="5248" y1="3232" y2="3232" x1="5232" />
        </branch>
        <branch name="out_tready">
            <wire x2="4288" y1="2704" y2="2704" x1="4256" />
            <wire x2="4256" y1="2704" y2="3392" x1="4256" />
            <wire x2="5232" y1="3392" y2="3392" x1="4256" />
        </branch>
        <branch name="in_tready">
            <wire x2="240" y1="576" y2="576" x1="160" />
            <wire x2="240" y1="16" y2="576" x1="240" />
            <wire x2="1168" y1="16" y2="16" x1="240" />
            <wire x2="1168" y1="16" y2="320" x1="1168" />
            <wire x2="1168" y1="320" y2="320" x1="1104" />
        </branch>
        <iomarker fontsize="28" x="160" y="576" name="in_tready" orien="R180" />
        <branch name="sram_databus(7:0)">
            <wire x2="2896" y1="2144" y2="2144" x1="2816" />
            <wire x2="2896" y1="1360" y2="2144" x1="2896" />
            <wire x2="5088" y1="1360" y2="1360" x1="2896" />
        </branch>
        <branch name="sram_noe">
            <wire x2="2848" y1="1952" y2="1952" x1="2816" />
            <wire x2="2848" y1="1168" y2="1952" x1="2848" />
            <wire x2="5104" y1="1168" y2="1168" x1="2848" />
        </branch>
        <branch name="sram_nwe">
            <wire x2="2864" y1="2016" y2="2016" x1="2816" />
            <wire x2="2864" y1="1232" y2="2016" x1="2864" />
            <wire x2="5104" y1="1232" y2="1232" x1="2864" />
        </branch>
        <branch name="sram_addr(16:0)">
            <wire x2="2880" y1="2080" y2="2080" x1="2816" />
            <wire x2="2880" y1="1296" y2="2080" x1="2880" />
            <wire x2="5104" y1="1296" y2="1296" x1="2880" />
        </branch>
        <branch name="out_tdata(15:0)">
            <wire x2="5168" y1="2960" y2="2960" x1="4880" />
            <wire x2="5168" y1="2960" y2="3312" x1="5168" />
            <wire x2="5184" y1="3312" y2="3312" x1="5168" />
        </branch>
        <branch name="aclk">
            <wire x2="64" y1="800" y2="1808" x1="64" />
            <wire x2="64" y1="1808" y2="2208" x1="64" />
            <wire x2="64" y1="2208" y2="3488" x1="64" />
            <wire x2="368" y1="3488" y2="3488" x1="64" />
            <wire x2="1696" y1="3488" y2="3488" x1="368" />
            <wire x2="3200" y1="3488" y2="3488" x1="1696" />
            <wire x2="3616" y1="3488" y2="3488" x1="3200" />
            <wire x2="2048" y1="2208" y2="2208" x1="64" />
            <wire x2="2928" y1="2208" y2="2208" x1="2048" />
            <wire x2="3680" y1="2208" y2="2208" x1="2928" />
            <wire x2="4448" y1="2208" y2="2208" x1="3680" />
            <wire x2="336" y1="1808" y2="1808" x1="64" />
            <wire x2="304" y1="800" y2="800" x1="64" />
            <wire x2="2704" y1="800" y2="800" x1="304" />
            <wire x2="304" y1="384" y2="384" x1="96" />
            <wire x2="304" y1="384" y2="800" x1="304" />
            <wire x2="416" y1="384" y2="384" x1="304" />
            <wire x2="416" y1="384" y2="448" x1="416" />
            <wire x2="480" y1="448" y2="448" x1="416" />
            <wire x2="368" y1="2912" y2="3488" x1="368" />
            <wire x2="688" y1="2912" y2="2912" x1="368" />
            <wire x2="1760" y1="2960" y2="2960" x1="1696" />
            <wire x2="1696" y1="2960" y2="3488" x1="1696" />
            <wire x2="2272" y1="1936" y2="1936" x1="2048" />
            <wire x2="2048" y1="1936" y2="2208" x1="2048" />
            <wire x2="2864" y1="400" y2="400" x1="2704" />
            <wire x2="2704" y1="400" y2="688" x1="2704" />
            <wire x2="2704" y1="688" y2="800" x1="2704" />
            <wire x2="3552" y1="688" y2="688" x1="2704" />
            <wire x2="3008" y1="1872" y2="1872" x1="2928" />
            <wire x2="2928" y1="1872" y2="2208" x1="2928" />
            <wire x2="3264" y1="2544" y2="2544" x1="3200" />
            <wire x2="3200" y1="2544" y2="3488" x1="3200" />
            <wire x2="3664" y1="400" y2="400" x1="3552" />
            <wire x2="3552" y1="400" y2="688" x1="3552" />
            <wire x2="3616" y1="2896" y2="3488" x1="3616" />
            <wire x2="4288" y1="2896" y2="2896" x1="3616" />
            <wire x2="3760" y1="1808" y2="1808" x1="3680" />
            <wire x2="3680" y1="1808" y2="2208" x1="3680" />
            <wire x2="4448" y1="1808" y2="2208" x1="4448" />
            <wire x2="4528" y1="1808" y2="1808" x1="4448" />
        </branch>
        <branch name="XLXN_551">
            <wire x2="1536" y1="2656" y2="2656" x1="1312" />
            <wire x2="1536" y1="2656" y2="2800" x1="1536" />
            <wire x2="1760" y1="2800" y2="2800" x1="1536" />
        </branch>
        <branch name="XLXN_552">
            <wire x2="1520" y1="2736" y2="2736" x1="1312" />
            <wire x2="1520" y1="2672" y2="2736" x1="1520" />
            <wire x2="1760" y1="2672" y2="2672" x1="1520" />
        </branch>
        <branch name="XLXN_554">
            <wire x2="640" y1="2544" y2="2656" x1="640" />
            <wire x2="688" y1="2656" y2="2656" x1="640" />
            <wire x2="1696" y1="2544" y2="2544" x1="640" />
            <wire x2="1696" y1="2544" y2="2864" x1="1696" />
            <wire x2="1760" y1="2864" y2="2864" x1="1696" />
        </branch>
        <branch name="XLXN_555">
            <wire x2="624" y1="2512" y2="2720" x1="624" />
            <wire x2="688" y1="2720" y2="2720" x1="624" />
            <wire x2="1712" y1="2512" y2="2512" x1="624" />
            <wire x2="1712" y1="2512" y2="2704" x1="1712" />
            <wire x2="1760" y1="2704" y2="2704" x1="1712" />
        </branch>
        <branch name="XLXN_557(31:0)">
            <wire x2="1520" y1="2896" y2="2896" x1="1312" />
            <wire x2="1520" y1="2768" y2="2896" x1="1520" />
            <wire x2="1760" y1="2768" y2="2768" x1="1520" />
        </branch>
        <branch name="XLXN_558(0:0)">
            <wire x2="1536" y1="2976" y2="2976" x1="1312" />
            <wire x2="1536" y1="2832" y2="2976" x1="1536" />
            <wire x2="1760" y1="2832" y2="2832" x1="1536" />
        </branch>
        <branch name="XLXN_567(0:0)">
            <wire x2="528" y1="2368" y2="3104" x1="528" />
            <wire x2="688" y1="3104" y2="3104" x1="528" />
            <wire x2="5152" y1="2368" y2="2368" x1="528" />
            <wire x2="5152" y1="2000" y2="2000" x1="5104" />
            <wire x2="5152" y1="2000" y2="2368" x1="5152" />
        </branch>
        <branch name="XLXN_568(0:0)">
            <wire x2="544" y1="2384" y2="3040" x1="544" />
            <wire x2="688" y1="3040" y2="3040" x1="544" />
            <wire x2="5168" y1="2384" y2="2384" x1="544" />
            <wire x2="5168" y1="1904" y2="1904" x1="5104" />
            <wire x2="5168" y1="1904" y2="2384" x1="5168" />
        </branch>
        <branch name="XLXN_569(7:0)">
            <wire x2="560" y1="2400" y2="2976" x1="560" />
            <wire x2="688" y1="2976" y2="2976" x1="560" />
            <wire x2="5184" y1="2400" y2="2400" x1="560" />
            <wire x2="5184" y1="1808" y2="1808" x1="5104" />
            <wire x2="5184" y1="1808" y2="2400" x1="5184" />
        </branch>
        <branch name="XLXN_570">
            <wire x2="576" y1="2496" y2="2784" x1="576" />
            <wire x2="688" y1="2784" y2="2784" x1="576" />
            <wire x2="5200" y1="2496" y2="2496" x1="576" />
            <wire x2="5200" y1="1616" y2="1616" x1="5104" />
            <wire x2="5200" y1="1616" y2="2496" x1="5200" />
        </branch>
        <branch name="XLXN_586(7:0)">
            <wire x2="2912" y1="1824" y2="1824" x1="2816" />
            <wire x2="2912" y1="1824" y2="1936" x1="2912" />
            <wire x2="3008" y1="1936" y2="1936" x1="2912" />
        </branch>
        <branch name="XLXN_587(0:0)">
            <wire x2="2832" y1="1888" y2="1888" x1="2816" />
            <wire x2="2832" y1="1888" y2="2000" x1="2832" />
            <wire x2="3008" y1="2000" y2="2000" x1="2832" />
        </branch>
        <iomarker fontsize="28" x="5088" y="1360" name="sram_databus(7:0)" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1296" name="sram_addr(16:0)" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1232" name="sram_nwe" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1168" name="sram_noe" orien="R0" />
        <instance x="336" y="2128" name="XLXI_67" orien="R0">
        </instance>
        <branch name="XLXN_604">
            <wire x2="1296" y1="1648" y2="1648" x1="1136" />
            <wire x2="1296" y1="1392" y2="1648" x1="1296" />
            <wire x2="1472" y1="1392" y2="1392" x1="1296" />
        </branch>
        <branch name="puncturing_addr_bus(31:0)">
            <wire x2="1216" y1="1904" y2="1904" x1="1136" />
            <wire x2="1216" y1="1328" y2="1904" x1="1216" />
        </branch>
        <branch name="puncturing_addr_bus(9:0)">
            <wire x2="1472" y1="1328" y2="1328" x1="1312" />
        </branch>
        <branch name="XLXN_608(7:0)">
            <wire x2="1312" y1="1968" y2="1968" x1="1136" />
            <wire x2="1312" y1="1360" y2="1968" x1="1312" />
            <wire x2="1472" y1="1360" y2="1360" x1="1312" />
        </branch>
        <branch name="XLXN_609(7:0)">
            <wire x2="256" y1="1904" y2="2144" x1="256" />
            <wire x2="2128" y1="2144" y2="2144" x1="256" />
            <wire x2="336" y1="1904" y2="1904" x1="256" />
            <wire x2="2128" y1="1264" y2="1264" x1="2048" />
            <wire x2="2128" y1="1264" y2="2144" x1="2128" />
        </branch>
        <branch name="XLXN_610(7:0)">
            <wire x2="1152" y1="2032" y2="2032" x1="1136" />
            <wire x2="2272" y1="2016" y2="2016" x1="1152" />
            <wire x2="1152" y1="2016" y2="2032" x1="1152" />
        </branch>
        <branch name="XLXN_611(0:0)">
            <wire x2="2272" y1="2096" y2="2096" x1="1136" />
        </branch>
        <branch name="XLXN_613">
            <wire x2="304" y1="896" y2="1520" x1="304" />
            <wire x2="336" y1="1520" y2="1520" x1="304" />
            <wire x2="2928" y1="896" y2="896" x1="304" />
            <wire x2="2928" y1="896" y2="1760" x1="2928" />
            <wire x2="2928" y1="1760" y2="1760" x1="2816" />
        </branch>
        <branch name="XLXN_605(0:0)">
            <wire x2="1280" y1="1840" y2="1840" x1="1136" />
            <wire x2="1280" y1="1456" y2="1840" x1="1280" />
            <wire x2="1472" y1="1456" y2="1456" x1="1280" />
        </branch>
        <branch name="XLXN_614">
            <wire x2="1472" y1="1520" y2="1520" x1="1136" />
        </branch>
        <bustap x2="1312" y1="1328" y2="1328" x1="1216" />
        <instance x="3664" y="560" name="XLXI_22" orien="R0">
        </instance>
        <branch name="XLXN_619(0:0)">
            <wire x2="272" y1="864" y2="2096" x1="272" />
            <wire x2="336" y1="2096" y2="2096" x1="272" />
            <wire x2="4304" y1="864" y2="864" x1="272" />
            <wire x2="4304" y1="496" y2="496" x1="4224" />
            <wire x2="4304" y1="496" y2="864" x1="4304" />
        </branch>
        <branch name="XLXN_620(7:0)">
            <wire x2="288" y1="880" y2="2000" x1="288" />
            <wire x2="336" y1="2000" y2="2000" x1="288" />
            <wire x2="4288" y1="880" y2="880" x1="288" />
            <wire x2="4288" y1="400" y2="400" x1="4224" />
            <wire x2="4288" y1="400" y2="880" x1="4288" />
        </branch>
        <branch name="XLXN_621">
            <wire x2="320" y1="848" y2="1616" x1="320" />
            <wire x2="336" y1="1616" y2="1616" x1="320" />
            <wire x2="4272" y1="848" y2="848" x1="320" />
            <wire x2="4272" y1="208" y2="208" x1="4224" />
            <wire x2="4272" y1="208" y2="848" x1="4272" />
        </branch>
        <branch name="XLXN_622">
            <wire x2="2160" y1="1776" y2="1776" x1="1136" />
            <wire x2="2160" y1="832" y2="1776" x1="2160" />
            <wire x2="3584" y1="832" y2="832" x1="2160" />
            <wire x2="3664" y1="208" y2="208" x1="3584" />
            <wire x2="3584" y1="208" y2="832" x1="3584" />
        </branch>
        <branch name="XLXN_623">
            <wire x2="3536" y1="208" y2="208" x1="3424" />
            <wire x2="3536" y1="208" y2="272" x1="3536" />
            <wire x2="3664" y1="272" y2="272" x1="3536" />
        </branch>
        <branch name="XLXN_624(7:0)">
            <wire x2="3520" y1="400" y2="400" x1="3424" />
            <wire x2="3520" y1="400" y2="464" x1="3520" />
            <wire x2="3664" y1="464" y2="464" x1="3520" />
        </branch>
        <branch name="XLXN_625(0:0)">
            <wire x2="3520" y1="496" y2="496" x1="3424" />
            <wire x2="3520" y1="496" y2="528" x1="3520" />
            <wire x2="3664" y1="528" y2="528" x1="3520" />
        </branch>
        <branch name="XLXN_626">
            <wire x2="2784" y1="112" y2="208" x1="2784" />
            <wire x2="2864" y1="208" y2="208" x1="2784" />
            <wire x2="4288" y1="112" y2="112" x1="2784" />
            <wire x2="4288" y1="112" y2="304" x1="4288" />
            <wire x2="4288" y1="304" y2="304" x1="4224" />
        </branch>
        <instance x="480" y="736" name="XLXI_75" orien="R0">
        </instance>
        <branch name="aresetn_out">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="96" y="784" type="branch" />
            <wire x2="96" y1="784" y2="1712" x1="96" />
            <wire x2="96" y1="1712" y2="2256" x1="96" />
            <wire x2="96" y1="2256" y2="3472" x1="96" />
            <wire x2="352" y1="3472" y2="3472" x1="96" />
            <wire x2="1728" y1="3472" y2="3472" x1="352" />
            <wire x2="3216" y1="3472" y2="3472" x1="1728" />
            <wire x2="4352" y1="3472" y2="3472" x1="3216" />
            <wire x2="5232" y1="3472" y2="3472" x1="4352" />
            <wire x2="2016" y1="2256" y2="2256" x1="96" />
            <wire x2="2944" y1="2256" y2="2256" x1="2016" />
            <wire x2="3696" y1="2256" y2="2256" x1="2944" />
            <wire x2="4384" y1="2256" y2="2256" x1="3696" />
            <wire x2="336" y1="1712" y2="1712" x1="96" />
            <wire x2="2688" y1="784" y2="784" x1="96" />
            <wire x2="3536" y1="784" y2="784" x1="2688" />
            <wire x2="688" y1="2848" y2="2848" x1="352" />
            <wire x2="352" y1="2848" y2="3472" x1="352" />
            <wire x2="1648" y1="384" y2="384" x1="1104" />
            <wire x2="1648" y1="384" y2="416" x1="1648" />
            <wire x2="2688" y1="416" y2="416" x1="1648" />
            <wire x2="2688" y1="416" y2="784" x1="2688" />
            <wire x2="1760" y1="2992" y2="2992" x1="1728" />
            <wire x2="1728" y1="2992" y2="3472" x1="1728" />
            <wire x2="2272" y1="1856" y2="1856" x1="2016" />
            <wire x2="2016" y1="1856" y2="2256" x1="2016" />
            <wire x2="2864" y1="336" y2="336" x1="2688" />
            <wire x2="2688" y1="336" y2="416" x1="2688" />
            <wire x2="2944" y1="1808" y2="2256" x1="2944" />
            <wire x2="3008" y1="1808" y2="1808" x1="2944" />
            <wire x2="3216" y1="2576" y2="3472" x1="3216" />
            <wire x2="3264" y1="2576" y2="2576" x1="3216" />
            <wire x2="3664" y1="336" y2="336" x1="3536" />
            <wire x2="3536" y1="336" y2="784" x1="3536" />
            <wire x2="3760" y1="1744" y2="1744" x1="3696" />
            <wire x2="3696" y1="1744" y2="2256" x1="3696" />
            <wire x2="4288" y1="2832" y2="2832" x1="4224" />
            <wire x2="4224" y1="2832" y2="3056" x1="4224" />
            <wire x2="4352" y1="3056" y2="3056" x1="4224" />
            <wire x2="4352" y1="3056" y2="3472" x1="4352" />
            <wire x2="4384" y1="1744" y2="2256" x1="4384" />
            <wire x2="4528" y1="1744" y2="1744" x1="4384" />
        </branch>
        <branch name="XLXN_631">
            <wire x2="480" y1="64" y2="64" x1="432" />
            <wire x2="432" y1="64" y2="752" x1="432" />
            <wire x2="3504" y1="752" y2="752" x1="432" />
            <wire x2="3504" y1="304" y2="304" x1="3424" />
            <wire x2="3504" y1="304" y2="752" x1="3504" />
        </branch>
        <branch name="XLXN_632">
            <wire x2="1984" y1="256" y2="256" x1="1104" />
            <wire x2="1984" y1="256" y2="272" x1="1984" />
            <wire x2="2864" y1="272" y2="272" x1="1984" />
        </branch>
        <branch name="aresetn">
            <wire x2="480" y1="320" y2="320" x1="144" />
        </branch>
        <iomarker fontsize="28" x="144" y="320" name="aresetn" orien="R180" />
        <instance x="2864" y="560" name="XLXI_78" orien="R0">
        </instance>
        <branch name="XLXN_637">
            <wire x2="1280" y1="64" y2="64" x1="1104" />
            <wire x2="1280" y1="64" y2="1168" x1="1280" />
            <wire x2="1472" y1="1168" y2="1168" x1="1280" />
        </branch>
        <branch name="XLXN_639">
            <wire x2="1248" y1="192" y2="192" x1="1104" />
            <wire x2="1248" y1="192" y2="1040" x1="1248" />
            <wire x2="1472" y1="1040" y2="1040" x1="1248" />
        </branch>
        <branch name="XLXN_640(0:0)">
            <wire x2="1232" y1="448" y2="448" x1="1104" />
            <wire x2="1232" y1="448" y2="1104" x1="1232" />
            <wire x2="1472" y1="1104" y2="1104" x1="1232" />
        </branch>
        <branch name="eti_parser_addr(31:0)">
            <wire x2="1328" y1="512" y2="512" x1="1104" />
            <wire x2="1328" y1="512" y2="976" x1="1328" />
        </branch>
        <bustap x2="1424" y1="976" y2="976" x1="1328" />
        <branch name="eti_parser_addr(9:0)">
            <wire x2="1472" y1="976" y2="976" x1="1424" />
        </branch>
        <branch name="XLXN_644(7:0)">
            <wire x2="1296" y1="576" y2="576" x1="1104" />
            <wire x2="1296" y1="576" y2="1008" x1="1296" />
            <wire x2="1472" y1="1008" y2="1008" x1="1296" />
        </branch>
        <branch name="XLXN_645(7:0)">
            <wire x2="1984" y1="640" y2="640" x1="1104" />
            <wire x2="1984" y1="464" y2="640" x1="1984" />
            <wire x2="2864" y1="464" y2="464" x1="1984" />
        </branch>
        <branch name="XLXN_646(0:0)">
            <wire x2="2000" y1="704" y2="704" x1="1104" />
            <wire x2="2000" y1="528" y2="704" x1="2000" />
            <wire x2="2864" y1="528" y2="528" x1="2000" />
        </branch>
        <branch name="XLXN_647(7:0)">
            <wire x2="480" y1="576" y2="576" x1="400" />
            <wire x2="400" y1="576" y2="768" x1="400" />
            <wire x2="2112" y1="768" y2="768" x1="400" />
            <wire x2="2112" y1="768" y2="976" x1="2112" />
            <wire x2="2112" y1="976" y2="976" x1="2048" />
        </branch>
        <iomarker fontsize="28" x="5232" y="3472" name="aresetn_out" orien="R0" />
        <instance x="2272" y="2176" name="XLXI_52" orien="R0">
        </instance>
        <instance x="3008" y="2032" name="XLXI_25" orien="R0">
        </instance>
        <branch name="XLXN_585">
            <wire x2="2832" y1="1696" y2="1696" x1="2816" />
            <wire x2="2832" y1="1696" y2="1744" x1="2832" />
            <wire x2="3008" y1="1744" y2="1744" x1="2832" />
        </branch>
        <instance x="4528" y="2032" name="XLXI_79" orien="R0">
        </instance>
        <instance x="3760" y="2032" name="XLXI_80" orien="R0">
        </instance>
        <branch name="XLXN_666">
            <wire x2="5136" y1="1488" y2="1488" x1="3680" />
            <wire x2="5136" y1="1488" y2="1712" x1="5136" />
            <wire x2="3680" y1="1488" y2="1616" x1="3680" />
            <wire x2="3760" y1="1616" y2="1616" x1="3680" />
            <wire x2="5136" y1="1712" y2="1712" x1="5104" />
        </branch>
        <branch name="XLXN_667">
            <wire x2="2944" y1="1504" y2="1680" x1="2944" />
            <wire x2="3008" y1="1680" y2="1680" x1="2944" />
            <wire x2="4400" y1="1504" y2="1504" x1="2944" />
            <wire x2="4400" y1="1504" y2="1712" x1="4400" />
            <wire x2="4400" y1="1712" y2="1712" x1="4336" />
        </branch>
        <branch name="XLXN_668">
            <wire x2="4432" y1="1616" y2="1616" x1="4336" />
            <wire x2="4432" y1="1616" y2="1680" x1="4432" />
            <wire x2="4528" y1="1680" y2="1680" x1="4432" />
        </branch>
        <branch name="XLXN_669(7:0)">
            <wire x2="4432" y1="1808" y2="1808" x1="4336" />
            <wire x2="4432" y1="1808" y2="1872" x1="4432" />
            <wire x2="4528" y1="1872" y2="1872" x1="4432" />
        </branch>
        <branch name="XLXN_670(0:0)">
            <wire x2="4432" y1="1904" y2="1904" x1="4336" />
            <wire x2="4432" y1="1904" y2="1936" x1="4432" />
            <wire x2="4528" y1="1936" y2="1936" x1="4432" />
        </branch>
        <branch name="XLXN_671(0:0)">
            <wire x2="4528" y1="2000" y2="2000" x1="4336" />
        </branch>
        <branch name="XLXN_672">
            <wire x2="1392" y1="2816" y2="2816" x1="1312" />
            <wire x2="1392" y1="2352" y2="2816" x1="1392" />
            <wire x2="4512" y1="2352" y2="2352" x1="1392" />
            <wire x2="4512" y1="1616" y2="2352" x1="4512" />
            <wire x2="4528" y1="1616" y2="1616" x1="4512" />
        </branch>
        <branch name="XLXN_673">
            <wire x2="3760" y1="1680" y2="1680" x1="3584" />
        </branch>
        <branch name="XLXN_674">
            <wire x2="2192" y1="1568" y2="1696" x1="2192" />
            <wire x2="2272" y1="1696" y2="1696" x1="2192" />
            <wire x2="3648" y1="1568" y2="1568" x1="2192" />
            <wire x2="3648" y1="1568" y2="1760" x1="3648" />
            <wire x2="3648" y1="1760" y2="1760" x1="3584" />
        </branch>
        <branch name="XLXN_675(7:0)">
            <wire x2="3664" y1="1840" y2="1840" x1="3584" />
            <wire x2="3664" y1="1840" y2="1872" x1="3664" />
            <wire x2="3760" y1="1872" y2="1872" x1="3664" />
        </branch>
        <branch name="XLXN_676(0:0)">
            <wire x2="3664" y1="1920" y2="1920" x1="3584" />
            <wire x2="3664" y1="1920" y2="2000" x1="3664" />
            <wire x2="3760" y1="2000" y2="2000" x1="3664" />
        </branch>
        <branch name="XLXN_677(0:0)">
            <wire x2="3648" y1="2000" y2="2000" x1="3584" />
            <wire x2="3648" y1="1936" y2="2000" x1="3648" />
            <wire x2="3760" y1="1936" y2="1936" x1="3648" />
        </branch>
        <branch name="XLXN_680">
            <wire x2="2224" y1="1712" y2="1712" x1="1136" />
            <wire x2="2224" y1="1712" y2="1776" x1="2224" />
            <wire x2="2272" y1="1776" y2="1776" x1="2224" />
        </branch>
        <instance x="1472" y="896" name="XLXI_82" orien="R0">
        </instance>
        <iomarker fontsize="28" x="5232" y="3392" name="out_tready" orien="R0" />
        <iomarker fontsize="28" x="5184" y="3312" name="out_tdata(15:0)" orien="R0" />
        <iomarker fontsize="28" x="5248" y="3232" name="out_tvalid" orien="R0" />
        <instance x="4288" y="2992" name="XLXI_83" orien="R0">
        </instance>
        <branch name="XLXN_742(31:0)">
            <wire x2="4160" y1="2704" y2="2704" x1="4096" />
            <wire x2="4160" y1="2704" y2="2784" x1="4160" />
            <wire x2="4160" y1="2784" y2="2784" x1="4096" />
            <wire x2="4096" y1="2784" y2="2960" x1="4096" />
            <wire x2="4288" y1="2960" y2="2960" x1="4096" />
        </branch>
        <branch name="XLXN_745">
            <wire x2="4272" y1="2640" y2="2640" x1="4096" />
            <wire x2="4272" y1="2640" y2="2768" x1="4272" />
            <wire x2="4288" y1="2768" y2="2768" x1="4272" />
        </branch>
        <instance x="3264" y="1856" name="XLXI_85" orien="R0">
        </instance>
        <branch name="XLXN_743">
            <wire x2="4160" y1="2672" y2="2672" x1="4096" />
            <wire x2="4160" y1="2608" y2="2672" x1="4160" />
            <wire x2="4896" y1="2608" y2="2608" x1="4160" />
            <wire x2="4896" y1="2608" y2="2832" x1="4896" />
            <wire x2="4896" y1="2832" y2="2832" x1="4880" />
        </branch>
        <instance x="1760" y="2560" name="XLXI_86" orien="R0">
        </instance>
        <branch name="XLXN_754(31:0)">
            <wire x2="2976" y1="2768" y2="2768" x1="2688" />
            <wire x2="2976" y1="2704" y2="2768" x1="2976" />
            <wire x2="3264" y1="2704" y2="2704" x1="2976" />
        </branch>
        <branch name="XLXN_755">
            <wire x2="2960" y1="2832" y2="2832" x1="2688" />
            <wire x2="2960" y1="2640" y2="2832" x1="2960" />
            <wire x2="3264" y1="2640" y2="2640" x1="2960" />
        </branch>
        <branch name="XLXN_756">
            <wire x2="2944" y1="2896" y2="2896" x1="2688" />
            <wire x2="2944" y1="2672" y2="2896" x1="2944" />
            <wire x2="3264" y1="2672" y2="2672" x1="2944" />
        </branch>
        <instance x="2544" y="2512" name="XLXI_87" orien="R0">
        </instance>
        <branch name="XLXN_757">
            <wire x2="2704" y1="2544" y2="2544" x1="2688" />
            <wire x2="2704" y1="2544" y2="2672" x1="2704" />
            <wire x2="2704" y1="2672" y2="2672" x1="2688" />
        </branch>
        <branch name="fft_overflow_err">
            <wire x2="2160" y1="3216" y2="3280" x1="2160" />
            <wire x2="2432" y1="3280" y2="3280" x1="2160" />
            <wire x2="2768" y1="3216" y2="3216" x1="2160" />
            <wire x2="2768" y1="3056" y2="3056" x1="2688" />
            <wire x2="2768" y1="3056" y2="3216" x1="2768" />
        </branch>
        <iomarker fontsize="28" x="2432" y="3280" name="fft_overflow_err" orien="R0" />
        <instance x="1920" y="3248" name="XLXI_88" orien="R0">
        </instance>
        <instance x="688" y="3136" name="XLXI_89" orien="R0">
        </instance>
        <branch name="XLXN_758(39:0)">
            <wire x2="1504" y1="3056" y2="3056" x1="1312" />
            <wire x2="1504" y1="2640" y2="3056" x1="1504" />
            <wire x2="1760" y1="2640" y2="2640" x1="1504" />
        </branch>
    </sheet>
</drawing>