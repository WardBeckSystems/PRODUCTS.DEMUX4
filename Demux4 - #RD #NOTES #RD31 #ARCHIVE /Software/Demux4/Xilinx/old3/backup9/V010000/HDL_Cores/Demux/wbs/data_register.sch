<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_1" />
        <signal name="XLXN_2" />
        <signal name="XLXN_3" />
        <signal name="XLXN_6" />
        <signal name="XLXN_7" />
        <signal name="XLXN_8" />
        <signal name="XLXN_9" />
        <signal name="XLXN_10" />
        <signal name="XLXN_11" />
        <signal name="XLXN_13" />
        <signal name="clk" />
        <signal name="XLXN_15" />
        <signal name="XLXN_16" />
        <signal name="XLXN_17" />
        <signal name="XLXN_18" />
        <signal name="XLXN_19" />
        <signal name="XLXN_20" />
        <signal name="XLXN_21" />
        <signal name="XLXN_22" />
        <signal name="rst" />
        <signal name="din(9:0)" />
        <signal name="din(9)" />
        <signal name="din(8)" />
        <signal name="din(7)" />
        <signal name="din(6)" />
        <signal name="din(5)" />
        <signal name="din(4)" />
        <signal name="din(3)" />
        <signal name="din(2)" />
        <signal name="din(1)" />
        <signal name="din(0)" />
        <signal name="dout(9:0)" />
        <signal name="dout(9)" />
        <signal name="dout(8)" />
        <signal name="dout(7)" />
        <signal name="dout(6)" />
        <signal name="dout(5)" />
        <signal name="dout(4)" />
        <signal name="dout(3)" />
        <signal name="dout(2)" />
        <signal name="dout(1)" />
        <signal name="dout(0)" />
        <port polarity="Input" name="clk" />
        <port polarity="Input" name="rst" />
        <port polarity="Input" name="din(9:0)" />
        <port polarity="Output" name="dout(9:0)" />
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
        <blockdef name="inv">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="160" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="64" y1="0" y2="-64" x1="64" />
            <circle r="16" cx="144" cy="-32" />
        </blockdef>
        <block symbolname="fdc" name="XLXI_1">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(9)" name="D" />
            <blockpin signalname="dout(9)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_2">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(8)" name="D" />
            <blockpin signalname="dout(8)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_3">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(7)" name="D" />
            <blockpin signalname="dout(7)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_4">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(6)" name="D" />
            <blockpin signalname="dout(6)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_5">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(5)" name="D" />
            <blockpin signalname="dout(5)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_6">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(4)" name="D" />
            <blockpin signalname="dout(4)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_7">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(3)" name="D" />
            <blockpin signalname="dout(3)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_8">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(2)" name="D" />
            <blockpin signalname="dout(2)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_9">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(1)" name="D" />
            <blockpin signalname="dout(1)" name="Q" />
        </block>
        <block symbolname="fdc" name="XLXI_10">
            <blockpin signalname="clk" name="C" />
            <blockpin signalname="XLXN_1" name="CLR" />
            <blockpin signalname="din(0)" name="D" />
            <blockpin signalname="dout(0)" name="Q" />
        </block>
        <block symbolname="inv" name="XLXI_11">
            <blockpin signalname="rst" name="I" />
            <blockpin signalname="XLXN_1" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="12000" height="12000">
        <attr value="15" name="GridsPerUnit" />
        <instance x="2176" y="864" name="XLXI_1" orien="R0" />
        <instance x="2176" y="1344" name="XLXI_2" orien="R0" />
        <instance x="2176" y="1824" name="XLXI_3" orien="R0" />
        <instance x="2176" y="2304" name="XLXI_4" orien="R0" />
        <instance x="2176" y="2784" name="XLXI_5" orien="R0" />
        <instance x="2176" y="3264" name="XLXI_6" orien="R0" />
        <instance x="2176" y="3744" name="XLXI_7" orien="R0" />
        <instance x="2176" y="4224" name="XLXI_8" orien="R0" />
        <instance x="2176" y="4704" name="XLXI_9" orien="R0" />
        <instance x="2176" y="5184" name="XLXI_10" orien="R0" />
        <branch name="XLXN_1">
            <wire x2="2080" y1="832" y2="832" x1="800" />
            <wire x2="2176" y1="832" y2="832" x1="2080" />
            <wire x2="2080" y1="832" y2="1312" x1="2080" />
            <wire x2="2176" y1="1312" y2="1312" x1="2080" />
            <wire x2="2080" y1="1312" y2="1792" x1="2080" />
            <wire x2="2176" y1="1792" y2="1792" x1="2080" />
            <wire x2="2080" y1="1792" y2="2272" x1="2080" />
            <wire x2="2176" y1="2272" y2="2272" x1="2080" />
            <wire x2="2080" y1="2272" y2="2752" x1="2080" />
            <wire x2="2176" y1="2752" y2="2752" x1="2080" />
            <wire x2="2080" y1="2752" y2="3232" x1="2080" />
            <wire x2="2176" y1="3232" y2="3232" x1="2080" />
            <wire x2="2080" y1="3232" y2="3712" x1="2080" />
            <wire x2="2176" y1="3712" y2="3712" x1="2080" />
            <wire x2="2080" y1="3712" y2="4192" x1="2080" />
            <wire x2="2176" y1="4192" y2="4192" x1="2080" />
            <wire x2="2080" y1="4192" y2="4672" x1="2080" />
            <wire x2="2176" y1="4672" y2="4672" x1="2080" />
            <wire x2="2080" y1="4672" y2="5152" x1="2080" />
            <wire x2="2176" y1="5152" y2="5152" x1="2080" />
        </branch>
        <branch name="clk">
            <wire x2="464" y1="736" y2="736" x1="448" />
            <wire x2="2000" y1="736" y2="736" x1="464" />
            <wire x2="2176" y1="736" y2="736" x1="2000" />
            <wire x2="2000" y1="736" y2="1216" x1="2000" />
            <wire x2="2176" y1="1216" y2="1216" x1="2000" />
            <wire x2="2000" y1="1216" y2="1680" x1="2000" />
            <wire x2="2000" y1="1680" y2="1696" x1="2000" />
            <wire x2="2176" y1="1696" y2="1696" x1="2000" />
            <wire x2="2000" y1="1696" y2="2176" x1="2000" />
            <wire x2="2176" y1="2176" y2="2176" x1="2000" />
            <wire x2="2000" y1="2176" y2="2656" x1="2000" />
            <wire x2="2176" y1="2656" y2="2656" x1="2000" />
            <wire x2="2000" y1="2656" y2="3136" x1="2000" />
            <wire x2="2176" y1="3136" y2="3136" x1="2000" />
            <wire x2="2000" y1="3136" y2="3616" x1="2000" />
            <wire x2="2176" y1="3616" y2="3616" x1="2000" />
            <wire x2="2000" y1="3616" y2="4096" x1="2000" />
            <wire x2="2176" y1="4096" y2="4096" x1="2000" />
            <wire x2="2000" y1="4096" y2="4576" x1="2000" />
            <wire x2="2176" y1="4576" y2="4576" x1="2000" />
            <wire x2="2000" y1="4576" y2="5056" x1="2000" />
            <wire x2="2176" y1="5056" y2="5056" x1="2000" />
        </branch>
        <instance x="576" y="864" name="XLXI_11" orien="R0" />
        <branch name="rst">
            <wire x2="576" y1="832" y2="832" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="832" name="rst" orien="R180" />
        <iomarker fontsize="28" x="448" y="736" name="clk" orien="R180" />
        <branch name="din(9:0)">
            <wire x2="656" y1="272" y2="272" x1="416" />
            <wire x2="1440" y1="272" y2="272" x1="656" />
            <wire x2="1440" y1="272" y2="608" x1="1440" />
            <wire x2="1440" y1="608" y2="1088" x1="1440" />
            <wire x2="1440" y1="1088" y2="1568" x1="1440" />
            <wire x2="1440" y1="1568" y2="2048" x1="1440" />
            <wire x2="1440" y1="2048" y2="2528" x1="1440" />
            <wire x2="1440" y1="2528" y2="3008" x1="1440" />
            <wire x2="1440" y1="3008" y2="3488" x1="1440" />
            <wire x2="1440" y1="3488" y2="3968" x1="1440" />
            <wire x2="1440" y1="3968" y2="4448" x1="1440" />
            <wire x2="1440" y1="4448" y2="4928" x1="1440" />
            <wire x2="1440" y1="4928" y2="5232" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="416" y="272" name="din(9:0)" orien="R180" />
        <bustap x2="1536" y1="608" y2="608" x1="1440" />
        <branch name="din(9)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="608" type="branch" />
            <wire x2="1856" y1="608" y2="608" x1="1536" />
            <wire x2="2176" y1="608" y2="608" x1="1856" />
        </branch>
        <bustap x2="1536" y1="1088" y2="1088" x1="1440" />
        <branch name="din(8)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="1088" type="branch" />
            <wire x2="1856" y1="1088" y2="1088" x1="1536" />
            <wire x2="2176" y1="1088" y2="1088" x1="1856" />
        </branch>
        <bustap x2="1536" y1="1568" y2="1568" x1="1440" />
        <branch name="din(7)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="1568" type="branch" />
            <wire x2="1856" y1="1568" y2="1568" x1="1536" />
            <wire x2="2176" y1="1568" y2="1568" x1="1856" />
        </branch>
        <bustap x2="1536" y1="2048" y2="2048" x1="1440" />
        <branch name="din(6)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="2048" type="branch" />
            <wire x2="1856" y1="2048" y2="2048" x1="1536" />
            <wire x2="2176" y1="2048" y2="2048" x1="1856" />
        </branch>
        <bustap x2="1536" y1="2528" y2="2528" x1="1440" />
        <branch name="din(5)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="2528" type="branch" />
            <wire x2="1856" y1="2528" y2="2528" x1="1536" />
            <wire x2="2176" y1="2528" y2="2528" x1="1856" />
        </branch>
        <bustap x2="1536" y1="3008" y2="3008" x1="1440" />
        <branch name="din(4)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="3008" type="branch" />
            <wire x2="1856" y1="3008" y2="3008" x1="1536" />
            <wire x2="2176" y1="3008" y2="3008" x1="1856" />
        </branch>
        <bustap x2="1536" y1="3488" y2="3488" x1="1440" />
        <branch name="din(3)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="3488" type="branch" />
            <wire x2="1856" y1="3488" y2="3488" x1="1536" />
            <wire x2="2176" y1="3488" y2="3488" x1="1856" />
        </branch>
        <bustap x2="1536" y1="3968" y2="3968" x1="1440" />
        <branch name="din(2)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="3968" type="branch" />
            <wire x2="1856" y1="3968" y2="3968" x1="1536" />
            <wire x2="2176" y1="3968" y2="3968" x1="1856" />
        </branch>
        <bustap x2="1536" y1="4448" y2="4448" x1="1440" />
        <branch name="din(1)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="4448" type="branch" />
            <wire x2="1856" y1="4448" y2="4448" x1="1536" />
            <wire x2="2176" y1="4448" y2="4448" x1="1856" />
        </branch>
        <bustap x2="1536" y1="4928" y2="4928" x1="1440" />
        <branch name="din(0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="1856" y="4928" type="branch" />
            <wire x2="1856" y1="4928" y2="4928" x1="1536" />
            <wire x2="2176" y1="4928" y2="4928" x1="1856" />
        </branch>
        <branch name="dout(9:0)">
            <wire x2="3200" y1="320" y2="320" x1="3104" />
            <wire x2="3440" y1="320" y2="320" x1="3200" />
            <wire x2="3104" y1="320" y2="608" x1="3104" />
            <wire x2="3104" y1="608" y2="1088" x1="3104" />
            <wire x2="3104" y1="1088" y2="1568" x1="3104" />
            <wire x2="3104" y1="1568" y2="2048" x1="3104" />
            <wire x2="3104" y1="2048" y2="2528" x1="3104" />
            <wire x2="3104" y1="2528" y2="3008" x1="3104" />
            <wire x2="3104" y1="3008" y2="3488" x1="3104" />
            <wire x2="3104" y1="3488" y2="3968" x1="3104" />
            <wire x2="3104" y1="3968" y2="4448" x1="3104" />
            <wire x2="3104" y1="4448" y2="4928" x1="3104" />
            <wire x2="3104" y1="4928" y2="5248" x1="3104" />
        </branch>
        <iomarker fontsize="28" x="3440" y="320" name="dout(9:0)" orien="R0" />
        <bustap x2="3008" y1="608" y2="608" x1="3104" />
        <branch name="dout(9)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="608" type="branch" />
            <wire x2="2784" y1="608" y2="608" x1="2560" />
            <wire x2="3008" y1="608" y2="608" x1="2784" />
        </branch>
        <bustap x2="3008" y1="1088" y2="1088" x1="3104" />
        <branch name="dout(8)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="1088" type="branch" />
            <wire x2="2784" y1="1088" y2="1088" x1="2560" />
            <wire x2="3008" y1="1088" y2="1088" x1="2784" />
        </branch>
        <bustap x2="3008" y1="1568" y2="1568" x1="3104" />
        <branch name="dout(7)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="1568" type="branch" />
            <wire x2="2784" y1="1568" y2="1568" x1="2560" />
            <wire x2="3008" y1="1568" y2="1568" x1="2784" />
        </branch>
        <bustap x2="3008" y1="2048" y2="2048" x1="3104" />
        <branch name="dout(6)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="2048" type="branch" />
            <wire x2="2784" y1="2048" y2="2048" x1="2560" />
            <wire x2="3008" y1="2048" y2="2048" x1="2784" />
        </branch>
        <bustap x2="3008" y1="2528" y2="2528" x1="3104" />
        <branch name="dout(5)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="2528" type="branch" />
            <wire x2="2784" y1="2528" y2="2528" x1="2560" />
            <wire x2="3008" y1="2528" y2="2528" x1="2784" />
        </branch>
        <bustap x2="3008" y1="3008" y2="3008" x1="3104" />
        <branch name="dout(4)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="3008" type="branch" />
            <wire x2="2784" y1="3008" y2="3008" x1="2560" />
            <wire x2="3008" y1="3008" y2="3008" x1="2784" />
        </branch>
        <bustap x2="3008" y1="3488" y2="3488" x1="3104" />
        <branch name="dout(3)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="3488" type="branch" />
            <wire x2="2784" y1="3488" y2="3488" x1="2560" />
            <wire x2="3008" y1="3488" y2="3488" x1="2784" />
        </branch>
        <bustap x2="3008" y1="3968" y2="3968" x1="3104" />
        <branch name="dout(2)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="3968" type="branch" />
            <wire x2="2784" y1="3968" y2="3968" x1="2560" />
            <wire x2="3008" y1="3968" y2="3968" x1="2784" />
        </branch>
        <bustap x2="3008" y1="4448" y2="4448" x1="3104" />
        <branch name="dout(1)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="4448" type="branch" />
            <wire x2="2784" y1="4448" y2="4448" x1="2560" />
            <wire x2="3008" y1="4448" y2="4448" x1="2784" />
        </branch>
        <bustap x2="3008" y1="4928" y2="4928" x1="3104" />
        <branch name="dout(0)">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="2784" y="4928" type="branch" />
            <wire x2="2784" y1="4928" y2="4928" x1="2560" />
            <wire x2="3008" y1="4928" y2="4928" x1="2784" />
        </branch>
    </sheet>
</drawing>