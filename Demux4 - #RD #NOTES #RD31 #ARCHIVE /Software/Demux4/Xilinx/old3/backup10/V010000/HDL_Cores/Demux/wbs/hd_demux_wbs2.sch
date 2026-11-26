<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="pclk" />
        <signal name="group1" />
        <signal name="group1_pres" />
        <signal name="lrclk" />
        <signal name="reset_n" />
        <signal name="audio2(63:0)" />
        <signal name="audio1(63:0)" />
        <signal name="XLXN_41" />
        <signal name="XLXN_59" />
        <signal name="XLXN_60" />
        <signal name="XLXN_64" />
        <signal name="hd_fifo_1(63:0)" />
        <signal name="hd_fifo_2(63:0)" />
        <signal name="ch1_audio(23:0)" />
        <signal name="ch2_audio(23:0)" />
        <signal name="ch3_audio(23:0)" />
        <signal name="ch4_audio(23:0)" />
        <signal name="hd_fifo_1(62:39)" />
        <signal name="hd_fifo_1(30:7)" />
        <signal name="hd_fifo_2(62:39)" />
        <signal name="hd_fifo_2(30:7)" />
        <signal name="eav" />
        <signal name="hanc_data_c(9:0)" />
        <signal name="group_sel(1:0)" />
        <port polarity="Input" name="pclk" />
        <port polarity="Input" name="lrclk" />
        <port polarity="Input" name="reset_n" />
        <port polarity="Output" name="ch1_audio(23:0)" />
        <port polarity="Output" name="ch2_audio(23:0)" />
        <port polarity="Output" name="ch3_audio(23:0)" />
        <port polarity="Output" name="ch4_audio(23:0)" />
        <port polarity="Input" name="eav" />
        <port polarity="Input" name="hanc_data_c(9:0)" />
        <port polarity="Input" name="group_sel(1:0)" />
        <blockdef name="hd_fifo_ctl">
            <timestamp>2013-3-1T16:46:42</timestamp>
            <rect width="256" x="64" y="-320" height="320" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="wbs_fifo">
            <timestamp>2013-3-1T17:2:28</timestamp>
            <rect width="256" x="32" y="40" height="448" />
            <line x2="32" y1="80" y2="80" style="linewidth:W" x1="0" />
            <line x2="32" y1="128" y2="128" x1="0" />
            <line x2="32" y1="176" y2="176" x1="0" />
            <line x2="0" y1="272" y2="272" x1="32" />
            <line x2="0" y1="320" y2="320" x1="32" />
            <line x2="32" y1="416" y2="416" x1="0" />
            <line x2="0" y1="464" y2="464" x1="32" />
            <line x2="288" y1="320" y2="320" style="linewidth:W" x1="320" />
            <line x2="320" y1="80" y2="80" x1="288" />
            <line x2="288" y1="128" y2="128" x1="320" />
        </blockdef>
        <blockdef name="buf24">
            <timestamp>2013-3-1T18:56:56</timestamp>
            <rect width="256" x="64" y="-64" height="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <rect width="64" x="320" y="-44" height="24" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="audio_group_detector_HD2">
            <timestamp>2013-3-1T22:24:8</timestamp>
            <rect width="304" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-108" height="24" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="432" y1="-224" y2="-224" x1="368" />
            <line x2="432" y1="-160" y2="-160" x1="368" />
            <rect width="64" x="368" y="-108" height="24" />
            <line x2="432" y1="-96" y2="-96" x1="368" />
            <rect width="64" x="368" y="-44" height="24" />
            <line x2="432" y1="-32" y2="-32" x1="368" />
        </blockdef>
        <block symbolname="hd_fifo_ctl" name="XLXI_2">
            <blockpin signalname="group1_pres" name="group_pres" />
            <blockpin signalname="group1" name="group_clock" />
            <blockpin signalname="XLXN_59" name="full_1" />
            <blockpin signalname="XLXN_60" name="full_2" />
            <blockpin signalname="reset_n" name="reset" />
            <blockpin signalname="XLXN_41" name="read_en" />
            <blockpin signalname="XLXN_64" name="aclr" />
        </block>
        <block symbolname="wbs_fifo" name="XLXI_10">
            <blockpin signalname="audio2(63:0)" name="din(63:0)" />
            <blockpin signalname="group1_pres" name="wr_en" />
            <blockpin signalname="group1" name="wr_clk" />
            <blockpin signalname="XLXN_41" name="rd_en" />
            <blockpin signalname="lrclk" name="rd_clk" />
            <blockpin signalname="XLXN_64" name="wr_rst" />
            <blockpin signalname="XLXN_64" name="rd_rst" />
            <blockpin signalname="hd_fifo_2(63:0)" name="dout(63:0)" />
            <blockpin signalname="XLXN_60" name="full" />
            <blockpin name="empty" />
        </block>
        <block symbolname="wbs_fifo" name="XLXI_11">
            <blockpin signalname="audio1(63:0)" name="din(63:0)" />
            <blockpin signalname="group1_pres" name="wr_en" />
            <blockpin signalname="group1" name="wr_clk" />
            <blockpin signalname="XLXN_41" name="rd_en" />
            <blockpin signalname="lrclk" name="rd_clk" />
            <blockpin signalname="XLXN_64" name="wr_rst" />
            <blockpin signalname="XLXN_64" name="rd_rst" />
            <blockpin signalname="hd_fifo_1(63:0)" name="dout(63:0)" />
            <blockpin signalname="XLXN_59" name="full" />
            <blockpin name="empty" />
        </block>
        <block symbolname="buf24" name="XLXI_18">
            <blockpin signalname="hd_fifo_1(62:39)" name="din(23:0)" />
            <blockpin signalname="ch1_audio(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="buf24" name="XLXI_19">
            <blockpin signalname="hd_fifo_1(30:7)" name="din(23:0)" />
            <blockpin signalname="ch2_audio(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="buf24" name="XLXI_20">
            <blockpin signalname="hd_fifo_2(62:39)" name="din(23:0)" />
            <blockpin signalname="ch3_audio(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="buf24" name="XLXI_21">
            <blockpin signalname="hd_fifo_2(30:7)" name="din(23:0)" />
            <blockpin signalname="ch4_audio(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="audio_group_detector_HD2" name="XLXI_54">
            <blockpin signalname="pclk" name="clock" />
            <blockpin signalname="eav" name="eav" />
            <blockpin signalname="hanc_data_c(9:0)" name="data(9:0)" />
            <blockpin signalname="group_sel(1:0)" name="group_sel(1:0)" />
            <blockpin signalname="group1" name="group1" />
            <blockpin signalname="group1_pres" name="group1_pres" />
            <blockpin signalname="audio1(63:0)" name="audio1(63:0)" />
            <blockpin signalname="audio2(63:0)" name="audio2(63:0)" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="12000" height="12000">
        <attr value="15" name="GridsPerUnit" />
        <branch name="pclk">
            <wire x2="1920" y1="752" y2="752" x1="960" />
        </branch>
        <iomarker fontsize="28" x="960" y="752" name="pclk" orien="R180" />
        <instance x="2720" y="6224" name="XLXI_2" orien="R0">
        </instance>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2384" y="5936" type="branch" />
            <wire x2="2400" y1="5936" y2="5936" x1="2384" />
            <wire x2="2720" y1="5936" y2="5936" x1="2400" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2384" y="6000" type="branch" />
            <wire x2="2720" y1="6000" y2="6000" x1="2384" />
        </branch>
        <branch name="reset_n">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2384" y="6192" type="branch" />
            <wire x2="2720" y1="6192" y2="6192" x1="2384" />
        </branch>
        <instance x="2736" y="5040" name="XLXI_10" orien="R0">
        </instance>
        <instance x="2736" y="4256" name="XLXI_11" orien="R0">
        </instance>
        <branch name="audio1(63:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4336" type="branch" />
            <wire x2="2736" y1="4336" y2="4336" x1="2560" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4384" type="branch" />
            <wire x2="2736" y1="4384" y2="4384" x1="2560" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4432" type="branch" />
            <wire x2="2736" y1="4432" y2="4432" x1="2560" />
        </branch>
        <branch name="XLXN_41">
            <wire x2="2736" y1="4528" y2="4528" x1="2592" />
            <wire x2="2592" y1="4528" y2="5312" x1="2592" />
            <wire x2="2736" y1="5312" y2="5312" x1="2592" />
            <wire x2="2592" y1="5312" y2="5616" x1="2592" />
            <wire x2="3136" y1="5616" y2="5616" x1="2592" />
            <wire x2="3136" y1="5616" y2="5936" x1="3136" />
            <wire x2="3136" y1="5936" y2="5936" x1="3104" />
        </branch>
        <branch name="lrclk">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4576" type="branch" />
            <wire x2="2736" y1="4576" y2="4576" x1="2560" />
        </branch>
        <branch name="audio2(63:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2528" y="5120" type="branch" />
            <wire x2="2736" y1="5120" y2="5120" x1="2528" />
        </branch>
        <branch name="XLXN_59">
            <wire x2="3440" y1="5776" y2="5776" x1="2544" />
            <wire x2="2544" y1="5776" y2="6064" x1="2544" />
            <wire x2="2720" y1="6064" y2="6064" x1="2544" />
            <wire x2="3136" y1="4336" y2="4336" x1="3056" />
            <wire x2="3440" y1="4336" y2="4336" x1="3136" />
            <wire x2="3440" y1="4336" y2="5776" x1="3440" />
        </branch>
        <branch name="XLXN_60">
            <wire x2="2496" y1="5744" y2="6128" x1="2496" />
            <wire x2="2720" y1="6128" y2="6128" x1="2496" />
            <wire x2="3408" y1="5744" y2="5744" x1="2496" />
            <wire x2="3408" y1="5120" y2="5120" x1="3056" />
            <wire x2="3408" y1="5120" y2="5744" x1="3408" />
        </branch>
        <branch name="XLXN_64">
            <wire x2="2704" y1="4720" y2="4720" x1="2640" />
            <wire x2="2736" y1="4720" y2="4720" x1="2704" />
            <wire x2="2640" y1="4720" y2="5440" x1="2640" />
            <wire x2="2640" y1="5440" y2="5456" x1="2640" />
            <wire x2="2688" y1="5456" y2="5456" x1="2640" />
            <wire x2="2736" y1="5456" y2="5456" x1="2688" />
            <wire x2="2688" y1="5456" y2="5504" x1="2688" />
            <wire x2="2736" y1="5504" y2="5504" x1="2688" />
            <wire x2="2640" y1="5456" y2="5584" x1="2640" />
            <wire x2="3152" y1="5584" y2="5584" x1="2640" />
            <wire x2="3152" y1="5584" y2="6192" x1="3152" />
            <wire x2="2736" y1="4672" y2="4672" x1="2704" />
            <wire x2="2704" y1="4672" y2="4720" x1="2704" />
            <wire x2="3152" y1="6192" y2="6192" x1="3104" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2544" y="5168" type="branch" />
            <wire x2="2560" y1="5168" y2="5168" x1="2544" />
            <wire x2="2736" y1="5168" y2="5168" x1="2560" />
        </branch>
        <branch name="group1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2528" y="5216" type="branch" />
            <wire x2="2736" y1="5216" y2="5216" x1="2528" />
        </branch>
        <branch name="hd_fifo_1(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3520" y="4576" type="branch" />
            <wire x2="3280" y1="4576" y2="4576" x1="3056" />
            <wire x2="3520" y1="4576" y2="4576" x1="3280" />
        </branch>
        <branch name="hd_fifo_2(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3504" y="5360" type="branch" />
            <wire x2="3072" y1="5360" y2="5360" x1="3056" />
            <wire x2="3504" y1="5360" y2="5360" x1="3072" />
        </branch>
        <branch name="lrclk">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2528" y="5360" type="branch" />
            <wire x2="2736" y1="5360" y2="5360" x1="2528" />
        </branch>
        <instance x="7568" y="384" name="XLXI_18" orien="R0">
        </instance>
        <instance x="7584" y="560" name="XLXI_19" orien="R0">
        </instance>
        <instance x="7584" y="784" name="XLXI_20" orien="R0">
        </instance>
        <instance x="7584" y="960" name="XLXI_21" orien="R0">
        </instance>
        <branch name="ch1_audio(23:0)">
            <wire x2="8352" y1="352" y2="352" x1="7952" />
        </branch>
        <branch name="ch2_audio(23:0)">
            <wire x2="8352" y1="528" y2="528" x1="7968" />
        </branch>
        <branch name="ch3_audio(23:0)">
            <wire x2="8352" y1="752" y2="752" x1="7968" />
        </branch>
        <branch name="ch4_audio(23:0)">
            <wire x2="7984" y1="928" y2="928" x1="7968" />
            <wire x2="8352" y1="928" y2="928" x1="7984" />
        </branch>
        <iomarker fontsize="28" x="8352" y="352" name="ch1_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="8352" y="528" name="ch2_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="8352" y="752" name="ch3_audio(23:0)" orien="R0" />
        <iomarker fontsize="28" x="8352" y="928" name="ch4_audio(23:0)" orien="R0" />
        <branch name="hd_fifo_1(62:39)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="7440" y="352" type="branch" />
            <wire x2="7568" y1="352" y2="352" x1="7440" />
        </branch>
        <branch name="hd_fifo_1(30:7)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="7440" y="528" type="branch" />
            <wire x2="7584" y1="528" y2="528" x1="7440" />
        </branch>
        <branch name="hd_fifo_2(62:39)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="7440" y="752" type="branch" />
            <wire x2="7584" y1="752" y2="752" x1="7440" />
        </branch>
        <branch name="hd_fifo_2(30:7)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="7440" y="928" type="branch" />
            <wire x2="7584" y1="928" y2="928" x1="7440" />
        </branch>
        <instance x="1920" y="976" name="XLXI_54" orien="R0">
        </instance>
        <branch name="group1">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2544" y="752" type="branch" />
            <wire x2="2544" y1="752" y2="752" x1="2352" />
        </branch>
        <branch name="group1_pres">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2544" y="816" type="branch" />
            <wire x2="2544" y1="816" y2="816" x1="2352" />
        </branch>
        <branch name="audio1(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2544" y="880" type="branch" />
            <wire x2="2544" y1="880" y2="880" x1="2352" />
        </branch>
        <branch name="audio2(63:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2544" y="944" type="branch" />
            <wire x2="2544" y1="944" y2="944" x1="2352" />
        </branch>
        <branch name="eav">
            <wire x2="1920" y1="816" y2="816" x1="960" />
        </branch>
        <iomarker fontsize="28" x="960" y="816" name="eav" orien="R180" />
        <branch name="hanc_data_c(9:0)">
            <wire x2="1920" y1="880" y2="880" x1="960" />
        </branch>
        <iomarker fontsize="28" x="960" y="880" name="hanc_data_c(9:0)" orien="R180" />
        <branch name="lrclk">
            <wire x2="1216" y1="1184" y2="1184" x1="976" />
        </branch>
        <branch name="reset_n">
            <wire x2="1216" y1="1264" y2="1264" x1="976" />
        </branch>
        <iomarker fontsize="28" x="976" y="1184" name="lrclk" orien="R180" />
        <iomarker fontsize="28" x="976" y="1264" name="reset_n" orien="R180" />
        <branch name="group_sel(1:0)">
            <wire x2="1920" y1="944" y2="944" x1="960" />
        </branch>
        <iomarker fontsize="28" x="960" y="944" name="group_sel(1:0)" orien="R180" />
    </sheet>
</drawing>