<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="pclk" />
        <signal name="hanc_data_c(9:0)" />
        <signal name="reset_n" />
        <signal name="group1_pres" />
        <signal name="audio1(63:0)" />
        <signal name="audio2(63:0)" />
        <signal name="group1" />
        <signal name="eav" />
        <signal name="lrclk" />
        <signal name="group_det_hd(0)" />
        <signal name="group_det_hd(1)" />
        <signal name="group_det_hd(2)" />
        <signal name="group_det_hd(3)" />
        <signal name="group_det_hd(3:0)" />
        <signal name="group2_pres" />
        <signal name="group3_pres" />
        <signal name="group4_pres" />
        <signal name="hd_fifo_1(62:39)" />
        <signal name="hd_fifo_1(30:7)" />
        <signal name="hd_fifo_2(62:39)" />
        <signal name="hd_fifo_2(30:7)" />
        <signal name="ch1_audio(23:0)" />
        <signal name="ch2_audio(23:0)" />
        <signal name="ch4_audio(23:0)" />
        <signal name="ch3_audio(23:0)" />
        <signal name="FULL2" />
        <signal name="READ_EN" />
        <signal name="ACLEAR" />
        <signal name="XLXN_108" />
        <signal name="hd_fifo_1(63:0)" />
        <signal name="FULL1" />
        <signal name="XLXN_204" />
        <signal name="hd_fifo_2(63:0)" />
        <port polarity="Input" name="pclk" />
        <port polarity="Input" name="hanc_data_c(9:0)" />
        <port polarity="Input" name="reset_n" />
        <port polarity="Input" name="eav" />
        <port polarity="Input" name="lrclk" />
        <port polarity="Output" name="group_det_hd(3:0)" />
        <port polarity="Output" name="ch1_audio(23:0)" />
        <port polarity="Output" name="ch2_audio(23:0)" />
        <port polarity="Output" name="ch4_audio(23:0)" />
        <port polarity="Output" name="ch3_audio(23:0)" />
        <blockdef name="audio_group_detector_HD">
            <timestamp>2013-2-27T18:46:51</timestamp>
            <rect width="320" x="64" y="-896" height="896" />
            <line x2="0" y1="-864" y2="-864" x1="64" />
            <line x2="0" y1="-448" y2="-448" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="448" y1="-864" y2="-864" x1="384" />
            <line x2="448" y1="-800" y2="-800" x1="384" />
            <line x2="448" y1="-736" y2="-736" x1="384" />
            <line x2="448" y1="-672" y2="-672" x1="384" />
            <line x2="448" y1="-608" y2="-608" x1="384" />
            <line x2="448" y1="-544" y2="-544" x1="384" />
            <line x2="448" y1="-480" y2="-480" x1="384" />
            <line x2="448" y1="-416" y2="-416" x1="384" />
            <rect width="64" x="384" y="-364" height="24" />
            <line x2="448" y1="-352" y2="-352" x1="384" />
            <rect width="64" x="384" y="-300" height="24" />
            <line x2="448" y1="-288" y2="-288" x1="384" />
            <rect width="64" x="384" y="-236" height="24" />
            <line x2="448" y1="-224" y2="-224" x1="384" />
            <rect width="64" x="384" y="-172" height="24" />
            <line x2="448" y1="-160" y2="-160" x1="384" />
            <rect width="64" x="384" y="-108" height="24" />
            <line x2="448" y1="-96" y2="-96" x1="384" />
            <rect width="64" x="384" y="-44" height="24" />
            <line x2="448" y1="-32" y2="-32" x1="384" />
        </blockdef>
        <blockdef name="hd_fifo_ctl">
            <timestamp>2013-2-27T18:53:57</timestamp>
            <rect width="256" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="simple_buf">
            <timestamp>2013-2-27T18:49:45</timestamp>
            <rect width="288" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="352" y="-44" height="24" />
            <line x2="416" y1="-32" y2="-32" x1="352" />
        </blockdef>
        <blockdef name="buf">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="0" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-64" y2="0" x1="64" />
        </blockdef>
        <blockdef name="fifo_64x32">
            <timestamp>2013-2-27T21:26:5</timestamp>
            <rect width="256" x="64" y="-576" height="576" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-544" y2="-544" x1="320" />
            <line x2="384" y1="-448" y2="-448" x1="320" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-256" y2="-256" x1="320" />
            <rect width="64" x="320" y="-172" height="24" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <rect width="64" x="320" y="-76" height="24" />
            <line x2="384" y1="-64" y2="-64" x1="320" />
        </blockdef>
        <blockdef name="vcc">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-64" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <line x2="32" y1="-64" y2="-64" x1="96" />
        </blockdef>
        <block symbolname="audio_group_detector_HD" name="XLXI_1">
            <blockpin signalname="pclk" name="clock" />
            <blockpin signalname="eav" name="eav" />
            <blockpin signalname="hanc_data_c(9:0)" name="data(9:0)" />
            <blockpin signalname="group1" name="group1" />
            <blockpin name="group2" />
            <blockpin name="group3" />
            <blockpin name="group4" />
            <blockpin signalname="group1_pres" name="group1_pres" />
            <blockpin signalname="group2_pres" name="group2_pres" />
            <blockpin signalname="group3_pres" name="group3_pres" />
            <blockpin signalname="group4_pres" name="group4_pres" />
            <blockpin signalname="audio1(63:0)" name="audio1(63:0)" />
            <blockpin signalname="audio2(63:0)" name="audio2(63:0)" />
            <blockpin name="clock_phase1(12:0)" />
            <blockpin name="clock_phase2(12:0)" />
            <blockpin name="clock_phase3(12:0)" />
            <blockpin name="clock_phase4(12:0)" />
        </block>
        <block symbolname="hd_fifo_ctl" name="XLXI_7">
            <blockpin signalname="group1_pres" name="group_pres" />
            <blockpin signalname="group1" name="group_clock" />
            <blockpin signalname="FULL1" name="full_1" />
            <blockpin signalname="FULL2" name="full_2" />
            <blockpin signalname="reset_n" name="reset" />
            <blockpin signalname="READ_EN" name="read_en" />
            <blockpin signalname="ACLEAR" name="aclr" />
        </block>
        <block symbolname="buf" name="XLXI_19">
            <blockpin signalname="group1_pres" name="I" />
            <blockpin signalname="group_det_hd(0)" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_20">
            <blockpin signalname="group2_pres" name="I" />
            <blockpin signalname="group_det_hd(1)" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_21">
            <blockpin signalname="group3_pres" name="I" />
            <blockpin signalname="group_det_hd(2)" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_22">
            <blockpin signalname="group4_pres" name="I" />
            <blockpin signalname="group_det_hd(3)" name="O" />
        </block>
        <block symbolname="simple_buf" name="XLXI_10">
            <blockpin signalname="hd_fifo_1(62:39)" name="in_bus(23:0)" />
            <blockpin signalname="ch1_audio(23:0)" name="out_bus(23:0)" />
        </block>
        <block symbolname="simple_buf" name="XLXI_12">
            <blockpin signalname="hd_fifo_1(30:7)" name="in_bus(23:0)" />
            <blockpin signalname="ch2_audio(23:0)" name="out_bus(23:0)" />
        </block>
        <block symbolname="simple_buf" name="XLXI_13">
            <blockpin signalname="hd_fifo_2(62:39)" name="in_bus(23:0)" />
            <blockpin signalname="ch3_audio(23:0)" name="out_bus(23:0)" />
        </block>
        <block symbolname="simple_buf" name="XLXI_14">
            <blockpin signalname="hd_fifo_2(30:7)" name="in_bus(23:0)" />
            <blockpin signalname="ch4_audio(23:0)" name="out_bus(23:0)" />
        </block>
        <block symbolname="vcc" name="XLXI_27">
            <blockpin signalname="XLXN_108" name="P" />
        </block>
        <block symbolname="fifo_64x32" name="XLXI_26">
            <blockpin signalname="group1" name="wr_clk" />
            <blockpin signalname="lrclk" name="rd_clk" />
            <blockpin signalname="ACLEAR" name="rst" />
            <blockpin signalname="XLXN_108" name="sync_en" />
            <blockpin signalname="XLXN_108" name="wr_ce" />
            <blockpin signalname="XLXN_108" name="rd_ce" />
            <blockpin signalname="group1_pres" name="wr_en" />
            <blockpin signalname="READ_EN" name="rd_en" />
            <blockpin signalname="audio1(63:0)" name="din(63:0)" />
            <blockpin name="empty" />
            <blockpin name="underflow" />
            <blockpin signalname="FULL1" name="full" />
            <blockpin name="overflow" />
            <blockpin signalname="hd_fifo_1(63:0)" name="dout(63:0)" />
            <blockpin name="level(4:0)" />
        </block>
        <block symbolname="fifo_64x32" name="XLXI_30">
            <blockpin signalname="group1" name="wr_clk" />
            <blockpin signalname="lrclk" name="rd_clk" />
            <blockpin signalname="ACLEAR" name="rst" />
            <blockpin signalname="XLXN_204" name="sync_en" />
            <blockpin signalname="XLXN_204" name="wr_ce" />
            <blockpin signalname="XLXN_204" name="rd_ce" />
            <blockpin signalname="group1_pres" name="wr_en" />
            <blockpin signalname="READ_EN" name="rd_en" />
            <blockpin signalname="audio2(63:0)" name="din(63:0)" />
            <blockpin name="empty" />
            <blockpin name="underflow" />
            <blockpin signalname="FULL2" name="full" />
            <blockpin name="overflow" />
            <blockpin signalname="hd_fifo_2(63:0)" name="dout(63:0)" />
            <blockpin name="level(4:0)" />
        </block>
        <block symbolname="vcc" name="XLXI_36">
            <blockpin signalname="XLXN_204" name="P" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="12000" height="12000">
        <attr value="15" name="GridsPerUnit" />
        <branch name="pclk">
            <wire x2="560" y1="320" y2="320" x1="320" />
        </branch>
        <branch name="hanc_data_c(9:0)">
            <wire x2="560" y1="400" y2="400" x1="320" />
        </branch>
        <branch name="reset_n">
            <wire x2="560" y1="640" y2="640" x1="320" />
        </branch>
        <iomarker fontsize="28" x="320" y="320" name="pclk" orien="R180" />
        <iomarker fontsize="28" x="320" y="400" name="hanc_data_c(9:0)" orien="R180" />
        <iomarker fontsize="28" x="320" y="640" name="reset_n" orien="R180" />
        <instance x="3360" y="1184" name="XLXI_1" orien="R0">
        </instance>
        <branch name="pclk">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3200" y="320" type="branch" />
            <wire x2="3360" y1="320" y2="320" x1="3200" />
        </branch>
        <branch name="hanc_data_c(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3200" y="1152" type="branch" />
            <wire x2="3360" y1="1152" y2="1152" x1="3200" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4000" y="320" type="branch" />
            <wire x2="4000" y1="320" y2="320" x1="3808" />
        </branch>
        <branch name="audio1(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4000" y="832" type="branch" />
            <wire x2="4000" y1="832" y2="832" x1="3808" />
        </branch>
        <branch name="audio2(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4000" y="896" type="branch" />
            <wire x2="4000" y1="896" y2="896" x1="3808" />
        </branch>
        <branch name="eav">
            <wire x2="560" y1="480" y2="480" x1="320" />
        </branch>
        <branch name="lrclk">
            <wire x2="560" y1="560" y2="560" x1="320" />
        </branch>
        <iomarker fontsize="28" x="320" y="480" name="eav" orien="R180" />
        <iomarker fontsize="28" x="320" y="560" name="lrclk" orien="R180" />
        <branch name="eav">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3200" y="736" type="branch" />
            <wire x2="3360" y1="736" y2="736" x1="3200" />
        </branch>
        <instance x="3424" y="3600" name="XLXI_7" orien="R0">
        </instance>
        <branch name="reset_n">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="3568" type="branch" />
            <wire x2="3424" y1="3568" y2="3568" x1="3280" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="3376" type="branch" />
            <wire x2="3424" y1="3376" y2="3376" x1="3280" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="3312" type="branch" />
            <wire x2="3424" y1="3312" y2="3312" x1="3280" />
        </branch>
        <instance x="4656" y="608" name="XLXI_19" orien="R0" />
        <instance x="4656" y="720" name="XLXI_20" orien="R0" />
        <instance x="4656" y="832" name="XLXI_21" orien="R0" />
        <instance x="4656" y="944" name="XLXI_22" orien="R0" />
        <branch name="group_det_hd(0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="5008" y="576" type="branch" />
            <wire x2="5008" y1="576" y2="576" x1="4880" />
        </branch>
        <branch name="group_det_hd(1)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="5008" y="688" type="branch" />
            <wire x2="5008" y1="688" y2="688" x1="4880" />
        </branch>
        <branch name="group_det_hd(2)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="5008" y="800" type="branch" />
            <wire x2="5008" y1="800" y2="800" x1="4880" />
        </branch>
        <branch name="group_det_hd(3)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="5008" y="912" type="branch" />
            <wire x2="5008" y1="912" y2="912" x1="4880" />
        </branch>
        <branch name="group_det_hd(3:0)">
            <wire x2="5664" y1="736" y2="736" x1="5424" />
        </branch>
        <iomarker fontsize="28" x="5664" y="736" name="group_det_hd(3:0)" orien="R0" />
        <instance x="5312" y="1552" name="XLXI_10" orien="R0">
        </instance>
        <instance x="5312" y="1744" name="XLXI_12" orien="R0">
        </instance>
        <instance x="5312" y="1968" name="XLXI_13" orien="R0">
        </instance>
        <instance x="5312" y="2144" name="XLXI_14" orien="R0">
        </instance>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4112" y="576" type="branch" />
            <wire x2="4112" y1="576" y2="576" x1="3808" />
            <wire x2="4656" y1="576" y2="576" x1="4112" />
        </branch>
        <branch name="group2_pres">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4048" y="640" type="branch" />
            <wire x2="4048" y1="640" y2="640" x1="3808" />
            <wire x2="4608" y1="640" y2="640" x1="4048" />
            <wire x2="4608" y1="640" y2="688" x1="4608" />
            <wire x2="4656" y1="688" y2="688" x1="4608" />
        </branch>
        <branch name="group3_pres">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4048" y="704" type="branch" />
            <wire x2="4048" y1="704" y2="704" x1="3808" />
            <wire x2="4576" y1="704" y2="704" x1="4048" />
            <wire x2="4576" y1="704" y2="800" x1="4576" />
            <wire x2="4656" y1="800" y2="800" x1="4576" />
        </branch>
        <branch name="group4_pres">
            <attrtext style="alignment:SOFT-BCENTER;fontsize:28;fontname:Arial" attrname="Name" x="4048" y="768" type="branch" />
            <wire x2="4048" y1="768" y2="768" x1="3808" />
            <wire x2="4480" y1="768" y2="768" x1="4048" />
            <wire x2="4480" y1="768" y2="912" x1="4480" />
            <wire x2="4656" y1="912" y2="912" x1="4480" />
        </branch>
        <branch name="hd_fifo_1(62:39)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="5120" y="1520" type="branch" />
            <wire x2="5312" y1="1520" y2="1520" x1="5120" />
        </branch>
        <branch name="hd_fifo_1(30:7)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="5120" y="1712" type="branch" />
            <wire x2="5312" y1="1712" y2="1712" x1="5120" />
        </branch>
        <branch name="hd_fifo_2(62:39)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="5120" y="1936" type="branch" />
            <wire x2="5312" y1="1936" y2="1936" x1="5120" />
        </branch>
        <branch name="hd_fifo_2(30:7)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="5120" y="2112" type="branch" />
            <wire x2="5312" y1="2112" y2="2112" x1="5120" />
        </branch>
        <branch name="ch1_audio(23:0)">
            <wire x2="5968" y1="1520" y2="1520" x1="5728" />
        </branch>
        <branch name="ch2_audio(23:0)">
            <wire x2="5968" y1="1712" y2="1712" x1="5728" />
        </branch>
        <branch name="ch4_audio(23:0)">
            <wire x2="5968" y1="2112" y2="2112" x1="5728" />
        </branch>
        <branch name="ch3_audio(23:0)">
            <wire x2="5968" y1="1936" y2="1936" x1="5728" />
        </branch>
        <iomarker fontsize="28" x="5968" y="1520" name="ch1_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="5968" y="1712" name="ch2_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="5968" y="2112" name="ch4_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="5968" y="1936" name="ch3_audio(23:0)" orien="R0" />
        <branch name="FULL2">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="3504" type="branch" />
            <wire x2="3424" y1="3504" y2="3504" x1="3280" />
        </branch>
        <branch name="READ_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4000" y="3312" type="branch" />
            <wire x2="4000" y1="3312" y2="3312" x1="3808" />
        </branch>
        <branch name="ACLEAR">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4000" y="3568" type="branch" />
            <wire x2="4000" y1="3568" y2="3568" x1="3808" />
        </branch>
        <instance x="3232" y="1728" name="XLXI_27" orien="R0" />
        <branch name="hd_fifo_1(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4048" y="1856" type="branch" />
            <wire x2="4032" y1="1856" y2="1856" x1="3824" />
            <wire x2="4048" y1="1856" y2="1856" x1="4032" />
        </branch>
        <branch name="FULL1">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3936" y="1664" type="branch" />
            <wire x2="3920" y1="1664" y2="1664" x1="3824" />
            <wire x2="3936" y1="1664" y2="1664" x1="3920" />
        </branch>
        <instance x="3408" y="2896" name="XLXI_30" orien="R0">
        </instance>
        <branch name="audio2(63:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3232" y="2864" type="branch" />
            <wire x2="3408" y1="2864" y2="2864" x1="3232" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3232" y="2736" type="branch" />
            <wire x2="3408" y1="2736" y2="2736" x1="3232" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3232" y="2352" type="branch" />
            <wire x2="3408" y1="2352" y2="2352" x1="3232" />
        </branch>
        <branch name="lrclk">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3232" y="2416" type="branch" />
            <wire x2="3408" y1="2416" y2="2416" x1="3232" />
        </branch>
        <branch name="audio1(63:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3264" y="1984" type="branch" />
            <wire x2="3280" y1="1984" y2="1984" x1="3264" />
            <wire x2="3440" y1="1984" y2="1984" x1="3280" />
        </branch>
        <branch name="READ_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="1920" type="branch" />
            <wire x2="3296" y1="1920" y2="1920" x1="3280" />
            <wire x2="3440" y1="1920" y2="1920" x1="3296" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3264" y="1856" type="branch" />
            <wire x2="3280" y1="1856" y2="1856" x1="3264" />
            <wire x2="3440" y1="1856" y2="1856" x1="3280" />
        </branch>
        <branch name="XLXN_108">
            <wire x2="3360" y1="1728" y2="1728" x1="3296" />
            <wire x2="3360" y1="1728" y2="1792" x1="3360" />
            <wire x2="3440" y1="1792" y2="1792" x1="3360" />
            <wire x2="3440" y1="1728" y2="1728" x1="3360" />
            <wire x2="3360" y1="1664" y2="1728" x1="3360" />
            <wire x2="3440" y1="1664" y2="1664" x1="3360" />
        </branch>
        <branch name="ACLEAR">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3264" y="1600" type="branch" />
            <wire x2="3280" y1="1600" y2="1600" x1="3264" />
            <wire x2="3440" y1="1600" y2="1600" x1="3280" />
        </branch>
        <branch name="lrclk">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3264" y="1536" type="branch" />
            <wire x2="3280" y1="1536" y2="1536" x1="3264" />
            <wire x2="3440" y1="1536" y2="1536" x1="3280" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3264" y="1472" type="branch" />
            <wire x2="3280" y1="1472" y2="1472" x1="3264" />
            <wire x2="3440" y1="1472" y2="1472" x1="3280" />
        </branch>
        <instance x="3440" y="2016" name="XLXI_26" orien="R0">
        </instance>
        <branch name="ACLEAR">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3232" y="2480" type="branch" />
            <wire x2="3408" y1="2480" y2="2480" x1="3232" />
        </branch>
        <branch name="READ_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3216" y="2800" type="branch" />
            <wire x2="3408" y1="2800" y2="2800" x1="3216" />
        </branch>
        <branch name="FULL2">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3920" y="2544" type="branch" />
            <wire x2="3920" y1="2544" y2="2544" x1="3792" />
        </branch>
        <branch name="FULL1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3280" y="3440" type="branch" />
            <wire x2="3424" y1="3440" y2="3440" x1="3280" />
        </branch>
        <branch name="XLXN_204">
            <wire x2="3360" y1="2608" y2="2608" x1="3280" />
            <wire x2="3408" y1="2608" y2="2608" x1="3360" />
            <wire x2="3360" y1="2608" y2="2672" x1="3360" />
            <wire x2="3408" y1="2672" y2="2672" x1="3360" />
            <wire x2="3408" y1="2544" y2="2544" x1="3360" />
            <wire x2="3360" y1="2544" y2="2608" x1="3360" />
        </branch>
        <instance x="3216" y="2608" name="XLXI_36" orien="R0" />
        <branch name="hd_fifo_2(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4016" y="2736" type="branch" />
            <wire x2="4016" y1="2736" y2="2736" x1="3792" />
        </branch>
    </sheet>
</drawing>