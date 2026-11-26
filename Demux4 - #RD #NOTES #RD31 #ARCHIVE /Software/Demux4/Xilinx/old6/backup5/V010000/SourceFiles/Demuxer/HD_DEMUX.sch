<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="spartan6" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="PCLK" />
        <signal name="LRCLK" />
        <signal name="DATA_Y(9:0)" />
        <signal name="DATA_C(9:0)" />
        <signal name="GROUP1_SEL(1:0)" />
        <signal name="GROUP2_SEL(1:0)" />
        <signal name="XLXN_13" />
        <signal name="XLXN_22" />
        <signal name="CH1_AUDIO(23:0)" />
        <signal name="CH2_AUDIO(23:0)" />
        <signal name="CH3_AUDIO(23:0)" />
        <signal name="CH4_AUDIO(23:0)" />
        <signal name="CH5_AUDIO(23:0)" />
        <signal name="CH6_AUDIO(23:0)" />
        <signal name="CH7_AUDIO(23:0)" />
        <signal name="CH8_AUDIO(23:0)" />
        <signal name="ENABLE" />
        <signal name="RESET1" />
        <signal name="RESET2" />
        <port polarity="Input" name="PCLK" />
        <port polarity="Input" name="LRCLK" />
        <port polarity="Input" name="DATA_Y(9:0)" />
        <port polarity="Input" name="DATA_C(9:0)" />
        <port polarity="Input" name="GROUP1_SEL(1:0)" />
        <port polarity="Input" name="GROUP2_SEL(1:0)" />
        <port polarity="Output" name="CH1_AUDIO(23:0)" />
        <port polarity="Output" name="CH2_AUDIO(23:0)" />
        <port polarity="Output" name="CH3_AUDIO(23:0)" />
        <port polarity="Output" name="CH4_AUDIO(23:0)" />
        <port polarity="Output" name="CH5_AUDIO(23:0)" />
        <port polarity="Output" name="CH6_AUDIO(23:0)" />
        <port polarity="Output" name="CH7_AUDIO(23:0)" />
        <port polarity="Output" name="CH8_AUDIO(23:0)" />
        <port polarity="Input" name="ENABLE" />
        <port polarity="Input" name="RESET1" />
        <port polarity="Input" name="RESET2" />
        <blockdef name="hd_demux_xlx">
            <timestamp>2013-3-26T13:32:29</timestamp>
            <rect width="352" x="64" y="-1984" height="1984" />
            <line x2="0" y1="-1952" y2="-1952" x1="64" />
            <line x2="0" y1="-1712" y2="-1712" x1="64" />
            <line x2="0" y1="-1472" y2="-1472" x1="64" />
            <line x2="0" y1="-1232" y2="-1232" x1="64" />
            <line x2="0" y1="-992" y2="-992" x1="64" />
            <line x2="0" y1="-752" y2="-752" x1="64" />
            <rect width="64" x="0" y="-524" height="24" />
            <line x2="0" y1="-512" y2="-512" x1="64" />
            <rect width="64" x="0" y="-284" height="24" />
            <line x2="0" y1="-272" y2="-272" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="480" y1="-1952" y2="-1952" x1="416" />
            <line x2="480" y1="-1888" y2="-1888" x1="416" />
            <line x2="480" y1="-1824" y2="-1824" x1="416" />
            <line x2="480" y1="-1760" y2="-1760" x1="416" />
            <line x2="480" y1="-1696" y2="-1696" x1="416" />
            <line x2="480" y1="-1632" y2="-1632" x1="416" />
            <line x2="480" y1="-1568" y2="-1568" x1="416" />
            <line x2="480" y1="-1504" y2="-1504" x1="416" />
            <line x2="480" y1="-1440" y2="-1440" x1="416" />
            <line x2="480" y1="-1376" y2="-1376" x1="416" />
            <line x2="480" y1="-1312" y2="-1312" x1="416" />
            <line x2="480" y1="-1248" y2="-1248" x1="416" />
            <line x2="480" y1="-1184" y2="-1184" x1="416" />
            <line x2="480" y1="-1120" y2="-1120" x1="416" />
            <line x2="480" y1="-1056" y2="-1056" x1="416" />
            <line x2="480" y1="-992" y2="-992" x1="416" />
            <line x2="480" y1="-928" y2="-928" x1="416" />
            <line x2="480" y1="-864" y2="-864" x1="416" />
            <line x2="480" y1="-800" y2="-800" x1="416" />
            <line x2="480" y1="-736" y2="-736" x1="416" />
            <line x2="480" y1="-672" y2="-672" x1="416" />
            <line x2="480" y1="-608" y2="-608" x1="416" />
            <rect width="64" x="416" y="-556" height="24" />
            <line x2="480" y1="-544" y2="-544" x1="416" />
            <rect width="64" x="416" y="-492" height="24" />
            <line x2="480" y1="-480" y2="-480" x1="416" />
            <rect width="64" x="416" y="-428" height="24" />
            <line x2="480" y1="-416" y2="-416" x1="416" />
            <rect width="64" x="416" y="-364" height="24" />
            <line x2="480" y1="-352" y2="-352" x1="416" />
            <rect width="64" x="416" y="-300" height="24" />
            <line x2="480" y1="-288" y2="-288" x1="416" />
            <rect width="64" x="416" y="-236" height="24" />
            <line x2="480" y1="-224" y2="-224" x1="416" />
            <rect width="64" x="416" y="-172" height="24" />
            <line x2="480" y1="-160" y2="-160" x1="416" />
            <rect width="64" x="416" y="-108" height="24" />
            <line x2="480" y1="-96" y2="-96" x1="416" />
            <rect width="64" x="416" y="-44" height="24" />
            <line x2="480" y1="-32" y2="-32" x1="416" />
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
        <block symbolname="hd_demux_xlx" name="GR1_DMX">
            <blockpin signalname="PCLK" name="vid_clk" />
            <blockpin signalname="RESET1" name="rst" />
            <blockpin signalname="ENABLE" name="vid_ce" />
            <blockpin signalname="ENABLE" name="vid_samp_ce" />
            <blockpin signalname="LRCLK" name="ext_audio_pulse" />
            <blockpin signalname="XLXN_13" name="clk_phase_en" />
            <blockpin signalname="DATA_Y(9:0)" name="vid_y_in(9:0)" />
            <blockpin signalname="DATA_C(9:0)" name="vid_c_in(9:0)" />
            <blockpin signalname="GROUP1_SEL(1:0)" name="group_sel(1:0)" />
            <blockpin name="audio_valid" />
            <blockpin name="ch1_z" />
            <blockpin name="ch1_c" />
            <blockpin name="ch1_u" />
            <blockpin name="ch1_v" />
            <blockpin name="ch2_c" />
            <blockpin name="ch2_u" />
            <blockpin name="ch2_v" />
            <blockpin name="ch3_z" />
            <blockpin name="ch3_c" />
            <blockpin name="ch3_u" />
            <blockpin name="ch3_v" />
            <blockpin name="ch4_c" />
            <blockpin name="ch4_u" />
            <blockpin name="ch4_v" />
            <blockpin name="asx" />
            <blockpin name="delay_1_2_val" />
            <blockpin name="delay_3_4_val" />
            <blockpin name="parity_err_y" />
            <blockpin name="chksum_err_y" />
            <blockpin name="parity_err_c" />
            <blockpin name="chksum_err_c" />
            <blockpin signalname="CH1_AUDIO(23:0)" name="ch1_audio(23:0)" />
            <blockpin signalname="CH2_AUDIO(23:0)" name="ch2_audio(23:0)" />
            <blockpin signalname="CH3_AUDIO(23:0)" name="ch3_audio(23:0)" />
            <blockpin signalname="CH4_AUDIO(23:0)" name="ch4_audio(23:0)" />
            <blockpin name="audio_frame(8:0)" />
            <blockpin name="audio_rate(2:0)" />
            <blockpin name="active_chan(3:0)" />
            <blockpin name="delay_1_2(25:0)" />
            <blockpin name="delay_3_4(25:0)" />
        </block>
        <block symbolname="hd_demux_xlx" name="GR2_DMX">
            <blockpin signalname="PCLK" name="vid_clk" />
            <blockpin signalname="RESET2" name="rst" />
            <blockpin signalname="ENABLE" name="vid_ce" />
            <blockpin signalname="ENABLE" name="vid_samp_ce" />
            <blockpin signalname="LRCLK" name="ext_audio_pulse" />
            <blockpin signalname="XLXN_22" name="clk_phase_en" />
            <blockpin signalname="DATA_Y(9:0)" name="vid_y_in(9:0)" />
            <blockpin signalname="DATA_C(9:0)" name="vid_c_in(9:0)" />
            <blockpin signalname="GROUP2_SEL(1:0)" name="group_sel(1:0)" />
            <blockpin name="audio_valid" />
            <blockpin name="ch1_z" />
            <blockpin name="ch1_c" />
            <blockpin name="ch1_u" />
            <blockpin name="ch1_v" />
            <blockpin name="ch2_c" />
            <blockpin name="ch2_u" />
            <blockpin name="ch2_v" />
            <blockpin name="ch3_z" />
            <blockpin name="ch3_c" />
            <blockpin name="ch3_u" />
            <blockpin name="ch3_v" />
            <blockpin name="ch4_c" />
            <blockpin name="ch4_u" />
            <blockpin name="ch4_v" />
            <blockpin name="asx" />
            <blockpin name="delay_1_2_val" />
            <blockpin name="delay_3_4_val" />
            <blockpin name="parity_err_y" />
            <blockpin name="chksum_err_y" />
            <blockpin name="parity_err_c" />
            <blockpin name="chksum_err_c" />
            <blockpin signalname="CH5_AUDIO(23:0)" name="ch1_audio(23:0)" />
            <blockpin signalname="CH6_AUDIO(23:0)" name="ch2_audio(23:0)" />
            <blockpin signalname="CH7_AUDIO(23:0)" name="ch3_audio(23:0)" />
            <blockpin signalname="CH8_AUDIO(23:0)" name="ch4_audio(23:0)" />
            <blockpin name="audio_frame(8:0)" />
            <blockpin name="audio_rate(2:0)" />
            <blockpin name="active_chan(3:0)" />
            <blockpin name="delay_1_2(25:0)" />
            <blockpin name="delay_3_4(25:0)" />
        </block>
        <block symbolname="gnd" name="XLXI_5">
            <blockpin signalname="XLXN_22" name="G" />
        </block>
        <block symbolname="gnd" name="XLXI_6">
            <blockpin signalname="XLXN_13" name="G" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <instance x="2720" y="2272" name="GR1_DMX" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="96" y="-2096" type="instance" />
        </instance>
        <instance x="2720" y="5024" name="GR2_DMX" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="112" y="-2080" type="instance" />
        </instance>
        <branch name="PCLK">
            <wire x2="560" y1="240" y2="240" x1="320" />
        </branch>
        <branch name="LRCLK">
            <wire x2="560" y1="320" y2="320" x1="320" />
        </branch>
        <branch name="DATA_Y(9:0)">
            <wire x2="560" y1="400" y2="400" x1="320" />
        </branch>
        <branch name="DATA_C(9:0)">
            <wire x2="560" y1="480" y2="480" x1="320" />
        </branch>
        <branch name="GROUP1_SEL(1:0)">
            <wire x2="560" y1="560" y2="560" x1="320" />
        </branch>
        <branch name="GROUP2_SEL(1:0)">
            <wire x2="560" y1="640" y2="640" x1="320" />
        </branch>
        <iomarker fontsize="28" x="320" y="240" name="PCLK" orien="R180" />
        <iomarker fontsize="28" x="320" y="320" name="LRCLK" orien="R180" />
        <iomarker fontsize="28" x="320" y="400" name="DATA_Y(9:0)" orien="R180" />
        <iomarker fontsize="28" x="320" y="480" name="DATA_C(9:0)" orien="R180" />
        <iomarker fontsize="28" x="320" y="560" name="GROUP1_SEL(1:0)" orien="R180" />
        <iomarker fontsize="28" x="320" y="640" name="GROUP2_SEL(1:0)" orien="R180" />
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="320" type="branch" />
            <wire x2="2720" y1="320" y2="320" x1="2560" />
        </branch>
        <branch name="RESET1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="560" type="branch" />
            <wire x2="2720" y1="560" y2="560" x1="2560" />
        </branch>
        <branch name="RESET2">
            <wire x2="560" y1="160" y2="160" x1="320" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="1280" type="branch" />
            <wire x2="2720" y1="1280" y2="1280" x1="2560" />
        </branch>
        <branch name="XLXN_13">
            <wire x2="2720" y1="1520" y2="1520" x1="2560" />
            <wire x2="2560" y1="1520" y2="1568" x1="2560" />
        </branch>
        <branch name="DATA_Y(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="1760" type="branch" />
            <wire x2="2720" y1="1760" y2="1760" x1="2560" />
        </branch>
        <branch name="DATA_C(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="2000" type="branch" />
            <wire x2="2720" y1="2000" y2="2000" x1="2560" />
        </branch>
        <branch name="GROUP1_SEL(1:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="2240" type="branch" />
            <wire x2="2720" y1="2240" y2="2240" x1="2560" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="3072" type="branch" />
            <wire x2="2720" y1="3072" y2="3072" x1="2560" />
        </branch>
        <branch name="RESET2">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="3312" type="branch" />
            <wire x2="2720" y1="3312" y2="3312" x1="2560" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4032" type="branch" />
            <wire x2="2720" y1="4032" y2="4032" x1="2560" />
        </branch>
        <branch name="XLXN_22">
            <wire x2="2720" y1="4272" y2="4272" x1="2560" />
            <wire x2="2560" y1="4272" y2="4320" x1="2560" />
        </branch>
        <branch name="DATA_Y(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4512" type="branch" />
            <wire x2="2704" y1="4512" y2="4512" x1="2560" />
            <wire x2="2720" y1="4512" y2="4512" x1="2704" />
        </branch>
        <branch name="DATA_C(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4752" type="branch" />
            <wire x2="2720" y1="4752" y2="4752" x1="2560" />
        </branch>
        <branch name="GROUP2_SEL(1:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="4992" type="branch" />
            <wire x2="2720" y1="4992" y2="4992" x1="2560" />
        </branch>
        <instance x="2496" y="4448" name="XLXI_5" orien="R0" />
        <instance x="2496" y="1696" name="XLXI_6" orien="R0" />
        <branch name="CH1_AUDIO(23:0)">
            <wire x2="4720" y1="320" y2="320" x1="4480" />
        </branch>
        <branch name="CH2_AUDIO(23:0)">
            <wire x2="4720" y1="400" y2="400" x1="4480" />
        </branch>
        <branch name="CH3_AUDIO(23:0)">
            <wire x2="4720" y1="480" y2="480" x1="4480" />
        </branch>
        <branch name="CH4_AUDIO(23:0)">
            <wire x2="4720" y1="560" y2="560" x1="4480" />
        </branch>
        <branch name="CH5_AUDIO(23:0)">
            <wire x2="4720" y1="640" y2="640" x1="4480" />
        </branch>
        <branch name="CH6_AUDIO(23:0)">
            <wire x2="4720" y1="720" y2="720" x1="4480" />
        </branch>
        <branch name="CH7_AUDIO(23:0)">
            <wire x2="4720" y1="800" y2="800" x1="4480" />
        </branch>
        <branch name="CH8_AUDIO(23:0)">
            <wire x2="4720" y1="880" y2="880" x1="4480" />
        </branch>
        <iomarker fontsize="28" x="4720" y="320" name="CH1_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="400" name="CH2_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="480" name="CH3_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="560" name="CH4_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="640" name="CH5_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="720" name="CH6_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="800" name="CH7_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="4720" y="880" name="CH8_AUDIO(23:0)" orien="R0" />
        <branch name="CH1_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="1728" type="branch" />
            <wire x2="3360" y1="1728" y2="1728" x1="3200" />
        </branch>
        <branch name="CH2_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="1792" type="branch" />
            <wire x2="3360" y1="1792" y2="1792" x1="3200" />
        </branch>
        <branch name="CH3_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="1856" type="branch" />
            <wire x2="3360" y1="1856" y2="1856" x1="3200" />
        </branch>
        <branch name="CH4_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="1920" type="branch" />
            <wire x2="3360" y1="1920" y2="1920" x1="3200" />
        </branch>
        <branch name="CH5_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="4480" type="branch" />
            <wire x2="3360" y1="4480" y2="4480" x1="3200" />
        </branch>
        <branch name="CH6_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="4544" type="branch" />
            <wire x2="3360" y1="4544" y2="4544" x1="3200" />
        </branch>
        <branch name="CH7_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="4608" type="branch" />
            <wire x2="3360" y1="4608" y2="4608" x1="3200" />
        </branch>
        <branch name="CH8_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="3360" y="4672" type="branch" />
            <wire x2="3360" y1="4672" y2="4672" x1="3200" />
        </branch>
        <branch name="ENABLE">
            <wire x2="560" y1="720" y2="720" x1="320" />
        </branch>
        <iomarker fontsize="28" x="320" y="720" name="ENABLE" orien="R180" />
        <branch name="ENABLE">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="800" type="branch" />
            <wire x2="2720" y1="800" y2="800" x1="2560" />
        </branch>
        <branch name="ENABLE">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="1040" type="branch" />
            <wire x2="2720" y1="1040" y2="1040" x1="2560" />
        </branch>
        <branch name="ENABLE">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="3552" type="branch" />
            <wire x2="2720" y1="3552" y2="3552" x1="2560" />
        </branch>
        <branch name="ENABLE">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="2560" y="3792" type="branch" />
            <wire x2="2720" y1="3792" y2="3792" x1="2560" />
        </branch>
        <branch name="RESET1">
            <wire x2="560" y1="80" y2="80" x1="320" />
        </branch>
        <iomarker fontsize="28" x="320" y="160" name="RESET2" orien="R180" />
        <iomarker fontsize="28" x="320" y="80" name="RESET1" orien="R180" />
    </sheet>
</drawing>