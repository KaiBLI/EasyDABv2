<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="sram_databus(7:0)" />
        <signal name="sram_noe" />
        <signal name="sram_nwe" />
        <signal name="sram_addr(16:0)" />
        <signal name="spi_flash_mosi" />
        <signal name="spi_ss(1)" />
        <signal name="uart_tx" />
        <signal name="uart_rx" />
        <signal name="spi_flash_miso" />
        <signal name="spi_flash_clk" />
        <signal name="spi_ss(0)" />
        <signal name="spi_ss(2)" />
        <signal name="spi_ss(3)" />
        <signal name="spi_ss(5:0)" />
        <signal name="spi_ss(4)" />
        <signal name="spi_ss(5)" />
        <signal name="XLXN_243" />
        <signal name="XLXN_600(7:0)" />
        <signal name="XLXN_602" />
        <signal name="XLXN_601" />
        <signal name="ADI_TXENABLE" />
        <signal name="ADI_PDCLK" />
        <signal name="XLXN_659" />
        <signal name="XLXN_678" />
        <signal name="XLXN_683" />
        <signal name="XLXN_698" />
        <signal name="XLXN_704" />
        <signal name="XLXN_705(7:0)" />
        <signal name="XLXN_712" />
        <signal name="IFCLK" />
        <signal name="XLXN_802" />
        <signal name="XLXN_803" />
        <signal name="XLXN_804(7:0)" />
        <signal name="XLXN_807" />
        <signal name="XLXN_808(7:0)" />
        <signal name="XLXN_809" />
        <signal name="ADI_D(17:0)" />
        <signal name="sram_nce" />
        <signal name="XLXN_846" />
        <signal name="XLXN_847" />
        <signal name="XLXN_848" />
        <signal name="clear_data_n" />
        <signal name="XLXN_902" />
        <signal name="XLXN_910" />
        <signal name="XLXN_912" />
        <signal name="XLXN_914" />
        <signal name="XLXN_919" />
        <signal name="XLXN_920" />
        <signal name="XLXN_953(15:0)" />
        <signal name="overflow2" />
        <signal name="XLXN_1110" />
        <signal name="XLXN_1111" />
        <signal name="XLXN_1127" />
        <signal name="XLXN_1129" />
        <signal name="XLXN_1131" />
        <signal name="XLXN_1135" />
        <signal name="XLXN_1136" />
        <signal name="XLXN_1142" />
        <signal name="XLXN_1143" />
        <signal name="XLXN_1144" />
        <signal name="XLXN_1149" />
        <signal name="XLXN_1173" />
        <signal name="XLXN_1174" />
        <signal name="XLXN_1176(17:0)" />
        <signal name="XLXN_1187" />
        <signal name="XLXN_1188" />
        <signal name="XLXN_1191(23:0)" />
        <signal name="XLXN_1192" />
        <signal name="XLXN_1194" />
        <signal name="XLXN_1195" />
        <signal name="XLXN_1196" />
        <signal name="XLXN_1197" />
        <signal name="XLXN_1198" />
        <signal name="overflow" />
        <signal name="XLXN_1200" />
        <signal name="overflow1" />
        <signal name="XLXN_1201" />
        <signal name="XLXN_1205" />
        <port polarity="BiDirectional" name="sram_databus(7:0)" />
        <port polarity="Output" name="sram_noe" />
        <port polarity="Output" name="sram_nwe" />
        <port polarity="Output" name="sram_addr(16:0)" />
        <port polarity="Output" name="spi_flash_mosi" />
        <port polarity="Output" name="spi_ss(1)" />
        <port polarity="Output" name="uart_tx" />
        <port polarity="Input" name="uart_rx" />
        <port polarity="Input" name="spi_flash_miso" />
        <port polarity="Output" name="spi_flash_clk" />
        <port polarity="Output" name="spi_ss(0)" />
        <port polarity="Output" name="spi_ss(2)" />
        <port polarity="Output" name="spi_ss(3)" />
        <port polarity="Output" name="spi_ss(4)" />
        <port polarity="Output" name="spi_ss(5)" />
        <port polarity="Output" name="ADI_TXENABLE" />
        <port polarity="Input" name="ADI_PDCLK" />
        <port polarity="Input" name="IFCLK" />
        <port polarity="Output" name="ADI_D(17:0)" />
        <port polarity="Output" name="sram_nce" />
        <port polarity="Input" name="clear_data_n" />
        <port polarity="Output" name="overflow2" />
        <port polarity="Output" name="overflow" />
        <port polarity="Output" name="overflow1" />
        <blockdef name="inv">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="160" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="64" y1="0" y2="-64" x1="64" />
            <circle r="16" cx="144" cy="-32" />
        </blockdef>
        <blockdef name="constant">
            <timestamp>2006-1-1T10:10:10</timestamp>
            <rect width="112" x="0" y="0" height="64" />
            <line x2="112" y1="32" y2="32" x1="144" />
        </blockdef>
        <blockdef name="async_reset2">
            <timestamp>2015-8-4T10:0:8</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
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
        <blockdef name="dab_preparator">
            <timestamp>2016-1-15T16:0:6</timestamp>
            <line x2="464" y1="32" y2="32" x1="400" />
            <rect width="64" x="0" y="-492" height="24" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-368" y2="-368" x1="64" />
            <line x2="0" y1="-256" y2="-256" x1="64" />
            <line x2="0" y1="-144" y2="-144" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="464" y1="-480" y2="-480" x1="400" />
            <line x2="464" y1="-416" y2="-416" x1="400" />
            <rect width="64" x="400" y="-364" height="24" />
            <line x2="464" y1="-352" y2="-352" x1="400" />
            <line x2="464" y1="-288" y2="-288" x1="400" />
            <line x2="464" y1="-224" y2="-224" x1="400" />
            <rect width="64" x="400" y="-172" height="24" />
            <line x2="464" y1="-160" y2="-160" x1="400" />
            <line x2="464" y1="-96" y2="-96" x1="400" />
            <rect width="64" x="400" y="-44" height="24" />
            <line x2="464" y1="-32" y2="-32" x1="400" />
            <rect width="336" x="64" y="-512" height="576" />
        </blockdef>
        <blockdef name="ibufg">
            <timestamp>2009-3-20T10:10:10</timestamp>
            <line x2="64" y1="0" y2="-64" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="64" y1="-32" y2="-32" x1="0" />
        </blockdef>
        <blockdef name="fjkc">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="64" y1="-320" y2="-320" x1="0" />
            <line x2="320" y1="-256" y2="-256" x1="384" />
            <line x2="64" y1="-256" y2="-256" x1="0" />
            <line x2="64" y1="-32" y2="-32" x1="192" />
            <line x2="192" y1="-64" y2="-32" x1="192" />
            <line x2="64" y1="-128" y2="-144" x1="80" />
            <line x2="80" y1="-112" y2="-128" x1="64" />
            <rect width="256" x="64" y="-384" height="320" />
        </blockdef>
        <blockdef name="fifo_in">
            <timestamp>2016-2-4T19:49:12</timestamp>
            <rect width="768" x="32" y="672" height="648" />
            <line x2="800" y1="752" y2="752" x1="832" />
            <line x2="32" y1="688" y2="688" x1="0" />
            <line x2="32" y1="720" y2="720" x1="0" />
            <line x2="800" y1="784" y2="784" x1="832" />
            <line x2="800" y1="816" y2="816" x1="832" />
            <line x2="800" y1="848" y2="848" style="linewidth:W" x1="832" />
            <line x2="32" y1="784" y2="784" x1="0" />
            <line x2="32" y1="816" y2="816" x1="0" />
            <line x2="32" y1="848" y2="848" style="linewidth:W" x1="0" />
            <line x2="800" y1="1296" y2="1296" x1="832" />
        </blockdef>
        <blockdef name="fifo_in_add">
            <timestamp>2016-2-4T19:51:5</timestamp>
            <line x2="32" y1="688" y2="688" x1="0" />
            <line x2="32" y1="720" y2="720" x1="0" />
            <line x2="800" y1="784" y2="784" x1="832" />
            <line x2="800" y1="816" y2="816" x1="832" />
            <line x2="800" y1="848" y2="848" style="linewidth:W" x1="832" />
            <line x2="32" y1="784" y2="784" x1="0" />
            <line x2="32" y1="816" y2="816" x1="0" />
            <line x2="32" y1="848" y2="848" style="linewidth:W" x1="0" />
            <rect width="768" x="32" y="676" height="188" />
        </blockdef>
        <blockdef name="fifo_in_add_1k">
            <timestamp>2016-2-4T19:52:4</timestamp>
            <rect width="768" x="32" y="672" height="244" />
            <line x2="32" y1="688" y2="688" x1="0" />
            <line x2="32" y1="720" y2="720" x1="0" />
            <line x2="800" y1="784" y2="784" x1="832" />
            <line x2="800" y1="816" y2="816" x1="832" />
            <line x2="800" y1="848" y2="848" style="linewidth:W" x1="832" />
            <line x2="32" y1="784" y2="784" x1="0" />
            <line x2="32" y1="816" y2="816" x1="0" />
            <line x2="32" y1="848" y2="848" style="linewidth:W" x1="0" />
            <line x2="800" y1="896" y2="896" x1="832" />
        </blockdef>
        <blockdef name="clock_gen">
            <timestamp>2016-2-4T19:29:21</timestamp>
            <rect width="544" x="32" y="32" height="1056" />
            <line x2="32" y1="80" y2="80" x1="0" />
            <line x2="576" y1="80" y2="80" x1="608" />
            <line x2="576" y1="976" y2="976" x1="608" />
            <line x2="576" y1="1008" y2="1008" x1="608" />
        </blockdef>
        <blockdef name="dab_kcpsm6_spi_flash">
            <timestamp>2015-9-9T11:43:11</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-128" y2="-128" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="480" y1="-416" y2="-416" x1="416" />
            <line x2="480" y1="-352" y2="-352" x1="416" />
            <line x2="480" y1="-288" y2="-288" x1="416" />
            <line x2="480" y1="-224" y2="-224" x1="416" />
            <line x2="480" y1="-160" y2="-160" x1="416" />
            <rect width="64" x="416" y="-108" height="24" />
            <line x2="480" y1="-96" y2="-96" x1="416" />
            <rect width="64" x="416" y="-44" height="24" />
            <line x2="480" y1="-32" y2="-32" x1="416" />
            <rect width="352" x="64" y="-448" height="512" />
        </blockdef>
        <blockdef name="fifo_out_18bit">
            <timestamp>2016-2-4T19:48:16</timestamp>
            <rect width="768" x="32" y="32" height="580" />
            <line x2="32" y1="112" y2="112" x1="0" />
            <line x2="32" y1="208" y2="208" x1="0" />
            <line x2="32" y1="240" y2="240" style="linewidth:W" x1="0" />
            <line x2="32" y1="272" y2="272" x1="0" />
            <line x2="32" y1="464" y2="464" x1="0" />
            <line x2="800" y1="240" y2="240" x1="832" />
            <line x2="800" y1="272" y2="272" style="linewidth:W" x1="832" />
            <line x2="800" y1="304" y2="304" x1="832" />
            <line x2="800" y1="496" y2="496" x1="832" />
            <line x2="800" y1="592" y2="592" x1="832" />
        </blockdef>
        <blockdef name="or2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <arc ex="192" ey="-96" sx="112" sy="-48" r="88" cx="116" cy="-136" />
            <arc ex="48" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <line x2="48" y1="-144" y2="-144" x1="112" />
            <arc ex="112" ey="-144" sx="192" sy="-96" r="88" cx="116" cy="-56" />
            <line x2="48" y1="-48" y2="-48" x1="112" />
        </blockdef>
        <blockdef name="and3">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="64" y1="-192" y2="-192" x1="0" />
            <line x2="192" y1="-128" y2="-128" x1="256" />
            <line x2="144" y1="-176" y2="-176" x1="64" />
            <line x2="64" y1="-80" y2="-80" x1="144" />
            <arc ex="144" ey="-176" sx="144" sy="-80" r="48" cx="144" cy="-128" />
            <line x2="64" y1="-64" y2="-192" x1="64" />
        </blockdef>
        <blockdef name="delay_led">
            <timestamp>2016-1-11T15:31:25</timestamp>
            <line x2="0" y1="32" y2="32" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <rect width="256" x="64" y="-128" height="192" />
        </blockdef>
        <blockdef name="split24_20s_to_1x">
            <timestamp>2016-1-15T14:11:7</timestamp>
            <line x2="384" y1="224" y2="224" x1="320" />
            <line x2="384" y1="32" y2="32" x1="320" />
            <line x2="384" y1="96" y2="96" x1="320" />
            <line x2="384" y1="160" y2="160" x1="320" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="256" x="64" y="-192" height="448" />
        </blockdef>
        <blockdef name="fir_2x">
            <timestamp>2016-2-5T10:53:49</timestamp>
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
        <blockdef name="bus24_20_to_18noovf">
            <timestamp>2016-2-1T10:54:21</timestamp>
            <rect width="304" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="368" y="-44" height="24" />
            <line x2="432" y1="-32" y2="-32" x1="368" />
        </blockdef>
        <block symbolname="inv" name="XLXI_85">
            <blockpin signalname="XLXN_1143" name="I" />
            <blockpin signalname="XLXN_243" name="O" />
        </block>
        <block symbolname="async_reset2" name="XLXI_86">
            <blockpin signalname="XLXN_848" name="aresetn_in" />
            <blockpin signalname="XLXN_1197" name="aclk" />
            <blockpin signalname="XLXN_1143" name="aresetn_out" />
        </block>
        <block symbolname="ibufg" name="XLXI_116">
            <blockpin signalname="ADI_PDCLK" name="I" />
            <blockpin signalname="XLXN_678" name="O" />
        </block>
        <block symbolname="fjkc" name="XLXI_131">
            <blockpin signalname="XLXN_1197" name="C" />
            <blockpin signalname="XLXN_659" name="CLR" />
            <blockpin signalname="XLXN_1201" name="J" />
            <blockpin signalname="XLXN_1205" name="K" />
            <blockpin signalname="XLXN_698" name="Q" />
        </block>
        <block symbolname="async_reset2" name="XLXI_137">
            <blockpin signalname="XLXN_1196" name="aresetn_in" />
            <blockpin signalname="XLXN_678" name="aclk" />
            <blockpin signalname="XLXN_914" name="aresetn_out" />
        </block>
        <block symbolname="async_reset2" name="XLXI_138">
            <blockpin signalname="XLXN_683" name="aresetn_in" />
            <blockpin signalname="XLXN_1197" name="aclk" />
            <blockpin signalname="XLXN_1142" name="aresetn_out" />
        </block>
        <block symbolname="inv" name="XLXI_139">
            <blockpin signalname="XLXN_1142" name="I" />
            <blockpin signalname="XLXN_659" name="O" />
        </block>
        <block symbolname="fifo_in" name="XLXI_140">
            <blockpin signalname="XLXN_698" name="m_aclk_en" />
            <blockpin signalname="XLXN_1197" name="s_aclk" />
            <blockpin signalname="XLXN_1142" name="s_aresetn" />
            <blockpin signalname="XLXN_602" name="m_axis_tvalid" />
            <blockpin signalname="XLXN_601" name="m_axis_tready" />
            <blockpin signalname="XLXN_600(7:0)" name="m_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_712" name="s_axis_tvalid" />
            <blockpin signalname="XLXN_704" name="s_axis_tready" />
            <blockpin signalname="XLXN_705(7:0)" name="s_axis_tdata(7:0)" />
            <blockpin name="axis_prog_empty" />
        </block>
        <block symbolname="fifo_in_add" name="XLXI_141">
            <blockpin signalname="XLXN_1197" name="s_aclk" />
            <blockpin signalname="XLXN_1142" name="s_aresetn" />
            <blockpin signalname="XLXN_712" name="m_axis_tvalid" />
            <blockpin signalname="XLXN_704" name="m_axis_tready" />
            <blockpin signalname="XLXN_705(7:0)" name="m_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_802" name="s_axis_tvalid" />
            <blockpin signalname="XLXN_803" name="s_axis_tready" />
            <blockpin signalname="XLXN_804(7:0)" name="s_axis_tdata(7:0)" />
        </block>
        <block symbolname="fifo_in_add_1k" name="XLXI_147">
            <blockpin signalname="XLXN_1197" name="s_aclk" />
            <blockpin signalname="XLXN_1142" name="s_aresetn" />
            <blockpin signalname="XLXN_802" name="m_axis_tvalid" />
            <blockpin signalname="XLXN_803" name="m_axis_tready" />
            <blockpin signalname="XLXN_804(7:0)" name="m_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_807" name="s_axis_tvalid" />
            <blockpin signalname="XLXN_809" name="s_axis_tready" />
            <blockpin signalname="XLXN_808(7:0)" name="s_axis_tdata(7:0)" />
            <blockpin signalname="XLXN_1201" name="axis_prog_full" />
        </block>
        <block symbolname="clock_gen" name="XLXI_152">
            <blockpin signalname="IFCLK" name="clk_in1" />
            <blockpin signalname="XLXN_1197" name="clk_out1" />
            <blockpin signalname="XLXN_847" name="locked" />
            <blockpin signalname="XLXN_846" name="clk_valid" />
        </block>
        <block symbolname="constant" name="XLXI_153">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="sram_nce" name="O" />
        </block>
        <block symbolname="and2" name="XLXI_154">
            <blockpin signalname="XLXN_846" name="I0" />
            <blockpin signalname="XLXN_847" name="I1" />
            <blockpin signalname="XLXN_848" name="O" />
        </block>
        <block symbolname="dab_kcpsm6_spi_flash" name="XLXI_155">
            <blockpin signalname="uart_rx" name="uart_rx" />
            <blockpin signalname="spi_flash_miso" name="spi_miso" />
            <blockpin signalname="XLXN_809" name="axis_m_tready" />
            <blockpin signalname="XLXN_243" name="cpu_rst" />
            <blockpin signalname="XLXN_1197" name="clk" />
            <blockpin signalname="uart_tx" name="uart_tx" />
            <blockpin signalname="spi_flash_mosi" name="spi_mosi" />
            <blockpin signalname="spi_flash_clk" name="spi_sclk" />
            <blockpin signalname="XLXN_807" name="axis_m_tvalid" />
            <blockpin signalname="XLXN_683" name="axis_m_aresetn" />
            <blockpin signalname="spi_ss(5:0)" name="spi_ss(5:0)" />
            <blockpin signalname="XLXN_808(7:0)" name="axis_m_dout(7:0)" />
            <blockpin signalname="clear_data_n" name="clear_data_n" />
        </block>
        <block symbolname="fifo_out_18bit" name="XLXI_158">
            <blockpin signalname="XLXN_902" name="rst" />
            <blockpin signalname="XLXN_1197" name="wr_clk" />
            <blockpin signalname="XLXN_1176(17:0)" name="din(17:0)" />
            <blockpin signalname="XLXN_1187" name="wr_en" />
            <blockpin signalname="XLXN_910" name="full" />
            <blockpin signalname="XLXN_678" name="rd_clk" />
            <blockpin signalname="ADI_D(17:0)" name="dout(17:0)" />
            <blockpin signalname="XLXN_914" name="rd_en" />
            <blockpin signalname="XLXN_912" name="empty" />
            <blockpin signalname="XLXN_920" name="valid" />
        </block>
        <block symbolname="inv" name="XLXI_161">
            <blockpin signalname="XLXN_1196" name="I" />
            <blockpin signalname="XLXN_902" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_165">
            <blockpin signalname="XLXN_910" name="I" />
            <blockpin signalname="XLXN_1188" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_171">
            <blockpin signalname="XLXN_912" name="I" />
            <blockpin signalname="XLXN_919" name="O" />
        </block>
        <block symbolname="and2" name="XLXI_172">
            <blockpin signalname="XLXN_920" name="I0" />
            <blockpin signalname="XLXN_919" name="I1" />
            <blockpin signalname="ADI_TXENABLE" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_227">
            <blockpin signalname="XLXN_1196" name="I" />
            <blockpin signalname="XLXN_1110" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_228">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1111" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_254">
            <blockpin signalname="XLXN_1192" name="I" />
            <blockpin signalname="XLXN_1149" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_255">
            <blockpin signalname="XLXN_1127" name="I" />
            <blockpin signalname="XLXN_1131" name="O" />
        </block>
        <block symbolname="and3" name="XLXI_258">
            <blockpin signalname="XLXN_1129" name="I0" />
            <blockpin signalname="XLXN_1149" name="I1" />
            <blockpin signalname="XLXN_1187" name="I2" />
            <blockpin signalname="XLXN_1136" name="O" />
        </block>
        <block symbolname="dab_preparator" name="XLXI_262">
            <blockpin signalname="XLXN_600(7:0)" name="in_tdata(7:0)" />
            <blockpin signalname="XLXN_1197" name="aclk" />
            <blockpin signalname="XLXN_602" name="in_tvalid" />
            <blockpin signalname="XLXN_1174" name="out_tready" />
            <blockpin signalname="XLXN_1143" name="aresetn" />
            <blockpin signalname="sram_databus(7:0)" name="sram_databus(7:0)" />
            <blockpin signalname="XLXN_601" name="in_tready" />
            <blockpin signalname="XLXN_1173" name="out_tvalid" />
            <blockpin signalname="XLXN_953(15:0)" name="out_tdata(15:0)" />
            <blockpin signalname="sram_noe" name="sram_noe" />
            <blockpin signalname="sram_nwe" name="sram_nwe" />
            <blockpin signalname="sram_addr(16:0)" name="sram_addr(16:0)" />
            <blockpin signalname="XLXN_1196" name="aresetn_out" />
            <blockpin signalname="XLXN_1198" name="fft_overflow_err" />
        </block>
        <block symbolname="delay_led" name="XLXI_264">
            <blockpin signalname="XLXN_1144" name="led_in" />
            <blockpin signalname="XLXN_1197" name="aclk" />
            <blockpin signalname="overflow2" name="led_out" />
            <blockpin signalname="XLXN_1196" name="aresetn" />
        </block>
        <block symbolname="or2" name="XLXI_265">
            <blockpin signalname="XLXN_1135" name="I0" />
            <blockpin signalname="XLXN_1136" name="I1" />
            <blockpin signalname="XLXN_1144" name="O" />
        </block>
        <block symbolname="split24_20s_to_1x" name="XLXI_266">
            <blockpin signalname="XLXN_1191(23:0)" name="in_data(23:0)" />
            <blockpin signalname="XLXN_1192" name="d19" />
            <blockpin signalname="XLXN_1194" name="d18" />
            <blockpin signalname="XLXN_1195" name="d17" />
            <blockpin name="d20" />
        </block>
        <block symbolname="and3" name="XLXI_270">
            <blockpin signalname="XLXN_1131" name="I0" />
            <blockpin signalname="XLXN_1192" name="I1" />
            <blockpin signalname="XLXN_1187" name="I2" />
            <blockpin signalname="XLXN_1135" name="O" />
        </block>
        <block symbolname="or2" name="XLXI_271">
            <blockpin signalname="XLXN_1195" name="I0" />
            <blockpin signalname="XLXN_1194" name="I1" />
            <blockpin signalname="XLXN_1129" name="O" />
        </block>
        <block symbolname="and2" name="XLXI_272">
            <blockpin signalname="XLXN_1194" name="I0" />
            <blockpin signalname="XLXN_1195" name="I1" />
            <blockpin signalname="XLXN_1127" name="O" />
        </block>
        <block symbolname="fjkc" name="XLXI_274">
            <blockpin signalname="XLXN_1197" name="C" />
            <blockpin signalname="XLXN_1110" name="CLR" />
            <blockpin signalname="XLXN_1144" name="J" />
            <blockpin signalname="XLXN_1111" name="K" />
            <blockpin signalname="overflow1" name="Q" />
        </block>
        <block symbolname="fir_2x" name="XLXI_277">
            <blockpin signalname="XLXN_1173" name="s_axis_data_tvalid" />
            <blockpin signalname="XLXN_1174" name="s_axis_data_tready" />
            <blockpin signalname="XLXN_953(15:0)" name="s_axis_data_tdata(15:0)" />
            <blockpin signalname="XLXN_1197" name="aclk" />
            <blockpin signalname="XLXN_1196" name="aresetn" />
            <blockpin signalname="XLXN_1187" name="m_axis_data_tvalid" />
            <blockpin signalname="XLXN_1188" name="m_axis_data_tready" />
            <blockpin signalname="XLXN_1191(23:0)" name="m_axis_data_tdata(23:0)" />
        </block>
        <block symbolname="fjkc" name="XLXI_282">
            <blockpin signalname="XLXN_1197" name="C" />
            <blockpin signalname="XLXN_902" name="CLR" />
            <blockpin signalname="XLXN_1198" name="J" />
            <blockpin signalname="XLXN_1200" name="K" />
            <blockpin signalname="overflow" name="Q" />
        </block>
        <block symbolname="constant" name="XLXI_283">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1200" name="O" />
        </block>
        <block symbolname="bus24_20_to_18noovf" name="XLXI_285">
            <blockpin signalname="XLXN_1191(23:0)" name="data_in(23:0)" />
            <blockpin signalname="XLXN_1176(17:0)" name="data_out(17:0)" />
        </block>
        <block symbolname="constant" name="XLXI_286">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1205" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <branch name="sram_databus(7:0)">
            <wire x2="4848" y1="800" y2="800" x1="4144" />
            <wire x2="5280" y1="176" y2="176" x1="4848" />
            <wire x2="4848" y1="176" y2="800" x1="4848" />
        </branch>
        <branch name="sram_noe">
            <wire x2="4800" y1="544" y2="544" x1="4144" />
            <wire x2="5280" y1="32" y2="32" x1="4800" />
            <wire x2="4800" y1="32" y2="544" x1="4800" />
        </branch>
        <branch name="sram_nwe">
            <wire x2="4816" y1="608" y2="608" x1="4144" />
            <wire x2="5280" y1="80" y2="80" x1="4816" />
            <wire x2="4816" y1="80" y2="608" x1="4816" />
        </branch>
        <branch name="sram_addr(16:0)">
            <wire x2="4832" y1="672" y2="672" x1="4144" />
            <wire x2="5280" y1="128" y2="128" x1="4832" />
            <wire x2="4832" y1="128" y2="672" x1="4832" />
        </branch>
        <bustap x2="4384" y1="2128" y2="2128" x1="4288" />
        <bustap x2="4384" y1="2080" y2="2080" x1="4288" />
        <bustap x2="4384" y1="2032" y2="2032" x1="4288" />
        <iomarker fontsize="28" x="4592" y="2080" name="spi_ss(1)" orien="R0" />
        <branch name="spi_ss(1)">
            <wire x2="4592" y1="2080" y2="2080" x1="4384" />
        </branch>
        <iomarker fontsize="28" x="4592" y="2032" name="spi_ss(0)" orien="R0" />
        <branch name="spi_ss(0)">
            <wire x2="4592" y1="2032" y2="2032" x1="4384" />
        </branch>
        <branch name="spi_ss(2)">
            <wire x2="4592" y1="2128" y2="2128" x1="4384" />
        </branch>
        <iomarker fontsize="28" x="4592" y="2128" name="spi_ss(2)" orien="R0" />
        <bustap x2="4384" y1="1984" y2="1984" x1="4288" />
        <branch name="spi_ss(3)">
            <wire x2="4592" y1="1984" y2="1984" x1="4384" />
        </branch>
        <iomarker fontsize="28" x="4592" y="1984" name="spi_ss(3)" orien="R0" />
        <branch name="spi_flash_clk">
            <wire x2="4368" y1="1744" y2="1744" x1="4176" />
        </branch>
        <branch name="spi_flash_mosi">
            <wire x2="4368" y1="1680" y2="1680" x1="4176" />
        </branch>
        <branch name="uart_tx">
            <wire x2="4240" y1="1616" y2="1616" x1="4176" />
            <wire x2="4704" y1="1472" y2="1472" x1="4240" />
            <wire x2="4240" y1="1472" y2="1616" x1="4240" />
        </branch>
        <branch name="uart_rx">
            <wire x2="4704" y1="1424" y2="1424" x1="3680" />
            <wire x2="3680" y1="1424" y2="1616" x1="3680" />
            <wire x2="3696" y1="1616" y2="1616" x1="3680" />
        </branch>
        <branch name="spi_flash_miso">
            <wire x2="4272" y1="1488" y2="1488" x1="3600" />
            <wire x2="4272" y1="1488" y2="1616" x1="4272" />
            <wire x2="4368" y1="1616" y2="1616" x1="4272" />
            <wire x2="3600" y1="1488" y2="1712" x1="3600" />
            <wire x2="3696" y1="1712" y2="1712" x1="3600" />
        </branch>
        <iomarker fontsize="28" x="4368" y="1680" name="spi_flash_mosi" orien="R0" />
        <iomarker fontsize="28" x="4368" y="1744" name="spi_flash_clk" orien="R0" />
        <iomarker fontsize="28" x="4368" y="1616" name="spi_flash_miso" orien="R0" />
        <branch name="spi_ss(5:0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4288" y="1936" type="branch" />
            <wire x2="4288" y1="1936" y2="1936" x1="4176" />
            <wire x2="4288" y1="1936" y2="1984" x1="4288" />
            <wire x2="4288" y1="1984" y2="2032" x1="4288" />
            <wire x2="4288" y1="2032" y2="2080" x1="4288" />
            <wire x2="4288" y1="2080" y2="2128" x1="4288" />
            <wire x2="4288" y1="2128" y2="2176" x1="4288" />
            <wire x2="4288" y1="2176" y2="2224" x1="4288" />
        </branch>
        <bustap x2="4384" y1="2176" y2="2176" x1="4288" />
        <bustap x2="4384" y1="2224" y2="2224" x1="4288" />
        <branch name="spi_ss(4)">
            <wire x2="4592" y1="2176" y2="2176" x1="4384" />
        </branch>
        <branch name="spi_ss(5)">
            <wire x2="4592" y1="2224" y2="2224" x1="4384" />
        </branch>
        <iomarker fontsize="28" x="4592" y="2176" name="spi_ss(4)" orien="R0" />
        <iomarker fontsize="28" x="4592" y="2224" name="spi_ss(5)" orien="R0" />
        <branch name="XLXN_243">
            <wire x2="3696" y1="1904" y2="1904" x1="3536" />
        </branch>
        <iomarker fontsize="28" x="5280" y="32" name="sram_noe" orien="R0" />
        <iomarker fontsize="28" x="5280" y="80" name="sram_nwe" orien="R0" />
        <iomarker fontsize="28" x="5280" y="128" name="sram_addr(16:0)" orien="R0" />
        <iomarker fontsize="28" x="5280" y="176" name="sram_databus(7:0)" orien="R0" />
        <instance x="3312" y="1936" name="XLXI_85" orien="R0" />
        <iomarker fontsize="28" x="4704" y="1472" name="uart_tx" orien="R0" />
        <iomarker fontsize="28" x="4704" y="1424" name="uart_rx" orien="R0" />
        <branch name="XLXN_600(7:0)">
            <wire x2="3664" y1="320" y2="320" x1="2736" />
            <wire x2="3664" y1="320" y2="352" x1="3664" />
            <wire x2="3680" y1="352" y2="352" x1="3664" />
        </branch>
        <branch name="XLXN_601">
            <wire x2="4160" y1="288" y2="288" x1="2736" />
            <wire x2="4160" y1="288" y2="352" x1="4160" />
            <wire x2="4160" y1="352" y2="352" x1="4144" />
        </branch>
        <branch name="ADI_PDCLK">
            <wire x2="6704" y1="976" y2="976" x1="6432" />
        </branch>
        <instance x="6432" y="1008" name="XLXI_116" orien="M0" />
        <instance x="3184" y="1680" name="XLXI_131" orien="R0" />
        <branch name="XLXN_659">
            <wire x2="3184" y1="1648" y2="1648" x1="3152" />
        </branch>
        <instance x="4336" y="1248" name="XLXI_138" orien="R0">
        </instance>
        <branch name="XLXN_683">
            <wire x2="4256" y1="1872" y2="1872" x1="4176" />
            <wire x2="4256" y1="1152" y2="1872" x1="4256" />
            <wire x2="4336" y1="1152" y2="1152" x1="4256" />
        </branch>
        <instance x="2928" y="1680" name="XLXI_139" orien="R0" />
        <branch name="XLXN_698">
            <wire x2="3584" y1="224" y2="224" x1="2736" />
            <wire x2="3584" y1="224" y2="1424" x1="3584" />
            <wire x2="3584" y1="1424" y2="1424" x1="3568" />
        </branch>
        <instance x="1904" y="-528" name="XLXI_140" orien="R0">
        </instance>
        <branch name="XLXN_602">
            <wire x2="3200" y1="256" y2="256" x1="2736" />
            <wire x2="3200" y1="256" y2="576" x1="3200" />
            <wire x2="3680" y1="576" y2="576" x1="3200" />
        </branch>
        <instance x="1856" y="384" name="XLXI_141" orien="R0">
        </instance>
        <branch name="XLXN_704">
            <wire x2="1904" y1="288" y2="288" x1="1872" />
            <wire x2="1872" y1="288" y2="864" x1="1872" />
            <wire x2="2800" y1="864" y2="864" x1="1872" />
            <wire x2="2800" y1="864" y2="1200" x1="2800" />
            <wire x2="2800" y1="1200" y2="1200" x1="2688" />
        </branch>
        <branch name="XLXN_705(7:0)">
            <wire x2="1904" y1="320" y2="320" x1="1856" />
            <wire x2="1856" y1="320" y2="816" x1="1856" />
            <wire x2="2752" y1="816" y2="816" x1="1856" />
            <wire x2="2752" y1="816" y2="1232" x1="2752" />
            <wire x2="2752" y1="1232" y2="1232" x1="2688" />
        </branch>
        <branch name="XLXN_712">
            <wire x2="1904" y1="256" y2="256" x1="1840" />
            <wire x2="1840" y1="256" y2="848" x1="1840" />
            <wire x2="2816" y1="848" y2="848" x1="1840" />
            <wire x2="2816" y1="848" y2="1168" x1="2816" />
            <wire x2="2816" y1="1168" y2="1168" x1="2688" />
        </branch>
        <instance x="6160" y="832" name="XLXI_137" orien="R0">
        </instance>
        <branch name="XLXN_678">
            <wire x2="6144" y1="976" y2="976" x1="6096" />
            <wire x2="6208" y1="976" y2="976" x1="6144" />
            <wire x2="6160" y1="800" y2="800" x1="6144" />
            <wire x2="6144" y1="800" y2="976" x1="6144" />
        </branch>
        <instance x="1856" y="704" name="XLXI_147" orien="R0">
        </instance>
        <branch name="XLXN_802">
            <wire x2="1856" y1="1168" y2="1168" x1="1776" />
            <wire x2="1776" y1="1168" y2="1312" x1="1776" />
            <wire x2="2752" y1="1312" y2="1312" x1="1776" />
            <wire x2="2752" y1="1312" y2="1488" x1="2752" />
            <wire x2="2752" y1="1488" y2="1488" x1="2688" />
        </branch>
        <branch name="XLXN_803">
            <wire x2="1856" y1="1200" y2="1200" x1="1792" />
            <wire x2="1792" y1="1200" y2="1328" x1="1792" />
            <wire x2="2736" y1="1328" y2="1328" x1="1792" />
            <wire x2="2736" y1="1328" y2="1520" x1="2736" />
            <wire x2="2736" y1="1520" y2="1520" x1="2688" />
        </branch>
        <branch name="XLXN_804(7:0)">
            <wire x2="1856" y1="1232" y2="1232" x1="1840" />
            <wire x2="1840" y1="1232" y2="1296" x1="1840" />
            <wire x2="2784" y1="1296" y2="1296" x1="1840" />
            <wire x2="2784" y1="1296" y2="1552" x1="2784" />
            <wire x2="2784" y1="1552" y2="1552" x1="2688" />
        </branch>
        <branch name="XLXN_807">
            <wire x2="1856" y1="1488" y2="1488" x1="1792" />
            <wire x2="1792" y1="1488" y2="2128" x1="1792" />
            <wire x2="4224" y1="2128" y2="2128" x1="1792" />
            <wire x2="4224" y1="1808" y2="1808" x1="4176" />
            <wire x2="4224" y1="1808" y2="2128" x1="4224" />
        </branch>
        <branch name="XLXN_808(7:0)">
            <wire x2="1808" y1="1552" y2="2112" x1="1808" />
            <wire x2="4208" y1="2112" y2="2112" x1="1808" />
            <wire x2="1856" y1="1552" y2="1552" x1="1808" />
            <wire x2="4208" y1="2000" y2="2000" x1="4176" />
            <wire x2="4208" y1="2000" y2="2112" x1="4208" />
        </branch>
        <branch name="XLXN_809">
            <wire x2="1856" y1="1520" y2="1520" x1="1824" />
            <wire x2="1824" y1="1520" y2="1808" x1="1824" />
            <wire x2="3696" y1="1808" y2="1808" x1="1824" />
        </branch>
        <branch name="IFCLK">
            <wire x2="1024" y1="1872" y2="2000" x1="1024" />
            <wire x2="1040" y1="2000" y2="2000" x1="1024" />
            <wire x2="1488" y1="1872" y2="1872" x1="1024" />
            <wire x2="1488" y1="1504" y2="1504" x1="1408" />
            <wire x2="1488" y1="1504" y2="1872" x1="1488" />
        </branch>
        <branch name="ADI_D(17:0)">
            <wire x2="6112" y1="1008" y2="1008" x1="6096" />
            <wire x2="6112" y1="1008" y2="1120" x1="6112" />
            <wire x2="6704" y1="1120" y2="1120" x1="6112" />
        </branch>
        <iomarker fontsize="28" x="6704" y="976" name="ADI_PDCLK" orien="R0" />
        <iomarker fontsize="28" x="6704" y="1040" name="ADI_TXENABLE" orien="R0" />
        <instance x="1040" y="1920" name="XLXI_152" orien="R0">
        </instance>
        <instance x="1792" y="2336" name="XLXI_86" orien="R0">
        </instance>
        <branch name="sram_nce">
            <wire x2="5280" y1="224" y2="224" x1="5248" />
        </branch>
        <iomarker fontsize="28" x="5280" y="224" name="sram_nce" orien="R0" />
        <instance x="5104" y="192" name="XLXI_153" orien="R0">
        </instance>
        <instance x="1760" y="2992" name="XLXI_154" orien="R0" />
        <branch name="XLXN_846">
            <wire x2="1760" y1="2928" y2="2928" x1="1648" />
        </branch>
        <branch name="XLXN_847">
            <wire x2="1696" y1="2896" y2="2896" x1="1648" />
            <wire x2="1696" y1="2864" y2="2896" x1="1696" />
            <wire x2="1760" y1="2864" y2="2864" x1="1696" />
        </branch>
        <branch name="XLXN_848">
            <wire x2="1792" y1="2240" y2="2240" x1="1744" />
            <wire x2="1744" y1="2240" y2="2400" x1="1744" />
            <wire x2="2080" y1="2400" y2="2400" x1="1744" />
            <wire x2="2080" y1="2400" y2="2896" x1="2080" />
            <wire x2="2080" y1="2896" y2="2896" x1="2016" />
        </branch>
        <instance x="3696" y="2032" name="XLXI_155" orien="R0">
        </instance>
        <iomarker fontsize="28" x="4400" y="2352" name="clear_data_n" orien="R0" />
        <branch name="clear_data_n">
            <wire x2="3696" y1="2064" y2="2064" x1="3680" />
            <wire x2="3680" y1="2064" y2="2352" x1="3680" />
            <wire x2="4400" y1="2352" y2="2352" x1="3680" />
        </branch>
        <iomarker fontsize="28" x="1408" y="1504" name="IFCLK" orien="R180" />
        <branch name="ADI_TXENABLE">
            <wire x2="6672" y1="1264" y2="1264" x1="6640" />
            <wire x2="6704" y1="1040" y2="1040" x1="6672" />
            <wire x2="6672" y1="1040" y2="1264" x1="6672" />
        </branch>
        <instance x="5264" y="736" name="XLXI_158" orien="R0">
        </instance>
        <instance x="5184" y="528" name="XLXI_161" orien="R0" />
        <branch name="XLXN_902">
            <wire x2="5072" y1="624" y2="848" x1="5072" />
            <wire x2="5264" y1="848" y2="848" x1="5072" />
            <wire x2="5424" y1="624" y2="624" x1="5072" />
            <wire x2="5424" y1="496" y2="496" x1="5408" />
            <wire x2="5424" y1="496" y2="544" x1="5424" />
            <wire x2="5424" y1="544" y2="624" x1="5424" />
            <wire x2="5504" y1="544" y2="544" x1="5424" />
        </branch>
        <branch name="XLXN_912">
            <wire x2="6144" y1="1232" y2="1232" x1="6096" />
        </branch>
        <branch name="XLXN_914">
            <wire x2="6592" y1="1040" y2="1040" x1="6096" />
            <wire x2="6592" y1="736" y2="736" x1="6544" />
            <wire x2="6592" y1="736" y2="1040" x1="6592" />
        </branch>
        <iomarker fontsize="28" x="6704" y="1120" name="ADI_D(17:0)" orien="R0" />
        <instance x="6144" y="1264" name="XLXI_171" orien="R0" />
        <instance x="6384" y="1360" name="XLXI_172" orien="R0" />
        <branch name="XLXN_919">
            <wire x2="6384" y1="1232" y2="1232" x1="6368" />
        </branch>
        <branch name="XLXN_920">
            <wire x2="6240" y1="1328" y2="1328" x1="6096" />
            <wire x2="6240" y1="1296" y2="1328" x1="6240" />
            <wire x2="6384" y1="1296" y2="1296" x1="6240" />
        </branch>
        <instance x="5552" y="1424" name="XLXI_165" orien="R0" />
        <branch name="XLXN_910">
            <wire x2="5264" y1="1200" y2="1200" x1="5248" />
            <wire x2="5248" y1="1200" y2="1392" x1="5248" />
            <wire x2="5552" y1="1392" y2="1392" x1="5248" />
        </branch>
        <branch name="XLXN_953(15:0)">
            <wire x2="4928" y1="480" y2="480" x1="4144" />
            <wire x2="4928" y1="480" y2="1712" x1="4928" />
            <wire x2="5184" y1="1712" y2="1712" x1="4928" />
        </branch>
        <instance x="5024" y="3136" name="XLXI_227" orien="R0" />
        <branch name="overflow2">
            <wire x2="6816" y1="3200" y2="3200" x1="5696" />
        </branch>
        <branch name="XLXN_1110">
            <wire x2="5312" y1="3104" y2="3104" x1="5248" />
        </branch>
        <branch name="XLXN_1111">
            <wire x2="5312" y1="2880" y2="2880" x1="5232" />
        </branch>
        <instance x="5088" y="2848" name="XLXI_228" orien="R0">
        </instance>
        <instance x="6016" y="2624" name="XLXI_255" orien="R0" />
        <branch name="XLXN_1127">
            <wire x2="6016" y1="2592" y2="2592" x1="6000" />
        </branch>
        <branch name="XLXN_1129">
            <wire x2="6448" y1="2416" y2="2416" x1="6000" />
        </branch>
        <branch name="XLXN_1131">
            <wire x2="6448" y1="2592" y2="2592" x1="6240" />
        </branch>
        <branch name="XLXN_1135">
            <wire x2="6736" y1="2528" y2="2528" x1="6704" />
        </branch>
        <branch name="XLXN_1142">
            <wire x2="1904" y1="192" y2="192" x1="1728" />
            <wire x2="1728" y1="192" y2="960" x1="1728" />
            <wire x2="1728" y1="960" y2="1104" x1="1728" />
            <wire x2="1856" y1="1104" y2="1104" x1="1728" />
            <wire x2="1728" y1="1104" y2="1424" x1="1728" />
            <wire x2="1856" y1="1424" y2="1424" x1="1728" />
            <wire x2="2864" y1="960" y2="960" x1="1728" />
            <wire x2="2864" y1="960" y2="1648" x1="2864" />
            <wire x2="2928" y1="1648" y2="1648" x1="2864" />
            <wire x2="4784" y1="960" y2="960" x1="2864" />
            <wire x2="4784" y1="960" y2="1152" x1="4784" />
            <wire x2="4784" y1="1152" y2="1152" x1="4720" />
        </branch>
        <instance x="3680" y="832" name="XLXI_262" orien="R0">
        </instance>
        <branch name="XLXN_1143">
            <wire x2="2736" y1="2240" y2="2240" x1="2176" />
            <wire x2="2736" y1="1904" y2="2240" x1="2736" />
            <wire x2="2912" y1="1904" y2="1904" x1="2736" />
            <wire x2="3312" y1="1904" y2="1904" x1="2912" />
            <wire x2="3680" y1="800" y2="800" x1="2912" />
            <wire x2="2912" y1="800" y2="1904" x1="2912" />
        </branch>
        <instance x="5312" y="3296" name="XLXI_264" orien="R0">
        </instance>
        <branch name="XLXN_1144">
            <wire x2="5264" y1="2736" y2="2816" x1="5264" />
            <wire x2="5312" y1="2816" y2="2816" x1="5264" />
            <wire x2="5264" y1="2816" y2="3200" x1="5264" />
            <wire x2="5312" y1="3200" y2="3200" x1="5264" />
            <wire x2="6992" y1="2736" y2="2736" x1="5264" />
            <wire x2="6992" y1="2496" y2="2736" x1="6992" />
        </branch>
        <iomarker fontsize="28" x="6816" y="3200" name="overflow2" orien="R0" />
        <instance x="5072" y="2400" name="XLXI_266" orien="R0">
        </instance>
        <instance x="6736" y="2592" name="XLXI_265" orien="R0" />
        <branch name="XLXN_1136">
            <wire x2="6720" y1="2352" y2="2352" x1="6704" />
            <wire x2="6720" y1="2352" y2="2464" x1="6720" />
            <wire x2="6736" y1="2464" y2="2464" x1="6720" />
        </branch>
        <instance x="6448" y="2480" name="XLXI_258" orien="R0" />
        <instance x="6448" y="2656" name="XLXI_270" orien="R0" />
        <instance x="5744" y="2688" name="XLXI_272" orien="R0" />
        <instance x="5744" y="2512" name="XLXI_271" orien="R0" />
        <instance x="5312" y="3136" name="XLXI_274" orien="R0" />
        <instance x="5184" y="1504" name="XLXI_277" orien="R0">
        </instance>
        <branch name="XLXN_1173">
            <wire x2="4912" y1="416" y2="416" x1="4144" />
            <wire x2="4912" y1="416" y2="1584" x1="4912" />
            <wire x2="5184" y1="1584" y2="1584" x1="4912" />
        </branch>
        <branch name="XLXN_1174">
            <wire x2="3680" y1="688" y2="688" x1="3616" />
            <wire x2="3616" y1="688" y2="944" x1="3616" />
            <wire x2="4896" y1="944" y2="944" x1="3616" />
            <wire x2="4896" y1="944" y2="1616" x1="4896" />
            <wire x2="5184" y1="1616" y2="1616" x1="4896" />
        </branch>
        <branch name="XLXN_1176(17:0)">
            <wire x2="5264" y1="976" y2="976" x1="5184" />
            <wire x2="5184" y1="976" y2="1472" x1="5184" />
            <wire x2="5776" y1="1472" y2="1472" x1="5184" />
        </branch>
        <branch name="XLXN_1149">
            <wire x2="6448" y1="2352" y2="2352" x1="6240" />
        </branch>
        <instance x="6016" y="2384" name="XLXI_254" orien="R0" />
        <branch name="XLXN_1187">
            <wire x2="5264" y1="1008" y2="1008" x1="5200" />
            <wire x2="5200" y1="1008" y2="1424" x1="5200" />
            <wire x2="6304" y1="1424" y2="1424" x1="5200" />
            <wire x2="6304" y1="1424" y2="1584" x1="6304" />
            <wire x2="6304" y1="1584" y2="2288" x1="6304" />
            <wire x2="6448" y1="2288" y2="2288" x1="6304" />
            <wire x2="6304" y1="2288" y2="2464" x1="6304" />
            <wire x2="6448" y1="2464" y2="2464" x1="6304" />
            <wire x2="6304" y1="1584" y2="1584" x1="6240" />
        </branch>
        <branch name="XLXN_1188">
            <wire x2="6336" y1="1392" y2="1392" x1="5776" />
            <wire x2="6336" y1="1392" y2="1616" x1="6336" />
            <wire x2="6336" y1="1616" y2="1616" x1="6240" />
        </branch>
        <branch name="XLXN_1191(23:0)">
            <wire x2="6256" y1="2144" y2="2144" x1="5024" />
            <wire x2="5024" y1="2144" y2="2240" x1="5024" />
            <wire x2="5072" y1="2240" y2="2240" x1="5024" />
            <wire x2="6256" y1="1472" y2="1472" x1="6208" />
            <wire x2="6256" y1="1472" y2="1712" x1="6256" />
            <wire x2="6256" y1="1712" y2="2144" x1="6256" />
            <wire x2="6256" y1="1712" y2="1712" x1="6240" />
        </branch>
        <branch name="XLXN_1192">
            <wire x2="5728" y1="2432" y2="2432" x1="5456" />
            <wire x2="5728" y1="2432" y2="2528" x1="5728" />
            <wire x2="6448" y1="2528" y2="2528" x1="5728" />
            <wire x2="5728" y1="2352" y2="2432" x1="5728" />
            <wire x2="6016" y1="2352" y2="2352" x1="5728" />
        </branch>
        <branch name="XLXN_1194">
            <wire x2="5600" y1="2496" y2="2496" x1="5456" />
            <wire x2="5600" y1="2496" y2="2624" x1="5600" />
            <wire x2="5744" y1="2624" y2="2624" x1="5600" />
            <wire x2="5600" y1="2384" y2="2496" x1="5600" />
            <wire x2="5744" y1="2384" y2="2384" x1="5600" />
        </branch>
        <branch name="XLXN_1195">
            <wire x2="5616" y1="2560" y2="2560" x1="5456" />
            <wire x2="5744" y1="2560" y2="2560" x1="5616" />
            <wire x2="5616" y1="2448" y2="2560" x1="5616" />
            <wire x2="5744" y1="2448" y2="2448" x1="5616" />
        </branch>
        <branch name="XLXN_1196">
            <wire x2="5008" y1="736" y2="736" x1="4144" />
            <wire x2="5008" y1="736" y2="2064" x1="5008" />
            <wire x2="5184" y1="2064" y2="2064" x1="5008" />
            <wire x2="5008" y1="2064" y2="3104" x1="5008" />
            <wire x2="5024" y1="3104" y2="3104" x1="5008" />
            <wire x2="5008" y1="3104" y2="3328" x1="5008" />
            <wire x2="5312" y1="3328" y2="3328" x1="5008" />
            <wire x2="6160" y1="736" y2="736" x1="5008" />
            <wire x2="5008" y1="496" y2="736" x1="5008" />
            <wire x2="5184" y1="496" y2="496" x1="5008" />
        </branch>
        <branch name="XLXN_1197">
            <wire x2="1728" y1="2000" y2="2000" x1="1648" />
            <wire x2="2832" y1="2000" y2="2000" x1="1728" />
            <wire x2="3696" y1="2000" y2="2000" x1="2832" />
            <wire x2="1728" y1="2000" y2="2304" x1="1728" />
            <wire x2="1792" y1="2304" y2="2304" x1="1728" />
            <wire x2="1760" y1="96" y2="160" x1="1760" />
            <wire x2="1760" y1="160" y2="1072" x1="1760" />
            <wire x2="1856" y1="1072" y2="1072" x1="1760" />
            <wire x2="1760" y1="1072" y2="1392" x1="1760" />
            <wire x2="1856" y1="1392" y2="1392" x1="1760" />
            <wire x2="1904" y1="160" y2="160" x1="1760" />
            <wire x2="2832" y1="96" y2="96" x1="1760" />
            <wire x2="2832" y1="96" y2="464" x1="2832" />
            <wire x2="3680" y1="464" y2="464" x1="2832" />
            <wire x2="2832" y1="464" y2="1280" x1="2832" />
            <wire x2="2832" y1="1280" y2="1552" x1="2832" />
            <wire x2="3184" y1="1552" y2="1552" x1="2832" />
            <wire x2="2832" y1="1552" y2="2000" x1="2832" />
            <wire x2="4320" y1="1280" y2="1280" x1="2832" />
            <wire x2="4944" y1="1280" y2="1280" x1="4320" />
            <wire x2="5056" y1="1280" y2="1280" x1="4944" />
            <wire x2="4944" y1="1280" y2="2000" x1="4944" />
            <wire x2="5184" y1="2000" y2="2000" x1="4944" />
            <wire x2="4944" y1="2000" y2="3008" x1="4944" />
            <wire x2="5312" y1="3008" y2="3008" x1="4944" />
            <wire x2="4944" y1="3008" y2="3264" x1="4944" />
            <wire x2="5312" y1="3264" y2="3264" x1="4944" />
            <wire x2="4336" y1="1216" y2="1216" x1="4320" />
            <wire x2="4320" y1="1216" y2="1280" x1="4320" />
            <wire x2="5056" y1="448" y2="944" x1="5056" />
            <wire x2="5056" y1="944" y2="1280" x1="5056" />
            <wire x2="5264" y1="944" y2="944" x1="5056" />
            <wire x2="5504" y1="448" y2="448" x1="5056" />
        </branch>
        <branch name="XLXN_1198">
            <wire x2="4880" y1="864" y2="864" x1="4144" />
            <wire x2="4880" y1="384" y2="864" x1="4880" />
            <wire x2="5488" y1="384" y2="384" x1="4880" />
            <wire x2="5488" y1="256" y2="384" x1="5488" />
            <wire x2="5504" y1="256" y2="256" x1="5488" />
        </branch>
        <branch name="overflow">
            <wire x2="6688" y1="320" y2="320" x1="5888" />
        </branch>
        <instance x="5504" y="576" name="XLXI_282" orien="R0" />
        <branch name="XLXN_1200">
            <wire x2="5504" y1="320" y2="320" x1="5472" />
        </branch>
        <instance x="5328" y="288" name="XLXI_283" orien="R0">
        </instance>
        <iomarker fontsize="28" x="6688" y="320" name="overflow" orien="R0" />
        <instance x="6208" y="1504" name="XLXI_285" orien="M0">
        </instance>
        <branch name="overflow1">
            <wire x2="6784" y1="2880" y2="2880" x1="5696" />
        </branch>
        <iomarker fontsize="28" x="6784" y="2880" name="overflow1" orien="R0" />
        <branch name="XLXN_1201">
            <wire x2="2944" y1="1600" y2="1600" x1="2688" />
            <wire x2="3184" y1="1360" y2="1360" x1="2944" />
            <wire x2="2944" y1="1360" y2="1600" x1="2944" />
        </branch>
        <instance x="2992" y="1392" name="XLXI_286" orien="R0">
        </instance>
        <branch name="XLXN_1205">
            <wire x2="3184" y1="1424" y2="1424" x1="3136" />
        </branch>
    </sheet>
</drawing>