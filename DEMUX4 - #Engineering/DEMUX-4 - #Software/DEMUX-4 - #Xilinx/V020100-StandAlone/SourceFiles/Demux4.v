`timescale 1ns / 1ps

module Demux4
(
	input wire SPI_RESET_N, //ALTERA0		//Active Low Reset for SPI Core
	input wire SPI_CS, //ALTERA1			//Active High Chip Select for SPI Core
	input wire SPI_MOSI, //ALTERA2			//Data from Atmel to SPI Core
	input wire Si5324_1_SCLK_IN, //ALTERA4	//SPI Clock from Atmel to Si5324
	input wire ALTERA5,						//Unused Pin from Atmel to Xilinx
	input wire ALTERA6,						//Unused Pin from Atmel to Xilinx
	input wire ALTERA7,						//Unused Pin from Atmel to Xilinx
	input wire SPI_SCLK_PAD, //ALTERA8		//SPI Clock from Atmel to SPI Core
	input wire ALTERA9,						//Unused Pin from Atmel to Xilinx
	input wire ALTERA10,					//Unused Pin from Atmel to Xilinx
	input wire ALTERA11,					//Unused Pin from Atmel to Xilinx
	input wire MCLK_PAD, //AUDIO_CLK		//12.288MHz Audio Clock from PLL1705
	input wire CLK_27M,						//Free Run 27MHz Clock from Si5335
	input wire CLK_135M_N,					//135MHz Differential Clock from Si5335
	input wire CLK_135M_P,					//135MHz Differential Clock from Si5335
	input wire EX_AES_IN1,					//External AES1 In from DS34LV86T (AES BNC 1)
	input wire EX_AES_IN3,					//External AES3 In from DS34LV86T (AES BNC 2)
	input wire HDCLK,						//27MHz Synchronous Clock from ICS662
	input wire RCVRD_CLK1_N,				//Unused Differential Clock from Si5324
	input wire RCVRD_CLK1_P,				//Unused Differential Clock from Si5324
	input wire RX_REF_CLK1_N,				//Differential Refrence Clock for GTP00 RX from Si5335
	input wire RX_REF_CLK1_P,				//Differential Refrence Clock for GTP00 RX from Si5335
	input wire RX_REF_CLK2_N,				//Differential Refrence Clock for GTP10 RX from Si5335
	input wire RX_REF_CLK2_P,				//Differential Refrence Clock for GTP10 RX from Si5335
	input wire SDI_EQ1_CD,					//Active Low SDI Carrier Detect from LMH0394 (U2)
	input wire SDI_EQ1_N,					//Diferential SDI Input for GTP00 RX from LMH0394 (U2)
	input wire SDI_EQ1_P,					//Diferential SDI Input for GTP00 RX from LMH0394 (U2)
	input wire SDI_EQ2_CD,					//Active Low SDI Carrier Detect from LMH0394 (U9)
	input wire SDI_EQ2_N,					//Diferential SDI Input for GTP10 RX from LMH0394 (U9)
	input wire SDI_EQ2_P,					//Diferential SDI Input for GTP10 RX from LMH0394 (U9)
	input wire Si5324_1_C1B,				//Invalid Input Clock Indicator from Si5324
	input wire Si5324_1_MISO,				//SPI Data from Atmel to Si5324
	input wire Si5335_LOS,					//Active Low Invalid Input Indicator from Si5335
	input wire TX_REF_CLK1_N,				//Differential Refrence Clock for GTP00 TX from Si5324
	input wire TX_REF_CLK1_P,				//Differential Refrence Clock for GTP00 TX from Si5324

	output wire AES_GR1_IN_EN,				//Enable Signal for AES1 Input to DS34LV86T
	output wire AES_GR1_OUT_EN,				//Enable Signal for AES1 Output to DS34LV87T
	output wire AES_GR2_IN_EN,				//Enable Signal for AES3 Input to DS34LV86T
	output wire AES_GR2_OUT_EN,				//Enable Signal for AES1 Output to DS34LV87T
	output wire SPI_MISO,					//Data from SPI Core to Atmel
	output wire EX_AES_OUT1,				//External AES1 Output to DS34LV87T (AES BNC 1)
	output wire EX_AES_OUT3,				//External AES3 Output to DS34LV87T (AES BNC 2)
	output wire FPGA_TP1,					//Test Point 1 (H2 PIN1)
	output wire FPGA_TP2,					//Test Point 1 (H2 PIN2)
	output wire FPGA_TP3,					//Test Point 1 (H2 PIN3)
	output wire FPGA_TP4,					//Test Point 1 (H2 PIN4)
	output wire FPGA_TP5,					//Test Point 1 (H2 PIN5)
	output wire FPGA_TP6,					//Test Point 1 (H2 PIN6)
	output wire FPGA_TP7,					//Test Point 1 (H2 PIN7)
	output wire ICS662_REF_IN,				//74.25MHz (74.25/1.001) Synchronous Clock to ICS662
	output wire ICS662_SEL3,				//Integer Clock Indicator for ICS662
	output wire INT_AES_OUT1,				//AES Output to Header (P4 PIN1)
	output wire INT_AES_OUT2,				//AES Output to Header (P4 PIN2)
	output wire INT_AES_OUT3,				//AES Output to Header (P4 PIN3)
	output wire INT_AES_OUT4,				//AES Output to Header (P4 PIN4)
	output wire INT_AES_OUT5,				//AES Output to Header (P5 PIN1)
	output wire INT_AES_OUT6,				//AES Output to Header (P5 PIN2)
	output wire INT_AES_OUT7,				//AES Output to Header (P5 PIN3)
	output wire INT_AES_OUT8,				//AES Output to Header (P5 PIN4)
	output wire PLL1705_SR,					//Clock Selector for PLL1705
	output wire PLL1705_XT1,				//27MHz Refrence Clock for PLL1705
	output wire Q2_ON,						//On/Off Switch for AES1 Input (AES BNC 1)
	output wire Q4_ON,						//On/Off Switch for AES3 Input (AES BNC 2)
	output wire SDI_CD1_EQ_EN,				//Active Low Equalizer Enable for GS2988
	output wire SDI_CD1_N,					//Differential SDI Output from GTP00 TX to GS2988
	output wire SDI_CD1_P,					//Differential SDI Output from GTP00 TX to GS2988
	output wire SDI_CD1_SDHD,				//Slew Rate Selector for GS2988
	output wire Si5324_1_CS,				//Active Low SPI Chip Select for Si5324
	output wire Si5324_1_IN1_N,				//Differential Clock Output for Si5324
	output wire Si5324_1_IN1_P,				//Differential Clock Output for Si5324
	output wire Si5324_1_MOSI,				//SPI Data to Si5324
	output wire Si5324_1_RST,				//Reset Signal for Si5324
	output wire Si5324_1_SCLK,				//SPI CLock fo Si5324
	output wire Si5335_FS1,					//Frequency Plan Selector for Si5335
	output wire Si5335_OEB0,				//Active Low Output Enable for 135MHz Clock in Si5335
	output wire Si5335_OEB2,				//Active Low Output Enable for RX2 REF CLK in Si5335
	output wire Si5335_OEB3,				//Active Low Output Enable for RX1 REF CLK in Si5335
	output wire Si5335_RESET				//Reset Signak for Si5335
);
   
	///////////////////////////////////////////////////////
	//AES Signals
	
	//AES Audio Signals
	wire AUDIO1_AES; 
	wire AUDIO2_AES; 
	wire AUDIO3_AES; 
	wire AUDIO4_AES; 

	//AES Generation Signals
	wire AES_TX_CE_WORD;
	wire AES_TX_CE_BIT;
	wire AES_TX_CE_BP;
	wire AES_TX_FRAME0;
	
	//AES Master Clock Signals
	wire MCLK_I;
	wire MCLK;

	//Reset Signals
	wire AES1_RESET;
	wire AES2_RESET;
	wire AES3_RESET;
	wire AES4_RESET;
	wire RST_GR1_AES;
	wire RST_GR2_AES;
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//27MHz Free Run CLock Signal
	wire CLK_27M_I;		  
	wire CLK_27M_FREERUN; 
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//Audio Demux Signals
	
	//Demux Core Resets
	wire DMX_GR1_RESET;
	wire DMX_GR2_RESET; //Unused

	//Demux Core Group Selectors
	wire [1:0] DMX_GR1_GROUP_SEL;
	wire [1:0] DMX_GR2_GROUP_SEL;
	
	//Parallel Audio from HD/3G Demux Cores
	wire [23:0] HD1_CH1_AUDIO;
	wire [23:0] HD1_CH2_AUDIO;
	wire [23:0] HD1_CH3_AUDIO;
	wire [23:0] HD1_CH4_AUDIO;
	wire [23:0] HD1_CH5_AUDIO;
	wire [23:0] HD1_CH6_AUDIO;
	wire [23:0] HD1_CH7_AUDIO;
	wire [23:0] HD1_CH8_AUDIO;

