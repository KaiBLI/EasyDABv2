<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="m_axis_tvalid" />
        <signal name="s_axis_tready" />
        <signal name="m_axis_tdata(7:0)" />
        <signal name="m_axis_tlast" />
        <signal name="sram_databus_io(7:0)" />
        <signal name="sram_databus_io(3)" />
        <signal name="sram_databus_io(2)" />
        <signal name="sram_databus_io(1)" />
        <signal name="sram_databus_io(0)" />
        <signal name="sram_databus_io(7)" />
        <signal name="sram_databus_io(6)" />
        <signal name="sram_databus_io(5)" />
        <signal name="sram_databus_io(4)" />
        <signal name="sram_databus_o(7:0)" />
        <signal name="sram_databus_o(5)" />
        <signal name="sram_databus_o(4)" />
        <signal name="sram_databus_o(3)" />
        <signal name="sram_databus_o(2)" />
        <signal name="sram_databus_o(1)" />
        <signal name="sram_databus_o(0)" />
        <signal name="sram_databus_o(7)" />
        <signal name="sram_databus_o(6)" />
        <signal name="sram_databus_i(7:0)" />
        <signal name="sram_databus_i(2)" />
        <signal name="sram_databus_i(1)" />
        <signal name="sram_databus_i(0)" />
        <signal name="sram_databus_i(7)" />
        <signal name="sram_databus_i(6)" />
        <signal name="sram_databus_i(5)" />
        <signal name="sram_databus_i(4)" />
        <signal name="sram_databus_i(3)" />
        <signal name="XLXN_57" />
        <signal name="m_axis_tready" />
        <signal name="s_axis_tvalid" />
        <signal name="aresetn" />
        <signal name="aclk" />
        <signal name="s_axis_tdata(7:0)" />
        <signal name="s_axis_tlast(0:0)" />
        <signal name="sram_noe" />
        <signal name="sram_nwe" />
        <signal name="sram_addr(16:0)" />
        <port polarity="Output" name="m_axis_tvalid" />
        <port polarity="Output" name="s_axis_tready" />
        <port polarity="Output" name="m_axis_tdata(7:0)" />
        <port polarity="Output" name="m_axis_tlast" />
        <port polarity="BiDirectional" name="sram_databus_io(7:0)" />
        <port polarity="Input" name="m_axis_tready" />
        <port polarity="Input" name="s_axis_tvalid" />
        <port polarity="Input" name="aresetn" />
        <port polarity="Input" name="aclk" />
        <port polarity="Input" name="s_axis_tdata(7:0)" />
        <port polarity="Input" name="s_axis_tlast(0:0)" />
        <port polarity="Output" name="sram_noe" />
        <port polarity="Output" name="sram_nwe" />
        <port polarity="Output" name="sram_addr(16:0)" />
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
        <blockdef name="timeinterleave_top">
            <timestamp>2015-6-16T10:58:11</timestamp>
            <rect width="496" x="64" y="-576" height="576" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-464" y2="-464" x1="64" />
            <line x2="0" y1="-384" y2="-384" x1="64" />
            <line x2="0" y1="-304" y2="-304" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-156" height="24" />
            <line x2="0" y1="-144" y2="-144" x1="64" />
            <rect width="64" x="0" y="-76" height="24" />
            <line x2="0" y1="-64" y2="-64" x1="64" />
            <line x2="624" y1="-544" y2="-544" x1="560" />
            <line x2="624" y1="-480" y2="-480" x1="560" />
            <line x2="624" y1="-416" y2="-416" x1="560" />
            <line x2="624" y1="-352" y2="-352" x1="560" />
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
        <block symbolname="iobuf" name="XLXI_2">
            <blockpin signalname="sram_databus_o(7)" name="I" />
            <blockpin signalname="sram_databus_io(7)" name="IO" />
            <blockpin signalname="sram_databus_i(7)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_3">
            <blockpin signalname="sram_databus_o(6)" name="I" />
            <blockpin signalname="sram_databus_io(6)" name="IO" />
            <blockpin signalname="sram_databus_i(6)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_4">
            <blockpin signalname="sram_databus_o(5)" name="I" />
            <blockpin signalname="sram_databus_io(5)" name="IO" />
            <blockpin signalname="sram_databus_i(5)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_5">
            <blockpin signalname="sram_databus_o(4)" name="I" />
            <blockpin signalname="sram_databus_io(4)" name="IO" />
            <blockpin signalname="sram_databus_i(4)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_6">
            <blockpin signalname="sram_databus_o(3)" name="I" />
            <blockpin signalname="sram_databus_io(3)" name="IO" />
            <blockpin signalname="sram_databus_i(3)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_7">
            <blockpin signalname="sram_databus_o(2)" name="I" />
            <blockpin signalname="sram_databus_io(2)" name="IO" />
            <blockpin signalname="sram_databus_i(2)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_8">
            <blockpin signalname="sram_databus_o(1)" name="I" />
            <blockpin signalname="sram_databus_io(1)" name="IO" />
            <blockpin signalname="sram_databus_i(1)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="iobuf" name="XLXI_9">
            <blockpin signalname="sram_databus_o(0)" name="I" />
            <blockpin signalname="sram_databus_io(0)" name="IO" />
            <blockpin signalname="sram_databus_i(0)" name="O" />
            <blockpin signalname="XLXN_57" name="T" />
        </block>
        <block symbolname="timeinterleave_top" name="XLXI_10">
            <blockpin signalname="m_axis_tready" name="M_AXIS_TREADY" />
            <blockpin signalname="s_axis_tvalid" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="s_axis_tdata(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="s_axis_tlast(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="sram_databus_i(7:0)" name="sram_databus_V_i(7:0)" />
            <blockpin signalname="m_axis_tvalid" name="M_AXIS_TVALID" />
            <blockpin signalname="s_axis_tready" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_57" name="sram_databus_t" />
            <blockpin signalname="sram_noe" name="sram_noe" />
            <blockpin signalname="sram_nwe" name="sram_nwe" />
            <blockpin signalname="m_axis_tdata(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="m_axis_tlast" name="M_AXIS_TLAST(0:0)" />
            <blockpin signalname="sram_addr(16:0)" name="sram_addr_V(16:0)" />
            <blockpin signalname="sram_databus_o(7:0)" name="sram_databus_V_o(7:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <branch name="m_axis_tvalid">
            <wire x2="1472" y1="272" y2="272" x1="1456" />
            <wire x2="2048" y1="272" y2="272" x1="1472" />
        </branch>
        <branch name="m_axis_tdata(7:0)">
            <wire x2="1472" y1="592" y2="592" x1="1456" />
            <wire x2="2048" y1="592" y2="592" x1="1472" />
        </branch>
        <branch name="m_axis_tlast">
            <wire x2="1472" y1="656" y2="656" x1="1456" />
            <wire x2="2048" y1="656" y2="656" x1="1472" />
        </branch>
        <instance x="464" y="1584" name="XLXI_6" orien="R0" />
        <instance x="464" y="1776" name="XLXI_7" orien="R0" />
        <instance x="464" y="1968" name="XLXI_8" orien="R0" />
        <instance x="464" y="2160" name="XLXI_9" orien="R0" />
        <branch name="sram_databus_io(7:0)">
            <wire x2="1520" y1="1264" y2="1264" x1="864" />
            <wire x2="1520" y1="1264" y2="1424" x1="1520" />
            <wire x2="1520" y1="1424" y2="1488" x1="1520" />
            <wire x2="1520" y1="1488" y2="1664" x1="1520" />
            <wire x2="1520" y1="1664" y2="1840" x1="1520" />
            <wire x2="1520" y1="1840" y2="2016" x1="1520" />
            <wire x2="2032" y1="1424" y2="1424" x1="1520" />
            <wire x2="864" y1="1264" y2="1456" x1="864" />
            <wire x2="864" y1="1456" y2="1648" x1="864" />
            <wire x2="864" y1="1648" y2="1840" x1="864" />
            <wire x2="864" y1="1840" y2="2032" x1="864" />
        </branch>
        <instance x="1104" y="1616" name="XLXI_2" orien="R0" />
        <instance x="1104" y="1792" name="XLXI_3" orien="R0" />
        <instance x="1104" y="1968" name="XLXI_4" orien="R0" />
        <instance x="1104" y="2144" name="XLXI_5" orien="R0" />
        <bustap x2="1424" y1="1488" y2="1488" x1="1520" />
        <bustap x2="1424" y1="1664" y2="1664" x1="1520" />
        <bustap x2="1424" y1="1840" y2="1840" x1="1520" />
        <bustap x2="1424" y1="2016" y2="2016" x1="1520" />
        <bustap x2="768" y1="1456" y2="1456" x1="864" />
        <bustap x2="768" y1="1648" y2="1648" x1="864" />
        <bustap x2="768" y1="1840" y2="1840" x1="864" />
        <bustap x2="768" y1="2032" y2="2032" x1="864" />
        <branch name="sram_databus_io(3)">
            <wire x2="768" y1="1456" y2="1456" x1="688" />
        </branch>
        <branch name="sram_databus_io(2)">
            <wire x2="768" y1="1648" y2="1648" x1="688" />
        </branch>
        <branch name="sram_databus_io(1)">
            <wire x2="768" y1="1840" y2="1840" x1="688" />
        </branch>
        <branch name="sram_databus_io(0)">
            <wire x2="768" y1="2032" y2="2032" x1="688" />
        </branch>
        <branch name="sram_databus_io(7)">
            <wire x2="1424" y1="1488" y2="1488" x1="1328" />
        </branch>
        <branch name="sram_databus_io(6)">
            <wire x2="1424" y1="1664" y2="1664" x1="1328" />
        </branch>
        <branch name="sram_databus_io(5)">
            <wire x2="1424" y1="1840" y2="1840" x1="1328" />
        </branch>
        <branch name="sram_databus_io(4)">
            <wire x2="1424" y1="2016" y2="2016" x1="1328" />
        </branch>
        <bustap x2="992" y1="1488" y2="1488" x1="896" />
        <bustap x2="992" y1="1664" y2="1664" x1="896" />
        <bustap x2="992" y1="1840" y2="1840" x1="896" />
        <bustap x2="992" y1="2016" y2="2016" x1="896" />
        <bustap x2="288" y1="1456" y2="1456" x1="192" />
        <bustap x2="288" y1="1648" y2="1648" x1="192" />
        <bustap x2="288" y1="1840" y2="1840" x1="192" />
        <bustap x2="288" y1="2032" y2="2032" x1="192" />
        <branch name="sram_databus_o(5)">
            <wire x2="1104" y1="1840" y2="1840" x1="992" />
        </branch>
        <branch name="sram_databus_o(4)">
            <wire x2="1104" y1="2016" y2="2016" x1="992" />
        </branch>
        <branch name="sram_databus_o(3)">
            <wire x2="464" y1="1456" y2="1456" x1="288" />
        </branch>
        <branch name="sram_databus_o(2)">
            <wire x2="464" y1="1648" y2="1648" x1="288" />
        </branch>
        <branch name="sram_databus_o(1)">
            <wire x2="464" y1="1840" y2="1840" x1="288" />
        </branch>
        <branch name="sram_databus_o(0)">
            <wire x2="464" y1="2032" y2="2032" x1="288" />
        </branch>
        <branch name="sram_databus_o(7)">
            <wire x2="1104" y1="1488" y2="1488" x1="992" />
        </branch>
        <branch name="sram_databus_o(6)">
            <wire x2="1104" y1="1664" y2="1664" x1="992" />
        </branch>
        <bustap x2="384" y1="2096" y2="2096" x1="288" />
        <bustap x2="384" y1="1904" y2="1904" x1="288" />
        <bustap x2="384" y1="1712" y2="1712" x1="288" />
        <bustap x2="384" y1="1520" y2="1520" x1="288" />
        <branch name="sram_databus_i(7:0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="288" y="1184" type="branch" />
            <wire x2="288" y1="1184" y2="1520" x1="288" />
            <wire x2="288" y1="1520" y2="1712" x1="288" />
            <wire x2="288" y1="1712" y2="1904" x1="288" />
            <wire x2="288" y1="1904" y2="2096" x1="288" />
            <wire x2="720" y1="1184" y2="1184" x1="288" />
            <wire x2="960" y1="1184" y2="1184" x1="720" />
            <wire x2="960" y1="1184" y2="1552" x1="960" />
            <wire x2="960" y1="1552" y2="1728" x1="960" />
            <wire x2="960" y1="1728" y2="1904" x1="960" />
            <wire x2="960" y1="1904" y2="2080" x1="960" />
            <wire x2="720" y1="752" y2="1184" x1="720" />
            <wire x2="832" y1="752" y2="752" x1="720" />
        </branch>
        <bustap x2="1056" y1="1552" y2="1552" x1="960" />
        <bustap x2="1056" y1="1728" y2="1728" x1="960" />
        <bustap x2="1056" y1="1904" y2="1904" x1="960" />
        <bustap x2="1056" y1="2080" y2="2080" x1="960" />
        <branch name="sram_databus_i(2)">
            <wire x2="464" y1="1712" y2="1712" x1="384" />
        </branch>
        <branch name="sram_databus_i(1)">
            <wire x2="464" y1="1904" y2="1904" x1="384" />
        </branch>
        <branch name="sram_databus_i(0)">
            <wire x2="464" y1="2096" y2="2096" x1="384" />
        </branch>
        <branch name="sram_databus_i(7)">
            <wire x2="1104" y1="1552" y2="1552" x1="1056" />
        </branch>
        <branch name="sram_databus_i(6)">
            <wire x2="1104" y1="1728" y2="1728" x1="1056" />
        </branch>
        <branch name="sram_databus_i(5)">
            <wire x2="1104" y1="1904" y2="1904" x1="1056" />
        </branch>
        <branch name="sram_databus_i(4)">
            <wire x2="1104" y1="2080" y2="2080" x1="1056" />
        </branch>
        <branch name="sram_databus_i(3)">
            <wire x2="464" y1="1520" y2="1520" x1="384" />
        </branch>
        <branch name="sram_databus_o(7:0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="192" y="1120" type="branch" />
            <wire x2="192" y1="1120" y2="1456" x1="192" />
            <wire x2="192" y1="1456" y2="1648" x1="192" />
            <wire x2="192" y1="1648" y2="1840" x1="192" />
            <wire x2="192" y1="1840" y2="2032" x1="192" />
            <wire x2="896" y1="1120" y2="1120" x1="192" />
            <wire x2="1552" y1="1120" y2="1120" x1="896" />
            <wire x2="896" y1="1120" y2="1488" x1="896" />
            <wire x2="896" y1="1488" y2="1664" x1="896" />
            <wire x2="896" y1="1664" y2="1840" x1="896" />
            <wire x2="896" y1="1840" y2="2016" x1="896" />
            <wire x2="1552" y1="784" y2="784" x1="1456" />
            <wire x2="1552" y1="784" y2="1120" x1="1552" />
        </branch>
        <branch name="XLXN_57">
            <wire x2="400" y1="1312" y2="1392" x1="400" />
            <wire x2="464" y1="1392" y2="1392" x1="400" />
            <wire x2="400" y1="1392" y2="1584" x1="400" />
            <wire x2="464" y1="1584" y2="1584" x1="400" />
            <wire x2="400" y1="1584" y2="1776" x1="400" />
            <wire x2="464" y1="1776" y2="1776" x1="400" />
            <wire x2="400" y1="1776" y2="1968" x1="400" />
            <wire x2="464" y1="1968" y2="1968" x1="400" />
            <wire x2="1088" y1="1312" y2="1312" x1="400" />
            <wire x2="1584" y1="1312" y2="1312" x1="1088" />
            <wire x2="1088" y1="1312" y2="1424" x1="1088" />
            <wire x2="1088" y1="1424" y2="1600" x1="1088" />
            <wire x2="1104" y1="1600" y2="1600" x1="1088" />
            <wire x2="1088" y1="1600" y2="1776" x1="1088" />
            <wire x2="1104" y1="1776" y2="1776" x1="1088" />
            <wire x2="1088" y1="1776" y2="1952" x1="1088" />
            <wire x2="1104" y1="1952" y2="1952" x1="1088" />
            <wire x2="1104" y1="1424" y2="1424" x1="1088" />
            <wire x2="1584" y1="400" y2="400" x1="1456" />
            <wire x2="1584" y1="400" y2="752" x1="1584" />
            <wire x2="1584" y1="752" y2="1312" x1="1584" />
        </branch>
        <branch name="m_axis_tready">
            <wire x2="2048" y1="176" y2="176" x1="816" />
            <wire x2="816" y1="176" y2="272" x1="816" />
            <wire x2="832" y1="272" y2="272" x1="816" />
        </branch>
        <branch name="aresetn">
            <wire x2="464" y1="64" y2="64" x1="176" />
            <wire x2="640" y1="64" y2="64" x1="464" />
            <wire x2="640" y1="64" y2="432" x1="640" />
            <wire x2="832" y1="432" y2="432" x1="640" />
        </branch>
        <branch name="aclk">
            <wire x2="464" y1="128" y2="128" x1="128" />
            <wire x2="464" y1="128" y2="512" x1="464" />
            <wire x2="832" y1="512" y2="512" x1="464" />
        </branch>
        <branch name="s_axis_tdata(7:0)">
            <wire x2="816" y1="592" y2="592" x1="288" />
            <wire x2="832" y1="592" y2="592" x1="816" />
        </branch>
        <iomarker fontsize="28" x="176" y="64" name="aresetn" orien="R180" />
        <iomarker fontsize="28" x="128" y="128" name="aclk" orien="R180" />
        <branch name="s_axis_tlast(0:0)">
            <wire x2="816" y1="672" y2="672" x1="272" />
            <wire x2="832" y1="672" y2="672" x1="816" />
        </branch>
        <branch name="s_axis_tvalid">
            <wire x2="480" y1="352" y2="352" x1="240" />
            <wire x2="832" y1="352" y2="352" x1="480" />
        </branch>
        <iomarker fontsize="28" x="240" y="208" name="s_axis_tready" orien="R180" />
        <iomarker fontsize="28" x="240" y="352" name="s_axis_tvalid" orien="R180" />
        <branch name="s_axis_tready">
            <wire x2="1616" y1="208" y2="208" x1="240" />
            <wire x2="1616" y1="208" y2="336" x1="1616" />
            <wire x2="1616" y1="336" y2="336" x1="1456" />
        </branch>
        <instance x="832" y="816" name="XLXI_10" orien="R0">
        </instance>
        <branch name="sram_noe">
            <wire x2="1472" y1="464" y2="464" x1="1456" />
            <wire x2="2048" y1="464" y2="464" x1="1472" />
        </branch>
        <branch name="sram_nwe">
            <wire x2="1472" y1="528" y2="528" x1="1456" />
            <wire x2="2048" y1="528" y2="528" x1="1472" />
        </branch>
        <iomarker fontsize="28" x="2048" y="656" name="m_axis_tlast" orien="R0" />
        <iomarker fontsize="28" x="2048" y="592" name="m_axis_tdata(7:0)" orien="R0" />
        <iomarker fontsize="28" x="2048" y="464" name="sram_noe" orien="R0" />
        <iomarker fontsize="28" x="2048" y="528" name="sram_nwe" orien="R0" />
        <iomarker fontsize="28" x="2048" y="272" name="m_axis_tvalid" orien="R0" />
        <iomarker fontsize="28" x="2048" y="176" name="m_axis_tready" orien="R0" />
        <iomarker fontsize="28" x="2032" y="1424" name="sram_databus_io(7:0)" orien="R0" />
        <iomarker fontsize="28" x="272" y="672" name="s_axis_tlast(0:0)" orien="R180" />
        <iomarker fontsize="28" x="288" y="592" name="s_axis_tdata(7:0)" orien="R180" />
        <branch name="sram_addr(16:0)">
            <wire x2="1472" y1="720" y2="720" x1="1456" />
            <wire x2="2048" y1="720" y2="720" x1="1472" />
        </branch>
        <iomarker fontsize="28" x="2048" y="720" name="sram_addr(16:0)" orien="R0" />
    </sheet>
</drawing>