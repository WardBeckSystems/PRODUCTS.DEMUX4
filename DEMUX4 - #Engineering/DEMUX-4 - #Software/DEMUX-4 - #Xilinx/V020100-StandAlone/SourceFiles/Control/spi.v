//
//
//    simple SPI register interfaceinterface
//    CPOl = 1  
//    CPHA = 1
//		Description;  First bit recieved is the rw bit
//								rw = 1 : atmel requests data from FPGA
//								rw = 0 : atmel writes data to FPGA

module spi
(
	// Global IOs
	input      			reset_n, 			// active low reset
	input				sclk,    			// serial clock rising edge
	input				mosi,    			// serial input data mosi
	input				cs,      			// chip select
	output 				miso,  				// serial data output to micro 

	// Si5324 No1 IOs
	output 				si5324_1_reset,		// reset for first si5324
	output      		si5324_1_sclk,		// serial clock for first si5324	   
	input				si5324_1_sclk_in,
	output      		si5324_1_cs,	 	// chip select for first si5324
	output  			si5324_1_mosi,		// serial data from micro to first si5324
	input				si5324_1_miso,  	// serial data from first si5324 to micro
	input				si5324_1_c1b,		// clkin invalid from first si5324 

	// Si5335 IOs
	input 				si5335_los,			// si5335 los of signal
	output	 			si5335_reset,		// reset for si5335
	output 				si5335_oeb0,		// output enable for clk135
	output 				si5335_oeb2,		// output enable for rx_ref_clk2
	output 				si5335_oeb3,		// output enable for rx_ref_clk
	output 				si5335_fs1,			// frequency plan select
	
	// Cable IOs
	input 				eq_1_cd,			// EQ1 Carrier Detect
	input 				eq_2_cd,			// EQ2 Carrier Detect	
	output 				cd_1_eq_en,			// enable equalization for cable driver
	output				rst_eq1_cd_sr,		// reset SR latch of EQ1 carrier detect	
	output				rst_eq2_cd_sr,		// reset SR latch of EQ2 carrier detect
	output				set_eq_cd_sr,		// set SR latch of EQ carrier detect
	
	// Audio Direction IOs
	output				q2_on,				// turn on input termination for AES1
	output 				q4_on,				// turn on input termination for AES3
	output 				grp_1_in_en,		// configure group1 as input
	output 				grp_2_in_en,		// configure group2 as input
	output 				grp_1_out_en,		// configure group1 as output
	output 				grp_2_out_en,		// configure group2 as output

	// RX1 Core IOs
	input 				rx1_mode_hd,		// RX1 HD Locked
	input				rx1_mode_sd,		// RX1 SD Locked
	input				rx1_mode_3g,		// RX1 3G Locked
	input				rx1_mode_locked,	// RX1 Locked
	input				rx1_bit_rate,		// RX1 M
	input				rx1_t_locked,		// RX1 Format Detected
	input [3:0]			rx1_t_family,		// RX1 Format
	input [3:0]			rx1_t_rate,			// RX1 RATE
	input 				rx1_t_scan,			// RX1 Scan
	input				rx1_level_b_3G,		// RX1 3GB
	input [31:0]		rx1_a_vpid,			// RX1 VPID
	input 				rx1_a_vpid_valid,	// RX1 VPID Valid
	output				rx1_rst,			// RX1 Reset (active high)
	
	// RX2 Core IOs
	input 				rx2_mode_hd,		// RX2 HD Locked
	input				rx2_mode_sd,		// RX2 SD Locked
	input				rx2_mode_3g,		// RX2 3G Locked
	input				rx2_mode_locked,	// RX2 Locked
	input				rx2_bit_rate,		// RX2 M
	input				rx2_t_locked,		// RX2 Format Detected
	input [3:0]			rx2_t_family,		// RX2 Format
	input [3:0]			rx2_t_rate,			// RX2 RATE
	input 				rx2_t_scan,			// RX2 Scan
	input				rx2_level_b_3G,		// RX2 3GB
	input [31:0]		rx2_a_vpid,			// RX2 VPID
	input 				rx2_a_vpid_valid,	// RX2 VPID Valid
	output				rx2_rst,			// RX2 Reset (active high)
	
	// TX Core IOs
	output				tx1_rst,			// TX1 Reset
	//output				tx1_insert_crc,		// TX1 Generate and Insert CRC
	//output				tx1_insert_ln,		// TX1 Insert Line Number
	//output				tx1_insert_edh,		// TX1 Insert EDH
	//output				tx1_insert_vpid,	// TX1 Insert VPID
	//output				tx1_overwrite_vpid, // TX1 Overwrite VPID
	//output [31:0]		tx1_vpid,			// TX1 VPID
	//output [10:0]		tx1_vpid_line_f1,	// TX1 VPID Line Number Frame 1
	//output [10:0]		tx1_vpid_line_f2,	// TX1 VPID Line Number Frame 2
	//output 				tx1_vpid_line_f2_en,// TX1 Enable CPID on Line Number for Frame 2
	output				tx1_stream_select,  // Selects between RX1 and RX2 for transmitting
	output				tx1_vid_fifo_rst,	//	Resets the Video Fifo
	output				tx1_dcm_reset,		// Resets the DCM
	
	// GTP Controller IOs
	input				rxusrclk0_locked,	// RXUSRCLK in GTP00
	input				rxusrclk1_locked,	// RXUSRCLK in GTP01
	input				txusrclk0_locked,	// TXUSRCLK in GTP00
	output				gtp0_gtpreset0,		// Reset Transceiver 0 in GTP00
	output				gtp0_gtpreset1,		// Reset Transceiver 1 in GTP00
	output				gtp1_gtpreset0,		// Reset Transceiver 0 in GTP01
	
	// Audio Demuxer IOs
	/*
	input [3:0]			hd_gr1_active_chan,	// RX1 Group1 Active Channels
	input [3:0]			hd_gr2_active_chan,	// RX1 Group2 Active Channels
	input [3:0]			hd_gr3_active_chan,	// RX1 Group3 Active Channels
	input [3:0]			hd_gr4_active_chan,	// RX1 Group4 Active Channels
	input [3:0]			hd_gr5_active_chan,	// RX2 Group1 Active Channels
	input [3:0]			hd_gr6_active_chan,	// RX2 Group2 Active Channels
	input [3:0]			hd_gr7_active_chan,	// RX2 Group3 Active Channels
	input [3:0]			hd_gr8_active_chan,	// RX2 Group4 Active Channels
	output [1:0]		hd_gr1_select,		// RX1 Group1 Select
	output [1:0]		hd_gr2_select,		// RX1 Group2 Select
	output [1:0]		hd_gr3_select,		// RX1 Group3 Select
	output [1:0]		hd_gr4_select,		// RX1 Group4 Select
	output [1:0]		hd_gr5_select,		// RX2 Group1 Select
	output [1:0]		hd_gr6_select,		// RX2 Group2 Select
	output [1:0]		hd_gr7_select,		// RX2 Group3 Select
	output [1:0]		hd_gr8_select,		// RX2 Group4 Select
	output				hd_gr1_reset, 		// RX1 Group1 Demux Reset
	output				hd_gr2_reset, 		// RX1 Group2 Demux Reset
	output				hd_gr3_reset, 		// RX1 Group3 Demux Reset
	output				hd_gr4_reset, 		// RX1 Group4 Demux Reset
	output				hd_gr5_reset, 		// RX2 Group1 Demux Reset
	output				hd_gr6_reset, 		// RX2 Group2 Demux Reset
	output				hd_gr7_reset, 		// RX2 Group3 Demux Reset
	output				hd_gr8_reset  		// RX2 Group4 Demux Reset
	*/
	input				dmx_gr1_detect,		// Group1 Embedded Audio detected
	input				dmx_gr2_detect,		// Group2 Embedded Audio detected
	output [1:0]		dmx_gr1_select,		// Demux Group1 Select
	output [1:0]		dmx_gr2_select,		// Demux Group2 Select
	output				dmx_gr1_reset, 		// Group1 Demux Reset
	output				dmx_gr2_reset, 		// Group2 Demux Reset
	
	// AES Control IOs
	output				rst_gr1_aes,		// AES1 and AES2 Generator resets
	output				rst_gr2_aes,		// AES1 and AES2 Generator resets
	output				swap_aes,			// Swap Internal AES1 with AES2 for 2channel monitoring devices
	output				swap_aes2			//Stand-Alone-Add // Swap Internal AES3 with AES4 for Stand-Alone devices
);
	parameter [6:0]		
		X_REG_DEVICE_ID						= 7'h00,
		X_REG_VERSION_ID					= 7'h01,
		X_REG_SCRATCH1						= 7'h02,
		X_REG_SCRATCH2						= 7'h03,
 		X_REG_SI5324_STAT					= 7'h04,
		X_REG_SI5324_CTRL1					= 7'h05,
		X_REG_SI5324_CTRL2					= 7'h06,
		X_REG_SI5335_STAT					= 7'h07,
		X_REG_SI5335_CTRL					= 7'h08,
 		X_REG_CABLE_STAT					= 7'h09,
		X_REG_CABLE_CTRL					= 7'h0A,
		X_REG_EX_AUD_CTRL_A					= 7'h0B,
		X_REG_EX_AUD_CTRL_B				  	= 7'h0C,
		X_REG_RX1_STAT1						= 7'h0D,
		X_REG_RX1_STAT2 					= 7'h0E,
		X_REG_RX1_VPID1						= 7'h0F,
		X_REG_RX1_VPID2						= 7'h10,
		X_REG_RX1_VPID3 					= 7'h11,
		X_REG_RX1_VPID4				 		= 7'h12,
		X_REG_RX2_STAT1 					= 7'h13,
		X_REG_RX2_STAT2				 		= 7'h14,
		X_REG_RX2_VPID1						= 7'h15,
		X_REG_RX2_VPID2				 		= 7'h16,
		X_REG_RX2_VPID3 					= 7'h17,
		X_REG_RX2_VPID4 					= 7'h18,
		X_REG_RX_VPID_STAT 					= 7'h19,
		X_REG_RX_CTRL						= 7'h1A,
		X_REG_TX1_CTRL1						= 7'h1B,
		X_REG_TX1_VPID1 			  		= 7'h1C,
		X_REG_TX1_VPID2 			  		= 7'h1D,
		X_REG_TX1_VPID3 					= 7'h1E,
		X_REG_TX1_VPID4 			  		= 7'h1F,
		X_REG_TX1_VPID_LINE_F1_1			= 7'h20,
		X_REG_TX1_VPID_LINE_F1_2			= 7'h21,
		X_REG_TX1_VPID_LINE_F2_1			= 7'h22,
		X_REG_TX1_VPID_LINE_F2_2 			= 7'h23,
		X_REG_GTP_STAT 			  			= 7'h24,
		X_REG_GTP_CTRL						= 7'h25,
		//X_REG_HD_DEMUX_STAT1				= 7'h26,
		X_REG_DEMUX_STAT1					= 7'h26,
		X_REG_HD_DEMUX_STAT2 			  	= 7'h27,
		X_REG_HD_DEMUX_STAT3				= 7'h28,
		X_REG_HD_DEMUX_STAT4				= 7'h29,
		//X_REG_HD_DEMUX_CTRL1				= 7'h2A,
		X_REG_DEMUX_CTRL1					= 7'h2A,
		X_REG_HD_DEMUX_CTRL2 				= 7'h2B,
		//X_REG_HD_DEMUX_CTRL3				= 7'h2C,
		X_REG_DEMUX_CTRL3					= 7'h2C,
		X_REG_TX1_CTRL2						= 7'h2D,
		X_REG_INT_AES_CTRL					= 7'h2E;
		
	// addressable reristers 
	reg [7:0] 		deviceID;    		//R  00
	reg [7:0] 	   	versionID;   		//R  01 
	reg [7:0] 	   	scratch1;    		//RW 02
	reg [7:0] 	   	scratch2;    		//RW 03

	reg [7:0]		si5324_stat;		//R  04, {-|-|-|-|-|-|-|si5324_1_c1b}
	reg [7:0]		si5324_ctrl1;		//RW 05, {-|-|-|-|-|-|-|si5324_1_cs}
	reg [7:0]		si5324_ctrl2;  		//RW 06, {-|-|-|-|-|-|-|si5324_1_reset}
	reg [7:0]		si5335_stat;		//R  07, {-|-|-|-|-|-|-|si5335_los}
	reg [7:0]		si5335_ctrl;		//RW 08, {-|-|-|si5335_fs1|si5335_oeb3|si5335_oeb2|si5335_oeb0|si5335_reset}
	reg [7:0]		cable_stat;			//R  09, {-|-|-|-|-|-|eq_2_cd|eq_1_cd}
	reg [7:0]		cable_ctrl;			//RW 0A, {-|-|-|set_eq_cd_sr|rst_eq2_cd_sr|rst_eq1_cd_sr|-|cd_1_eq_en}
	reg [7:0]		ex_aud_ctrl_a;		//RW 0B, {-|-|-|-|-|q4_on|-|q2_on}
	reg [7:0]		ex_aud_ctrl_b; 		//RW 0C, {-|-|grp_2_out_en|grp_1_out_en|-|-|grp_2_in_en|grp_1_in_en}
	reg [7:0]		rx1_stat1;			//R  0D, {rx1_t_locked|rx1_t_scan|rx1_level_b_3G|rx1_bit_rate|rx1_mode_3g|rx1_mode_hd|rx1_mode_sd|rx1_mode_locked}   
	reg [7:0]		rx1_stat2;			//R  0E, {rx1_t_rate[3:0]|rx1_t_family[3:0]}
	reg [7:0]		rx1_vpid1;			//R  0F, {rx1_a_vpid[7:0]}
	reg [7:0]		rx1_vpid2;			//R  10, {rx1_a_vpid[15:8]}
	reg [7:0]		rx1_vpid3;			//R  11, {rx1_a_vpid[23:16]}
	reg [7:0]		rx1_vpid4;			//R  12, {rx1_a_vpid[31:24]}
	reg [7:0]		rx2_stat1;			//R  13, {rx2_t_locked|rx2_t_scan|rx2_level_b_3G|rx2_bit_rate|rx2_mode_3g|rx2_mode_hd|rx2_mode_sd|rx2_mode_locked}   
	reg [7:0]		rx2_stat2;			//R  14, {rx2_t_rate[3:0]|rx2_t_family[3:0]}
	reg [7:0]		rx2_vpid1;			//R  15, {rx2_a_vpid[7:0]}
	reg [7:0]		rx2_vpid2;			//R  16, {rx2_a_vpid[15:8]}
	reg [7:0]		rx2_vpid3;			//R  17, {rx2_a_vpid[23:16]}
	reg [7:0]		rx2_vpid4;			//R  18, {rx2_a_vpid[31:24]}
	reg [7:0]		rx_vpid_stat;		//R  19, {-|-|-|-|-|-|rx2_a_vpid_valid|rx1_a_vpid_valid}
	reg [7:0]		rx_ctrl;			//RW 1A, {-|-|-|-|-|-|rx2_rst|rx1_rst}
	reg [7:0]		tx1_ctrl1;			//RW 1B, {tx1_stream_select|tx1_insert_crc|tx1_vpid_line_f2_en|tx1_overwrite_vpid|tx1_insert_vpid|tx1_insert_edh|tx1_insert_ln|tx1_rst} 			
	reg [7:0]		tx1_ctrl2;			//RW 2D, {-|-|-|-|-|-|tx1_dcm_reset|tx1_vid_fifo_rst} 			
	reg [7:0]		tx1_vpid1;			//RW 1C, {tx1_vpid[7:0]}
	reg [7:0]		tx1_vpid2;			//RW 1D, {tx1_vpid[15:8]}
	reg [7:0]		tx1_vpid3;			//RW 1E, {tx1_vpid[23:16]}
	reg [7:0]		tx1_vpid4;			//RW 1F, {tx1_vpid[31:24]}
	reg [7:0]		tx1_vpid_line_f1_1; //RW 20, {tx1_vpid_line_f1[7:0]}
	reg [7:0]		tx1_vpid_line_f1_2; //RW 21, {-|-|-|-|-|tx1_vpid_line_f1[10:8]}
	reg [7:0]		tx1_vpid_line_f2_1; //RW 22, {tx1_vpid_line_f2[7:0]}
	reg [7:0]		tx1_vpid_line_f2_2; //RW 23, {-|-|-|-|-|tx1_vpid_line_f2[10:8]}
	reg [7:0]		gtp_stat;			//R  24, {-|-|-|-|-|txusrclk0_locked|rxusrclk1_locked|rxusrclk0_locked}
	reg [7:0]		gtp_ctrl;			//RW 25, {-|-|-|-|-|gtp1_gtpreset0|gtp0_gtpreset1|gtp0_gtpreset0}

	//reg [7:0]		hd_demux_stat1;		//R  26, {hd_gr2_active_chan[3:0]|hd_gr1_active_chan[3:0]}
	reg [7:0]		demux_stat1;		//R  26, {-|-|-|-|-|-|dmx_gr2_detect|dmx_gr1_detect}
	reg [7:0]		hd_demux_stat2;		//R  27, {hd_gr4_active_chan[3:0]|hd_gr3_active_chan[3:0]}
	reg [7:0]		hd_demux_stat3;		//R  28, {hd_gr6_active_chan[3:0]|hd_gr5_active_chan[3:0]}
	reg [7:0]		hd_demux_stat4;		//R  29, {hd_gr8_active_chan[3:0]|hd_gr7_active_chan[3:0]}
	
	//reg [7:0]		hd_demux_ctrl1;		//RW 2A, {hd_gr4_select[1:0]|hd_gr3_select[1:0]|hd_gr2_select[1:0]|hd_gr1_select[1:0]}
	reg [7:0]		demux_ctrl1;		//RW 2A, {-|-|-|-|dmx_gr2_select[1:0]|dmx_gr1_select[1:0]}
	reg [7:0]		hd_demux_ctrl2;		//RW 2B, {hd_gr8_select[3:0]|hd_gr7_select[3:0]|hd_gr6_select[1:0]|hd_gr5_select[1:0]}
	//reg [7:0]		hd_demux_ctrl3;		//RW 2C, {hd_gr8_reset|hd_gr7_reset|hd_gr6_reset|hd_gr5_reset|hd_gr4_reset|hd_gr3_reset|dmx_gr2_reset|dmx_gr1_reset}
	reg [7:0]		demux_ctrl3;		//RW 2C, {-|-|-|-|-|-|dmx_gr2_reset|dmx_gr1_reset}