//	wire [23:0] HD2_CH1_AUDIO;	//Unused
//	wire [23:0] HD2_CH2_AUDIO;	//Unused
//	wire [23:0] HD2_CH3_AUDIO;	//Unused
//	wire [23:0] HD2_CH4_AUDIO;	//Unused
//	wire [23:0] HD2_CH5_AUDIO;	//Unused
//	wire [23:0] HD2_CH6_AUDIO;	//Unused
//	wire [23:0] HD2_CH7_AUDIO;	//Unused
//	wire [23:0] HD2_CH8_AUDIO;	//Unused

	//Parallel Audio from SD Demux Cores
	wire [23:0] SD1_CH1_AUDIO;
	wire [23:0] SD1_CH2_AUDIO;
	wire [23:0] SD1_CH3_AUDIO;
	wire [23:0] SD1_CH4_AUDIO;
	wire [23:0] SD1_CH5_AUDIO;
	wire [23:0] SD1_CH6_AUDIO;
	wire [23:0] SD1_CH7_AUDIO;
	wire [23:0] SD1_CH8_AUDIO;

//	wire [23:0] SD2_CH1_AUDIO;	//Unused
//	wire [23:0] SD2_CH2_AUDIO;	//Unused
//	wire [23:0] SD2_CH3_AUDIO;	//Unused
//	wire [23:0] SD2_CH4_AUDIO;	//Unused
//	wire [23:0] SD2_CH5_AUDIO;	//Unused
//	wire [23:0] SD2_CH6_AUDIO;	//Unused
//	wire [23:0] SD2_CH7_AUDIO;	//Unused
//	wire [23:0] SD2_CH8_AUDIO;	//Unused

	//Demux Group Present Signals
	wire DMX_HD_GR1_PRES;
	wire DMX_HD_GR2_PRES;
	wire DMX_SD_GR1_PRES;
	wire DMX_SD_GR2_PRES;
	wire DMX_GR1_PRES;
	wire DMX_GR2_PRES;
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//GTP Signals
	
	//GTP DRP Signals
	wire [7:0] DRP00_ADDR;
	wire [15:0] DRP00_D_IN;
	wire [15:0] DRP00_D_OUT;
	wire DRP00_D_READY;
	wire DRP00_EN;
	wire DRP00_W_EN;
	
	wire [7:0] DRP10_ADDR;
	wire [15:0] DRP10_D_IN;
	wire [15:0] DRP10_D_OUT;
	wire DRP10_D_READY;
	wire DRP10_EN;
	wire DRP10_W_EN;
	
	//GTP Clock OUtput Signals
	wire [1:0] GTP00_GTPCLKOUT0;
	wire [1:0] GTP00_GTPCLKOUT1;
	wire [1:0] GTP10_GTPCLKOUT0;

	//GTP RX/TX Buffer Signals
	wire [2:0] GTP00_RXBUFSTATUS;
	wire [1:0] GTP00_TXBUFSTATUS;
	wire [2:0] GTP10_RXBUFSTATUS;
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//Audio Selection Signals

	//Parallel Audio from Audio Selector
	wire [23:0] SEL_CH1_AUDIO;
	wire [23:0] SEL_CH2_AUDIO;
	wire [23:0] SEL_CH3_AUDIO;
	wire [23:0] SEL_CH4_AUDIO;
	wire [23:0] SEL_CH5_AUDIO;
	wire [23:0] SEL_CH6_AUDIO;
	wire [23:0] SEL_CH7_AUDIO;
	wire [23:0] SEL_CH8_AUDIO;

	//Parallel Audio from Audio Swapper
	wire [23:0] SWAP_CH1_AUDIO;
	wire [23:0] SWAP_CH2_AUDIO;
	wire [23:0] SWAP_CH3_AUDIO;
	wire [23:0] SWAP_CH4_AUDIO;
//Stand-Alone-Add Start
	wire [23:0] SWAP_CH5_AUDIO;
	wire [23:0] SWAP_CH6_AUDIO;
	wire [23:0] SWAP_CH7_AUDIO;
	wire [23:0] SWAP_CH8_AUDIO;
//Stand-Alone-Add End

	//AES Swapper Signals
	wire SWAP_INT_AES;
	wire SWAP_INT_AES2; //Stand-Alone Add
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//SDI Stream Selector Signals
	wire REF_CE_SD;
	wire [19:0] REF_DATA;
	wire REF_RX_USRCLK2;
	wire REF_RX_USRCLK2_OUT;
	wire REF_SD_LOCKED;
	wire REF_TX_CLK;
	wire REF_CE_SD_DMX;
	wire [19:0] REF_DATA_DMX;
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//SPI Signals
	wire SPI_SCLK_I;
	wire SPI_SCLK;
	///////////////////////////////////////////////////////
	
	///////////////////////////////////////////////////////
	//SDI Core Signals
	wire RX1_RECCLK;
	wire RX1_CE_SD;
	wire RX1_CRC_ERROR;
	wire [19:0] RX1_DATA;
	wire RX1_EAV;
	wire [3:0] RX1_FORMAT;
	wire RX1_FORMAT_DETECTED;
	wire RX1_GTP_GTPRESET;
	wire RX1_GTP_GTPRESET_IN;
	wire RX1_GTP_RESETDONE;
	wire RX1_GTP_RXBUFRESET;
	wire RX1_GTP_RXCDRRESET;
	wire [19:0] RX1_GTP_RXDATA;
	wire RX1_GTP_RXRESET;
	wire RX1_HD_LOCKED;
	wire [10:0] RX1_LN;
	wire RX1_LOCKED;
	wire RX1_M;
	wire [1:0] RX1_MODE;
	wire [3:0] RX1_RATE;
	wire RX1_RESET;
	wire RX1_SAV;
	wire RX1_SCAN;
	wire RX1_SD_LOCKED;
	wire RX1_TRS;
	wire RX1_USRCLK;
	wire RX1_USRCLK_LOCKED;
	wire RX1_USRCLK2;
	wire [31:0] RX1_VPID;
	wire RX1_VPID_VALID;
	wire RX1_3G_B;
	wire RX1_3G_LOCKED;
	wire RX1_CE_SD_DMX;
	wire [9:0] RX1_DATA_SD_DMX;
	wire [19:0] RX1_DATA_HD_DMX;

	wire RX2_RECCLK;
	wire RX2_CE_SD;
	wire RX2_CRC_ERROR;
	wire [19:0] RX2_DATA;
	wire RX2_EAV;
	wire [3:0] RX2_FORMAT;
	wire RX2_FORMAT_DETECTED;
	wire RX2_GTP_GTPRESET;
	wire RX2_GTP_GTPRESET_IN;
	wire RX2_GTP_RESETDONE;
	wire RX2_GTP_RXBUFRESET;
	wire RX2_GTP_RXCDRRESET;
	wire [19:0] RX2_GTP_RXDATA;
	wire RX2_GTP_RXRESET;
	wire RX2_HD_LOCKED;
	wire [10:0] RX2_LN;
	wire RX2_LOCKED;
	wire RX2_M;
	wire [1:0] RX2_MODE;
	wire [3:0] RX2_RATE;
	wire RX2_RESET;
	wire RX2_SAV;
	wire RX2_SCAN;
	wire RX2_SD_LOCKED;
	wire RX2_TRS;
	wire RX2_USRCLK;
	wire RX2_USRCLK_LOCKED;
	wire RX2_USRCLK2;
	wire [31:0] RX2_VPID;
	wire RX2_VPID_VALID;
	wire RX2_3G_B;
	wire RX2_3G_LOCKED;
	wire RX2_CE_SD_DMX;
	wire [9:0] RX2_DATA_SD_DMX;
	wire [19:0] RX2_DATA_HD_DMX;

	wire TX1_OUTCLK;
	wire [2:0] TX1_CE_SD;
	wire TX1_CE_SD_ERR;
	wire TX1_DCM_RESET;
	wire TX1_GTP_GTPRESET;
	wire TX1_GTP_GTPRESET_IN;
	wire TX1_GTP_PLLLKDET;
	wire [19:0] TX1_GTP_TXDATA;
	wire TX1_GTP_TXRESET;
	wire TX1_M;
	wire [1:0] TX1_MODE;
	wire TX1_RESET;
	wire TX1_SLEW;
	wire TX1_STREAM_SELECT;
	wire TX1_USRCLK;
	wire TX1_USRCLK_LOCKED;
	wire TX1_USRCLK2;
	wire TX1_VID_FIFO_RST;
	wire [19:0] VID_FIFO_DATA;
	wire VID_FIFO_PART_FULL;
	wire VID_FIFO_RD_EN;
	///////////////////////////////////////////////////////

	///////////////////////////////////////////////////////
	//Reset Logic Signals
	wire REF_EQ_CD_SR;
	wire REF_EQ_CD;
	wire SET_EQ_CD_SR;
	wire RST_EQ_CD_SR;
	wire PRE_EQ_CD_SR;

	wire RST_TX1_DCM_RESET_SR;
	wire RST_TX1_GTP_GTPRESET_IN_SR;
	wire RST_TX1_VID_FIFO_RST_SR;
	wire RST_TX1_RESET_SR;
	
	wire TX1_DCM_RESET_SR;
	wire TX1_GTP_GTPRESET_IN_SR;
	wire TX1_VID_FIFO_RST_SR;
	wire TX1_RESET_SR;
	///////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////  
