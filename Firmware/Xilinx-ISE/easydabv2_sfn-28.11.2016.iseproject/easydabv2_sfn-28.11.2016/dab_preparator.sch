<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="in_tdata(7:0)" />
        <signal name="in_empty_n" />
        <signal name="in_read" />
        <signal name="out_tready" />
        <signal name="out_tvalid" />
        <signal name="sram_databus(7:0)" />
        <signal name="sram_noe" />
        <signal name="sram_nwe" />
        <signal name="sram_addr(16:0)" />
        <signal name="aresetn" />
        <signal name="fft_overflow_err" />
        <signal name="XLXN_796(47:0)" />
        <signal name="out_tdata(35:0)" />
        <signal name="m_tist_write" />
        <signal name="m_tist_tdata(7:0)" />
        <signal name="m_tist_full_n" />
        <signal name="aresetn_out" />
        <signal name="bram0_addr(9:0)" />
        <signal name="bram1_addr(9:0)" />
        <signal name="bram1_addr(31:0)" />
        <signal name="bram0_addr(31:0)" />
        <signal name="bus_overflow" />
        <signal name="XLXN_987" />
        <signal name="aclk" />
        <signal name="XLXN_1112(39:0)" />
        <signal name="XLXN_1122" />
        <signal name="XLXN_1126" />
        <signal name="XLXN_1127(31:0)" />
        <signal name="XLXN_1128(0:0)" />
        <signal name="XLXN_1129" />
        <signal name="XLXN_1130" />
        <signal name="XLXN_1131" />
        <signal name="XLXN_1132(8:0)" />
        <signal name="XLXN_1133" />
        <signal name="XLXN_1157" />
        <signal name="XLXN_1158" />
        <signal name="XLXN_1159(8:0)" />
        <signal name="XLXN_1160" />
        <signal name="XLXN_1161(7:0)" />
        <signal name="XLXN_1162(7:0)" />
        <signal name="XLXN_1175(8:0)" />
        <signal name="XLXN_1177" />
        <signal name="XLXN_1178" />
        <signal name="XLXN_1179" />
        <signal name="XLXN_1180(7:0)" />
        <signal name="XLXN_1181(0:0)" />
        <signal name="XLXN_1182" />
        <signal name="XLXN_1183" />
        <signal name="XLXN_1184" />
        <signal name="XLXN_1185" />
        <signal name="XLXN_1186(0:0)" />
        <signal name="XLXN_1187(7:0)" />
        <signal name="XLXN_1188(7:0)" />
        <signal name="XLXN_1190(7:0)" />
        <signal name="XLXN_1192" />
        <signal name="XLXN_1193" />
        <signal name="XLXN_1194(8:0)" />
        <signal name="XLXN_1195" />
        <signal name="XLXN_1205" />
        <signal name="XLXN_1212" />
        <signal name="XLXN_1214(31:0)" />
        <signal name="XLXN_1215" />
        <signal name="XLXN_1216" />
        <signal name="XLXN_1221(31:0)" />
        <signal name="XLXN_1222" />
        <signal name="XLXN_1223" />
        <signal name="XLXN_1224" />
        <signal name="tii_cfg(12:0)" />
        <port polarity="Input" name="in_tdata(7:0)" />
        <port polarity="Input" name="in_empty_n" />
        <port polarity="Output" name="in_read" />
        <port polarity="Input" name="out_tready" />
        <port polarity="Output" name="out_tvalid" />
        <port polarity="BiDirectional" name="sram_databus(7:0)" />
        <port polarity="Output" name="sram_noe" />
        <port polarity="Output" name="sram_nwe" />
        <port polarity="Output" name="sram_addr(16:0)" />
        <port polarity="Input" name="aresetn" />
        <port polarity="Output" name="fft_overflow_err" />
        <port polarity="Output" name="out_tdata(35:0)" />
        <port polarity="Output" name="m_tist_write" />
        <port polarity="Output" name="m_tist_tdata(7:0)" />
        <port polarity="Input" name="m_tist_full_n" />
        <port polarity="Output" name="aresetn_out" />
        <port polarity="Output" name="bus_overflow" />
        <port polarity="Input" name="aclk" />
        <port polarity="Input" name="tii_cfg(12:0)" />
        <blockdef name="iobuf8">
            <timestamp>2016-9-5T8:57:3</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-108" height="24" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="buf">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="0" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-64" y2="0" x1="64" />
        </blockdef>
        <blockdef name="dual_port_9k_bram">
            <timestamp>2016-9-7T11:22:31</timestamp>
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
            <rect width="512" x="32" y="32" height="600" />
        </blockdef>
        <blockdef name="bus_20b18_to_16">
            <timestamp>2016-9-8T8:24:54</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="and2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <arc ex="144" ey="-144" sx="144" sy="-48" r="48" cx="144" cy="-96" />
            <line x2="64" y1="-48" y2="-48" x1="144" />
            <line x2="144" y1="-144" y2="-144" x1="64" />
            <line x2="64" y1="-48" y2="-144" x1="64" />
        </blockdef>
        <blockdef name="self_reset">
            <timestamp>2016-10-5T10:34:57</timestamp>
            <rect width="256" x="64" y="-192" height="192" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
        </blockdef>
        <blockdef name="ifft">
            <timestamp>2016-9-8T21:28:14</timestamp>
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
        <blockdef name="constFFT">
            <timestamp>2016-8-15T15:42:35</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="fifo_ti2dp">
            <timestamp>2016-5-18T13:42:10</timestamp>
            <rect width="256" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="inv">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="160" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="64" y1="0" y2="-64" x1="64" />
            <circle r="16" cx="144" cy="-32" />
        </blockdef>
        <blockdef name="timeinterleave_top">
            <timestamp>2016-5-18T14:43:45</timestamp>
            <rect width="496" x="64" y="-512" height="512" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-400" y2="-400" x1="64" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <line x2="0" y1="-240" y2="-240" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-92" height="24" />
            <line x2="0" y1="-80" y2="-80" x1="64" />
            <line x2="624" y1="-480" y2="-480" x1="560" />
            <line x2="624" y1="-416" y2="-416" x1="560" />
            <line x2="624" y1="-352" y2="-352" x1="560" />
            <line x2="624" y1="-288" y2="-288" x1="560" />
            <line x2="624" y1="-224" y2="-224" x1="560" />
            <rect width="64" x="560" y="-172" height="24" />
            <line x2="624" y1="-160" y2="-160" x1="560" />
            <rect width="64" x="560" y="-108" height="24" />
            <line x2="624" y1="-96" y2="-96" x1="560" />
            <rect width="64" x="560" y="-44" height="24" />
            <line x2="624" y1="-32" y2="-32" x1="560" />
        </blockdef>
        <blockdef name="dab_bytework_top">
            <timestamp>2016-5-18T15:1:9</timestamp>
            <rect width="464" x="64" y="-1152" height="1152" />
            <line x2="0" y1="-1120" y2="-1120" x1="64" />
            <line x2="0" y1="-976" y2="-976" x1="64" />
            <line x2="0" y1="-832" y2="-832" x1="64" />
            <line x2="0" y1="-688" y2="-688" x1="64" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <rect width="64" x="0" y="-412" height="24" />
            <line x2="0" y1="-400" y2="-400" x1="64" />
            <rect width="64" x="0" y="-268" height="24" />
            <line x2="0" y1="-256" y2="-256" x1="64" />
            <rect width="64" x="0" y="-124" height="24" />
            <line x2="0" y1="-112" y2="-112" x1="64" />
            <line x2="592" y1="-1120" y2="-1120" x1="528" />
            <line x2="592" y1="-1056" y2="-1056" x1="528" />
            <line x2="592" y1="-992" y2="-992" x1="528" />
            <line x2="592" y1="-928" y2="-928" x1="528" />
            <line x2="592" y1="-864" y2="-864" x1="528" />
            <line x2="592" y1="-800" y2="-800" x1="528" />
            <line x2="592" y1="-736" y2="-736" x1="528" />
            <line x2="592" y1="-672" y2="-672" x1="528" />
            <line x2="592" y1="-608" y2="-608" x1="528" />
            <line x2="592" y1="-544" y2="-544" x1="528" />
            <rect width="64" x="528" y="-492" height="24" />
            <line x2="592" y1="-480" y2="-480" x1="528" />
            <rect width="64" x="528" y="-428" height="24" />
            <line x2="592" y1="-416" y2="-416" x1="528" />
            <rect width="64" x="528" y="-364" height="24" />
            <line x2="592" y1="-352" y2="-352" x1="528" />
            <rect width="64" x="528" y="-300" height="24" />
            <line x2="592" y1="-288" y2="-288" x1="528" />
            <rect width="64" x="528" y="-236" height="24" />
            <line x2="592" y1="-224" y2="-224" x1="528" />
            <rect width="64" x="528" y="-172" height="24" />
            <line x2="592" y1="-160" y2="-160" x1="528" />
            <rect width="64" x="528" y="-108" height="24" />
            <line x2="592" y1="-96" y2="-96" x1="528" />
            <rect width="64" x="528" y="-44" height="24" />
            <line x2="592" y1="-32" y2="-32" x1="528" />
        </blockdef>
        <blockdef name="fifo_32bit">
            <timestamp>2016-5-18T20:55:42</timestamp>
            <line x2="32" y1="240" y2="240" style="linewidth:W" x1="0" />
            <line x2="32" y1="272" y2="272" x1="0" />
            <rect width="768" x="32" y="164" height="148" />
            <line x2="32" y1="208" y2="208" x1="0" />
            <line x2="32" y1="176" y2="176" x1="0" />
            <line x2="32" y1="304" y2="304" x1="0" />
            <line x2="800" y1="288" y2="288" x1="832" />
            <line x2="800" y1="256" y2="256" x1="832" />
            <line x2="800" y1="224" y2="224" style="linewidth:W" x1="832" />
        </blockdef>
        <blockdef name="fir_2048_8000">
            <timestamp>2016-5-19T13:47:8</timestamp>
            <rect width="992" x="32" y="32" height="576" />
            <line x2="32" y1="80" y2="80" x1="0" />
            <line x2="32" y1="112" y2="112" x1="0" />
            <line x2="32" y1="208" y2="208" style="linewidth:W" x1="0" />
            <line x2="32" y1="496" y2="496" x1="0" />
            <line x2="32" y1="560" y2="560" x1="0" />
            <line x2="1024" y1="80" y2="80" x1="1056" />
            <line x2="1024" y1="112" y2="112" x1="1056" />
            <line x2="1024" y1="208" y2="208" style="linewidth:W" x1="1056" />
        </blockdef>
        <blockdef name="dab_prep_top">
            <timestamp>2016-11-28T16:16:3</timestamp>
            <rect width="464" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="592" y1="-352" y2="-352" x1="528" />
            <line x2="592" y1="-256" y2="-256" x1="528" />
            <rect width="64" x="528" y="-172" height="24" />
            <line x2="592" y1="-160" y2="-160" x1="528" />
            <rect width="64" x="528" y="-76" height="24" />
            <line x2="592" y1="-64" y2="-64" x1="528" />
        </blockdef>
        <block symbolname="iobuf8" name="XLXI_125">
            <blockpin signalname="XLXN_1160" name="t" />
            <blockpin signalname="XLXN_1161(7:0)" name="i(7:0)" />
            <blockpin signalname="XLXN_1162(7:0)" name="o(7:0)" />
            <blockpin signalname="sram_databus(7:0)" name="io(7:0)" />
        </block>
        <block symbolname="dual_port_9k_bram" name="XLXI_133">
            <blockpin signalname="bram0_addr(9:0)" name="addra(9:0)" />
            <blockpin signalname="XLXN_1180(7:0)" name="dina(7:0)" />
            <blockpin signalname="XLXN_1183" name="ena" />
            <blockpin signalname="XLXN_1181(0:0)" name="wea(0:0)" />
            <blockpin signalname="XLXN_1182" name="clka" />
            <blockpin signalname="bram1_addr(9:0)" name="addrb(9:0)" />
            <blockpin signalname="XLXN_1187(7:0)" name="dinb(7:0)" />
            <blockpin signalname="XLXN_1185" name="enb" />
            <blockpin signalname="XLXN_1186(0:0)" name="web(0:0)" />
            <blockpin signalname="XLXN_1184" name="clkb" />
            <blockpin signalname="XLXN_1188(7:0)" name="douta(7:0)" />
            <blockpin signalname="XLXN_1190(7:0)" name="doutb(7:0)" />
        </block>
        <block symbolname="bus_20b18_to_16" name="XLXI_136">
            <blockpin signalname="XLXN_796(47:0)" name="din(47:0)" />
            <blockpin signalname="XLXN_987" name="overflow" />
            <blockpin signalname="out_tdata(35:0)" name="dout(35:0)" />
        </block>
        <block symbolname="and2" name="XLXI_137">
            <blockpin signalname="out_tvalid" name="I0" />
            <blockpin signalname="XLXN_987" name="I1" />
            <blockpin signalname="bus_overflow" name="O" />
        </block>
        <block symbolname="self_reset" name="XLXI_139">
            <blockpin signalname="aresetn" name="aresetn_in" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_1192" name="aresetn_eti" />
            <blockpin signalname="XLXN_1205" name="aresetn_out" />
        </block>
        <block symbolname="buf" name="XLXI_141">
            <blockpin signalname="XLXN_1205" name="I" />
            <blockpin signalname="aresetn_out" name="O" />
        </block>
        <block symbolname="ifft" name="XLXI_179">
            <blockpin signalname="XLXN_1112(39:0)" name="s_axis_config_tdata(39:0)" />
            <blockpin signalname="XLXN_1122" name="s_axis_config_tvalid" />
            <blockpin name="s_axis_config_tready" />
            <blockpin signalname="XLXN_1127(31:0)" name="s_axis_data_tdata(31:0)" />
            <blockpin signalname="XLXN_1129" name="s_axis_data_tvalid" />
            <blockpin signalname="XLXN_1128(0:0)" name="s_axis_data_tlast" />
            <blockpin signalname="XLXN_1130" name="s_axis_data_tready" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin name="m_axis_status_tvalid" />
            <blockpin signalname="XLXN_1126" name="m_axis_status_tready" />
            <blockpin name="m_axis_status_tdata(7:0)" />
            <blockpin signalname="XLXN_1214(31:0)" name="m_axis_data_tdata(31:0)" />
            <blockpin name="m_axis_data_tuser(7:0)" />
            <blockpin signalname="XLXN_1212" name="m_axis_data_tvalid" />
            <blockpin name="m_axis_data_tlast" />
            <blockpin signalname="XLXN_1216" name="m_axis_data_tready" />
            <blockpin name="event_frame_started" />
            <blockpin name="event_tlast_unexpected" />
            <blockpin name="event_tlast_missing" />
            <blockpin signalname="fft_overflow_err" name="event_fft_overflow" />
            <blockpin name="event_data_in_channel_halt" />
            <blockpin name="event_status_channel_halt" />
            <blockpin name="event_data_out_channel_halt" />
        </block>
        <block symbolname="constFFT" name="XLXI_180">
            <blockpin signalname="XLXN_1112(39:0)" name="cval(39:0)" />
        </block>
        <block symbolname="constant" name="XLXI_181">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1122" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_182">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1126" name="O" />
        </block>
        <block symbolname="fifo_ti2dp" name="XLXI_184">
            <blockpin signalname="aclk" name="clk" />
            <blockpin signalname="XLXN_1179" name="reset" />
            <blockpin signalname="XLXN_1133" name="if_read" />
            <blockpin signalname="XLXN_1158" name="if_write" />
            <blockpin signalname="XLXN_1159(8:0)" name="if_din(8:0)" />
            <blockpin signalname="XLXN_1131" name="if_empty_n" />
            <blockpin signalname="XLXN_1157" name="if_full_n" />
            <blockpin signalname="XLXN_1132(8:0)" name="if_dout(8:0)" />
        </block>
        <block symbolname="inv" name="XLXI_185">
            <blockpin signalname="aresetn_out" name="I" />
            <blockpin signalname="XLXN_1179" name="O" />
        </block>
        <block symbolname="timeinterleave_top" name="XLXI_186">
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_1177" name="input_V_empty_n" />
            <blockpin signalname="XLXN_1157" name="output_V_full_n" />
            <blockpin signalname="XLXN_1175(8:0)" name="input_V_dout(8:0)" />
            <blockpin signalname="XLXN_1162(7:0)" name="sram_databus_V_i(7:0)" />
            <blockpin signalname="XLXN_1178" name="input_V_read" />
            <blockpin signalname="XLXN_1158" name="output_V_write" />
            <blockpin signalname="XLXN_1160" name="sram_databus_t" />
            <blockpin signalname="sram_noe" name="sram_noe" />
            <blockpin signalname="sram_nwe" name="sram_nwe" />
            <blockpin signalname="XLXN_1159(8:0)" name="output_V_din(8:0)" />
            <blockpin signalname="sram_addr(16:0)" name="sram_addr_V(16:0)" />
            <blockpin signalname="XLXN_1161(7:0)" name="sram_databus_V_o(7:0)" />
        </block>
        <block symbolname="fifo_ti2dp" name="XLXI_187">
            <blockpin signalname="aclk" name="clk" />
            <blockpin signalname="XLXN_1179" name="reset" />
            <blockpin signalname="XLXN_1178" name="if_read" />
            <blockpin signalname="XLXN_1193" name="if_write" />
            <blockpin signalname="XLXN_1194(8:0)" name="if_din(8:0)" />
            <blockpin signalname="XLXN_1177" name="if_empty_n" />
            <blockpin signalname="XLXN_1195" name="if_full_n" />
            <blockpin signalname="XLXN_1175(8:0)" name="if_dout(8:0)" />
        </block>
        <block symbolname="dab_bytework_top" name="XLXI_188">
            <blockpin signalname="XLXN_1205" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="in_empty_n" name="input_V_V_empty_n" />
            <blockpin signalname="XLXN_1195" name="output_V_full_n" />
            <blockpin signalname="m_tist_full_n" name="tist_V_V_full_n" />
            <blockpin signalname="XLXN_1188(7:0)" name="bram0_V_Din_A(7:0)" />
            <blockpin signalname="XLXN_1190(7:0)" name="bram1_V_Din_A(7:0)" />
            <blockpin signalname="in_tdata(7:0)" name="input_V_V_dout(7:0)" />
            <blockpin signalname="XLXN_1182" name="bram0_V_Clk_A" />
            <blockpin name="bram0_V_Rst_A" />
            <blockpin signalname="XLXN_1183" name="bram0_V_EN_A" />
            <blockpin signalname="XLXN_1184" name="bram1_V_Clk_A" />
            <blockpin name="bram1_V_Rst_A" />
            <blockpin signalname="XLXN_1185" name="bram1_V_EN_A" />
            <blockpin signalname="in_read" name="input_V_V_read" />
            <blockpin signalname="XLXN_1193" name="output_V_write" />
            <blockpin signalname="m_tist_write" name="tist_V_V_write" />
            <blockpin signalname="XLXN_1192" name="out_aresetn" />
            <blockpin signalname="XLXN_1181(0:0)" name="bram0_V_WEN_A(0:0)" />
            <blockpin signalname="bram0_addr(31:0)" name="bram0_V_Addr_A(31:0)" />
            <blockpin signalname="XLXN_1180(7:0)" name="bram0_V_Dout_A(7:0)" />
            <blockpin signalname="XLXN_1186(0:0)" name="bram1_V_WEN_A(0:0)" />
            <blockpin signalname="bram1_addr(31:0)" name="bram1_V_Addr_A(31:0)" />
            <blockpin signalname="XLXN_1187(7:0)" name="bram1_V_Dout_A(7:0)" />
            <blockpin signalname="XLXN_1194(8:0)" name="output_V_din(8:0)" />
            <blockpin signalname="m_tist_tdata(7:0)" name="tist_V_V_din(7:0)" />
        </block>
        <block symbolname="fifo_32bit" name="XLXI_189">
            <blockpin signalname="XLXN_1214(31:0)" name="din(31:0)" />
            <blockpin signalname="XLXN_1212" name="wr_en" />
            <blockpin signalname="XLXN_1179" name="rst" />
            <blockpin signalname="aclk" name="clk" />
            <blockpin signalname="XLXN_1215" name="full" />
            <blockpin signalname="XLXN_1224" name="empty" />
            <blockpin signalname="XLXN_1221(31:0)" name="dout(31:0)" />
            <blockpin signalname="XLXN_1222" name="rd_en" />
        </block>
        <block symbolname="inv" name="XLXI_190">
            <blockpin signalname="XLXN_1215" name="I" />
            <blockpin signalname="XLXN_1216" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_191">
            <blockpin signalname="XLXN_1224" name="I" />
            <blockpin signalname="XLXN_1223" name="O" />
        </block>
        <block symbolname="fir_2048_8000" name="XLXI_192">
            <blockpin signalname="XLXN_1223" name="s_axis_data_tvalid" />
            <blockpin signalname="XLXN_1222" name="s_axis_data_tready" />
            <blockpin signalname="XLXN_1221(31:0)" name="s_axis_data_tdata(31:0)" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="out_tvalid" name="m_axis_data_tvalid" />
            <blockpin signalname="out_tready" name="m_axis_data_tready" />
            <blockpin signalname="XLXN_796(47:0)" name="m_axis_data_tdata(47:0)" />
        </block>
        <block symbolname="dab_prep_top" name="XLXI_196">
            <blockpin signalname="XLXN_1130" name="M_AXIS_TREADY" />
            <blockpin signalname="aresetn_out" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_1131" name="input_V_empty_n" />
            <blockpin signalname="XLXN_1132(8:0)" name="input_V_dout(8:0)" />
            <blockpin signalname="tii_cfg(12:0)" name="comb_pat_in_V(12:0)" />
            <blockpin signalname="XLXN_1129" name="M_AXIS_TVALID" />
            <blockpin signalname="XLXN_1133" name="input_V_read" />
            <blockpin signalname="XLXN_1127(31:0)" name="M_AXIS_TDATA(31:0)" />
            <blockpin signalname="XLXN_1128(0:0)" name="M_AXIS_TLAST(0:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="5440" height="3520">
        <branch name="out_tvalid">
            <wire x2="4688" y1="2928" y2="2928" x1="4128" />
            <wire x2="5232" y1="2928" y2="2928" x1="4688" />
            <wire x2="5232" y1="2928" y2="3232" x1="5232" />
            <wire x2="5248" y1="3232" y2="3232" x1="5232" />
            <wire x2="4720" y1="2832" y2="2832" x1="4688" />
            <wire x2="4688" y1="2832" y2="2928" x1="4688" />
        </branch>
        <branch name="out_tready">
            <wire x2="4176" y1="2960" y2="2960" x1="4128" />
            <wire x2="4176" y1="2960" y2="3392" x1="4176" />
            <wire x2="5232" y1="3392" y2="3392" x1="4176" />
        </branch>
        <branch name="sram_databus(7:0)">
            <wire x2="5072" y1="2208" y2="2208" x1="3824" />
            <wire x2="5088" y1="1360" y2="1360" x1="5072" />
            <wire x2="5072" y1="1360" y2="2208" x1="5072" />
        </branch>
        <branch name="sram_noe">
            <wire x2="3248" y1="2016" y2="2016" x1="2976" />
            <wire x2="5104" y1="1168" y2="1168" x1="3248" />
            <wire x2="3248" y1="1168" y2="2016" x1="3248" />
        </branch>
        <branch name="sram_nwe">
            <wire x2="3296" y1="2080" y2="2080" x1="2976" />
            <wire x2="5104" y1="1232" y2="1232" x1="3296" />
            <wire x2="3296" y1="1232" y2="2080" x1="3296" />
        </branch>
        <branch name="sram_addr(16:0)">
            <wire x2="3344" y1="2208" y2="2208" x1="2976" />
            <wire x2="5104" y1="1296" y2="1296" x1="3344" />
            <wire x2="3344" y1="1296" y2="2208" x1="3344" />
        </branch>
        <iomarker fontsize="28" x="5088" y="1360" name="sram_databus(7:0)" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1296" name="sram_addr(16:0)" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1232" name="sram_nwe" orien="R0" />
        <iomarker fontsize="28" x="5104" y="1168" name="sram_noe" orien="R0" />
        <branch name="aresetn">
            <wire x2="560" y1="912" y2="912" x1="160" />
        </branch>
        <iomarker fontsize="28" x="5232" y="3472" name="aresetn_out" orien="R0" />
        <iomarker fontsize="28" x="5232" y="3392" name="out_tready" orien="R0" />
        <iomarker fontsize="28" x="5248" y="3232" name="out_tvalid" orien="R0" />
        <branch name="XLXN_796(47:0)">
            <wire x2="4256" y1="3056" y2="3056" x1="4128" />
        </branch>
        <branch name="out_tdata(35:0)">
            <wire x2="4656" y1="3120" y2="3120" x1="4640" />
            <wire x2="4656" y1="3120" y2="3312" x1="4656" />
            <wire x2="5184" y1="3312" y2="3312" x1="4656" />
        </branch>
        <iomarker fontsize="28" x="5184" y="3312" name="out_tdata(35:0)" orien="R0" />
        <instance x="3440" y="2240" name="XLXI_125" orien="R0">
        </instance>
        <branch name="aresetn_out">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="96" y="1776" type="branch" />
            <wire x2="176" y1="1152" y2="1152" x1="96" />
            <wire x2="96" y1="1152" y2="1776" x1="96" />
            <wire x2="96" y1="1776" y2="2288" x1="96" />
            <wire x2="96" y1="2288" y2="2800" x1="96" />
            <wire x2="96" y1="2800" y2="3472" x1="96" />
            <wire x2="1104" y1="3472" y2="3472" x1="96" />
            <wire x2="2976" y1="3472" y2="3472" x1="1104" />
            <wire x2="5232" y1="3472" y2="3472" x1="2976" />
            <wire x2="112" y1="2800" y2="2800" x1="96" />
            <wire x2="240" y1="2800" y2="2800" x1="112" />
            <wire x2="848" y1="2288" y2="2288" x1="96" />
            <wire x2="1136" y1="2288" y2="2288" x1="848" />
            <wire x2="848" y1="2288" y2="2352" x1="848" />
            <wire x2="880" y1="2352" y2="2352" x1="848" />
            <wire x2="1152" y1="3072" y2="3072" x1="1104" />
            <wire x2="1104" y1="3072" y2="3472" x1="1104" />
            <wire x2="1136" y1="1824" y2="2288" x1="1136" />
            <wire x2="2352" y1="1824" y2="1824" x1="1136" />
            <wire x2="3072" y1="3408" y2="3408" x1="2976" />
            <wire x2="2976" y1="3408" y2="3472" x1="2976" />
        </branch>
        <instance x="2752" y="96" name="XLXI_133" orien="R0">
        </instance>
        <bustap x2="2624" y1="160" y2="160" x1="2528" />
        <branch name="bram0_addr(9:0)">
            <wire x2="2688" y1="160" y2="160" x1="2624" />
            <wire x2="2688" y1="160" y2="176" x1="2688" />
            <wire x2="2752" y1="176" y2="176" x1="2688" />
        </branch>
        <bustap x2="2656" y1="464" y2="464" x1="2560" />
        <branch name="bram1_addr(9:0)">
            <wire x2="2704" y1="464" y2="464" x1="2656" />
            <wire x2="2704" y1="464" y2="528" x1="2704" />
            <wire x2="2752" y1="528" y2="528" x1="2704" />
        </branch>
        <branch name="bram1_addr(31:0)">
            <wire x2="2560" y1="1008" y2="1008" x1="2304" />
            <wire x2="2560" y1="464" y2="1008" x1="2560" />
        </branch>
        <branch name="bram0_addr(31:0)">
            <wire x2="2528" y1="816" y2="816" x1="2304" />
            <wire x2="2528" y1="160" y2="816" x1="2528" />
        </branch>
        <branch name="in_empty_n">
            <wire x2="1712" y1="400" y2="400" x1="1328" />
        </branch>
        <branch name="bus_overflow">
            <wire x2="5184" y1="2800" y2="2800" x1="4976" />
        </branch>
        <instance x="4256" y="3152" name="XLXI_136" orien="R0">
        </instance>
        <instance x="4720" y="2896" name="XLXI_137" orien="R0" />
        <branch name="XLXN_987">
            <wire x2="4656" y1="3056" y2="3056" x1="4640" />
            <wire x2="4720" y1="2768" y2="2768" x1="4656" />
            <wire x2="4656" y1="2768" y2="3056" x1="4656" />
        </branch>
        <iomarker fontsize="28" x="5184" y="2800" name="bus_overflow" orien="R0" />
        <instance x="560" y="1072" name="XLXI_139" orien="R0">
        </instance>
        <branch name="fft_overflow_err">
            <wire x2="1760" y1="3296" y2="3344" x1="1760" />
            <wire x2="1824" y1="3344" y2="3344" x1="1760" />
            <wire x2="2096" y1="3296" y2="3296" x1="1760" />
            <wire x2="2096" y1="3136" y2="3136" x1="2080" />
            <wire x2="2096" y1="3136" y2="3296" x1="2096" />
        </branch>
        <branch name="aclk">
            <wire x2="64" y1="1072" y2="2208" x1="64" />
            <wire x2="64" y1="2208" y2="2864" x1="64" />
            <wire x2="64" y1="2864" y2="3488" x1="64" />
            <wire x2="1088" y1="3488" y2="3488" x1="64" />
            <wire x2="2224" y1="3488" y2="3488" x1="1088" />
            <wire x2="2960" y1="3488" y2="3488" x1="2224" />
            <wire x2="112" y1="2864" y2="2864" x1="64" />
            <wire x2="240" y1="2864" y2="2864" x1="112" />
            <wire x2="1216" y1="2208" y2="2208" x1="64" />
            <wire x2="336" y1="1072" y2="1072" x1="64" />
            <wire x2="336" y1="864" y2="864" x1="160" />
            <wire x2="336" y1="864" y2="976" x1="336" />
            <wire x2="560" y1="976" y2="976" x1="336" />
            <wire x2="336" y1="976" y2="1072" x1="336" />
            <wire x2="1600" y1="864" y2="864" x1="336" />
            <wire x2="1152" y1="3040" y2="3040" x1="1088" />
            <wire x2="1088" y1="3040" y2="3488" x1="1088" />
            <wire x2="1216" y1="1904" y2="2096" x1="1216" />
            <wire x2="1216" y1="2096" y2="2208" x1="1216" />
            <wire x2="1344" y1="2096" y2="2096" x1="1216" />
            <wire x2="2320" y1="1904" y2="1904" x1="1216" />
            <wire x2="2352" y1="1904" y2="1904" x1="2320" />
            <wire x2="1712" y1="256" y2="256" x1="1600" />
            <wire x2="1600" y1="256" y2="864" x1="1600" />
            <wire x2="2336" y1="2576" y2="2576" x1="2224" />
            <wire x2="2224" y1="2576" y2="3488" x1="2224" />
            <wire x2="2320" y1="1648" y2="1904" x1="2320" />
            <wire x2="2592" y1="1648" y2="1648" x1="2320" />
            <wire x2="2592" y1="1376" y2="1648" x1="2592" />
            <wire x2="2656" y1="1376" y2="1376" x1="2592" />
            <wire x2="3072" y1="3344" y2="3344" x1="2960" />
            <wire x2="2960" y1="3344" y2="3488" x1="2960" />
        </branch>
        <instance x="1152" y="2640" name="XLXI_179" orien="R0">
        </instance>
        <branch name="XLXN_1112(39:0)">
            <wire x2="1136" y1="2624" y2="2720" x1="1136" />
            <wire x2="1152" y1="2720" y2="2720" x1="1136" />
            <wire x2="1200" y1="2624" y2="2624" x1="1136" />
            <wire x2="1200" y1="2576" y2="2576" x1="1184" />
            <wire x2="1200" y1="2576" y2="2624" x1="1200" />
        </branch>
        <instance x="960" y="2720" name="XLXI_181" orien="R0">
        </instance>
        <branch name="XLXN_1122">
            <wire x2="1152" y1="2752" y2="2752" x1="1104" />
        </branch>
        <instance x="1920" y="2560" name="XLXI_182" orien="R0">
        </instance>
        <branch name="XLXN_1126">
            <wire x2="2096" y1="2592" y2="2592" x1="2064" />
            <wire x2="2096" y1="2592" y2="2752" x1="2096" />
            <wire x2="2096" y1="2752" y2="2752" x1="2080" />
        </branch>
        <instance x="800" y="2608" name="XLXI_180" orien="R0">
        </instance>
        <branch name="XLXN_1127(31:0)">
            <wire x2="1008" y1="2928" y2="2928" x1="832" />
            <wire x2="1152" y1="2848" y2="2848" x1="1008" />
            <wire x2="1008" y1="2848" y2="2928" x1="1008" />
        </branch>
        <branch name="XLXN_1128(0:0)">
            <wire x2="1056" y1="3024" y2="3024" x1="832" />
            <wire x2="1152" y1="2912" y2="2912" x1="1056" />
            <wire x2="1056" y1="2912" y2="3024" x1="1056" />
        </branch>
        <branch name="XLXN_1129">
            <wire x2="944" y1="2736" y2="2736" x1="832" />
            <wire x2="944" y1="2736" y2="2880" x1="944" />
            <wire x2="1152" y1="2880" y2="2880" x1="944" />
        </branch>
        <branch name="XLXN_1130">
            <wire x2="176" y1="2640" y2="2736" x1="176" />
            <wire x2="240" y1="2736" y2="2736" x1="176" />
            <wire x2="928" y1="2640" y2="2640" x1="176" />
            <wire x2="928" y1="2640" y2="2944" x1="928" />
            <wire x2="1152" y1="2944" y2="2944" x1="928" />
        </branch>
        <instance x="1344" y="2384" name="XLXI_184" orien="R0">
        </instance>
        <branch name="XLXN_1131">
            <wire x2="144" y1="2480" y2="2928" x1="144" />
            <wire x2="240" y1="2928" y2="2928" x1="144" />
            <wire x2="1808" y1="2480" y2="2480" x1="144" />
            <wire x2="1808" y1="2096" y2="2096" x1="1728" />
            <wire x2="1808" y1="2096" y2="2480" x1="1808" />
        </branch>
        <branch name="XLXN_1132(8:0)">
            <wire x2="160" y1="2496" y2="2992" x1="160" />
            <wire x2="240" y1="2992" y2="2992" x1="160" />
            <wire x2="1744" y1="2496" y2="2496" x1="160" />
            <wire x2="1744" y1="2352" y2="2352" x1="1728" />
            <wire x2="1744" y1="2352" y2="2496" x1="1744" />
        </branch>
        <branch name="XLXN_1133">
            <wire x2="912" y1="2832" y2="2832" x1="832" />
            <wire x2="1248" y1="2656" y2="2656" x1="912" />
            <wire x2="912" y1="2656" y2="2832" x1="912" />
            <wire x2="1344" y1="2224" y2="2224" x1="1248" />
            <wire x2="1248" y1="2224" y2="2656" x1="1248" />
        </branch>
        <instance x="880" y="2384" name="XLXI_185" orien="R0" />
        <instance x="2352" y="2304" name="XLXI_186" orien="R0">
        </instance>
        <branch name="XLXN_1157">
            <wire x2="2032" y1="2224" y2="2224" x1="1728" />
            <wire x2="2032" y1="2064" y2="2224" x1="2032" />
            <wire x2="2352" y1="2064" y2="2064" x1="2032" />
        </branch>
        <branch name="XLXN_1158">
            <wire x2="1312" y1="1728" y2="2288" x1="1312" />
            <wire x2="1344" y1="2288" y2="2288" x1="1312" />
            <wire x2="3056" y1="1728" y2="1728" x1="1312" />
            <wire x2="3056" y1="1728" y2="1888" x1="3056" />
            <wire x2="3056" y1="1888" y2="1888" x1="2976" />
        </branch>
        <branch name="XLXN_1159(8:0)">
            <wire x2="1344" y1="2352" y2="2352" x1="1312" />
            <wire x2="1312" y1="2352" y2="2400" x1="1312" />
            <wire x2="3072" y1="2400" y2="2400" x1="1312" />
            <wire x2="3072" y1="2144" y2="2144" x1="2976" />
            <wire x2="3072" y1="2144" y2="2400" x1="3072" />
        </branch>
        <branch name="XLXN_1160">
            <wire x2="3200" y1="1952" y2="1952" x1="2976" />
            <wire x2="3200" y1="1952" y2="2144" x1="3200" />
            <wire x2="3440" y1="2144" y2="2144" x1="3200" />
        </branch>
        <branch name="XLXN_1161(7:0)">
            <wire x2="3424" y1="2272" y2="2272" x1="2976" />
            <wire x2="3424" y1="2208" y2="2272" x1="3424" />
            <wire x2="3440" y1="2208" y2="2208" x1="3424" />
        </branch>
        <branch name="XLXN_1162(7:0)">
            <wire x2="2352" y1="2224" y2="2224" x1="2336" />
            <wire x2="2336" y1="2224" y2="2320" x1="2336" />
            <wire x2="3872" y1="2320" y2="2320" x1="2336" />
            <wire x2="3872" y1="2144" y2="2144" x1="3824" />
            <wire x2="3872" y1="2144" y2="2320" x1="3872" />
        </branch>
        <branch name="in_tdata(7:0)">
            <wire x2="1408" y1="464" y2="464" x1="1328" />
            <wire x2="1408" y1="464" y2="1120" x1="1408" />
            <wire x2="1712" y1="1120" y2="1120" x1="1408" />
        </branch>
        <branch name="in_read">
            <wire x2="1408" y1="336" y2="336" x1="1328" />
            <wire x2="1408" y1="16" y2="336" x1="1408" />
            <wire x2="2320" y1="16" y2="16" x1="1408" />
            <wire x2="2320" y1="16" y2="496" x1="2320" />
            <wire x2="2320" y1="496" y2="496" x1="2304" />
        </branch>
        <iomarker fontsize="28" x="160" y="912" name="aresetn" orien="R180" />
        <instance x="400" y="1184" name="XLXI_141" orien="M0" />
        <iomarker fontsize="28" x="3280" y="1040" name="m_tist_full_n" orien="R0" />
        <branch name="m_tist_full_n">
            <wire x2="1712" y1="688" y2="688" x1="1664" />
            <wire x2="1664" y1="688" y2="1312" x1="1664" />
            <wire x2="2320" y1="1312" y2="1312" x1="1664" />
            <wire x2="2320" y1="1040" y2="1312" x1="2320" />
            <wire x2="3280" y1="1040" y2="1040" x1="2320" />
        </branch>
        <iomarker fontsize="28" x="3280" y="1088" name="m_tist_write" orien="R0" />
        <branch name="m_tist_write">
            <wire x2="2688" y1="624" y2="624" x1="2304" />
            <wire x2="2688" y1="624" y2="1088" x1="2688" />
            <wire x2="3280" y1="1088" y2="1088" x1="2688" />
        </branch>
        <iomarker fontsize="28" x="3248" y="992" name="m_tist_tdata(7:0)" orien="R0" />
        <branch name="m_tist_tdata(7:0)">
            <wire x2="2704" y1="1200" y2="1200" x1="2304" />
            <wire x2="2704" y1="992" y2="1200" x1="2704" />
            <wire x2="3248" y1="992" y2="992" x1="2704" />
        </branch>
        <instance x="2656" y="1664" name="XLXI_187" orien="R0">
        </instance>
        <branch name="XLXN_1175(8:0)">
            <wire x2="2336" y1="1696" y2="2144" x1="2336" />
            <wire x2="2352" y1="2144" y2="2144" x1="2336" />
            <wire x2="3056" y1="1696" y2="1696" x1="2336" />
            <wire x2="3056" y1="1632" y2="1632" x1="3040" />
            <wire x2="3056" y1="1632" y2="1696" x1="3056" />
        </branch>
        <branch name="XLXN_1177">
            <wire x2="2304" y1="1680" y2="1984" x1="2304" />
            <wire x2="2352" y1="1984" y2="1984" x1="2304" />
            <wire x2="3088" y1="1680" y2="1680" x1="2304" />
            <wire x2="3088" y1="1376" y2="1376" x1="3040" />
            <wire x2="3088" y1="1376" y2="1680" x1="3088" />
        </branch>
        <branch name="XLXN_1178">
            <wire x2="2656" y1="1504" y2="1504" x1="2624" />
            <wire x2="2624" y1="1504" y2="1712" x1="2624" />
            <wire x2="3008" y1="1712" y2="1712" x1="2624" />
            <wire x2="3008" y1="1712" y2="1824" x1="3008" />
            <wire x2="3008" y1="1824" y2="1824" x1="2976" />
        </branch>
        <branch name="XLXN_1179">
            <wire x2="1232" y1="2352" y2="2352" x1="1104" />
            <wire x2="1232" y1="2352" y2="2464" x1="1232" />
            <wire x2="2128" y1="2464" y2="2464" x1="1232" />
            <wire x2="2128" y1="2464" y2="2608" x1="2128" />
            <wire x2="2336" y1="2608" y2="2608" x1="2128" />
            <wire x2="2608" y1="1664" y2="1664" x1="1232" />
            <wire x2="1232" y1="1664" y2="2160" x1="1232" />
            <wire x2="1232" y1="2160" y2="2352" x1="1232" />
            <wire x2="1344" y1="2160" y2="2160" x1="1232" />
            <wire x2="2608" y1="1440" y2="1664" x1="2608" />
            <wire x2="2656" y1="1440" y2="1440" x1="2608" />
        </branch>
        <instance x="1712" y="1232" name="XLXI_188" orien="R0">
        </instance>
        <branch name="XLXN_1180(7:0)">
            <wire x2="2512" y1="880" y2="880" x1="2304" />
            <wire x2="2512" y1="208" y2="880" x1="2512" />
            <wire x2="2752" y1="208" y2="208" x1="2512" />
        </branch>
        <branch name="XLXN_1181(0:0)">
            <wire x2="2496" y1="752" y2="752" x1="2304" />
            <wire x2="2496" y1="304" y2="752" x1="2496" />
            <wire x2="2752" y1="304" y2="304" x1="2496" />
        </branch>
        <branch name="XLXN_1182">
            <wire x2="2480" y1="112" y2="112" x1="2304" />
            <wire x2="2480" y1="112" y2="368" x1="2480" />
            <wire x2="2752" y1="368" y2="368" x1="2480" />
        </branch>
        <branch name="XLXN_1183">
            <wire x2="2368" y1="240" y2="240" x1="2304" />
            <wire x2="2368" y1="240" y2="288" x1="2368" />
            <wire x2="2592" y1="288" y2="288" x1="2368" />
            <wire x2="2592" y1="240" y2="288" x1="2592" />
            <wire x2="2752" y1="240" y2="240" x1="2592" />
        </branch>
        <branch name="XLXN_1184">
            <wire x2="2464" y1="304" y2="304" x1="2304" />
            <wire x2="2464" y1="304" y2="720" x1="2464" />
            <wire x2="2752" y1="720" y2="720" x1="2464" />
        </branch>
        <branch name="XLXN_1185">
            <wire x2="2480" y1="432" y2="432" x1="2304" />
            <wire x2="2480" y1="432" y2="592" x1="2480" />
            <wire x2="2752" y1="592" y2="592" x1="2480" />
        </branch>
        <branch name="XLXN_1186(0:0)">
            <wire x2="2480" y1="944" y2="944" x1="2304" />
            <wire x2="2480" y1="656" y2="944" x1="2480" />
            <wire x2="2752" y1="656" y2="656" x1="2480" />
        </branch>
        <branch name="XLXN_1187(7:0)">
            <wire x2="2544" y1="1072" y2="1072" x1="2304" />
            <wire x2="2544" y1="560" y2="1072" x1="2544" />
            <wire x2="2752" y1="560" y2="560" x1="2544" />
        </branch>
        <branch name="XLXN_1188(7:0)">
            <wire x2="3344" y1="48" y2="48" x1="1648" />
            <wire x2="3344" y1="48" y2="176" x1="3344" />
            <wire x2="1648" y1="48" y2="832" x1="1648" />
            <wire x2="1712" y1="832" y2="832" x1="1648" />
            <wire x2="3344" y1="176" y2="176" x1="3328" />
        </branch>
        <branch name="XLXN_1190(7:0)">
            <wire x2="3360" y1="32" y2="32" x1="1632" />
            <wire x2="3360" y1="32" y2="464" x1="3360" />
            <wire x2="1632" y1="32" y2="976" x1="1632" />
            <wire x2="1712" y1="976" y2="976" x1="1632" />
            <wire x2="3360" y1="464" y2="464" x1="3328" />
        </branch>
        <branch name="XLXN_1192">
            <wire x2="560" y1="1040" y2="1040" x1="544" />
            <wire x2="544" y1="1040" y2="1248" x1="544" />
            <wire x2="2384" y1="1248" y2="1248" x1="544" />
            <wire x2="2384" y1="688" y2="688" x1="2304" />
            <wire x2="2384" y1="688" y2="1248" x1="2384" />
        </branch>
        <branch name="XLXN_1193">
            <wire x2="2448" y1="560" y2="560" x1="2304" />
            <wire x2="2448" y1="560" y2="1568" x1="2448" />
            <wire x2="2656" y1="1568" y2="1568" x1="2448" />
        </branch>
        <branch name="XLXN_1194(8:0)">
            <wire x2="2432" y1="1136" y2="1136" x1="2304" />
            <wire x2="2432" y1="1136" y2="1632" x1="2432" />
            <wire x2="2656" y1="1632" y2="1632" x1="2432" />
        </branch>
        <branch name="XLXN_1195">
            <wire x2="1712" y1="544" y2="544" x1="1680" />
            <wire x2="1680" y1="544" y2="1280" x1="1680" />
            <wire x2="3056" y1="1280" y2="1280" x1="1680" />
            <wire x2="3056" y1="1280" y2="1504" x1="3056" />
            <wire x2="3056" y1="1504" y2="1504" x1="3040" />
        </branch>
        <iomarker fontsize="28" x="1328" y="400" name="in_empty_n" orien="R180" />
        <branch name="XLXN_1205">
            <wire x2="960" y1="1152" y2="1152" x1="400" />
            <wire x2="960" y1="912" y2="912" x1="944" />
            <wire x2="960" y1="912" y2="1152" x1="960" />
            <wire x2="1616" y1="912" y2="912" x1="960" />
            <wire x2="1712" y1="112" y2="112" x1="1616" />
            <wire x2="1616" y1="112" y2="912" x1="1616" />
        </branch>
        <iomarker fontsize="28" x="1328" y="464" name="in_tdata(7:0)" orien="R180" />
        <iomarker fontsize="28" x="1328" y="336" name="in_read" orien="R180" />
        <iomarker fontsize="28" x="160" y="864" name="aclk" orien="R180" />
        <iomarker fontsize="28" x="1824" y="3344" name="fft_overflow_err" orien="R0" />
        <instance x="2336" y="2400" name="XLXI_189" orien="R0">
        </instance>
        <branch name="XLXN_1212">
            <wire x2="2240" y1="2912" y2="2912" x1="2080" />
            <wire x2="2240" y1="2672" y2="2912" x1="2240" />
            <wire x2="2336" y1="2672" y2="2672" x1="2240" />
        </branch>
        <branch name="XLXN_1214(31:0)">
            <wire x2="2208" y1="2848" y2="2848" x1="2080" />
            <wire x2="2208" y1="2640" y2="2848" x1="2208" />
            <wire x2="2336" y1="2640" y2="2640" x1="2208" />
        </branch>
        <branch name="XLXN_1216">
            <wire x2="2288" y1="2976" y2="2976" x1="2080" />
            <wire x2="2288" y1="2944" y2="2976" x1="2288" />
        </branch>
        <branch name="XLXN_1215">
            <wire x2="2288" y1="2704" y2="2720" x1="2288" />
            <wire x2="2336" y1="2704" y2="2704" x1="2288" />
        </branch>
        <branch name="XLXN_1221(31:0)">
            <wire x2="3008" y1="2800" y2="3056" x1="3008" />
            <wire x2="3072" y1="3056" y2="3056" x1="3008" />
            <wire x2="3232" y1="2800" y2="2800" x1="3008" />
            <wire x2="3232" y1="2624" y2="2624" x1="3168" />
            <wire x2="3232" y1="2624" y2="2800" x1="3232" />
        </branch>
        <branch name="XLXN_1222">
            <wire x2="3024" y1="2832" y2="2960" x1="3024" />
            <wire x2="3072" y1="2960" y2="2960" x1="3024" />
            <wire x2="3216" y1="2832" y2="2832" x1="3024" />
            <wire x2="3216" y1="2656" y2="2656" x1="3168" />
            <wire x2="3216" y1="2656" y2="2832" x1="3216" />
        </branch>
        <instance x="2320" y="2720" name="XLXI_190" orien="M90" />
        <instance x="2928" y="2816" name="XLXI_191" orien="M90" />
        <branch name="XLXN_1223">
            <wire x2="2896" y1="3040" y2="3104" x1="2896" />
            <wire x2="2992" y1="3104" y2="3104" x1="2896" />
            <wire x2="2992" y1="2928" y2="3104" x1="2992" />
            <wire x2="3072" y1="2928" y2="2928" x1="2992" />
        </branch>
        <branch name="XLXN_1224">
            <wire x2="2896" y1="2736" y2="2816" x1="2896" />
            <wire x2="3200" y1="2736" y2="2736" x1="2896" />
            <wire x2="3200" y1="2688" y2="2688" x1="3168" />
            <wire x2="3200" y1="2688" y2="2736" x1="3200" />
        </branch>
        <instance x="3072" y="2848" name="XLXI_192" orien="R0">
        </instance>
        <iomarker fontsize="28" x="352" y="3184" name="tii_cfg(12:0)" orien="R180" />
        <branch name="tii_cfg(12:0)">
            <wire x2="208" y1="3056" y2="3136" x1="208" />
            <wire x2="432" y1="3136" y2="3136" x1="208" />
            <wire x2="432" y1="3136" y2="3184" x1="432" />
            <wire x2="240" y1="3056" y2="3056" x1="208" />
            <wire x2="416" y1="3184" y2="3184" x1="352" />
            <wire x2="432" y1="3184" y2="3184" x1="416" />
        </branch>
        <instance x="240" y="3088" name="XLXI_196" orien="R0">
        </instance>
    </sheet>
</drawing>