//Stand-Alone-Rem	reg [7:0]		int_aes_ctrl;		//RW 2E, {-|-|-|-|-|rst_gr2_aes|rst_gr1_aes|swap_aes} 
	reg [7:0]		int_aes_ctrl;		//Stand-Alone-Add //RW 2E, {-|-|-|-|swap_aes2|rst_gr2_aes|rst_gr1_aes|swap_aes} 
	// internal regs and signals
	reg [7:0] 	   	shift_in;  			// Data from micro
	reg [7:0] 	   	shift_out; 			// Data to micro
	reg [3:0] 	   	cnt;       			// count 8 bits
	reg [6:0] 	   	address;   			// address from 0x00 to 0x7F is valid
	reg 	 		rw;        			// read 1   write 0
	reg 	  		da;        			// data 1   address 0		   
	reg 	  		ack;       			// ack anck error		   
	reg   	        fpga_miso;

	assign		si5324_1_reset  = ~si5324_ctrl2[0];
	assign		si5324_1_cs 	= ~(si5324_ctrl1[0] & ~cs);
	//assign		si5324_1_sclk 	= ~(~si5324_1_cs & sclk);
	assign		si5324_1_sclk 	= ~(~si5324_1_cs & si5324_1_sclk_in);
	assign 		si5324_1_mosi 	= (~si5324_1_cs & mosi);
	
	assign 		si5335_reset = si5335_ctrl[0];
	assign		si5335_oeb0  = si5335_ctrl[1];
	assign		si5335_oeb2  = si5335_ctrl[2];
	assign		si5335_oeb3  = si5335_ctrl[3];
	assign		si5335_fs1	 = si5335_ctrl[4];
	
	assign		cd_1_eq_en    = ~cable_ctrl[0];
	assign 		rst_eq1_cd_sr = cable_ctrl[2];
	assign 		rst_eq2_cd_sr = cable_ctrl[3];
	assign		set_eq_cd_sr  = cable_ctrl[4];
	
	assign		q2_on 		 = ex_aud_ctrl_a[0];
	assign		q4_on 		 = ex_aud_ctrl_a[2];
	assign 		grp_1_in_en  = ex_aud_ctrl_b[0];
	assign		grp_2_in_en  = ex_aud_ctrl_b[1];
	assign		grp_1_out_en = ex_aud_ctrl_b[4];
	assign		grp_2_out_en = ex_aud_ctrl_b[5];

	assign 		rx1_rst = rx_ctrl[0];
	assign		rx2_rst = rx_ctrl[1];

	assign 		tx1_rst 			= tx1_ctrl1[0];
	//assign		tx1_insert_ln 		= tx1_ctrl1[1];
	//assign		tx1_insert_edh 		= tx1_ctrl1[2];
	//assign		tx1_insert_vpid 	= tx1_ctrl1[3];
	//assign		tx1_overwrite_vpid 	= tx1_ctrl1[4];
	//assign		tx1_vpid_line_f2_en = tx1_ctrl1[5];
	//assign		tx1_insert_crc 		= tx1_ctrl1[6];
	assign 		tx1_stream_select 	= tx1_ctrl1[7]; 
	assign		tx1_vid_fifo_rst	= tx1_ctrl2[0];
	assign		tx1_dcm_reset		= tx1_ctrl2[1];
	//assign		tx1_vpid[31:0] = {tx1_vpid4[7:0],tx1_vpid3[7:0],tx1_vpid2[7:0],tx1_vpid1[7:0]};
	//assign 		tx1_vpid_line_f1[10:0] = {tx1_vpid_line_f1_2[2:0],tx1_vpid_line_f1_1[7:0]};
	//assign		tx1_vpid_line_f2[10:0] = {tx1_vpid_line_f2_2[2:0],tx1_vpid_line_f2_1[7:0]};

	assign		gtp0_gtpreset0 = gtp_ctrl[0];
	assign		gtp0_gtpreset1 = gtp_ctrl[1];
	assign		gtp1_gtpreset0 = gtp_ctrl[2];

	assign		dmx_gr1_select[1:0] = demux_ctrl1[1:0];
	assign		dmx_gr2_select[1:0] = demux_ctrl1[3:2];
	//assign		hd_gr3_select[1:0] = hd_demux_ctrl1[5:4];
	//assign		hd_gr4_select[1:0] = hd_demux_ctrl1[7:6];
	//assign		hd_gr5_select[1:0] = hd_demux_ctrl2[1:0];
	//assign		hd_gr6_select[1:0] = hd_demux_ctrl2[3:2];
	//assign		hd_gr7_select[1:0] = hd_demux_ctrl2[5:4];
	//assign		hd_gr8_select[1:0] = hd_demux_ctrl2[7:6];
	assign		dmx_gr1_reset = demux_ctrl3[0];
	assign		dmx_gr2_reset = demux_ctrl3[1];
	//assign		hd_gr3_reset = hd_demux_ctrl3[2];
	//assign		hd_gr4_reset = hd_demux_ctrl3[3];
	//assign		hd_gr5_reset = hd_demux_ctrl3[4];
	//assign		hd_gr6_reset = hd_demux_ctrl3[5];
	//assign		hd_gr7_reset = hd_demux_ctrl3[6];
	//assign		hd_gr8_reset = hd_demux_ctrl3[7];
	
	assign		swap_aes 	= int_aes_ctrl[0];
	assign 		rst_gr1_aes = int_aes_ctrl[1];
	assign 		rst_gr2_aes = int_aes_ctrl[2];
	assign		swap_aes2 	= int_aes_ctrl[3]; //Stand-Alone-Add
	
	assign 		miso = ((cs & fpga_miso) | (si5324_ctrl1[0] & si5324_1_miso));
   
	always @(posedge sclk or negedge reset_n) 
	begin  
		if (reset_n == 0) 
		begin                   
			//reset state
			deviceID 	 			<= 8'h01;
			versionID 				<= 8'h00;
			scratch1  				<= 8'hAA;
			scratch2		  		<= 8'h55;

			si5324_stat 			<= 8'h00;
			si5324_ctrl1			<= 8'h00;
			si5324_ctrl2			<= 8'h00;
			si5335_stat				<= 8'h00;
			si5335_ctrl				<= 8'h00;
			cable_stat				<= 8'h00;
			cable_ctrl				<= 8'h00;
			ex_aud_ctrl_a	 		<= 8'h00;
			ex_aud_ctrl_b		  	<= 8'h00;
			rx1_stat1				<= 8'h00;
			rx1_stat2				<= 8'h00;
			rx1_vpid1				<= 8'h00;
			rx1_vpid2				<= 8'h00;
			rx1_vpid3				<= 8'h00;
			rx1_vpid4				<= 8'h00;
			rx2_stat1				<= 8'h00;
			rx2_stat2				<= 8'h00;
			rx2_vpid1				<= 8'h00;
			rx2_vpid2				<= 8'h00;
			rx2_vpid3				<= 8'h00;
			rx2_vpid4				<= 8'h00;
			rx_vpid_stat			<= 8'h00;
			rx_ctrl					<= 8'h00;
			tx1_ctrl1				<= 8'h00;
			tx1_ctrl2				<= 8'h00;
			tx1_vpid1				<= 8'h00;
			tx1_vpid2				<= 8'h00;
			tx1_vpid3				<= 8'h00;
			tx1_vpid4				<= 8'h00;
			tx1_vpid_line_f1_1		<= 8'h00;
			tx1_vpid_line_f1_2		<= 8'h00;
			tx1_vpid_line_f2_1		<= 8'h00;
			tx1_vpid_line_f2_2		<= 8'h00;
			gtp_stat				<= 8'h00;
			gtp_ctrl				<= 8'h00;
			demux_stat1				<= 8'h00;
			hd_demux_stat2			<= 8'h00;
			hd_demux_stat3			<= 8'h00;
			hd_demux_stat4			<= 8'h00;
			demux_ctrl1				<= 8'h00;
			hd_demux_ctrl2			<= 8'h00;
			demux_ctrl3				<= 8'h00;
			int_aes_ctrl			<= 8'h00;
			
			rw        				<= 1'b0;
			da        				<= 1'b0;
			address   				<= 7'h00;
			ack     	  			<= 1'b0;
			cnt		       			<= 4'h0;
		end 
		else 
		begin
			// out of reset ( mission mode)
			si5324_stat[0] 			<= si5324_1_c1b;
			si5335_stat[0] 			<= si5335_los;
			cable_stat[0]	  		<= eq_1_cd;
			cable_stat[1]  			<= eq_2_cd;
			rx1_stat1[0]			<= rx1_mode_locked;
			rx1_stat1[1]			<= rx1_mode_sd;
			rx1_stat1[2]			<= rx1_mode_hd;
			rx1_stat1[3]			<= rx1_mode_3g;
			rx1_stat1[4]			<= rx1_bit_rate;
			rx1_stat1[5]			<= rx1_level_b_3G;
			rx1_stat1[6]			<= rx1_t_scan;
			rx1_stat1[7]			<= rx1_t_locked;
			rx1_stat2[3:0]			<= rx1_t_family[3:0];
			rx1_stat2[7:4]			<= rx1_t_rate[3:0];                                                                                                  
			rx1_vpid1[7:0]			<= rx1_a_vpid[7:0];
			rx1_vpid2[7:0]			<= rx1_a_vpid[15:8];
			rx1_vpid3[7:0]			<= rx1_a_vpid[23:16];
			rx1_vpid4[7:0]			<= rx1_a_vpid[31:24];
			rx2_stat1[0]			<= rx2_mode_locked;
			rx2_stat1[1]			<= rx2_mode_sd;
			rx2_stat1[2]			<= rx2_mode_hd;
			rx2_stat1[3]			<= rx2_mode_3g;
			rx2_stat1[4]			<= rx2_bit_rate;
			rx2_stat1[5]			<= rx2_level_b_3G;
			rx2_stat1[6]			<= rx2_t_scan;
			rx2_stat1[7]			<= rx2_t_locked;
			rx2_stat2[3:0]			<= rx2_t_family[3:0];
			rx2_stat2[7:4]			<= rx2_t_rate[3:0];                                                                                                  
			rx2_vpid1[7:0]			<= rx2_a_vpid[7:0];
			rx2_vpid2[7:0]			<= rx2_a_vpid[15:8];
			rx2_vpid3[7:0]			<= rx2_a_vpid[23:16];
			rx2_vpid4[7:0]			<= rx2_a_vpid[31:24];
			rx_vpid_stat[0]			<= rx1_a_vpid_valid;
			rx_vpid_stat[1]			<= rx2_a_vpid_valid;
			gtp_stat[0]				<= rxusrclk0_locked;
			gtp_stat[1]				<= rxusrclk1_locked;
			gtp_stat[2]				<= txusrclk0_locked;
			demux_stat1[0]			<= dmx_gr1_detect;
			demux_stat1[1]			<= dmx_gr2_detect;
			//hd_demux_stat1[3:0]		<= hd_gr1_active_chan[3:0];
			//hd_demux_stat1[7:4]		<= hd_gr2_active_chan[3:0];
			//hd_demux_stat2[3:0]		<= hd_gr3_active_chan[3:0];
			//hd_demux_stat2[7:4]		<= hd_gr4_active_chan[3:0];
			//hd_demux_stat3[3:0]		<= hd_gr5_active_chan[3:0];
			//hd_demux_stat3[7:4]		<= hd_gr6_active_chan[3:0];
			//hd_demux_stat4[3:0]		<= hd_gr7_active_chan[3:0];
			//hd_demux_stat4[7:4]		<= hd_gr8_active_chan[3:0];

			if (cs == 1'b1) 
			begin
				if (cnt[3:0] == 4'b0000) 
				begin
					rw <= mosi;
					cnt[3:0] <= cnt [3:0] + 1;   
				end 
				else if (cnt[3:0] == 4'b0111) 
				begin
					address[6:0]   <= {shift_in[5:0],mosi};
					cnt[3:0] <= cnt [3:0] + 1;
					if (rw == 1'b1) // read
					begin  
						case ( {shift_in[5:0],mosi} )
							X_REG_DEVICE_ID: 			shift_out[7:0] <= deviceID[7:0];
							X_REG_VERSION_ID: 			shift_out[7:0] <= versionID[7:0];
							X_REG_SCRATCH1: 			shift_out[7:0] <= scratch1[7:0];
							X_REG_SCRATCH2: 			shift_out[7:0] <= scratch2[7:0];
							X_REG_SI5324_STAT: 			shift_out[7:0] <= si5324_stat[7:0];
							X_REG_SI5324_CTRL1: 		shift_out[7:0] <= si5324_ctrl1[7:0];
							X_REG_SI5324_CTRL2:	 		shift_out[7:0] <= si5324_ctrl2[7:0];
							X_REG_SI5335_STAT: 			shift_out[7:0] <= si5335_stat[7:0];
							X_REG_SI5335_CTRL: 			shift_out[7:0] <= si5335_ctrl[7:0];
							X_REG_CABLE_STAT: 			shift_out[7:0] <= cable_stat[7:0];
							X_REG_CABLE_CTRL: 			shift_out[7:0] <= cable_ctrl[7:0];
							X_REG_EX_AUD_CTRL_A: 		shift_out[7:0] <= ex_aud_ctrl_a[7:0];
							X_REG_EX_AUD_CTRL_B: 		shift_out[7:0] <= ex_aud_ctrl_b[7:0];
							X_REG_RX1_STAT1: 			shift_out[7:0] <= rx1_stat1[7:0];
							X_REG_RX1_STAT2: 			shift_out[7:0] <= rx1_stat2[7:0];
							X_REG_RX1_VPID1: 			shift_out[7:0] <= rx1_vpid1[7:0];
							X_REG_RX1_VPID2: 			shift_out[7:0] <= rx1_vpid2[7:0];
							X_REG_RX1_VPID3: 			shift_out[7:0] <= rx1_vpid3[7:0];
							X_REG_RX1_VPID4: 			shift_out[7:0] <= rx1_vpid4[7:0];
							X_REG_RX2_STAT1: 			shift_out[7:0] <= rx2_stat1[7:0];
							X_REG_RX2_STAT2: 			shift_out[7:0] <= rx2_stat2[7:0];
							X_REG_RX2_VPID1: 			shift_out[7:0] <= rx2_vpid1[7:0];
							X_REG_RX2_VPID2: 			shift_out[7:0] <= rx2_vpid2[7:0];
							X_REG_RX2_VPID3: 			shift_out[7:0] <= rx2_vpid3[7:0];
							X_REG_RX2_VPID4: 			shift_out[7:0] <= rx2_vpid4[7:0];
							X_REG_RX_VPID_STAT: 		shift_out[7:0] <= rx_vpid_stat[7:0];
							X_REG_RX_CTRL: 				shift_out[7:0] <= rx_ctrl[7:0];
							X_REG_TX1_CTRL1: 			shift_out[7:0] <= tx1_ctrl1[7:0];
							X_REG_TX1_CTRL2: 			shift_out[7:0] <= tx1_ctrl2[7:0];
							X_REG_TX1_VPID1: 			shift_out[7:0] <= tx1_vpid1[7:0];
							X_REG_TX1_VPID2: 			shift_out[7:0] <= tx1_vpid2[7:0];
							X_REG_TX1_VPID3: 			shift_out[7:0] <= tx1_vpid3[7:0];
							X_REG_TX1_VPID4: 			shift_out[7:0] <= tx1_vpid4[7:0];
							X_REG_TX1_VPID_LINE_F1_1: 	shift_out[7:0] <= tx1_vpid_line_f1_1[7:0];
							X_REG_TX1_VPID_LINE_F1_2: 	shift_out[7:0] <= tx1_vpid_line_f1_2[7:0];
							X_REG_TX1_VPID_LINE_F2_1: 	shift_out[7:0] <= tx1_vpid_line_f2_1[7:0];
							X_REG_TX1_VPID_LINE_F2_2: 	shift_out[7:0] <= tx1_vpid_line_f2_2[7:0];
							X_REG_GTP_STAT: 			shift_out[7:0] <= gtp_stat[7:0];
							X_REG_GTP_CTRL: 			shift_out[7:0] <= gtp_ctrl[7:0];
							X_REG_DEMUX_STAT1: 			shift_out[7:0] <= demux_stat1[7:0];
							X_REG_HD_DEMUX_STAT2: 		shift_out[7:0] <= hd_demux_stat2[7:0];
							X_REG_HD_DEMUX_STAT3: 		shift_out[7:0] <= hd_demux_stat3[7:0];
							X_REG_HD_DEMUX_STAT4: 		shift_out[7:0] <= hd_demux_stat4[7:0];
							X_REG_DEMUX_CTRL1: 			shift_out[7:0] <= demux_ctrl1[7:0];
							X_REG_HD_DEMUX_CTRL2: 		shift_out[7:0] <= hd_demux_ctrl2[7:0];
							X_REG_DEMUX_CTRL3: 			shift_out[7:0] <= demux_ctrl3[7:0];
							X_REG_INT_AES_CTRL:			shift_out[7:0] <= int_aes_ctrl[7:0];
						endcase 
					end // if (rw == 1'b1)
				end // if (cnt[3:0] == 4'b0111)
				else if (cnt[3:0] == 4'b1111) 
				begin
					cnt[3:0] <= 4'b0000;
					if (rw == 1'b0) // write
					begin 
						case (address)
							X_REG_SCRATCH1: scratch1[7:0]     					<= {shift_in[6:0],mosi};
							X_REG_SCRATCH2: scratch2[7:0]						<= {shift_in[6:0],mosi};
							X_REG_SI5324_CTRL1: si5324_ctrl1[7:0] 	 			<= {shift_in[6:0],mosi};
							X_REG_SI5324_CTRL2: si5324_ctrl2[7:0] 	 			<= {shift_in[6:0],mosi};
							X_REG_SI5335_CTRL: si5335_ctrl[7:0]	   				<= {shift_in[6:0],mosi};
							X_REG_CABLE_CTRL: cable_ctrl[7:0]    				<= {shift_in[6:0],mosi};
							X_REG_EX_AUD_CTRL_A: ex_aud_ctrl_a[7:0]	 			<= {shift_in[6:0],mosi};
							X_REG_EX_AUD_CTRL_B: ex_aud_ctrl_b[7:0] 			<= {shift_in[6:0],mosi};
							X_REG_RX_CTRL: rx_ctrl[7:0]			  				<= {shift_in[6:0],mosi};
							X_REG_TX1_CTRL1: tx1_ctrl1[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_CTRL2: tx1_ctrl2[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID1: tx1_vpid1[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID2: tx1_vpid2[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID3: tx1_vpid3[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID4: tx1_vpid4[7:0]						<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID_LINE_F1_1: tx1_vpid_line_f1_1[7:0]	<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID_LINE_F1_2: tx1_vpid_line_f1_2[7:0]	<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID_LINE_F2_1: tx1_vpid_line_f2_1[7:0]	<= {shift_in[6:0],mosi};
							X_REG_TX1_VPID_LINE_F2_2: tx1_vpid_line_f2_2[7:0]	<= {shift_in[6:0],mosi};
							X_REG_GTP_CTRL: gtp_ctrl[7:0]						<= {shift_in[6:0],mosi};
							X_REG_DEMUX_CTRL1: demux_ctrl1[7:0]					<= {shift_in[6:0],mosi};
							X_REG_HD_DEMUX_CTRL2: hd_demux_ctrl2[7:0]			<= {shift_in[6:0],mosi};
							X_REG_DEMUX_CTRL3: demux_ctrl3[7:0]					<= {shift_in[6:0],mosi};
							X_REG_INT_AES_CTRL: int_aes_ctrl[7:0]			 	<= {shift_in[6:0],mosi};				
						endcase // case(address)
					end // if (rw == 1'b0)
					else if (rw == 1'b1) 
					begin
						fpga_miso          <= shift_out[7];
					end
				end // if (cnt[3:0] == 4'b1111)
				else 
				begin
					shift_in[0]    <= mosi;
					shift_in[7:1]  <= shift_in[6:0];
					fpga_miso      <= shift_out[7];
					shift_out[7:1] <= shift_out[6:0];
					shift_out[0]   <= 1'b0;
					cnt[3:0] <= cnt[3:0] + 1;
				end // else: !if(rw == 1'b0)
			end // if (cs == 1'b1)
			else if (cs == 1'b0) 
			begin
				cnt[3:0] <= 4'h0;
			end // else: !if(cs)
		end // else: !if(reset_n == 0)
	end // always @ (posedge sclk or negedge reset_n)		  
endmodule // spi

	 

 	    
 	    