///////////// GTP TRANSCEIVERS
/////////////////////////////////////////////////////////////////////
	
	//Wrapper for GTP_X0Y0, RX1 and TX1 GTP
	GTP_X0Y0_WRP  GTP00 
	(
		.CLK00_IN_N(TX_REF_CLK1_N), 
		.CLK00_IN_P(TX_REF_CLK1_P), 
		.CLK01_IN_N(RX_REF_CLK1_N), 
		.CLK01_IN_P(RX_REF_CLK1_P), 
		.DADDR_IN(DRP00_ADDR[7:0]), 
		.DCLK_IN(CLK_27M_FREERUN), 
		.DEN_IN(DRP00_EN), 
		.DI_IN(DRP00_D_IN[15:0]), 
		.DWE_IN(DRP00_W_EN), 
		.GTPRESET0_IN(TX1_GTP_GTPRESET), 
		.GTPRESET1_IN(RX1_GTP_GTPRESET), 
		.RXBUFRESET1_IN(RX1_GTP_RXBUFRESET), 
		.RXCDRRESET1_IN(RX1_GTP_RXCDRRESET), 
		.RXN1_IN(SDI_EQ1_N), 
		.RXP1_IN(SDI_EQ1_P), 
		.RXRESET1_IN(RX1_GTP_RXRESET), 
		.RXUSRCLK0_IN(TX1_USRCLK), 
		.RXUSRCLK1_IN(RX1_USRCLK), 
		.RXUSRCLK20_IN(TX1_USRCLK2), 
		.RXUSRCLK21_IN(RX1_USRCLK2), 
		.TXDATA0_IN(TX1_GTP_TXDATA[19:0]), 
		.TXRESET0_IN(TX1_GTP_TXRESET), 
		.TXUSRCLK0_IN(TX1_USRCLK), 
		.TXUSRCLK1_IN(RX1_USRCLK), 
		.TXUSRCLK20_IN(TX1_USRCLK2), 
		.TXUSRCLK21_IN(RX1_USRCLK2), 
		.DRDY_OUT(DRP00_D_READY), 
		.DRPDO_OUT(DRP00_D_OUT[15:0]), 
		.GTPCLKOUT0_OUT(GTP00_GTPCLKOUT0[1:0]), 
		.GTPCLKOUT1_OUT(GTP00_GTPCLKOUT1[1:0]), 
		.PLLLKDET0_OUT(TX1_GTP_PLLLKDET), 
		.PLLLKDET1_OUT(), 
		.RESETDONE0_OUT(), 
		.RESETDONE1_OUT(RX1_GTP_RESETDONE), 
		.RXBUFSTATUS1_OUT(GTP00_RXBUFSTATUS[2:0]), 
		.RXDATA1_OUT(RX1_GTP_RXDATA[19:0]), 
		.RXRECCLK0_OUT(), 
		.RXRECCLK1_OUT(), 
		.TXBUFSTATUS0_OUT(GTP00_TXBUFSTATUS[1:0]), 
		.TXN0_OUT(SDI_CD1_N), 
		.TXOUTCLK0_OUT(), 
		.TXP0_OUT(SDI_CD1_P)
	);

	//Clock buffer for TX1 clk
	BUFIO2 #
	( 
		.DIVIDE(1), 
		.DIVIDE_BYPASS("TRUE"), 
		.I_INVERT("FALSE"), 
        .USE_DOUBLER("FALSE") 
	) 
	TX1OUTCLK_BUFIO 
	(
		.I(GTP00_GTPCLKOUT0[0]), 
        .DIVCLK(TX1_OUTCLK), 
        .IOCLK(), 
        .SERDESSTROBE()
	);

	//Clock buffer for RX1 clk
	BUFIO2 #
	( 
		.DIVIDE(1), 
		.DIVIDE_BYPASS("TRUE"), 
		.I_INVERT("FALSE"), 
        .USE_DOUBLER("FALSE") 
	) 
	RX1RECCLK_BUFIO 
	(
		.I(GTP00_GTPCLKOUT1[1]), 
        .DIVCLK(RX1_RECCLK), 
        .IOCLK(), 
        .SERDESSTROBE()
	);

	////Wrapper for GTP_X1Y0, RX2 GTP
    GTP_X1Y0_WRP  GTP10 
	(
		.CLK00_IN_N(RX_REF_CLK2_N), 
		.CLK00_IN_P(RX_REF_CLK2_P), 
		.DADDR_IN(DRP10_ADDR[7:0]), 
		.DCLK_IN(CLK_27M_FREERUN), 
		.DEN_IN(DRP10_EN), 
		.DI_IN(DRP10_D_IN[15:0]), 
		.DWE_IN(DRP10_W_EN), 
		.GTPRESET0_IN(RX2_GTP_GTPRESET), 
		.RXBUFRESET0_IN(RX2_GTP_RXBUFRESET), 
		.RXCDRRESET0_IN(RX2_GTP_RXCDRRESET), 
		.RXN0_IN(SDI_EQ2_N), 
		.RXP0_IN(SDI_EQ2_P), 
		.RXRESET0_IN(RX2_GTP_RXRESET), 
		.RXUSRCLK0_IN(RX2_USRCLK), 
		.RXUSRCLK20_IN(RX2_USRCLK2), 
		.TXUSRCLK0_IN(RX2_USRCLK), 
		.TXUSRCLK20_IN(RX2_USRCLK2), 
		.DRDY_OUT(DRP10_D_READY), 
		.DRPDO_OUT(DRP10_D_OUT[15:0]), 
		.GTPCLKOUT0_OUT(GTP10_GTPCLKOUT0[1:0]), 
		.PLLLKDET0_OUT(), 
		.RESETDONE0_OUT(RX2_GTP_RESETDONE), 
		.RXBUFSTATUS0_OUT(GTP10_RXBUFSTATUS[2:0]), 
		.RXDATA0_OUT(RX2_GTP_RXDATA[19:0]), 
		.RXRECCLK0_OUT(), 
		.RXRECCLK1_OUT()
	);

	//Clock buffer for RX2 clk
	BUFIO2 #
	( 
		.DIVIDE(1), 
		.DIVIDE_BYPASS("TRUE"), 
		.I_INVERT("FALSE"), 
        .USE_DOUBLER("FALSE")
	) 
	RX2RECCLK_BUFIO 
	(
		.I(GTP10_GTPCLKOUT0[1]), 
        .DIVCLK(RX2_RECCLK), 
        .IOCLK(), 
        .SERDESSTROBE()
	);
	

