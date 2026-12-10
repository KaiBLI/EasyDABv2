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
        <signal name="m_axis_tready" />
        <signal name="s_axis_tvalid" />
        <signal name="aresetn" />
        <signal name="aclk" />
        <signal name="s_axis_tdata(7:0)" />
        <signal name="s_axis_tlast(0:0)" />
        <signal name="sram_noe" />
        <signal name="sram_nwe" />
        <signal name="sram_addr(16:0)" />
        <signal name="XLXN_58(7:0)" />
        <signal name="XLXN_59" />
        <signal name="XLXN_60(7:0)" />
        <signal name="XLXN_61(7:0)" />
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
        <block symbolname="timeinterleave_top" name="XLXI_10">
            <blockpin signalname="m_axis_tready" name="M_AXIS_TREADY" />
            <blockpin signalname="s_axis_tvalid" name="S_AXIS_TVALID" />
            <blockpin signalname="aresetn" name="aresetn" />
            <blockpin signalname="aclk" name="aclk" />
            <blockpin signalname="s_axis_tdata(7:0)" name="S_AXIS_TDATA(7:0)" />
            <blockpin signalname="s_axis_tlast(0:0)" name="S_AXIS_TLAST(0:0)" />
            <blockpin signalname="XLXN_60(7:0)" name="sram_databus_V_i(7:0)" />
            <blockpin signalname="m_axis_tvalid" name="M_AXIS_TVALID" />
            <blockpin signalname="s_axis_tready" name="S_AXIS_TREADY" />
            <blockpin signalname="XLXN_59" name="sram_databus_t" />
            <blockpin signalname="sram_noe" name="sram_noe" />
            <blockpin signalname="sram_nwe" name="sram_nwe" />
            <blockpin signalname="m_axis_tdata(7:0)" name="M_AXIS_TDATA(7:0)" />
            <blockpin signalname="m_axis_tlast" name="M_AXIS_TLAST(0:0)" />
            <blockpin signalname="sram_addr(16:0)" name="sram_addr_V(16:0)" />
            <blockpin signalname="XLXN_58(7:0)" name="sram_databus_V_o(7:0)" />
        </block>
        <block symbolname="iobuf8" name="XLXI_11">
            <blockpin signalname="XLXN_59" name="t" />
            <blockpin signalname="XLXN_58(7:0)" name="i(7:0)" />
            <blockpin signalname="XLXN_60(7:0)" name="o(7:0)" />
            <blockpin signalname="sram_databus_io(7:0)" name="io(7:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="3520" height="2720">
        <branch name="m_axis_tvalid">
            <wire x2="2048" y1="272" y2="272" x1="1456" />
        </branch>
        <branch name="m_axis_tdata(7:0)">
            <wire x2="2048" y1="592" y2="592" x1="1456" />
        </branch>
        <branch name="m_axis_tlast">
            <wire x2="2048" y1="656" y2="656" x1="1456" />
        </branch>
        <branch name="sram_databus_io(7:0)">
            <wire x2="1920" y1="976" y2="976" x1="1904" />
            <wire x2="2032" y1="976" y2="976" x1="1920" />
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
        <iomarker fontsize="28" x="272" y="672" name="s_axis_tlast(0:0)" orien="R180" />
        <iomarker fontsize="28" x="288" y="592" name="s_axis_tdata(7:0)" orien="R180" />
        <branch name="sram_addr(16:0)">
            <wire x2="1472" y1="720" y2="720" x1="1456" />
            <wire x2="2048" y1="720" y2="720" x1="1472" />
        </branch>
        <iomarker fontsize="28" x="2048" y="720" name="sram_addr(16:0)" orien="R0" />
        <instance x="1520" y="1008" name="XLXI_11" orien="R0">
        </instance>
        <iomarker fontsize="28" x="2032" y="976" name="sram_databus_io(7:0)" orien="R0" />
        <branch name="XLXN_58(7:0)">
            <wire x2="1488" y1="784" y2="784" x1="1456" />
            <wire x2="1488" y1="784" y2="976" x1="1488" />
            <wire x2="1520" y1="976" y2="976" x1="1488" />
        </branch>
        <branch name="XLXN_59">
            <wire x2="1504" y1="400" y2="400" x1="1456" />
            <wire x2="1504" y1="400" y2="912" x1="1504" />
            <wire x2="1520" y1="912" y2="912" x1="1504" />
        </branch>
        <branch name="XLXN_60(7:0)">
            <wire x2="832" y1="752" y2="752" x1="800" />
            <wire x2="800" y1="752" y2="848" x1="800" />
            <wire x2="1424" y1="848" y2="848" x1="800" />
            <wire x2="1968" y1="848" y2="848" x1="1424" />
            <wire x2="1968" y1="848" y2="912" x1="1968" />
            <wire x2="1968" y1="912" y2="912" x1="1904" />
        </branch>
    </sheet>
</drawing>