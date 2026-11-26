<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_4" />
        <signal name="XLXN_5" />
        <signal name="XLXN_6" />
        <signal name="XLXN_7" />
        <signal name="clk" />
        <signal name="rst" />
        <signal name="XLXN_16" />
        <signal name="out1" />
        <signal name="in1" />
        <signal name="XLXN_17" />
        <signal name="XLXN_20" />
        <signal name="XLXN_21" />
        <signal name="XLXN_22" />
        <port polarity="Input" name="clk" />
        <port polarity="Input" name="rst" />
        <port polarity="Output" name="out1" />
        <port polarity="Input" name="in1" />
        <blockdef name="ldpe">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="192" y1="-320" y2="-352" x1="192" />
            <line x2="192" y1="-352" y2="-352" x1="64" />
            <line x2="320" y1="-256" y2="-256" x1="384" />
            <line x2="64" y1="-192" y2="-192" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="64" y1="-256" y2="-256" x1="0" />
            <line x2="64" y1="-352" y2="-352" x1="0" />
            <rect width="256" x="64" y="-320" height="256" />
        </blockdef>
        <blockdef name="gnd">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-96" x1="64" />
            <line x2="52" y1="-48" y2="-48" x1="76" />
            <line x2="60" y1="-32" y2="-32" x1="68" />
            <line x2="40" y1="-64" y2="-64" x1="88" />
            <line x2="64" y1="-64" y2="-80" x1="64" />
            <line x2="64" y1="-128" y2="-96" x1="64" />
        </blockdef>
        <blockdef name="fdc">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="64" y1="-256" y2="-256" x1="0" />
            <line x2="320" y1="-256" y2="-256" x1="384" />
            <rect width="256" x="64" y="-320" height="256" />
            <line x2="80" y1="-112" y2="-128" x1="64" />
            <line x2="64" y1="-128" y2="-144" x1="80" />
            <line x2="192" y1="-64" y2="-32" x1="192" />
            <line x2="64" y1="-32" y2="-32" x1="192" />
        </blockdef>
        <blockdef name="and2b1">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-48" y2="-144" x1="64" />
            <line x2="144" y1="-144" y2="-144" x1="64" />
            <line x2="64" y1="-48" y2="-48" x1="144" />
            <arc ex="144" ey="-144" sx="144" sy="-48" r="48" cx="144" cy="-96" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="40" y1="-64" y2="-64" x1="0" />
            <circle r="12" cx="52" cy="-64" />
        </blockdef>
        <blockdef name="vcc">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-64" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <line x2="32" y1="-64" y2="-64" x1="96" />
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
        <block symbolname="ldpe" name="XLXI_1">
            <blockpin signalname="XLXN_4" name="D" />
            <blockpin signalname="XLXN_22" name="G" />
            <blockpin signalname="XLXN_5" name="GE" />
            <blockpin signalname="in1" name="PRE" />
            <blockpin signalname="XLXN_6" name="Q" />
        </block>
        <block symbolname="gnd" name="XLXI_2">
            <blockpin signalname="XLXN_4" name="G" />
        </block>
        <block symbolname="fdc" name="XLXI_6">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="rst" name="CLR" />
            <blockpin signalname="XLXN_6" name="D" />
            <blockpin signalname="XLXN_7" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_7">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="rst" name="CLR" />
            <blockpin signalname="XLXN_7" name="D" />
            <blockpin signalname="XLXN_16" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_8">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="rst" name="CLR" />
            <blockpin signalname="XLXN_16" name="D" />
            <blockpin signalname="XLXN_20" name="Q" />
        </block>
        <block symbolname="and2b1" name="XLXI_10">
            <blockpin signalname="XLXN_20" name="I0" />
            <blockpin signalname="XLXN_16" name="I1" />
            <blockpin signalname="out1" name="O" />
        </block>
        <block symbolname="vcc" name="XLXI_11">
            <blockpin signalname="XLXN_5" name="P" />
        </block>
        <block symbolname="or2" name="XLXI_12">
            <blockpin signalname="XLXN_20" name="I0" />
            <blockpin signalname="rst" name="I1" />
            <blockpin signalname="XLXN_22" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <attr value="10" name="GridsPerUnit" />
        <instance x="1232" y="1280" name="XLXI_1" orien="R0" />
        <branch name="XLXN_4">
            <wire x2="1232" y1="1024" y2="1024" x1="1120" />
            <wire x2="1120" y1="1024" y2="1280" x1="1120" />
        </branch>
        <instance x="1056" y="1408" name="XLXI_2" orien="R0" />
        <branch name="XLXN_5">
            <wire x2="1040" y1="800" y2="1088" x1="1040" />
            <wire x2="1232" y1="1088" y2="1088" x1="1040" />
        </branch>
        <instance x="1920" y="1280" name="XLXI_6" orien="R0" />
        <instance x="2640" y="1280" name="XLXI_7" orien="R0" />
        <instance x="3360" y="1280" name="XLXI_8" orien="R0" />
        <branch name="XLXN_6">
            <wire x2="1920" y1="1024" y2="1024" x1="1616" />
        </branch>
        <branch name="XLXN_7">
            <wire x2="2640" y1="1024" y2="1024" x1="2304" />
        </branch>
        <branch name="clk">
            <wire x2="1760" y1="1440" y2="1440" x1="576" />
            <wire x2="2480" y1="1440" y2="1440" x1="1760" />
            <wire x2="3200" y1="1440" y2="1440" x1="2480" />
            <wire x2="1920" y1="1152" y2="1152" x1="1760" />
            <wire x2="1760" y1="1152" y2="1440" x1="1760" />
            <wire x2="2640" y1="1152" y2="1152" x1="2480" />
            <wire x2="2480" y1="1152" y2="1440" x1="2480" />
            <wire x2="3360" y1="1152" y2="1152" x1="3200" />
            <wire x2="3200" y1="1152" y2="1440" x1="3200" />
        </branch>
        <iomarker fontsize="28" x="576" y="1440" name="clk" orien="R180" />
        <branch name="rst">
            <wire x2="1760" y1="1792" y2="1792" x1="608" />
            <wire x2="1920" y1="1792" y2="1792" x1="1760" />
            <wire x2="1760" y1="1632" y2="1632" x1="1696" />
            <wire x2="1760" y1="1632" y2="1792" x1="1760" />
            <wire x2="1920" y1="1248" y2="1360" x1="1920" />
            <wire x2="1920" y1="1360" y2="1792" x1="1920" />
            <wire x2="2640" y1="1360" y2="1360" x1="1920" />
            <wire x2="3360" y1="1360" y2="1360" x1="2640" />
            <wire x2="2640" y1="1248" y2="1360" x1="2640" />
            <wire x2="3360" y1="1248" y2="1360" x1="3360" />
        </branch>
        <branch name="XLXN_16">
            <wire x2="3168" y1="1024" y2="1024" x1="3024" />
            <wire x2="3360" y1="1024" y2="1024" x1="3168" />
            <wire x2="3168" y1="848" y2="1024" x1="3168" />
            <wire x2="3984" y1="848" y2="848" x1="3168" />
            <wire x2="3984" y1="848" y2="896" x1="3984" />
            <wire x2="4080" y1="896" y2="896" x1="3984" />
        </branch>
        <instance x="4080" y="1024" name="XLXI_10" orien="R0" />
        <branch name="out1">
            <wire x2="4752" y1="928" y2="928" x1="4336" />
        </branch>
        <instance x="976" y="800" name="XLXI_11" orien="R0" />
        <branch name="in1">
            <wire x2="1232" y1="928" y2="928" x1="560" />
        </branch>
        <iomarker fontsize="28" x="560" y="928" name="in1" orien="R180" />
        <iomarker fontsize="28" x="4752" y="928" name="out1" orien="R0" />
        <iomarker fontsize="28" x="608" y="1792" name="rst" orien="R180" />
        <branch name="XLXN_20">
            <wire x2="4000" y1="1568" y2="1568" x1="1696" />
            <wire x2="4000" y1="1024" y2="1024" x1="3744" />
            <wire x2="4000" y1="1024" y2="1568" x1="4000" />
            <wire x2="4080" y1="960" y2="960" x1="4000" />
            <wire x2="4000" y1="960" y2="1024" x1="4000" />
        </branch>
        <instance x="1696" y="1504" name="XLXI_12" orien="R180" />
        <branch name="XLXN_22">
            <wire x2="1232" y1="1152" y2="1152" x1="1184" />
            <wire x2="1184" y1="1152" y2="1600" x1="1184" />
            <wire x2="1424" y1="1600" y2="1600" x1="1184" />
            <wire x2="1440" y1="1600" y2="1600" x1="1424" />
        </branch>
    </sheet>
</drawing>