/////////////////////////////////////////////////////////////////////  
///////////// TRIPLE RATE SDI CORES
/////////////////////////////////////////////////////////////////////

	//drp clock
	IBUFG #
	(
		.IOSTANDARD	("LVCMOS25"),
		.IBUF_DELAY_VALUE	("0")
	)
	CLK_27M_IBUFG 
	(
		.I(CLK_27M), 
        .O(CLK_27M_I)
	);


	BUFG CLK_27M_BUFG 
	(
		.I(CLK_27M_I), 
        .O(CLK_27M_FREERUN)
	);

	// TX1 SDI Transmitter
	SDI_Core TX1_CORE 
	(
		.gtp_bufgtpclk({1'b0,TX1_OUTCLK}), 
		.gtp_drdy(1'b0), 
		.gtp_drpclk(CLK_27M_FREERUN), 
		.gtp_drpdo(16'h0000), 
		.gtp_gtpreset_in(TX1_GTP_GTPRESET_IN_SR), 
		.gtp_plllkdet(TX1_GTP_PLLLKDET), 
		.gtp_resetdone(1'b0), 
		.gtp_rxbufstatus2(1'b0), 
		.gtp_rxdata(20'h00000), 
		.gtp_txbufstatus1(GTP00_TXBUFSTATUS[1]), 
		.rxpipeclk(1'b0), 
		.rx_edh_clr_errcnt(1'b0), 
		.rx_edh_errcnt_en(16'h0000), 
		.rx_frame_en(1'b0), 
		.rx_mode_en(3'b000), 
		.rx_mode_in(2'b00), 
		.rx_mode_test(2'b00), 
		.rx_rst(1'b0), 
		.test(3'b000), 
		.transceiver_id(1'b0), 
		.txpipeclk(TX1_USRCLK2), 
		.tx_bit_rate(TX1_M), 
		.tx_ce(TX1_CE_SD[2:0]), 
		.tx_dcm_reset(TX1_DCM_RESET_SR), 
		.tx_din_rdy(1'b1), 
		.tx_ds1a_in(10'h000), 
		.tx_ds1b_in(10'h000), 
		.tx_ds2a_in(10'h000), 
		.tx_ds2b_in(10'h000), 
		.tx_insert_crc(1'b0), 
		.tx_insert_edh(1'b0), 
		.tx_insert_ln(1'b0), 
		.tx_insert_vpid(1'b0), 
		.tx_level_b_3G(1'b0), 
		.tx_line_a(11'h000), 
		.tx_line_b(11'h000), 
		.tx_mode0(TX1_MODE[1:0]), 
		.tx_mode1(2'b00), 
		.tx_overwrite_vpid(1'b0), 
		.tx_rst(TX1_RESET_SR), 
		.tx_use_dsin(1'b0), 
		.tx_video_a_c_in(VID_FIFO_DATA[19:10]), 
		.tx_video_a_y_in(VID_FIFO_DATA[9:0]), 
		.tx_video_b_c_in(10'h000), 
		.tx_video_b_y_in(10'h000), 
		.tx_vpid_byte1(8'h00), 
		.tx_vpid_byte2(8'h00), 
		.tx_vpid_byte3(8'h00), 
		.tx_vpid_byte4a(8'h00), 
		.tx_vpid_byte4b(8'h00), 
		.tx_vpid_line_f1(11'h000), 
		.tx_vpid_line_f2(11'h000), 
		.tx_vpid_line_f2_en(1'b0), 
		.gtp_daddr(), 
		.gtp_den(), 
		.gtp_di(), 
		.gtp_dwe(), 
		.gtp_gtpreset(TX1_GTP_GTPRESET), 
		.gtp_rxbufreset(), 
		.gtp_rxcdrreset(), 
		.gtp_rxreset(), 
		.gtp_rxusrclk(), 
		.gtp_rxusrclk2(), 
		.gtp_rxusrclk2_out(), 
		.gtp_txdata(TX1_GTP_TXDATA[19:0]), 
		.gtp_txreset(TX1_GTP_TXRESET), 
		.gtp_txusrclk(TX1_USRCLK), 
		.gtp_txusrclk2(TX1_USRCLK2), 
		.gtp_txusrclk2_out(), 
		.rxusrclk_locked(), 
		.rx_a_vpid(), 
		.rx_a_vpid_valid(), 
		.rx_bit_rate(), 
		.rx_b_vpid(), 
		.rx_b_vpid_valid(), 
		.rx_ce_sd(), 
		.rx_ce_sd_dmx(), 
		.rx_crc_err_a(), 
		.rx_crc_err_b(), 
		.rx_dout_rdy_3G(), 
		.rx_ds1a(), 
		.rx_ds1a_sd_dmx(), 
		.rx_ds1a_hd_dmx(), 
		.rx_ds1b(), 
		.rx_ds2a_hd_dmx(),
		.rx_ds2a(), 
		.rx_ds2b(), 
		.rx_eav(), 
		.rx_edh_anc(), 
		.rx_edh_anc_flags(), 
		.rx_edh_ap(), 
		.rx_edh_ap_flags(), 
		.rx_edh_errcnt(), 
		.rx_edh_ff(), 
		.rx_edh_ff_flags(), 
		.rx_edh_packet_flags(), 
		.rx_level_b_3G(), 
		.rx_line_a(), 
		.rx_line_b(), 
		.rx_mode(), 
		.rx_mode_HD(), 
		.rx_mode_locked(), 
		.rx_mode_SD(), 
		.rx_mode_3G(), 
		.rx_nsp(), 
		.rx_sav(), 
		.rx_trs(), 
		.rx_t_family(), 
		.rx_t_locked(), 
		.rx_t_rate(), 
		.rx_t_scan(), 
		.txusrclk_locked(TX1_USRCLK_LOCKED), 
		.tx_ce_align_err(TX1_CE_SD_ERR), 
		.tx_ds1a_out(), 
		.tx_ds1b_out(), 
		.tx_ds2a_out(), 
		.tx_ds2b_out(), 
		.tx_slew(TX1_SLEW));

	//Cable Driver Slew Rate
	assign SDI_CD1_SDHD = TX1_SLEW;

	// RX1 SDI Receiver
	SDI_Core  RX1_CORE 
	(
		.gtp_bufgtpclk({RX1_RECCLK,1'b0}), 
		.gtp_drdy(DRP00_D_READY), 
		.gtp_drpclk(CLK_27M_FREERUN), 
		.gtp_drpdo(DRP00_D_OUT[15:0]), 
		.gtp_gtpreset_in(RX1_GTP_GTPRESET_IN), 
		.gtp_plllkdet(1'b0), 
		.gtp_resetdone(RX1_GTP_RESETDONE), 
		.gtp_rxbufstatus2(GTP00_RXBUFSTATUS[2]), 
		.gtp_rxdata(RX1_GTP_RXDATA[19:0]), 
		.gtp_txbufstatus1(1'b0), 
		.rxpipeclk(RX1_USRCLK2), 
		.rx_edh_clr_errcnt(1'b0), 
		.rx_edh_errcnt_en(16'h0000), 
		.rx_frame_en(1'b1), 
		.rx_mode_en(3'b111), 
		.rx_mode_in(2'b00), 
		.rx_mode_test(2'b00), 
		.rx_rst(RX1_RESET), 
		.test(3'b000), 
		.transceiver_id(1'b1), 
		.txpipeclk(1'b0), 
		.tx_bit_rate(1'b0), 
		.tx_ce(3'b000), 
		.tx_dcm_reset(1'b0), 
		.tx_din_rdy(1'b0), 
		.tx_ds1a_in(10'h000), 
		.tx_ds1b_in(10'h000), 
		.tx_ds2a_in(10'h000), 
		.tx_ds2b_in(10'h000), 
		.tx_insert_crc(1'b0), 
		.tx_insert_edh(1'b0), 
		.tx_insert_ln(1'b0), 
		.tx_insert_vpid(1'b0), 
		.tx_level_b_3G(1'b0), 
		.tx_line_a(11'h000), 
		.tx_line_b(11'h000), 
		.tx_mode0(TX1_MODE[1:0]), 
		.tx_mode1(2'b00), 
		.tx_overwrite_vpid(1'b0), 
		.tx_rst(1'b0), 
		.tx_use_dsin(1'b0), 
		.tx_video_a_c_in(10'h000), 
		.tx_video_a_y_in(10'h000), 
		.tx_video_b_c_in(10'h000), 
		.tx_video_b_y_in(10'h000), 
		.tx_vpid_byte1(8'h00), 
		.tx_vpid_byte2(8'h00), 
		.tx_vpid_byte3(8'h00), 
		.tx_vpid_byte4a(8'h00), 
		.tx_vpid_byte4b(8'h00), 
		.tx_vpid_line_f1(11'h000), 
		.tx_vpid_line_f2(11'h000), 
		.tx_vpid_line_f2_en(1'b0), 
		.gtp_daddr(DRP00_ADDR[7:0]), 
		.gtp_den(DRP00_EN), 
		.gtp_di(DRP00_D_IN[15:0]), 
		.gtp_dwe(DRP00_W_EN), 
		.gtp_gtpreset(RX1_GTP_GTPRESET), 
		.gtp_rxbufreset(RX1_GTP_RXBUFRESET), 
		.gtp_rxcdrreset(RX1_GTP_RXCDRRESET), 
		.gtp_rxreset(RX1_GTP_RXRESET), 
		.gtp_rxusrclk(RX1_USRCLK), 
		.gtp_rxusrclk2(RX1_USRCLK2), 
		.gtp_rxusrclk2_out(), 
		.gtp_txdata(), 
		.gtp_txreset(), 
		.gtp_txusrclk(), 
		.gtp_txusrclk2(), 
		.gtp_txusrclk2_out(), 
		.rxusrclk_locked(RX1_USRCLK_LOCKED), 
		.rx_a_vpid(RX1_VPID[31:0]), 
		.rx_a_vpid_valid(RX1_VPID_VALID), 
		.rx_bit_rate(RX1_M), 
		.rx_b_vpid(), 
		.rx_b_vpid_valid(), 
		.rx_ce_sd(RX1_CE_SD), 
		.rx_ce_sd_dmx(RX1_CE_SD_DMX), 
		.rx_crc_err_a(RX1_CRC_ERROR), 
		.rx_crc_err_b(), 
		.rx_dout_rdy_3G(), 
		.rx_ds1a(RX1_DATA[9:0]), 
		.rx_ds1a_sd_dmx(RX1_DATA_SD_DMX[9:0]), 
		.rx_ds1a_hd_dmx(RX1_DATA_HD_DMX[9:0]), 
		.rx_ds1b(), 
		.rx_ds2a(RX1_DATA[19:10]), 
		.rx_ds2a_hd_dmx(RX1_DATA_HD_DMX[19:10]),
		.rx_ds2b(), 
		.rx_eav(RX1_EAV), 
		.rx_edh_anc(), 
		.rx_edh_anc_flags(), 
		.rx_edh_ap(), 
		.rx_edh_ap_flags(), 
		.rx_edh_errcnt(), 
		.rx_edh_ff(), 
		.rx_edh_ff_flags(), 
		.rx_edh_packet_flags(), 
		.rx_level_b_3G(RX1_3G_B), 
		.rx_line_a(RX1_LN[10:0]), 
		.rx_line_b(), 
		.rx_mode(RX1_MODE[1:0]), 
		.rx_mode_HD(RX1_HD_LOCKED), 
		.rx_mode_locked(RX1_LOCKED), 
		.rx_mode_SD(RX1_SD_LOCKED), 
		.rx_mode_3G(RX1_3G_LOCKED), 
		.rx_nsp(), 
		.rx_sav(RX1_SAV), 
		.rx_trs(RX1_TRS), 
		.rx_t_family(RX1_FORMAT[3:0]), 
		.rx_t_locked(RX1_FORMAT_DETECTED), 
		.rx_t_rate(RX1_RATE[3:0]), 
		.rx_t_scan(RX1_SCAN), 
		.txusrclk_locked(), 
		.tx_ce_align_err(), 
		.tx_ds1a_out(), 
		.tx_ds1b_out(), 
		.tx_ds2a_out(), 
		.tx_ds2b_out(), 
		.tx_slew()
	);

	// RX2 SDI Receiver
	SDI_Core  RX2_CORE 
	(
		.gtp_bufgtpclk({RX2_RECCLK,1'b0}), 
		.gtp_drdy(DRP10_D_READY), 
		.gtp_drpclk(CLK_27M_FREERUN), 
		.gtp_drpdo(DRP10_D_OUT[15:0]), 
		.gtp_gtpreset_in(RX2_GTP_GTPRESET_IN), 
		.gtp_plllkdet(1'b0), 
		.gtp_resetdone(RX2_GTP_RESETDONE), 
		.gtp_rxbufstatus2(GTP10_RXBUFSTATUS[2]), 
		.gtp_rxdata(RX2_GTP_RXDATA[19:0]), 
		.gtp_txbufstatus1(1'b0), 
		.rxpipeclk(RX2_USRCLK2), 
		.rx_edh_clr_errcnt(1'b0), 
		.rx_edh_errcnt_en(16'h0000), 
		.rx_frame_en(1'b1), 
		.rx_mode_en(3'b111), 
		.rx_mode_in(2'b00), 
		.rx_mode_test(2'b00), 
		.rx_rst(RX2_RESET), 
		.test(3'b000), 
		.transceiver_id(1'b0), 
		.txpipeclk(1'b0), 
		.tx_bit_rate(1'b0), 
		.tx_ce(3'b000), 
		.tx_dcm_reset(1'b0), 
		.tx_din_rdy(1'b0), 
		.tx_ds1a_in(10'h000), 
		.tx_ds1b_in(10'h000), 
		.tx_ds2a_in(10'h000), 
		.tx_ds2b_in(10'h000), 
		.tx_insert_crc(1'b0), 
		.tx_insert_edh(1'b0), 
		.tx_insert_ln(1'b0), 
		.tx_insert_vpid(1'b0), 
		.tx_level_b_3G(1'b0), 
		.tx_line_a(11'h000), 
		.tx_line_b(11'h000), 
		.tx_mode0(2'b00), 
		.tx_mode1(2'b00), 
		.tx_overwrite_vpid(1'b0), 
		.tx_rst(1'b0), 
		.tx_use_dsin(1'b0), 
		.tx_video_a_c_in(10'h000), 
		.tx_video_a_y_in(10'h000), 
		.tx_video_b_c_in(10'h000), 
		.tx_video_b_y_in(10'h000), 
		.tx_vpid_byte1(8'h00), 
		.tx_vpid_byte2(8'h00), 
		.tx_vpid_byte3(8'h00), 
		.tx_vpid_byte4a(8'h00), 
		.tx_vpid_byte4b(8'h00), 
		.tx_vpid_line_f1(11'h000), 
		.tx_vpid_line_f2(11'h000), 
		.tx_vpid_line_f2_en(1'b0), 
		.gtp_daddr(DRP10_ADDR[7:0]), 
		.gtp_den(DRP10_EN), 
		.gtp_di(DRP10_D_IN[15:0]), 
		.gtp_dwe(DRP10_W_EN), 
		.gtp_gtpreset(RX2_GTP_GTPRESET), 
		.gtp_rxbufreset(RX2_GTP_RXBUFRESET), 
		.gtp_rxcdrreset(RX2_GTP_RXCDRRESET), 
		.gtp_rxreset(RX2_GTP_RXRESET), 
		.gtp_rxusrclk(RX2_USRCLK), 
		.gtp_rxusrclk2(RX2_USRCLK2), 
		.gtp_rxusrclk2_out(), 
		.gtp_txdata(), 
		.gtp_txreset(), 
		.gtp_txusrclk(), 
		.gtp_txusrclk2(), 
		.gtp_txusrclk2_out(), 
		.rxusrclk_locked(RX2_USRCLK_LOCKED), 
		.rx_a_vpid(RX2_VPID[31:0]), 
		.rx_a_vpid_valid(RX2_VPID_VALID), 
		.rx_bit_rate(RX2_M), 
		.rx_b_vpid(), 
		.rx_b_vpid_valid(), 
		.rx_ce_sd(RX2_CE_SD), 
		.rx_ce_sd_dmx(RX2_CE_SD_DMX), 
		.rx_crc_err_a(RX2_CRC_ERROR), 
		.rx_crc_err_b(), 
		.rx_dout_rdy_3G(), 
		.rx_ds1a(RX2_DATA[9:0]), 
		.rx_ds1a_sd_dmx(RX2_DATA_SD_DMX[9:0]), 
		.rx_ds1a_hd_dmx(RX2_DATA_HD_DMX[9:0]), 
		.rx_ds1b(), 
		.rx_ds2a(RX2_DATA[19:10]), 
		.rx_ds2a_hd_dmx(RX2_DATA_HD_DMX[19:10]),
		.rx_ds2b(), 
		.rx_eav(RX2_EAV), 
		.rx_edh_anc(), 
		.rx_edh_anc_flags(), 
		.rx_edh_ap(), 
		.rx_edh_ap_flags(), 
		.rx_edh_errcnt(), 
		.rx_edh_ff(), 
		.rx_edh_ff_flags(), 
		.rx_edh_packet_flags(), 
		.rx_level_b_3G(RX2_3G_B), 
		.rx_line_a(RX2_LN[10:0]), 
		.rx_line_b(), 
		.rx_mode(RX2_MODE[1:0]), 
		.rx_mode_HD(RX2_HD_LOCKED), 
		.rx_mode_locked(RX2_LOCKED), 
		.rx_mode_SD(RX2_SD_LOCKED), 
		.rx_mode_3G(RX2_3G_LOCKED), 
		.rx_nsp(), 
		.rx_sav(RX2_SAV), 
		.rx_trs(RX2_TRS), 
		.rx_t_family(RX2_FORMAT[3:0]), 
		.rx_t_locked(RX2_FORMAT_DETECTED), 
		.rx_t_rate(RX2_RATE[3:0]), 
		.rx_t_scan(RX2_SCAN), 
		.txusrclk_locked(), 
		.tx_ce_align_err(), 
		.tx_ds1a_out(), 
		.tx_ds1b_out(), 
		.tx_ds2a_out(), 
		.tx_ds2b_out(), 
		.tx_slew()
	);


/////////////////////////////////////////////////////////////////////  
///////////// INPUT SELECTOR and TX CONTROL
/////////////////////////////////////////////////////////////////////

	//Stream Selector
	sdi_tx_control  TX_CONTROL 
	(
		.rst(1'b0), 

		.rx1_ce(RX1_CE_SD), 
		.rx1_m(RX1_M), 
		.rx1_sd_lock(RX1_SD_LOCKED), 
		.rx1_usrclk2(RX1_USRCLK2), 
		.rx1_usrclk(RX1_USRCLK), 
		.rx1_mode(RX1_MODE[1:0]), 
		.rx1_y(RX1_DATA[9:0]), 
		.rx1_c(RX1_DATA[19:10]), 
		.rx1_y_dmx(RX1_DATA_HD_DMX[9:0]),
		.rx1_c_dmx(RX1_DATA_HD_DMX[19:10]),
		.rx1_ce_dmx(RX1_CE_SD_DMX),
		
		.rx2_ce(RX2_CE_SD), 
		.rx2_m(RX2_M), 
		.rx2_sd_lock(RX2_SD_LOCKED), 
		.rx2_usrclk2(RX2_USRCLK2), 
		.rx2_usrclk(RX2_USRCLK), 
		.rx2_mode(RX2_MODE[1:0]), 
		.rx2_y(RX2_DATA[9:0]), 
		.rx2_c(RX2_DATA[19:10]), 
		.rx2_y_dmx(RX2_DATA_HD_DMX[9:0]),
		.rx2_c_dmx(RX2_DATA_HD_DMX[19:10]),
		.rx2_ce_dmx(RX2_CE_SD_DMX),

		.rx_sel(TX1_STREAM_SELECT), 

		.ce_out(REF_CE_SD), 
		.m_out(TX1_M), 
		.sd_lock_out(REF_SD_LOCKED), 
		.usrclk2_out(REF_RX_USRCLK2), 
		.usrclk2_unbuf_out(REF_RX_USRCLK2_OUT), 
		.mode_out(TX1_MODE[1:0]), 
		.y_out(REF_DATA[9:0]),
		.c_out(REF_DATA[19:10]),
		.ce_out_dmx(REF_CE_SD_DMX),
		.y_out_dmx(REF_DATA_DMX[9:0]),
		.c_out_dmx(REF_DATA_DMX[19:10])
	);
	
	//Output Clock Enable for SD-SDI
	tx_ce_sd_gen  TX_CE_GEN 
	(
		.clk(TX1_USRCLK2), 
        .fifo_part_full(VID_FIFO_PART_FULL), 
        .rst(TX1_VID_FIFO_RST_SR), 
        .sd_mode(REF_SD_LOCKED), 
        .tx_rst(TX1_RESET_SR), 
        .fifo_rd_en(VID_FIFO_RD_EN), 
        .tx_ce(TX1_CE_SD[2:0])
	);
	
	//Output Video Fifo
	vid_fifo  TX_VID_FIFO 
	(
		.din(REF_DATA[19:0]), 
        .rd_clk(TX1_USRCLK2), 
        .rd_en(VID_FIFO_RD_EN), 
        .rd_rst(TX1_VID_FIFO_RST_SR), 
        .wr_clk(REF_RX_USRCLK2), 
        .wr_en(REF_CE_SD), 
        .wr_rst(TX1_VID_FIFO_RST_SR), 
        .dout(VID_FIFO_DATA[19:0]), 
        .empty(), 
        .full(), 
        .prog_full(VID_FIFO_PART_FULL)
	);

	//REF clk for Si5324
	ref_clk_sel  TX_REF_SEL 
	(
		.hd_clk(REF_RX_USRCLK2_OUT), 
        .lock_sd(REF_SD_LOCKED), 
        .sd_clk(REF_CE_SD), 
        .out_clk(REF_TX_CLK)
	);

	//Differential driver for Si5324 ref clk
	(* IOSTANDARD = "DEFAULT" *) 
	OBUFDS  Si5324REF 
	(
		.I(REF_TX_CLK), 
		.O(Si5324_1_IN1_P), 
		.OB(Si5324_1_IN1_N)
	);

/////////////////////////////////////////////////////////////////////  
///////////// AUDIO CLOCKS
/////////////////////////////////////////////////////////////////////

	//audio clock
	IBUFG #
	(
		.IOSTANDARD	("LVCMOS33"),
		.IBUF_DELAY_VALUE	("0")
	)
	MCLK_IBUFG 
	(
		.I(MCLK_PAD), 
        .O(MCLK_I)
	);


	BUFG MCLK_BUFG 
	(
		.I(MCLK_I), 
        .O(MCLK)
	);

	//Select Ref clock for Audio PLLs
	mclkSync  AUD_CLK_REF_SEL 
	(
		.reset(~SPI_RESET_N), 
		.pclk_sd(TX1_USRCLK2), 
		.pclk_hd(REF_RX_USRCLK2_OUT), 
		.ICS662_HDCLK(HDCLK), 

		.lock_sd(REF_SD_LOCKED), 
		.lock_3g(TX1_MODE[1]), 

		.PLL1705_XT1(PLL1705_XT1),
		.ICS662_REF_IN(ICS662_REF_IN) 
	);

	//Generate clk_en and lrclk
	aes_tx_clkdiv AES_TX_CE_GEN
	(
		.clk(MCLK),					// input clock
		.ce_bp(AES_TX_CE_BP),   	// bi-phase symbol rate ce
		.ce_bit(AES_TX_CE_BIT),		// bit rate ce
		.ce_word(AES_TX_CE_WORD),   // sample rate word ce
		.frame0(AES_TX_FRAME0)
	);
	
	//Control Signals for Audio PLLs
	assign PLL1705_SR = 1'b0;
	assign ICS662_SEL3 = ~TX1_M;

/////////////////////////////////////////////////////////////////////  
///////////// AUDIO DEMUXERS
/////////////////////////////////////////////////////////////////////
	
	//HD Demux Group1
	hd_demux_xlx  HD_DEMUX_1 
	(
		.clk_phase_en(1'b0), 
		.audio_clk(MCLK), //Ali-Add
		.ext_audio_pulse(AES_TX_CE_WORD), 
		.group_sel(DMX_GR1_GROUP_SEL[1:0]), 
		.rst(DMX_GR1_RESET), 
		.vid_ce(1'b1), 
		.vid_clk(REF_RX_USRCLK2), 
		.vid_c_in(REF_DATA_DMX[19:10]), 
		.vid_samp_ce(1'b1), 
		.vid_y_in(REF_DATA_DMX[9:0]), 
		.audio_valid(), 
		.chksum_err_c(), 
		.ch1_audio(HD1_CH1_AUDIO[23:0]), 
		.ch1_c(), 
		.ch1_u(), 
		.ch1_v(), 
		.ch1_z(), 
		.ch2_audio(HD1_CH2_AUDIO[23:0]), 
		.ch2_c(), 
		.ch2_u(), 
		.ch2_v(), 
		.ch3_audio(HD1_CH3_AUDIO[23:0]), 
		.ch3_c(), 
		.ch3_u(), 
		.ch3_v(), 
		.ch3_z(), 
		.ch4_audio(HD1_CH4_AUDIO[23:0]), 
		.ch4_c(), 
		.ch4_u(), 
		.ch4_v(), 
		.group_pres(DMX_HD_GR1_PRES), //Ali-Add
		.parity_err_c()
	);

	//HD Demux Group2 
	hd_demux_xlx  HD_DEMUX_2 
	(
		.clk_phase_en(1'b0), 
		.audio_clk(MCLK), //Ali-Add
		.ext_audio_pulse(AES_TX_CE_WORD), 
		.group_sel(DMX_GR2_GROUP_SEL[1:0]), 
		.rst(DMX_GR1_RESET), 
		.vid_ce(1'b1), 
		.vid_clk(REF_RX_USRCLK2), 
		.vid_c_in(REF_DATA_DMX[19:10]), 
		.vid_samp_ce(1'b1), 
		.vid_y_in(REF_DATA_DMX[9:0]), 
		.audio_valid(), 
		.chksum_err_c(), 
		.ch1_audio(HD1_CH5_AUDIO[23:0]), 
		.ch1_c(), 
		.ch1_u(), 
		.ch1_v(), 
		.ch1_z(), 
		.ch2_audio(HD1_CH6_AUDIO[23:0]), 
		.ch2_c(), 
		.ch2_u(), 
		.ch2_v(), 
		.ch3_audio(HD1_CH7_AUDIO[23:0]), 
		.ch3_c(), 
		.ch3_u(), 
		.ch3_v(), 
		.ch3_z(), 
		.ch4_audio(HD1_CH8_AUDIO[23:0]), 
		.ch4_c(), 
		.ch4_u(), 
		.ch4_v(), 
		.group_pres(DMX_HD_GR2_PRES), //Ali-Add
		.parity_err_c()
	);


	//SD Demux Group1 and Group2
	sd_demux_top  SD_DEMUX_1 
	(
		.DATA(REF_DATA_DMX[9:0]), 
		.ENABLE(1'b1), 
		.GROUP1_SEL(DMX_GR1_GROUP_SEL[1:0]), 
		.GROUP2_SEL(DMX_GR2_GROUP_SEL[1:0]), 
		.AUD_CLK(MCLK),
		.LRCLK(AES_TX_CE_WORD), 
		.PCLK(REF_RX_USRCLK2), 
		.PCLK_EN(REF_CE_SD_DMX), 
		.RESET1(DMX_GR1_RESET), 
		.RESET2(DMX_GR1_RESET), 
		.GR1_PRES_OUT(DMX_SD_GR1_PRES),
		.GR2_PRES_OUT(DMX_SD_GR2_PRES),
		.CH1_AUDIO(SD1_CH1_AUDIO[23:0]), 
		.CH2_AUDIO(SD1_CH2_AUDIO[23:0]), 
		.CH3_AUDIO(SD1_CH3_AUDIO[23:0]), 
		.CH4_AUDIO(SD1_CH4_AUDIO[23:0]),
		.CH5_AUDIO(SD1_CH5_AUDIO[23:0]), 
		.CH6_AUDIO(SD1_CH6_AUDIO[23:0]), 
		.CH7_AUDIO(SD1_CH7_AUDIO[23:0]), 
		.CH8_AUDIO(SD1_CH8_AUDIO[23:0])
	);

	//Select output audio
	par_aud_8of32_sel AUDIO_SELECT
	(
		.clk(MCLK),
		.sd_hd(REF_SD_LOCKED),
		.str_sel(1'b0),

		.rx1_audio1_sd(SD1_CH1_AUDIO),
		.rx1_audio2_sd(SD1_CH2_AUDIO),
		.rx1_audio3_sd(SD1_CH3_AUDIO),
		.rx1_audio4_sd(SD1_CH4_AUDIO),
		.rx1_audio5_sd(SD1_CH5_AUDIO),
		.rx1_audio6_sd(SD1_CH6_AUDIO),
		.rx1_audio7_sd(SD1_CH7_AUDIO),
		.rx1_audio8_sd(SD1_CH8_AUDIO),

		.rx2_audio1_sd(24'h000000),
		.rx2_audio2_sd(24'h000000),
		.rx2_audio3_sd(24'h000000),
		.rx2_audio4_sd(24'h000000),
		.rx2_audio5_sd(24'h000000),
		.rx2_audio6_sd(24'h000000),
		.rx2_audio7_sd(24'h000000),
		.rx2_audio8_sd(24'h000000),

		.rx1_audio1_hd(HD1_CH1_AUDIO),
		.rx1_audio2_hd(HD1_CH2_AUDIO),
		.rx1_audio3_hd(HD1_CH3_AUDIO),
		.rx1_audio4_hd(HD1_CH4_AUDIO),
		.rx1_audio5_hd(HD1_CH5_AUDIO),
		.rx1_audio6_hd(HD1_CH6_AUDIO),
		.rx1_audio7_hd(HD1_CH7_AUDIO),
		.rx1_audio8_hd(HD1_CH8_AUDIO),
	
		.rx2_audio1_hd(24'h000000),
		.rx2_audio2_hd(24'h000000),
		.rx2_audio3_hd(24'h000000),
		.rx2_audio4_hd(24'h000000),
		.rx2_audio5_hd(24'h000000),
		.rx2_audio6_hd(24'h000000),
		.rx2_audio7_hd(24'h000000),
		.rx2_audio8_hd(24'h000000),

		.audio1_sel(SEL_CH1_AUDIO),
		.audio2_sel(SEL_CH2_AUDIO),
		.audio3_sel(SEL_CH3_AUDIO),
		.audio4_sel(SEL_CH4_AUDIO),
		.audio5_sel(SEL_CH5_AUDIO),
		.audio6_sel(SEL_CH6_AUDIO),
		.audio7_sel(SEL_CH7_AUDIO),
		.audio8_sel(SEL_CH8_AUDIO)
	);

	swap_audio SWAP_CH13_AUDIO
	(
		.clk(MCLK),
		.swap(SWAP_INT_AES),
		.audio1_in(SEL_CH1_AUDIO),
		.audio2_in(SEL_CH3_AUDIO),
	
		.audio1_swap(SWAP_CH1_AUDIO),
		.audio2_swap(SWAP_CH3_AUDIO)
	);

	swap_audio SWAP_CH24_AUDIO
	(
		.clk(MCLK),
		.swap(SWAP_INT_AES),
		.audio1_in(SEL_CH2_AUDIO),
		.audio2_in(SEL_CH4_AUDIO),
	
		.audio1_swap(SWAP_CH2_AUDIO),
		.audio2_swap(SWAP_CH4_AUDIO)
	);
//Stand-Alone-Add Start
	swap_audio SWAP_CH57_AUDIO
	(
		.clk(MCLK),
		.swap(SWAP_INT_AES2),
		.audio1_in(SEL_CH5_AUDIO),
		.audio2_in(SEL_CH7_AUDIO),
	
		.audio1_swap(SWAP_CH5_AUDIO),
		.audio2_swap(SWAP_CH7_AUDIO)
	);

	swap_audio SWAP_CH68_AUDIO
	(
		.clk(MCLK),
		.swap(SWAP_INT_AES2),
		.audio1_in(SEL_CH6_AUDIO),
		.audio2_in(SEL_CH8_AUDIO),
	
		.audio1_swap(SWAP_CH6_AUDIO),
		.audio2_swap(SWAP_CH8_AUDIO)
	);
//Stand-Alone-Add End

/////////////////////////////////////////////////////////////////////  
///////////// AES OUTPUTS
/////////////////////////////////////////////////////////////////////
	
	assign DMX_GR1_PRES = REF_SD_LOCKED ? DMX_SD_GR1_PRES : DMX_HD_GR1_PRES;
	assign DMX_GR2_PRES = REF_SD_LOCKED ? DMX_SD_GR2_PRES : DMX_HD_GR2_PRES;
	assign AES1_RESET = RST_GR1_AES | (~DMX_GR1_PRES);
	assign AES2_RESET = RST_GR1_AES | (~DMX_GR1_PRES);
	assign AES3_RESET = RST_GR2_AES | (~DMX_GR2_PRES);
	assign AES4_RESET = RST_GR2_AES | (~DMX_GR2_PRES);
	
	//Generate AES1
	aes_tx AES1_GEN
	(
		.clk(MCLK),        			// input clock
		.rst(AES1_RESET),        	// async reset input
		.ce_word(AES_TX_CE_WORD),   // word clock enable
		.ce_bit(AES_TX_CE_BIT),		// bit clock enable
		.ce_bp(AES_TX_CE_BP),      	// bi-phase clock enable (2X bit rate)
		.audio1(SWAP_CH1_AUDIO),    // channel 1 audio word
		.cs1(1'b0),        			// channel 1 channel status bit
		.valid1(1'b0),     			// channel 1 valid bit (valid = 0)
		.user1(1'b0),      			// channel 1 user data bit
		.audio2(SWAP_CH2_AUDIO), 	// channel 2 audio word
		.cs2(1'b0),        			// channel 2 channel status bit
		.valid2(1'b0),     			// channel 2 valid bit (valid = 0)
		.user2(1'b0),      			// channel 2 user data bit
		.frame0(AES_TX_FRAME0),		// 1 indicates frame 0
		.serout(AUDIO1_AES)		 	// AES3 serial bitstream output
	);    

	//Generate AES2
	aes_tx AES2_GEN
	(
		.clk(MCLK),        			// input clock
		.rst(AES2_RESET),        	// async reset input
		.ce_word(AES_TX_CE_WORD),   // word clock enable
		.ce_bit(AES_TX_CE_BIT),		// bit clock enable
		.ce_bp(AES_TX_CE_BP),      	// bi-phase clock enable (2X bit rate)
		.audio1(SWAP_CH3_AUDIO),    // channel 1 audio word
		.cs1(1'b0),        			// channel 1 channel status bit
		.valid1(1'b0),     			// channel 1 valid bit (valid = 0)
		.user1(1'b0),      			// channel 1 user data bit
		.audio2(SWAP_CH4_AUDIO),	// channel 2 audio word
		.cs2(1'b0),        			// channel 2 channel status bit
		.valid2(1'b0),     			// channel 2 valid bit (valid = 0)
		.user2(1'b0),      			// channel 2 user data bit
		.frame0(AES_TX_FRAME0),		// 1 indicates frame 0
		.serout(AUDIO2_AES)		 	// AES3 serial bitstream output
	);    

	//Generate AES3
	aes_tx AES3_GEN
	(
		.clk(MCLK),        			// input clock
		.rst(AES3_RESET),        	// async reset input
		.ce_word(AES_TX_CE_WORD),   // word clock enable
		.ce_bit(AES_TX_CE_BIT),		// bit clock enable
		.ce_bp(AES_TX_CE_BP),      	// bi-phase clock enable (2X bit rate)
//Stand-Alone-Rem		.audio1(SEL_CH5_AUDIO),    	// channel 1 audio word
		.audio1(SWAP_CH5_AUDIO),    	//Stand-Alone-Add // channel 1 audio word
		.cs1(1'b0),        			// channel 1 channel status bit
		.valid1(1'b0),     			// channel 1 valid bit (valid = 0)
		.user1(1'b0),      			// channel 1 user data bit
//Stand-Alone-Rem		.audio2(SEL_CH6_AUDIO),		// channel 2 audio word
		.audio2(SWAP_CH6_AUDIO),		//Stand-Alone-Add // channel 2 audio word
		.cs2(1'b0),        			// channel 2 channel status bit
		.valid2(1'b0),     			// channel 2 valid bit (valid = 0)
		.user2(1'b0),      			// channel 2 user data bit
		.frame0(AES_TX_FRAME0),		// 1 indicates frame 0
		.serout(AUDIO3_AES)		 	// AES3 serial bitstream output
	);    

	//Generate AES4
	aes_tx AES4_GEN
	(
		.clk(MCLK),        			// input clock
		.rst(AES4_RESET),        	// async reset input
		.ce_word(AES_TX_CE_WORD),   // word clock enable
		.ce_bit(AES_TX_CE_BIT),		// bit clock enable
		.ce_bp(AES_TX_CE_BP),      	// bi-phase clock enable (2X bit rate)
//Stand-Alone-Rem		.audio1(SEL_CH7_AUDIO),    	// channel 1 audio word
		.audio1(SWAP_CH7_AUDIO),    	//Stand-Alone-Add // channel 1 audio word
		.cs1(1'b0),        			// channel 1 channel status bit
		.valid1(1'b0),     			// channel 1 valid bit (valid = 0) 
		.user1(1'b0),      			// channel 1 user data bit
//Stand-Alone-Rem		.audio2(SEL_CH8_AUDIO),		// channel 2 audio word
		.audio2(SWAP_CH8_AUDIO),		//Stand-Alone-Add // channel 2 audio word
		.cs2(1'b0),        			// channel 2 channel status bit
		.valid2(1'b0),     			// channel 2 valid bit (valid = 0)
		.user2(1'b0),      			// channel 2 user data bit
		.frame0(AES_TX_FRAME0),		// 1 indicates frame 0
		.serout(AUDIO4_AES)		 	// AES3 serial bitstream output
	);    

	//AES Outputs
/* Stand-Alone-Rem Start
	assign INT_AES_OUT1 = 1'b0;
	assign INT_AES_OUT2 = 1'b0;
	assign INT_AES_OUT3 = 1'b0;
	assign INT_AES_OUT4 = 1'b0;
	assign INT_AES_OUT5 = AUDIO1_AES;
	assign INT_AES_OUT6 = AUDIO2_AES;
	assign INT_AES_OUT7 = AUDIO3_AES;
	assign INT_AES_OUT8 = AUDIO4_AES;

	assign EX_AES_OUT1  = AUDIO1_AES;;
	assign EX_AES_OUT3  = AUDIO2_AES;;
//Stand Alone-Rem End */

// Stand-Alone-Add Start
	assign INT_AES_OUT1 = DMX_GR1_PRES ? AUDIO1_AES : 1'b0;
	assign INT_AES_OUT2 = DMX_GR1_PRES ? AUDIO2_AES : 1'b0;
	assign INT_AES_OUT3 = DMX_GR2_PRES ? AUDIO3_AES : 1'b0;
	assign INT_AES_OUT4 = DMX_GR2_PRES ? AUDIO4_AES : 1'b0;
	assign INT_AES_OUT5 = DMX_GR1_PRES ? AUDIO1_AES : 1'b0;
	assign INT_AES_OUT6 = DMX_GR1_PRES ? AUDIO2_AES : 1'b0;
	assign INT_AES_OUT7 = DMX_GR2_PRES ? AUDIO3_AES : 1'b0;
	assign INT_AES_OUT8 = DMX_GR2_PRES ? AUDIO4_AES : 1'b0;

	assign EX_AES_OUT1  = DMX_GR1_PRES ? AUDIO1_AES : 1'b0; 
	assign EX_AES_OUT3  = DMX_GR2_PRES ? AUDIO3_AES : 1'b0;
// Stand-Alone-Add End


/////////////////////////////////////////////////////////////////////  
///////////// RESET GENERATORS
/////////////////////////////////////////////////////////////////////
	assign REF_EQ_CD = TX1_STREAM_SELECT ? SDI_EQ2_CD : SDI_EQ1_CD;
	assign PRE_EQ_CD_SR = REF_EQ_CD | SET_EQ_CD_SR;
	
    LDPE EQ_CD_SR 
	(
		.Q(REF_EQ_CD_SR),    
		.PRE(PRE_EQ_CD_SR),
		.D(1'b0),    
		.G(RST_EQ_CD_SR),    
		.GE(1'b1)   
    );
  
    LDPE DCM_RESET_SR 
	(
		.Q(TX1_DCM_RESET_SR),    
		.PRE(REF_EQ_CD_SR),
		.D(1'b0),    
		.G(RST_TX1_DCM_RESET_SR),    
		.GE(1'b1)   
    );
  
    LDPE GTP_GTPRESET_IN_SR 
	(
		.Q(TX1_GTP_GTPRESET_IN_SR),    
		.PRE(REF_EQ_CD_SR),
		.D(1'b0),    
		.G(RST_TX1_GTP_GTPRESET_IN_SR),    
		.GE(1'b1)   
    );
  
    LDPE VID_FIFO_RST_SR 
	(
		.Q(TX1_VID_FIFO_RST_SR),    
		.PRE(REF_EQ_CD_SR),
		.D(1'b0),    
		.G(RST_TX1_VID_FIFO_RST_SR),    
		.GE(1'b1)   
    );
  
    LDPE RESET_SR 
	(
		.Q(TX1_RESET_SR),    
		.PRE(REF_EQ_CD_SR),
		.D(1'b0),    
		.G(RST_TX1_RESET_SR),    
		.GE(1'b1)   
    );

/////////////////////////////////////////////////////////////////////  
///////////// SPI CONTROL
/////////////////////////////////////////////////////////////////////
  
	//spi clock
	IBUFG #
	(
		.IOSTANDARD	("LVCMOS33"),
		.IBUF_DELAY_VALUE	("0")
	)
	SPI_CLK_IBUFG 
	(
		.I(SPI_SCLK_PAD), 
        .O(SPI_SCLK_I)
	);


	BUFG SPI_SCLK_BUFG 
	(
		.I(SPI_SCLK_I), 
        .O(SPI_SCLK)
	);

	spi  SPI_CONTROL 
	(
		.cs(SPI_CS), 
		.eq_1_cd(REF_EQ_CD_SR), 
		.eq_2_cd(REF_EQ_CD_SR), 
		.mosi(SPI_MOSI), 
		.reset_n(SPI_RESET_N), 
		.rxusrclk0_locked(RX1_USRCLK_LOCKED), 
		.rxusrclk1_locked(RX2_USRCLK_LOCKED), 
		.rx1_a_vpid(RX1_VPID[31:0]), 
		.rx1_a_vpid_valid(RX1_VPID_VALID), 
		.rx1_bit_rate(RX1_M), 
		.rx1_level_b_3G(RX1_3G_B), 
		.rx1_mode_hd(RX1_HD_LOCKED), 
		.rx1_mode_locked(RX1_LOCKED), 
		.rx1_mode_sd(RX1_SD_LOCKED), 
		.rx1_mode_3g(RX1_3G_LOCKED), 
		.rx1_t_family(RX1_FORMAT[3:0]), 
		.rx1_t_locked(RX1_FORMAT_DETECTED), 
		.rx1_t_rate(RX1_RATE[3:0]), 
		.rx1_t_scan(RX1_SCAN), 
		.rx2_a_vpid(RX2_VPID[31:0]), 
		.rx2_a_vpid_valid(RX2_VPID_VALID), 
		.rx2_bit_rate(RX2_M), 
		.rx2_level_b_3G(RX2_3G_B), 
		.rx2_mode_hd(RX2_HD_LOCKED), 
		.rx2_mode_locked(RX2_LOCKED), 
		.rx2_mode_sd(RX2_SD_LOCKED), 
		.rx2_mode_3g(RX2_3G_LOCKED), 
		.rx2_t_family(RX2_FORMAT[3:0]), 
		.rx2_t_locked(RX2_FORMAT_DETECTED), 
		.rx2_t_rate(RX2_RATE[3:0]), 
		.rx2_t_scan(RX2_SCAN), 
		.sclk(SPI_SCLK), 
		.si5324_1_c1b(Si5324_1_C1B), 
		.si5324_1_miso(Si5324_1_MISO), 
		.si5335_los(Si5335_LOS), 
		.txusrclk0_locked(TX1_USRCLK_LOCKED), 
		.cd_1_eq_en(SDI_CD1_EQ_EN),
		.rst_eq1_cd_sr(RST_EQ_CD_SR),
		.rst_eq2_cd_sr(),
		.set_eq_cd_sr(SET_EQ_CD_SR),
		.dmx_gr1_detect(DMX_GR1_PRES),	
		.dmx_gr1_reset(DMX_GR1_RESET), 
		.dmx_gr1_select(DMX_GR1_GROUP_SEL[1:0]), 
		.dmx_gr2_detect(DMX_GR2_PRES),	
		.dmx_gr2_reset(DMX_GR2_RESET), 
		.dmx_gr2_select(DMX_GR2_GROUP_SEL[1:0]), 
		.grp_1_in_en(AES_GR1_IN_EN), 
		.grp_1_out_en(AES_GR1_OUT_EN), 
		.grp_2_in_en(AES_GR2_IN_EN), 
		.grp_2_out_en(AES_GR2_OUT_EN), 
		.gtp0_gtpreset0(RST_TX1_GTP_GTPRESET_IN_SR), 
		.gtp0_gtpreset1(RX1_GTP_GTPRESET_IN), 
		.gtp1_gtpreset0(RX2_GTP_GTPRESET_IN), 
		.miso(SPI_MISO), 
		.q2_on(Q2_ON), 
		.q4_on(Q4_ON), 
		.rx1_rst(RX1_RESET), 
		.rx2_rst(RX2_RESET), 
		.si5324_1_cs(Si5324_1_CS), 
		.si5324_1_mosi(Si5324_1_MOSI), 
		.si5324_1_reset(Si5324_1_RST), 
		.si5324_1_sclk(Si5324_1_SCLK), 
		.si5324_1_sclk_in(Si5324_1_SCLK_IN),
		.si5335_fs1(Si5335_FS1), 
		.si5335_oeb0(Si5335_OEB0), 
		.si5335_oeb2(Si5335_OEB2), 
		.si5335_oeb3(Si5335_OEB3), 
		.si5335_reset(Si5335_RESET), 
		.swap_aes(SWAP_INT_AES), 
		.swap_aes2(SWAP_INT_AES2), //Stand-Alone-Add 
		.rst_gr1_aes(RST_GR1_AES),
		.rst_gr2_aes(RST_GR2_AES),
		.tx1_dcm_reset(RST_TX1_DCM_RESET_SR), 
		.tx1_rst(RST_TX1_RESET_SR), 
		.tx1_stream_select(TX1_STREAM_SELECT), 
		.tx1_vid_fifo_rst(RST_TX1_VID_FIFO_RST_SR)
	);

	
/////////////////////////////////////////////////////////////////////  
///////////// TEST POINTS
/////////////////////////////////////////////////////////////////////
	
	assign FPGA_TP1 = 1'b0;
	assign FPGA_TP2 = 1'b0;
	assign FPGA_TP3 = 1'b0;
	assign FPGA_TP4 = 1'b0;
	assign FPGA_TP5 = 1'b0;
	assign FPGA_TP6 = 1'b0;
	assign FPGA_TP7 = 1'b0;

endmodule
