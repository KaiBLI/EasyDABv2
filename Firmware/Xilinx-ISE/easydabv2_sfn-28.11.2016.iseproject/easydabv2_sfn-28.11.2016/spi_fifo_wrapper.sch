<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="delay_resetn" />
        <signal name="XLXN_1570(7:0)" />
        <signal name="XLXN_1575" />
        <signal name="XLXN_1576" />
        <signal name="XLXN_1577" />
        <signal name="alt_spiram_ce_n(1:0)" />
        <signal name="spiram_ce_n" />
        <signal name="XLXN_1582" />
        <signal name="XLXN_1583" />
        <signal name="clear_data_n" />
        <signal name="XLXN_1590" />
        <signal name="XLXN_1591" />
        <signal name="XLXN_1593" />
        <signal name="alt_spiram_sclk" />
        <signal name="XLXN_1596" />
        <signal name="spiram_miso" />
        <signal name="alt_spiram_miso" />
        <signal name="alt_spiram_sw" />
        <signal name="alt_spiram_mosi" />
        <signal name="spiram_mosi" />
        <signal name="spiram_sclk" />
        <signal name="main_reset" />
        <signal name="aclk" />
        <signal name="m_empty_n" />
        <signal name="m_read" />
        <signal name="m_data(7:0)" />
        <signal name="fillness(7:0)" />
        <signal name="s_write" />
        <signal name="s_full_n" />
        <signal name="s_data(7:0)" />
        <signal name="clear_data_n_cpu" />
        <signal name="disable_sfn" />
        <signal name="disable_spi" />
        <signal name="XLXN_1700" />
        <signal name="XLXN_1702" />
        <signal name="XLXN_1717" />
        <signal name="XLXN_1718(7:0)" />
        <signal name="XLXN_1722(7:0)" />
        <signal name="XLXN_1723" />
        <signal name="XLXN_1724" />
        <signal name="XLXN_1725" />
        <signal name="XLXN_1726" />
        <signal name="XLXN_1729" />
        <signal name="XLXN_1732(7:0)" />
        <signal name="XLXN_1733" />
        <signal name="XLXN_1734" />
        <signal name="XLXN_1737" />
        <signal name="XLXN_1738" />
        <signal name="XLXN_1739" />
        <signal name="XLXN_1740" />
        <port polarity="Input" name="delay_resetn" />
        <port polarity="Output" name="alt_spiram_ce_n(1:0)" />
        <port polarity="Output" name="spiram_ce_n" />
        <port polarity="BiDirectional" name="clear_data_n" />
        <port polarity="Output" name="alt_spiram_sclk" />
        <port polarity="Input" name="spiram_miso" />
        <port polarity="Input" name="alt_spiram_miso" />
        <port polarity="Input" name="alt_spiram_sw" />
        <port polarity="Output" name="alt_spiram_mosi" />
        <port polarity="Output" name="spiram_mosi" />
        <port polarity="Output" name="spiram_sclk" />
        <port polarity="Input" name="main_reset" />
        <port polarity="Input" name="aclk" />
        <port polarity="Output" name="m_empty_n" />
        <port polarity="Input" name="m_read" />
        <port polarity="Output" name="m_data(7:0)" />
        <port polarity="Output" name="fillness(7:0)" />
        <port polarity="Input" name="s_write" />
        <port polarity="Output" name="s_full_n" />
        <port polarity="Input" name="s_data(7:0)" />
        <port polarity="Output" name="clear_data_n_cpu" />
        <port polarity="Input" name="disable_sfn" />
        <port polarity="Input" name="disable_spi" />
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
        <blockdef name="SPI_Master_sram">
            <timestamp>2016-9-12T12:50:48</timestamp>
            <rect width="304" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="432" y1="-288" y2="-288" x1="368" />
            <line x2="432" y1="-208" y2="-208" x1="368" />
            <line x2="432" y1="-128" y2="-128" x1="368" />
            <rect width="64" x="368" y="-60" height="24" />
            <line x2="432" y1="-48" y2="-48" x1="368" />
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
        <blockdef name="split2x1">
            <timestamp>2016-9-5T7:58:38</timestamp>
            <rect width="256" x="64" y="-128" height="128" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="iobuf">
            <timestamp>2009-3-20T10:10:10</timestamp>
            <line x2="128" y1="-128" y2="-128" x1="224" />
            <line x2="128" y1="-64" y2="-64" x1="160" />
            <line x2="160" y1="-128" y2="-64" x1="160" />
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="96" y1="-140" y2="-192" x1="96" />
            <line x2="96" y1="-192" y2="-192" x1="0" />
            <line x2="64" y1="-96" y2="-160" x1="64" />
            <line x2="64" y1="-128" y2="-96" x1="128" />
            <line x2="128" y1="-160" y2="-128" x1="64" />
            <line x2="128" y1="-96" y2="-32" x1="128" />
            <line x2="128" y1="-64" y2="-96" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
        </blockdef>
        <blockdef name="muxcy">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="192" y1="0" y2="-64" x1="192" />
            <line x2="192" y1="-224" y2="-160" x1="192" />
            <line x2="32" y1="-160" y2="-64" x1="96" />
            <line x2="96" y1="-160" y2="-160" x1="224" />
            <line x2="224" y1="-64" y2="-160" x1="288" />
            <line x2="288" y1="-64" y2="-64" x1="32" />
            <line x2="128" y1="0" y2="-64" x1="128" />
            <line x2="56" y1="-96" y2="-96" x1="0" />
        </blockdef>
        <blockdef name="buf">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="0" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-64" y2="0" x1="64" />
        </blockdef>
        <blockdef name="axi_fifo_spi_top">
            <timestamp>2016-5-18T15:41:40</timestamp>
            <rect width="432" x="64" y="-704" height="704" />
            <line x2="0" y1="-672" y2="-672" x1="64" />
            <line x2="0" y1="-608" y2="-608" x1="64" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="560" y1="-672" y2="-672" x1="496" />
            <line x2="560" y1="-576" y2="-576" x1="496" />
            <line x2="560" y1="-480" y2="-480" x1="496" />
            <rect width="64" x="496" y="-396" height="24" />
            <line x2="560" y1="-384" y2="-384" x1="496" />
            <rect width="64" x="496" y="-300" height="24" />
            <line x2="560" y1="-288" y2="-288" x1="496" />
            <rect width="64" x="496" y="-204" height="24" />
            <line x2="560" y1="-192" y2="-192" x1="496" />
            <rect width="64" x="496" y="-108" height="24" />
            <line x2="560" y1="-96" y2="-96" x1="496" />
        </blockdef>
        <blockdef name="fifo_in">
            <timestamp>2016-5-18T15:49:31</timestamp>
            <line x2="32" y1="240" y2="240" style="linewidth:W" x1="0" />
            <line x2="32" y1="272" y2="272" x1="0" />
            <rect width="768" x="32" y="164" height="200" />
            <line x2="32" y1="208" y2="208" x1="0" />
            <line x2="32" y1="176" y2="176" x1="0" />
            <line x2="32" y1="320" y2="320" x1="0" />
            <line x2="32" y1="352" y2="352" x1="0" />
            <line x2="800" y1="240" y2="240" style="linewidth:W" x1="832" />
            <line x2="800" y1="272" y2="272" x1="832" />
            <line x2="800" y1="304" y2="304" x1="832" />
            <line x2="800" y1="336" y2="336" x1="832" />
        </blockdef>
        <blockdef name="fifo_in_add">
            <timestamp>2016-5-18T15:57:45</timestamp>
            <rect width="768" x="32" y="416" height="188" />
            <line x2="800" y1="560" y2="560" x1="832" />
            <line x2="800" y1="592" y2="592" x1="832" />
            <line x2="32" y1="592" y2="592" x1="0" />
            <line x2="32" y1="560" y2="560" x1="0" />
            <line x2="32" y1="528" y2="528" style="linewidth:W" x1="0" />
            <line x2="32" y1="464" y2="464" x1="0" />
            <line x2="32" y1="432" y2="432" x1="0" />
            <line x2="800" y1="528" y2="528" x1="832" />
            <line x2="800" y1="432" y2="432" style="linewidth:W" x1="832" />
            <line x2="800" y1="464" y2="464" x1="832" />
        </blockdef>
        <block symbolname="fjkc" name="XLXI_402">
            <blockpin signalname="aclk" name="C" />
            <blockpin signalname="XLXN_1717" name="CLR" />
            <blockpin signalname="XLXN_1575" name="J" />
            <blockpin signalname="XLXN_1576" name="K" />
            <blockpin signalname="XLXN_1577" name="Q" />
        </block>
        <block symbolname="constant" name="XLXI_404">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1575" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_405">
            <attr value="1" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1576" name="O" />
        </block>
        <block symbolname="split2x1" name="XLXI_406">
            <blockpin signalname="alt_spiram_ce_n(1:0)" name="in_data(1:0)" />
            <blockpin signalname="spiram_ce_n" name="d0" />
            <blockpin signalname="XLXN_1593" name="d1" />
        </block>
        <block symbolname="fjkc" name="XLXI_407">
            <blockpin signalname="aclk" name="C" />
            <blockpin signalname="main_reset" name="CLR" />
            <blockpin signalname="XLXN_1591" name="J" />
            <blockpin signalname="XLXN_1590" name="K" />
            <blockpin signalname="XLXN_1583" name="Q" />
        </block>
        <block symbolname="iobuf" name="XLXI_408">
            <blockpin signalname="XLXN_1593" name="I" />
            <blockpin signalname="clear_data_n" name="IO" />
            <blockpin signalname="clear_data_n_cpu" name="O" />
            <blockpin signalname="XLXN_1582" name="T" />
        </block>
        <block symbolname="inv" name="XLXI_409">
            <blockpin signalname="XLXN_1583" name="I" />
            <blockpin signalname="XLXN_1582" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_410">
            <blockpin signalname="XLXN_1593" name="I" />
            <blockpin signalname="XLXN_1591" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_411">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1590" name="O" />
        </block>
        <block symbolname="muxcy" name="XLXI_412">
            <blockpin signalname="spiram_miso" name="CI" />
            <blockpin signalname="alt_spiram_miso" name="DI" />
            <blockpin signalname="alt_spiram_sw" name="S" />
            <blockpin signalname="XLXN_1596" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_413">
            <blockpin signalname="alt_spiram_mosi" name="I" />
            <blockpin signalname="spiram_mosi" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_414">
            <blockpin signalname="alt_spiram_sclk" name="I" />
            <blockpin signalname="spiram_sclk" name="O" />
        </block>
        <block symbolname="constant" name="XLXI_429">
            <attr value="0" name="CValue">
                <trait delete="all:1 sym:0" />
                <trait editname="all:1 sch:0" />
                <trait valuetype="BitVector 32 Hexadecimal" />
            </attr>
            <blockpin signalname="XLXN_1717" name="O" />
        </block>
        <block symbolname="axi_fifo_spi_top" name="XLXI_430">
            <blockpin signalname="delay_resetn" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="XLXN_1738" name="input_V_V_empty_n" />
            <blockpin signalname="XLXN_1734" name="inbuff_empty" />
            <blockpin signalname="XLXN_1724" name="output_V_V_full_n" />
            <blockpin signalname="XLXN_1726" name="outbuff_full" />
            <blockpin signalname="XLXN_1702" name="tx_done" />
            <blockpin signalname="disable_spi" name="disable_spi" />
            <blockpin signalname="disable_sfn" name="disable_sfn" />
            <blockpin signalname="XLXN_1732(7:0)" name="input_V_V_dout(7:0)" />
            <blockpin signalname="XLXN_1570(7:0)" name="spi_di_V(7:0)" />
            <blockpin signalname="XLXN_1733" name="input_V_V_read" />
            <blockpin signalname="XLXN_1723" name="output_V_V_write" />
            <blockpin signalname="XLXN_1700" name="tx_start" />
            <blockpin signalname="XLXN_1722(7:0)" name="output_V_V_din(7:0)" />
            <blockpin signalname="alt_spiram_ce_n(1:0)" name="spi_ce_n_V(1:0)" />
            <blockpin signalname="XLXN_1718(7:0)" name="spi_do_V(7:0)" />
            <blockpin signalname="fillness(7:0)" name="fillness_V(7:0)" />
        </block>
        <block symbolname="inv" name="XLXI_432">
            <blockpin signalname="delay_resetn" name="I" />
            <blockpin signalname="XLXN_1737" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_433">
            <blockpin signalname="XLXN_1725" name="I" />
            <blockpin signalname="XLXN_1724" name="O" />
        </block>
        <block symbolname="fifo_in_add" name="XLXI_434">
            <blockpin signalname="XLXN_1734" name="prog_empty" />
            <blockpin name="valid" />
            <blockpin signalname="XLXN_1729" name="full" />
            <blockpin signalname="s_write" name="wr_en" />
            <blockpin signalname="s_data(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_1737" name="rst" />
            <blockpin signalname="aclk" name="clk" />
            <blockpin signalname="XLXN_1739" name="empty" />
            <blockpin signalname="XLXN_1732(7:0)" name="dout(7:0)" />
            <blockpin signalname="XLXN_1733" name="rd_en" />
        </block>
        <block symbolname="inv" name="XLXI_435">
            <blockpin signalname="XLXN_1729" name="I" />
            <blockpin signalname="s_full_n" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_436">
            <blockpin signalname="XLXN_1739" name="I" />
            <blockpin signalname="XLXN_1738" name="O" />
        </block>
        <block symbolname="fifo_in" name="XLXI_437">
            <blockpin signalname="XLXN_1722(7:0)" name="din(7:0)" />
            <blockpin signalname="XLXN_1723" name="wr_en" />
            <blockpin signalname="XLXN_1737" name="rst" />
            <blockpin signalname="aclk" name="clk" />
            <blockpin signalname="XLXN_1725" name="full" />
            <blockpin signalname="XLXN_1726" name="prog_full" />
            <blockpin signalname="m_data(7:0)" name="dout(7:0)" />
            <blockpin signalname="m_read" name="rd_en" />
            <blockpin signalname="XLXN_1740" name="empty" />
            <blockpin name="valid" />
        </block>
        <block symbolname="inv" name="XLXI_438">
            <blockpin signalname="XLXN_1740" name="I" />
            <blockpin signalname="m_empty_n" name="O" />
        </block>
        <block symbolname="SPI_Master_sram" name="XLXI_440">
            <blockpin signalname="XLXN_1596" name="MISO" />
            <blockpin signalname="XLXN_1700" name="TX_Start" />
            <blockpin signalname="XLXN_1577" name="clk" />
            <blockpin signalname="delay_resetn" name="rst_n" />
            <blockpin signalname="XLXN_1718(7:0)" name="TX_Data(7:0)" />
            <blockpin signalname="alt_spiram_mosi" name="MOSI" />
            <blockpin signalname="alt_spiram_sclk" name="SCLK" />
            <blockpin signalname="XLXN_1702" name="TX_Done" />
            <blockpin signalname="XLXN_1570(7:0)" name="RX_Data(7:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <branch name="XLXN_1570(7:0)">
            <wire x2="1824" y1="1024" y2="1152" x1="1824" />
            <wire x2="3360" y1="1152" y2="1152" x1="1824" />
            <wire x2="1904" y1="1024" y2="1024" x1="1824" />
            <wire x2="3360" y1="1040" y2="1040" x1="3328" />
            <wire x2="3360" y1="1040" y2="1152" x1="3360" />
        </branch>
        <instance x="2912" y="1568" name="XLXI_402" orien="R0" />
        <instance x="2576" y="1184" name="XLXI_404" orien="R0">
        </instance>
        <instance x="2576" y="1280" name="XLXI_405" orien="R0">
        </instance>
        <branch name="XLXN_1575">
            <wire x2="2800" y1="1216" y2="1216" x1="2720" />
            <wire x2="2800" y1="1216" y2="1248" x1="2800" />
            <wire x2="2912" y1="1248" y2="1248" x1="2800" />
        </branch>
        <branch name="XLXN_1576">
            <wire x2="2912" y1="1312" y2="1312" x1="2720" />
        </branch>
        <branch name="XLXN_1577">
            <wire x2="2896" y1="928" y2="928" x1="2864" />
            <wire x2="2864" y1="928" y2="1136" x1="2864" />
            <wire x2="3344" y1="1136" y2="1136" x1="2864" />
            <wire x2="3344" y1="1136" y2="1312" x1="3344" />
            <wire x2="3344" y1="1312" y2="1312" x1="3296" />
        </branch>
        <instance x="2896" y="1712" name="XLXI_406" orien="R0">
        </instance>
        <branch name="alt_spiram_ce_n(1:0)">
            <wire x2="2848" y1="768" y2="768" x1="2464" />
            <wire x2="2848" y1="768" y2="1616" x1="2848" />
            <wire x2="2848" y1="1616" y2="1760" x1="2848" />
            <wire x2="2928" y1="1760" y2="1760" x1="2848" />
            <wire x2="2896" y1="1616" y2="1616" x1="2848" />
        </branch>
        <iomarker fontsize="28" x="2928" y="1760" name="alt_spiram_ce_n(1:0)" orien="R0" />
        <branch name="spiram_ce_n">
            <wire x2="3312" y1="1616" y2="1616" x1="3280" />
        </branch>
        <iomarker fontsize="28" x="3312" y="1616" name="spiram_ce_n" orien="R0" />
        <instance x="3232" y="2560" name="XLXI_407" orien="R0" />
        <instance x="3888" y="2496" name="XLXI_408" orien="R0" />
        <branch name="XLXN_1582">
            <wire x2="3888" y1="2304" y2="2304" x1="3856" />
        </branch>
        <instance x="3632" y="2336" name="XLXI_409" orien="R0" />
        <branch name="XLXN_1583">
            <wire x2="3632" y1="2304" y2="2304" x1="3616" />
        </branch>
        <branch name="clear_data_n">
            <wire x2="4288" y1="2368" y2="2368" x1="4112" />
        </branch>
        <instance x="2960" y="2272" name="XLXI_410" orien="R0" />
        <instance x="2992" y="2304" name="XLXI_411" orien="R0">
        </instance>
        <branch name="XLXN_1590">
            <wire x2="3184" y1="2336" y2="2336" x1="3136" />
            <wire x2="3184" y1="2304" y2="2336" x1="3184" />
            <wire x2="3232" y1="2304" y2="2304" x1="3184" />
        </branch>
        <branch name="XLXN_1591">
            <wire x2="3232" y1="2240" y2="2240" x1="3184" />
        </branch>
        <branch name="XLXN_1593">
            <wire x2="3616" y1="2096" y2="2096" x1="2944" />
            <wire x2="3616" y1="2096" y2="2368" x1="3616" />
            <wire x2="3888" y1="2368" y2="2368" x1="3616" />
            <wire x2="2944" y1="2096" y2="2240" x1="2944" />
            <wire x2="2960" y1="2240" y2="2240" x1="2944" />
            <wire x2="3616" y1="1680" y2="1680" x1="3280" />
            <wire x2="3616" y1="1680" y2="2096" x1="3616" />
        </branch>
        <branch name="alt_spiram_sclk">
            <wire x2="3376" y1="880" y2="880" x1="3328" />
            <wire x2="3376" y1="880" y2="944" x1="3376" />
            <wire x2="3536" y1="944" y2="944" x1="3376" />
            <wire x2="3536" y1="944" y2="1008" x1="3536" />
            <wire x2="3536" y1="864" y2="944" x1="3536" />
        </branch>
        <branch name="XLXN_1596">
            <wire x2="2912" y1="544" y2="544" x1="2880" />
            <wire x2="2880" y1="544" y2="800" x1="2880" />
            <wire x2="2896" y1="800" y2="800" x1="2880" />
        </branch>
        <instance x="3136" y="736" name="XLXI_412" orien="R270" />
        <branch name="spiram_miso">
            <wire x2="3168" y1="544" y2="544" x1="3136" />
        </branch>
        <iomarker fontsize="28" x="3168" y="544" name="spiram_miso" orien="R0" />
        <branch name="alt_spiram_miso">
            <wire x2="3168" y1="608" y2="608" x1="3136" />
        </branch>
        <iomarker fontsize="28" x="3168" y="608" name="alt_spiram_miso" orien="R0" />
        <branch name="alt_spiram_sw">
            <wire x2="3040" y1="736" y2="752" x1="3040" />
            <wire x2="3152" y1="752" y2="752" x1="3040" />
            <wire x2="3152" y1="672" y2="752" x1="3152" />
            <wire x2="3168" y1="672" y2="672" x1="3152" />
        </branch>
        <iomarker fontsize="28" x="3168" y="672" name="alt_spiram_sw" orien="R0" />
        <iomarker fontsize="28" x="3536" y="1008" name="alt_spiram_sclk" orien="R90" />
        <instance x="3488" y="864" name="XLXI_413" orien="R270" />
        <instance x="3568" y="864" name="XLXI_414" orien="R270" />
        <branch name="spiram_mosi">
            <wire x2="3456" y1="608" y2="640" x1="3456" />
        </branch>
        <iomarker fontsize="28" x="3456" y="608" name="spiram_mosi" orien="R270" />
        <branch name="spiram_sclk">
            <wire x2="3536" y1="608" y2="640" x1="3536" />
        </branch>
        <iomarker fontsize="28" x="3536" y="608" name="spiram_sclk" orien="R270" />
        <branch name="main_reset">
            <wire x2="3232" y1="2528" y2="2528" x1="2928" />
        </branch>
        <branch name="m_empty_n">
            <wire x2="3024" y1="288" y2="288" x1="3008" />
            <wire x2="3088" y1="288" y2="288" x1="3024" />
        </branch>
        <branch name="fillness(7:0)">
            <wire x2="2784" y1="960" y2="960" x1="2464" />
            <wire x2="2832" y1="384" y2="384" x1="2784" />
            <wire x2="2784" y1="384" y2="960" x1="2784" />
        </branch>
        <iomarker fontsize="28" x="2832" y="384" name="fillness(7:0)" orien="R0" />
        <branch name="s_write">
            <wire x2="1936" y1="1536" y2="1536" x1="1424" />
        </branch>
        <branch name="s_full_n">
            <wire x2="1456" y1="1600" y2="1600" x1="1424" />
        </branch>
        <branch name="s_data(7:0)">
            <wire x2="1920" y1="1472" y2="1472" x1="1424" />
            <wire x2="1920" y1="1472" y2="1504" x1="1920" />
            <wire x2="1936" y1="1504" y2="1504" x1="1920" />
        </branch>
        <iomarker fontsize="28" x="1552" y="160" name="aclk" orien="R180" />
        <iomarker fontsize="28" x="1552" y="192" name="delay_resetn" orien="R180" />
        <branch name="clear_data_n_cpu">
            <wire x2="3872" y1="2624" y2="2624" x1="2928" />
            <wire x2="3888" y1="2432" y2="2432" x1="3872" />
            <wire x2="3872" y1="2432" y2="2624" x1="3872" />
        </branch>
        <iomarker fontsize="28" x="2928" y="2624" name="clear_data_n_cpu" orien="R180" />
        <branch name="disable_sfn">
            <wire x2="1904" y1="896" y2="896" x1="1552" />
        </branch>
        <iomarker fontsize="28" x="4288" y="2368" name="clear_data_n" orien="R0" />
        <branch name="disable_spi">
            <wire x2="1904" y1="832" y2="832" x1="1552" />
        </branch>
        <iomarker fontsize="28" x="2928" y="2528" name="main_reset" orien="R180" />
        <branch name="m_data(7:0)">
            <wire x2="2752" y1="112" y2="112" x1="2704" />
            <wire x2="2752" y1="112" y2="192" x1="2752" />
            <wire x2="2912" y1="192" y2="192" x1="2752" />
        </branch>
        <branch name="m_read">
            <wire x2="2912" y1="144" y2="144" x1="2704" />
        </branch>
        <branch name="delay_resetn">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1792" y="192" type="branch" />
            <wire x2="1392" y1="32" y2="80" x1="1392" />
            <wire x2="1456" y1="80" y2="80" x1="1392" />
            <wire x2="1792" y1="32" y2="32" x1="1392" />
            <wire x2="1792" y1="32" y2="192" x1="1792" />
            <wire x2="1792" y1="192" y2="384" x1="1792" />
            <wire x2="1792" y1="384" y2="1104" x1="1792" />
            <wire x2="2832" y1="1104" y2="1104" x1="1792" />
            <wire x2="1904" y1="384" y2="384" x1="1792" />
            <wire x2="1792" y1="192" y2="192" x1="1552" />
            <wire x2="2832" y1="992" y2="1104" x1="2832" />
            <wire x2="2896" y1="992" y2="992" x1="2832" />
        </branch>
        <branch name="aclk">
            <wire x2="1728" y1="160" y2="160" x1="1552" />
            <wire x2="1728" y1="160" y2="448" x1="1728" />
            <wire x2="1728" y1="448" y2="1360" x1="1728" />
            <wire x2="2800" y1="1360" y2="1360" x1="1728" />
            <wire x2="2800" y1="1360" y2="1440" x1="2800" />
            <wire x2="2912" y1="1440" y2="1440" x1="2800" />
            <wire x2="1728" y1="1360" y2="1408" x1="1728" />
            <wire x2="1936" y1="1408" y2="1408" x1="1728" />
            <wire x2="1728" y1="1408" y2="2432" x1="1728" />
            <wire x2="3232" y1="2432" y2="2432" x1="1728" />
            <wire x2="1904" y1="448" y2="448" x1="1728" />
            <wire x2="1872" y1="48" y2="48" x1="1728" />
            <wire x2="1728" y1="48" y2="160" x1="1728" />
        </branch>
        <iomarker fontsize="28" x="2912" y="192" name="m_data(7:0)" orien="R0" />
        <iomarker fontsize="28" x="2912" y="144" name="m_read" orien="R0" />
        <branch name="XLXN_1700">
            <wire x2="2736" y1="576" y2="576" x1="2464" />
            <wire x2="2736" y1="576" y2="864" x1="2736" />
            <wire x2="2896" y1="864" y2="864" x1="2736" />
        </branch>
        <branch name="XLXN_1702">
            <wire x2="1840" y1="768" y2="1168" x1="1840" />
            <wire x2="3376" y1="1168" y2="1168" x1="1840" />
            <wire x2="1904" y1="768" y2="768" x1="1840" />
            <wire x2="3376" y1="960" y2="960" x1="3328" />
            <wire x2="3376" y1="960" y2="1168" x1="3376" />
        </branch>
        <iomarker fontsize="28" x="1552" y="896" name="disable_sfn" orien="R180" />
        <iomarker fontsize="28" x="1552" y="832" name="disable_spi" orien="R180" />
        <instance x="2576" y="1744" name="XLXI_429" orien="R0">
        </instance>
        <branch name="XLXN_1717">
            <wire x2="2832" y1="1776" y2="1776" x1="2720" />
            <wire x2="2832" y1="1536" y2="1776" x1="2832" />
            <wire x2="2912" y1="1536" y2="1536" x1="2832" />
        </branch>
        <instance x="1904" y="1056" name="XLXI_430" orien="R0">
        </instance>
        <branch name="XLXN_1718(7:0)">
            <wire x2="2672" y1="864" y2="864" x1="2464" />
            <wire x2="2672" y1="864" y2="1056" x1="2672" />
            <wire x2="2896" y1="1056" y2="1056" x1="2672" />
        </branch>
        <instance x="1456" y="112" name="XLXI_432" orien="R0" />
        <branch name="XLXN_1722(7:0)">
            <wire x2="1872" y1="112" y2="112" x1="1808" />
            <wire x2="1808" y1="112" y2="320" x1="1808" />
            <wire x2="2528" y1="320" y2="320" x1="1808" />
            <wire x2="2528" y1="320" y2="672" x1="2528" />
            <wire x2="2528" y1="672" y2="672" x1="2464" />
        </branch>
        <branch name="XLXN_1723">
            <wire x2="1872" y1="144" y2="144" x1="1824" />
            <wire x2="1824" y1="144" y2="304" x1="1824" />
            <wire x2="2512" y1="304" y2="304" x1="1824" />
            <wire x2="2512" y1="304" y2="480" x1="2512" />
            <wire x2="2512" y1="480" y2="480" x1="2464" />
        </branch>
        <instance x="1456" y="672" name="XLXI_433" orien="R0" />
        <branch name="XLXN_1724">
            <wire x2="1904" y1="640" y2="640" x1="1680" />
        </branch>
        <branch name="XLXN_1725">
            <wire x2="1856" y1="352" y2="352" x1="1392" />
            <wire x2="1392" y1="352" y2="640" x1="1392" />
            <wire x2="1456" y1="640" y2="640" x1="1392" />
            <wire x2="1872" y1="192" y2="192" x1="1856" />
            <wire x2="1856" y1="192" y2="352" x1="1856" />
        </branch>
        <branch name="XLXN_1726">
            <wire x2="1872" y1="224" y2="224" x1="1840" />
            <wire x2="1840" y1="224" y2="704" x1="1840" />
            <wire x2="1904" y1="704" y2="704" x1="1840" />
        </branch>
        <instance x="1936" y="976" name="XLXI_434" orien="R0">
        </instance>
        <branch name="XLXN_1729">
            <wire x2="1920" y1="1600" y2="1600" x1="1680" />
            <wire x2="1936" y1="1568" y2="1568" x1="1920" />
            <wire x2="1920" y1="1568" y2="1600" x1="1920" />
        </branch>
        <iomarker fontsize="28" x="1424" y="1472" name="s_data(7:0)" orien="R180" />
        <iomarker fontsize="28" x="1424" y="1536" name="s_write" orien="R180" />
        <instance x="1680" y="1632" name="XLXI_435" orien="M0" />
        <iomarker fontsize="28" x="1424" y="1600" name="s_full_n" orien="R180" />
        <branch name="XLXN_1732(7:0)">
            <wire x2="1904" y1="960" y2="960" x1="1856" />
            <wire x2="1856" y1="960" y2="1120" x1="1856" />
            <wire x2="2832" y1="1120" y2="1120" x1="1856" />
            <wire x2="2832" y1="1120" y2="1408" x1="2832" />
            <wire x2="2832" y1="1408" y2="1408" x1="2768" />
        </branch>
        <branch name="XLXN_1733">
            <wire x2="2544" y1="384" y2="384" x1="2464" />
            <wire x2="2544" y1="384" y2="1040" x1="2544" />
            <wire x2="2784" y1="1040" y2="1040" x1="2544" />
            <wire x2="2784" y1="1040" y2="1440" x1="2784" />
            <wire x2="2784" y1="1440" y2="1440" x1="2768" />
        </branch>
        <branch name="XLXN_1734">
            <wire x2="1904" y1="576" y2="576" x1="1888" />
            <wire x2="1888" y1="576" y2="1664" x1="1888" />
            <wire x2="2816" y1="1664" y2="1664" x1="1888" />
            <wire x2="2816" y1="1536" y2="1536" x1="2768" />
            <wire x2="2816" y1="1536" y2="1664" x1="2816" />
        </branch>
        <branch name="XLXN_1737">
            <wire x2="1760" y1="80" y2="80" x1="1680" />
            <wire x2="1872" y1="80" y2="80" x1="1760" />
            <wire x2="1760" y1="80" y2="1440" x1="1760" />
            <wire x2="1936" y1="1440" y2="1440" x1="1760" />
        </branch>
        <instance x="1472" y="544" name="XLXI_436" orien="R0" />
        <branch name="XLXN_1738">
            <wire x2="1904" y1="512" y2="512" x1="1696" />
        </branch>
        <branch name="XLXN_1739">
            <wire x2="1328" y1="512" y2="1376" x1="1328" />
            <wire x2="2816" y1="1376" y2="1376" x1="1328" />
            <wire x2="2816" y1="1376" y2="1504" x1="2816" />
            <wire x2="1472" y1="512" y2="512" x1="1328" />
            <wire x2="2816" y1="1504" y2="1504" x1="2768" />
        </branch>
        <instance x="1872" y="-128" name="XLXI_437" orien="R0">
        </instance>
        <instance x="2784" y="320" name="XLXI_438" orien="R0" />
        <branch name="XLXN_1740">
            <wire x2="2720" y1="176" y2="176" x1="2704" />
            <wire x2="2720" y1="176" y2="288" x1="2720" />
            <wire x2="2784" y1="288" y2="288" x1="2720" />
        </branch>
        <iomarker fontsize="28" x="3088" y="288" name="m_empty_n" orien="R0" />
        <instance x="2896" y="1088" name="XLXI_440" orien="R0">
        </instance>
        <branch name="alt_spiram_mosi">
            <wire x2="3392" y1="800" y2="800" x1="3328" />
            <wire x2="3392" y1="800" y2="880" x1="3392" />
            <wire x2="3456" y1="880" y2="880" x1="3392" />
            <wire x2="3456" y1="880" y2="1008" x1="3456" />
            <wire x2="3456" y1="864" y2="880" x1="3456" />
        </branch>
        <iomarker fontsize="28" x="3456" y="1008" name="alt_spiram_mosi" orien="R90" />
    </sheet>
</drawing>