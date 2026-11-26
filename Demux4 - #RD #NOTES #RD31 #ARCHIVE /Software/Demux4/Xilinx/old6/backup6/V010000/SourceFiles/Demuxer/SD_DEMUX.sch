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
        <signal name="PCLK_EN" />
        <signal name="DATA(9:0)" />
        <signal name="GROUP1_SEL(1:0)" />
        <signal name="GROUP2_SEL(1:0)" />
        <signal name="RESET">
        </signal>
        <signal name="ADF" />
        <signal name="SAV" />
        <signal name="PAIR_EN(7:0)" />
        <signal name="CURRENT_PAIR" />
        <signal name="CURRENT_CHAN" />
        <signal name="AUDIO_READY" />
        <signal name="XLXN_21" />
        <signal name="XLXN_25" />
        <signal name="DEL_GROUPS(3:0)" />
        <signal name="DEL_GROUPS(3)" />
        <signal name="DEL_GROUPS(2)" />
        <signal name="DEL_GROUPS(1)" />
        <signal name="DEL_GROUPS(0)" />
        <signal name="AUDIO(23:0)" />
        <signal name="DATA(9:2)" />
        <signal name="CH1_WR_EN" />
        <signal name="CH2_WR_EN" />
        <signal name="CH3_WR_EN" />
        <signal name="CH4_WR_EN" />
        <signal name="CH5_WR_EN" />
        <signal name="CH6_WR_EN" />
        <signal name="CH7_WR_EN" />
        <signal name="CH8_WR_EN" />
        <signal name="XLXN_31" />
        <signal name="CH1_AUDIO(23:0)" />
        <signal name="CH2_AUDIO(23:0)" />
        <signal name="CH3_AUDIO(23:0)" />
        <signal name="CH4_AUDIO(23:0)" />
        <signal name="CH5_AUDIO(23:0)" />
        <signal name="CH6_AUDIO(23:0)" />
        <signal name="CH7_AUDIO(23:0)" />
        <signal name="CH8_AUDIO(23:0)" />
        <signal name="CURRENT_GROUP(1:0)" />
        <signal name="ENABLE" />
        <signal name="CLK_EN" />
        <signal name="RESET2" />
        <signal name="RESET1" />
        <port polarity="Input" name="PCLK" />
        <port polarity="Input" name="LRCLK" />
        <port polarity="Input" name="PCLK_EN" />
        <port polarity="Input" name="DATA(9:0)" />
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
        <port polarity="Input" name="RESET2" />
        <port polarity="Input" name="RESET1" />
        <blockdef name="sd_aes_demux_1">
            <timestamp>2013-3-26T14:3:45</timestamp>
            <rect width="496" x="64" y="-1472" height="1472" />
            <line x2="0" y1="-1440" y2="-1440" x1="64" />
            <line x2="0" y1="-1312" y2="-1312" x1="64" />
            <line x2="0" y1="-1184" y2="-1184" x1="64" />
            <line x2="0" y1="-1056" y2="-1056" x1="64" />
            <line x2="0" y1="-928" y2="-928" x1="64" />
            <line x2="0" y1="-800" y2="-800" x1="64" />
            <line x2="0" y1="-672" y2="-672" x1="64" />
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <rect width="64" x="0" y="-300" height="24" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <rect width="64" x="0" y="-172" height="24" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="624" y1="-1440" y2="-1440" x1="560" />
            <line x2="624" y1="-1376" y2="-1376" x1="560" />
            <line x2="624" y1="-1312" y2="-1312" x1="560" />
            <line x2="624" y1="-1248" y2="-1248" x1="560" />
            <line x2="624" y1="-1184" y2="-1184" x1="560" />
            <line x2="624" y1="-1120" y2="-1120" x1="560" />
            <line x2="624" y1="-1056" y2="-1056" x1="560" />
            <line x2="624" y1="-992" y2="-992" x1="560" />
            <line x2="624" y1="-928" y2="-928" x1="560" />
            <line x2="624" y1="-864" y2="-864" x1="560" />
            <line x2="624" y1="-800" y2="-800" x1="560" />
            <line x2="624" y1="-736" y2="-736" x1="560" />
            <line x2="624" y1="-672" y2="-672" x1="560" />
            <line x2="624" y1="-608" y2="-608" x1="560" />
            <rect width="64" x="560" y="-556" height="24" />
            <line x2="624" y1="-544" y2="-544" x1="560" />
            <rect width="64" x="560" y="-492" height="24" />
            <line x2="624" y1="-480" y2="-480" x1="560" />
            <rect width="64" x="560" y="-428" height="24" />
            <line x2="624" y1="-416" y2="-416" x1="560" />
            <rect width="64" x="560" y="-364" height="24" />
            <line x2="624" y1="-352" y2="-352" x1="560" />
            <rect width="64" x="560" y="-300" height="24" />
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
        <blockdef name="vcc">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-64" x1="64" />
            <line x2="64" y1="0" y2="-32" x1="64" />
            <line x2="32" y1="-64" y2="-64" x1="96" />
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
        <blockdef name="SD_GROUP_SEL">
            <timestamp>2013-3-26T15:59:59</timestamp>
            <line x2="0" y1="-544" y2="-544" x1="64" />
            <line x2="0" y1="-304" y2="-304" x1="64" />
            <rect width="64" x="0" y="-236" height="24" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <rect width="64" x="0" y="-156" height="24" />
            <line x2="0" y1="-144" y2="-144" x1="64" />
            <line x2="432" y1="-544" y2="-544" x1="368" />
            <line x2="432" y1="-480" y2="-480" x1="368" />
            <line x2="432" y1="-416" y2="-416" x1="368" />
            <line x2="432" y1="-352" y2="-352" x1="368" />
            <line x2="432" y1="-288" y2="-288" x1="368" />
            <line x2="432" y1="-224" y2="-224" x1="368" />
            <line x2="432" y1="-160" y2="-160" x1="368" />
            <line x2="432" y1="-96" y2="-96" x1="368" />
            <rect width="64" x="368" y="-44" height="24" />
            <line x2="432" y1="-32" y2="-32" x1="368" />
            <rect width="304" x="64" y="-576" height="576" />
            <line x2="0" y1="-464" y2="-464" x1="64" />
            <line x2="0" y1="-384" y2="-384" x1="64" />
            <rect width="64" x="0" y="-76" height="24" />
            <line x2="0" y1="-64" y2="-64" x1="64" />
        </blockdef>
        <blockdef name="sd_aes_trs_adf_detect">
            <timestamp>2013-3-26T15:14:38</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <rect width="64" x="0" y="-44" height="24" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-128" y2="-128" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="aud_fifo">
            <timestamp>2013-3-26T15:38:39</timestamp>
            <rect width="256" x="32" y="32" height="320" />
            <line x2="32" y1="80" y2="80" x1="0" />
            <line x2="32" y1="128" y2="128" x1="0" />
            <line x2="32" y1="176" y2="176" x1="0" />
            <line x2="32" y1="224" y2="224" style="linewidth:W" x1="0" />
            <line x2="0" y1="272" y2="272" x1="32" />
            <line x2="0" y1="320" y2="320" x1="32" />
            <line x2="320" y1="80" y2="80" x1="288" />
            <line x2="288" y1="128" y2="128" x1="320" />
            <line x2="288" y1="176" y2="176" style="linewidth:W" x1="320" />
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
        <block symbolname="sd_aes_demux_1" name="DMX">
            <blockpin signalname="PCLK" name="clk" />
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="CLK_EN" name="in_ce" />
            <blockpin signalname="CLK_EN" name="out_ce" />
            <blockpin signalname="XLXN_21" name="ignore_cs_errs" />
            <blockpin signalname="ADF" name="adf" />
            <blockpin signalname="SAV" name="sav" />
            <blockpin signalname="XLXN_21" name="output_ack" />
            <blockpin signalname="XLXN_25" name="clr_present" />
            <blockpin signalname="DATA(9:0)" name="din(9:0)" />
            <blockpin signalname="PAIR_EN(7:0)" name="chpair_demux_en(7:0)" />
            <blockpin signalname="DEL_GROUPS(3:0)" name="del_groups(3:0)" />
            <blockpin name="sf" />
            <blockpin name="audio_is_24b" />
            <blockpin signalname="CURRENT_PAIR" name="channel_pair" />
            <blockpin signalname="CURRENT_CHAN" name="chan" />
            <blockpin name="z" />
            <blockpin name="c" />
            <blockpin name="u" />
            <blockpin name="v" />
            <blockpin name="parity_err" />
            <blockpin signalname="AUDIO_READY" name="output_ready" />
            <blockpin name="drop_pkt_err" />
            <blockpin name="pkt_cs_err" />
            <blockpin name="pkt_start" />
            <blockpin name="ctrl_pkt_strobe" />
            <blockpin signalname="AUDIO(23:0)" name="audio(23:0)" />
            <blockpin signalname="CURRENT_GROUP(1:0)" name="audio_group(1:0)" />
            <blockpin name="dbn(7:0)" />
            <blockpin name="present(7:0)" />
            <blockpin name="drop_pkt_code(2:0)" />
            <blockpin name="ctrl_pkt_data(9:0)" />
            <blockpin name="ctrl_pkt_group(1:0)" />
            <blockpin name="ctrl_pkt_word(4:0)" />
            <blockpin name="video_out(9:0)" />
        </block>
        <block symbolname="vcc" name="XLXI_1">
            <blockpin signalname="XLXN_21" name="P" />
        </block>
        <block symbolname="gnd" name="XLXI_2">
            <blockpin signalname="XLXN_25" name="G" />
        </block>
        <block symbolname="gnd" name="XLXI_3">
            <blockpin signalname="DEL_GROUPS(3)" name="G" />
        </block>
        <block symbolname="gnd" name="XLXI_4">
            <blockpin signalname="DEL_GROUPS(2)" name="G" />
        </block>
        <block symbolname="gnd" name="XLXI_5">
            <blockpin signalname="DEL_GROUPS(1)" name="G" />
        </block>
        <block symbolname="gnd" name="XLXI_6">
            <blockpin signalname="DEL_GROUPS(0)" name="G" />
        </block>
        <block symbolname="sd_aes_trs_adf_detect" name="TRS_ADF_GEN">
            <blockpin signalname="PCLK" name="clk" />
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="CLK_EN" name="ce" />
            <blockpin signalname="DATA(9:2)" name="din(9:2)" />
            <blockpin signalname="ADF" name="adf" />
            <blockpin name="eav" />
            <blockpin signalname="SAV" name="sav" />
        </block>
        <block symbolname="SD_GROUP_SEL" name="GROUP_EN_GEN">
            <blockpin signalname="AUDIO_READY" name="audio_ready" />
            <blockpin signalname="CLK_EN" name="ce" />
            <blockpin signalname="GROUP1_SEL(1:0)" name="group1_sel(1:0)" />
            <blockpin signalname="GROUP2_SEL(1:0)" name="group2_sel(1:0)" />
            <blockpin signalname="CH1_WR_EN" name="ch1_en" />
            <blockpin signalname="CH2_WR_EN" name="ch2_en" />
            <blockpin signalname="CH3_WR_EN" name="ch3_en" />
            <blockpin signalname="CH4_WR_EN" name="ch4_en" />
            <blockpin signalname="CH5_WR_EN" name="ch5_en" />
            <blockpin signalname="CH6_WR_EN" name="ch6_en" />
            <blockpin signalname="CH7_WR_EN" name="ch7_en" />
            <blockpin signalname="CH8_WR_EN" name="ch8_en" />
            <blockpin signalname="PAIR_EN(7:0)" name="pair_en(7:0)" />
            <blockpin signalname="CURRENT_PAIR" name="pair_in" />
            <blockpin signalname="CURRENT_CHAN" name="channel_in" />
            <blockpin signalname="CURRENT_GROUP(1:0)" name="group_in(1:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH1_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH1_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH1_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH2_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH2_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH2_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH3_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH3_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH3_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH4_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH4_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH4_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH5_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH5_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH5_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH6_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH6_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH6_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH7_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH7_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH7_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="aud_fifo" name="CH8_FIFO">
            <blockpin signalname="RESET" name="rst" />
            <blockpin signalname="PCLK" name="wr_clk" />
            <blockpin signalname="CH8_WR_EN" name="wr_en" />
            <blockpin signalname="AUDIO(23:0)" name="din(23:0)" />
            <blockpin signalname="LRCLK" name="rd_clk" />
            <blockpin signalname="XLXN_31" name="rd_en" />
            <blockpin name="full" />
            <blockpin name="empty" />
            <blockpin signalname="CH8_AUDIO(23:0)" name="dout(23:0)" />
        </block>
        <block symbolname="vcc" name="XLXI_7">
            <blockpin signalname="XLXN_31" name="P" />
        </block>
        <block symbolname="and2" name="XLXI_8">
            <blockpin signalname="PCLK_EN" name="I0" />
            <blockpin signalname="ENABLE" name="I1" />
            <blockpin signalname="CLK_EN" name="O" />
        </block>
        <block symbolname="or2" name="XLXI_9">
            <blockpin signalname="RESET2" name="I0" />
            <blockpin signalname="RESET1" name="I1" />
            <blockpin signalname="RESET" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="7040" height="5440">
        <branch name="PCLK">
            <wire x2="752" y1="160" y2="160" x1="512" />
        </branch>
        <branch name="LRCLK">
            <wire x2="752" y1="240" y2="240" x1="512" />
        </branch>
        <branch name="PCLK_EN">
            <wire x2="752" y1="320" y2="320" x1="512" />
        </branch>
        <branch name="DATA(9:0)">
            <wire x2="752" y1="400" y2="400" x1="512" />
        </branch>
        <branch name="GROUP1_SEL(1:0)">
            <wire x2="752" y1="480" y2="480" x1="512" />
        </branch>
        <branch name="GROUP2_SEL(1:0)">
            <wire x2="752" y1="560" y2="560" x1="512" />
        </branch>
        <branch name="RESET1">
            <wire x2="752" y1="640" y2="640" x1="512" />
        </branch>
        <iomarker fontsize="28" x="512" y="160" name="PCLK" orien="R180" />
        <iomarker fontsize="28" x="512" y="240" name="LRCLK" orien="R180" />
        <iomarker fontsize="28" x="512" y="320" name="PCLK_EN" orien="R180" />
        <iomarker fontsize="28" x="512" y="400" name="DATA(9:0)" orien="R180" />
        <iomarker fontsize="28" x="512" y="480" name="GROUP1_SEL(1:0)" orien="R180" />
        <iomarker fontsize="28" x="512" y="560" name="GROUP2_SEL(1:0)" orien="R180" />
        <instance x="1280" y="2688" name="DMX" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="128" y="-1568" type="instance" />
        </instance>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="1248" type="branch" />
            <wire x2="1280" y1="1248" y2="1248" x1="1120" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="1376" type="branch" />
            <wire x2="1280" y1="1376" y2="1376" x1="1120" />
        </branch>
        <branch name="CLK_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="1504" type="branch" />
            <wire x2="1280" y1="1504" y2="1504" x1="1120" />
        </branch>
        <branch name="CLK_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="1632" type="branch" />
            <wire x2="1280" y1="1632" y2="1632" x1="1120" />
        </branch>
        <branch name="XLXN_21">
            <wire x2="896" y1="1728" y2="1760" x1="896" />
            <wire x2="1120" y1="1760" y2="1760" x1="896" />
            <wire x2="1280" y1="1760" y2="1760" x1="1120" />
            <wire x2="896" y1="1760" y2="2144" x1="896" />
            <wire x2="1120" y1="2144" y2="2144" x1="896" />
            <wire x2="1280" y1="2144" y2="2144" x1="1120" />
        </branch>
        <branch name="ADF">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="1888" type="branch" />
            <wire x2="1280" y1="1888" y2="1888" x1="1120" />
        </branch>
        <branch name="SAV">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="2016" type="branch" />
            <wire x2="1280" y1="2016" y2="2016" x1="1120" />
        </branch>
        <branch name="XLXN_25">
            <wire x2="1120" y1="2272" y2="2272" x1="896" />
            <wire x2="1280" y1="2272" y2="2272" x1="1120" />
            <wire x2="896" y1="2272" y2="2320" x1="896" />
        </branch>
        <branch name="DATA(9:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="2400" type="branch" />
            <wire x2="1280" y1="2400" y2="2400" x1="1120" />
        </branch>
        <branch name="PAIR_EN(7:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1120" y="2528" type="branch" />
            <wire x2="1280" y1="2528" y2="2528" x1="1120" />
        </branch>
        <branch name="DEL_GROUPS(3:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="560" y="2656" type="branch" />
            <wire x2="720" y1="2656" y2="2656" x1="560" />
            <wire x2="800" y1="2656" y2="2656" x1="720" />
            <wire x2="880" y1="2656" y2="2656" x1="800" />
            <wire x2="960" y1="2656" y2="2656" x1="880" />
            <wire x2="1120" y1="2656" y2="2656" x1="960" />
            <wire x2="1280" y1="2656" y2="2656" x1="1120" />
        </branch>
        <instance x="832" y="1728" name="XLXI_1" orien="R0" />
        <instance x="832" y="2448" name="XLXI_2" orien="R0" />
        <bustap x2="720" y1="2656" y2="2752" x1="720" />
        <branch name="DEL_GROUPS(3)">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="720" y="2880" type="branch" />
            <wire x2="720" y1="2752" y2="2880" x1="720" />
            <wire x2="720" y1="2880" y2="3008" x1="720" />
        </branch>
        <bustap x2="800" y1="2656" y2="2752" x1="800" />
        <branch name="DEL_GROUPS(2)">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="800" y="2880" type="branch" />
            <wire x2="800" y1="2752" y2="2880" x1="800" />
            <wire x2="800" y1="2880" y2="3008" x1="800" />
        </branch>
        <bustap x2="880" y1="2656" y2="2752" x1="880" />
        <branch name="DEL_GROUPS(1)">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="880" y="2880" type="branch" />
            <wire x2="880" y1="2752" y2="2880" x1="880" />
            <wire x2="880" y1="2880" y2="3008" x1="880" />
        </branch>
        <bustap x2="960" y1="2656" y2="2752" x1="960" />
        <branch name="DEL_GROUPS(0)">
            <attrtext style="alignment:SOFT-TVCENTER;fontsize:28;fontname:Arial" attrname="Name" x="960" y="2880" type="branch" />
            <wire x2="960" y1="2752" y2="2880" x1="960" />
            <wire x2="960" y1="2880" y2="3008" x1="960" />
        </branch>
        <instance x="656" y="3136" name="XLXI_3" orien="R0" />
        <instance x="736" y="3136" name="XLXI_4" orien="R0" />
        <instance x="816" y="3136" name="XLXI_5" orien="R0" />
        <instance x="896" y="3136" name="XLXI_6" orien="R0" />
        <branch name="CURRENT_PAIR">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2080" y="1376" type="branch" />
            <wire x2="2080" y1="1376" y2="1376" x1="1904" />
        </branch>
        <branch name="CURRENT_CHAN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2080" y="1440" type="branch" />
            <wire x2="2080" y1="1440" y2="1440" x1="1904" />
        </branch>
        <branch name="AUDIO_READY">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2080" y="1824" type="branch" />
            <wire x2="2080" y1="1824" y2="1824" x1="1904" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2080" y="2144" type="branch" />
            <wire x2="2080" y1="2144" y2="2144" x1="1904" />
        </branch>
        <branch name="CURRENT_GROUP(1:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2080" y="2208" type="branch" />
            <wire x2="2080" y1="2208" y2="2208" x1="1904" />
        </branch>
        <instance x="544" y="4544" name="TRS_ADF_GEN" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="104" y="-352" type="instance" />
        </instance>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="384" y="4320" type="branch" />
            <wire x2="544" y1="4320" y2="4320" x1="384" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="384" y="4384" type="branch" />
            <wire x2="544" y1="4384" y2="4384" x1="384" />
        </branch>
        <branch name="CLK_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="384" y="4448" type="branch" />
            <wire x2="544" y1="4448" y2="4448" x1="384" />
        </branch>
        <branch name="DATA(9:2)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="384" y="4512" type="branch" />
            <wire x2="544" y1="4512" y2="4512" x1="384" />
        </branch>
        <branch name="ADF">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="1104" y="4320" type="branch" />
            <wire x2="1104" y1="4320" y2="4320" x1="928" />
        </branch>
        <branch name="SAV">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="1104" y="4512" type="branch" />
            <wire x2="1104" y1="4512" y2="4512" x1="928" />
        </branch>
        <branch name="AUDIO_READY">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4096" type="branch" />
            <wire x2="1760" y1="4096" y2="4096" x1="1600" />
        </branch>
        <branch name="CURRENT_PAIR">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4176" type="branch" />
            <wire x2="1760" y1="4176" y2="4176" x1="1600" />
        </branch>
        <branch name="CURRENT_CHAN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4256" type="branch" />
            <wire x2="1760" y1="4256" y2="4256" x1="1600" />
        </branch>
        <branch name="CLK_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4336" type="branch" />
            <wire x2="1760" y1="4336" y2="4336" x1="1600" />
        </branch>
        <branch name="GROUP1_SEL(1:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4416" type="branch" />
            <wire x2="1760" y1="4416" y2="4416" x1="1600" />
        </branch>
        <branch name="GROUP2_SEL(1:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4496" type="branch" />
            <wire x2="1760" y1="4496" y2="4496" x1="1600" />
        </branch>
        <branch name="CURRENT_GROUP(1:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1600" y="4576" type="branch" />
            <wire x2="1760" y1="4576" y2="4576" x1="1600" />
        </branch>
        <branch name="CH1_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4096" type="branch" />
            <wire x2="2320" y1="4096" y2="4096" x1="2192" />
        </branch>
        <branch name="CH2_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4160" type="branch" />
            <wire x2="2320" y1="4160" y2="4160" x1="2192" />
        </branch>
        <branch name="CH3_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4224" type="branch" />
            <wire x2="2320" y1="4224" y2="4224" x1="2192" />
        </branch>
        <branch name="CH4_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4288" type="branch" />
            <wire x2="2320" y1="4288" y2="4288" x1="2192" />
        </branch>
        <branch name="CH5_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4352" type="branch" />
            <wire x2="2320" y1="4352" y2="4352" x1="2192" />
        </branch>
        <branch name="CH6_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4416" type="branch" />
            <wire x2="2320" y1="4416" y2="4416" x1="2192" />
        </branch>
        <branch name="CH7_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4480" type="branch" />
            <wire x2="2320" y1="4480" y2="4480" x1="2192" />
        </branch>
        <branch name="CH8_WR_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4544" type="branch" />
            <wire x2="2320" y1="4544" y2="4544" x1="2192" />
        </branch>
        <branch name="PAIR_EN(7:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="2320" y="4608" type="branch" />
            <wire x2="2320" y1="4608" y2="4608" x1="2192" />
        </branch>
        <instance x="3920" y="1040" name="CH2_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="2480" name="CH5_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="2960" name="CH6_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="3440" name="CH7_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="3920" name="CH8_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="576" name="CH1_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="1520" name="CH3_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <instance x="3920" y="2000" name="CH4_FIFO" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="64" y="-32" type="instance" />
        </instance>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="656" type="branch" />
            <wire x2="3920" y1="656" y2="656" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="704" type="branch" />
            <wire x2="3920" y1="704" y2="704" x1="3760" />
        </branch>
        <branch name="CH1_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="752" type="branch" />
            <wire x2="3920" y1="752" y2="752" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="800" type="branch" />
            <wire x2="3920" y1="800" y2="800" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="848" type="branch" />
            <wire x2="3920" y1="848" y2="848" x1="3760" />
        </branch>
        <branch name="XLXN_31">
            <wire x2="3392" y1="864" y2="896" x1="3392" />
            <wire x2="3760" y1="896" y2="896" x1="3392" />
            <wire x2="3920" y1="896" y2="896" x1="3760" />
            <wire x2="3392" y1="896" y2="1360" x1="3392" />
            <wire x2="3760" y1="1360" y2="1360" x1="3392" />
            <wire x2="3920" y1="1360" y2="1360" x1="3760" />
            <wire x2="3392" y1="1360" y2="1840" x1="3392" />
            <wire x2="3760" y1="1840" y2="1840" x1="3392" />
            <wire x2="3920" y1="1840" y2="1840" x1="3760" />
            <wire x2="3392" y1="1840" y2="2320" x1="3392" />
            <wire x2="3760" y1="2320" y2="2320" x1="3392" />
            <wire x2="3904" y1="2320" y2="2320" x1="3760" />
            <wire x2="3920" y1="2320" y2="2320" x1="3904" />
            <wire x2="3392" y1="2320" y2="2800" x1="3392" />
            <wire x2="3760" y1="2800" y2="2800" x1="3392" />
            <wire x2="3920" y1="2800" y2="2800" x1="3760" />
            <wire x2="3392" y1="2800" y2="3280" x1="3392" />
            <wire x2="3760" y1="3280" y2="3280" x1="3392" />
            <wire x2="3920" y1="3280" y2="3280" x1="3760" />
            <wire x2="3392" y1="3280" y2="3760" x1="3392" />
            <wire x2="3760" y1="3760" y2="3760" x1="3392" />
            <wire x2="3920" y1="3760" y2="3760" x1="3760" />
            <wire x2="3392" y1="3760" y2="4240" x1="3392" />
            <wire x2="3760" y1="4240" y2="4240" x1="3392" />
            <wire x2="3920" y1="4240" y2="4240" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1120" type="branch" />
            <wire x2="3920" y1="1120" y2="1120" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1168" type="branch" />
            <wire x2="3920" y1="1168" y2="1168" x1="3760" />
        </branch>
        <branch name="CH2_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1216" type="branch" />
            <wire x2="3920" y1="1216" y2="1216" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1264" type="branch" />
            <wire x2="3920" y1="1264" y2="1264" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1312" type="branch" />
            <wire x2="3920" y1="1312" y2="1312" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1600" type="branch" />
            <wire x2="3920" y1="1600" y2="1600" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1648" type="branch" />
            <wire x2="3920" y1="1648" y2="1648" x1="3760" />
        </branch>
        <branch name="CH3_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1696" type="branch" />
            <wire x2="3920" y1="1696" y2="1696" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1744" type="branch" />
            <wire x2="3920" y1="1744" y2="1744" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="1792" type="branch" />
            <wire x2="3920" y1="1792" y2="1792" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2080" type="branch" />
            <wire x2="3920" y1="2080" y2="2080" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2128" type="branch" />
            <wire x2="3920" y1="2128" y2="2128" x1="3760" />
        </branch>
        <branch name="CH4_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2176" type="branch" />
            <wire x2="3920" y1="2176" y2="2176" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2224" type="branch" />
            <wire x2="3920" y1="2224" y2="2224" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2272" type="branch" />
            <wire x2="3920" y1="2272" y2="2272" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2560" type="branch" />
            <wire x2="3920" y1="2560" y2="2560" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2608" type="branch" />
            <wire x2="3920" y1="2608" y2="2608" x1="3760" />
        </branch>
        <branch name="CH5_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2656" type="branch" />
            <wire x2="3920" y1="2656" y2="2656" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2704" type="branch" />
            <wire x2="3920" y1="2704" y2="2704" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="2752" type="branch" />
            <wire x2="3920" y1="2752" y2="2752" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3040" type="branch" />
            <wire x2="3920" y1="3040" y2="3040" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3088" type="branch" />
            <wire x2="3920" y1="3088" y2="3088" x1="3760" />
        </branch>
        <branch name="CH6_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3136" type="branch" />
            <wire x2="3920" y1="3136" y2="3136" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3184" type="branch" />
            <wire x2="3920" y1="3184" y2="3184" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3232" type="branch" />
            <wire x2="3920" y1="3232" y2="3232" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3520" type="branch" />
            <wire x2="3920" y1="3520" y2="3520" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3568" type="branch" />
            <wire x2="3920" y1="3568" y2="3568" x1="3760" />
        </branch>
        <branch name="CH7_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3616" type="branch" />
            <wire x2="3920" y1="3616" y2="3616" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3664" type="branch" />
            <wire x2="3920" y1="3664" y2="3664" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="3712" type="branch" />
            <wire x2="3920" y1="3712" y2="3712" x1="3760" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="4000" type="branch" />
            <wire x2="3920" y1="4000" y2="4000" x1="3760" />
        </branch>
        <branch name="PCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="4048" type="branch" />
            <wire x2="3920" y1="4048" y2="4048" x1="3760" />
        </branch>
        <branch name="CH8_WR_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="4096" type="branch" />
            <wire x2="3920" y1="4096" y2="4096" x1="3760" />
        </branch>
        <branch name="AUDIO(23:0)">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="4144" type="branch" />
            <wire x2="3920" y1="4144" y2="4144" x1="3760" />
        </branch>
        <branch name="LRCLK">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="3760" y="4192" type="branch" />
            <wire x2="3920" y1="4192" y2="4192" x1="3760" />
        </branch>
        <instance x="3328" y="864" name="XLXI_7" orien="R0" />
        <branch name="CH1_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="752" type="branch" />
            <wire x2="4480" y1="752" y2="752" x1="4240" />
        </branch>
        <branch name="CH2_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4496" y="1216" type="branch" />
            <wire x2="4496" y1="1216" y2="1216" x1="4240" />
        </branch>
        <branch name="CH3_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="1696" type="branch" />
            <wire x2="4480" y1="1696" y2="1696" x1="4240" />
        </branch>
        <branch name="CH4_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="2176" type="branch" />
            <wire x2="4480" y1="2176" y2="2176" x1="4240" />
        </branch>
        <branch name="CH5_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="2656" type="branch" />
            <wire x2="4480" y1="2656" y2="2656" x1="4240" />
        </branch>
        <branch name="CH6_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="3136" type="branch" />
            <wire x2="4480" y1="3136" y2="3136" x1="4240" />
        </branch>
        <branch name="CH7_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="3616" type="branch" />
            <wire x2="4480" y1="3616" y2="3616" x1="4240" />
        </branch>
        <branch name="CH8_AUDIO(23:0)">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="4480" y="4096" type="branch" />
            <wire x2="4480" y1="4096" y2="4096" x1="4240" />
        </branch>
        <branch name="CH1_AUDIO(23:0)">
            <wire x2="6000" y1="320" y2="320" x1="5760" />
        </branch>
        <branch name="CH2_AUDIO(23:0)">
            <wire x2="6000" y1="400" y2="400" x1="5760" />
        </branch>
        <branch name="CH3_AUDIO(23:0)">
            <wire x2="6000" y1="480" y2="480" x1="5760" />
        </branch>
        <branch name="CH4_AUDIO(23:0)">
            <wire x2="6000" y1="560" y2="560" x1="5760" />
        </branch>
        <branch name="CH5_AUDIO(23:0)">
            <wire x2="6000" y1="640" y2="640" x1="5760" />
        </branch>
        <branch name="CH6_AUDIO(23:0)">
            <wire x2="6000" y1="720" y2="720" x1="5760" />
        </branch>
        <branch name="CH7_AUDIO(23:0)">
            <wire x2="6000" y1="800" y2="800" x1="5760" />
        </branch>
        <branch name="CH8_AUDIO(23:0)">
            <wire x2="6000" y1="880" y2="880" x1="5760" />
        </branch>
        <iomarker fontsize="28" x="6000" y="320" name="CH1_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="400" name="CH2_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="480" name="CH3_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="560" name="CH4_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="640" name="CH5_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="720" name="CH6_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="800" name="CH7_AUDIO(23:0)" orien="R0" />
        <iomarker fontsize="28" x="6000" y="880" name="CH8_AUDIO(23:0)" orien="R0" />
        <instance x="1760" y="4640" name="GROUP_EN_GEN" orien="R0">
            <attrtext style="fontsize:28;fontname:Arial" attrname="InstName" x="80" y="-688" type="instance" />
        </instance>
        <instance x="1424" y="896" name="XLXI_8" orien="R0" />
        <branch name="ENABLE">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1280" y="720" type="branch" />
            <wire x2="1360" y1="720" y2="720" x1="1280" />
            <wire x2="1360" y1="720" y2="768" x1="1360" />
            <wire x2="1424" y1="768" y2="768" x1="1360" />
        </branch>
        <branch name="PCLK_EN">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1280" y="880" type="branch" />
            <wire x2="1360" y1="880" y2="880" x1="1280" />
            <wire x2="1424" y1="832" y2="832" x1="1360" />
            <wire x2="1360" y1="832" y2="880" x1="1360" />
        </branch>
        <branch name="CLK_EN">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="1760" y="800" type="branch" />
            <wire x2="1760" y1="800" y2="800" x1="1680" />
        </branch>
        <branch name="ENABLE">
            <wire x2="752" y1="800" y2="800" x1="512" />
        </branch>
        <iomarker fontsize="28" x="512" y="800" name="ENABLE" orien="R180" />
        <branch name="RESET2">
            <wire x2="752" y1="720" y2="720" x1="512" />
        </branch>
        <iomarker fontsize="28" x="512" y="640" name="RESET1" orien="R180" />
        <iomarker fontsize="28" x="512" y="720" name="RESET2" orien="R180" />
        <instance x="1424" y="576" name="XLXI_9" orien="R0" />
        <branch name="RESET2">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1280" y="560" type="branch" />
            <wire x2="1360" y1="560" y2="560" x1="1280" />
            <wire x2="1424" y1="512" y2="512" x1="1360" />
            <wire x2="1360" y1="512" y2="560" x1="1360" />
        </branch>
        <branch name="RESET1">
            <attrtext style="alignment:SOFT-RIGHT;fontsize:28;fontname:Arial" attrname="Name" x="1280" y="400" type="branch" />
            <wire x2="1360" y1="400" y2="400" x1="1280" />
            <wire x2="1360" y1="400" y2="448" x1="1360" />
            <wire x2="1424" y1="448" y2="448" x1="1360" />
        </branch>
        <branch name="RESET">
            <attrtext style="alignment:SOFT-LEFT;fontsize:28;fontname:Arial" attrname="Name" x="1760" y="480" type="branch" />
            <wire x2="1760" y1="480" y2="480" x1="1680" />
        </branch>
    </sheet>
</drawing>