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
	input      		reset_n, 			// active low reset
   input				sclk,    			// serial clock rising edge
	input				mosi,    			// serial input data mosi
	input				cs,      			// chip select
	output 			miso,   				// serial data output to micro 

	// Si5324 No1 IOs
	output 			si5324_1_reset,	// reset for first si5324
	output      	si5324_1_sclk,		// serial clock for first si5324	   
	output      	si5324_1_cs,	 	// chip select for first si5324
	output  			si5324_1_mosi,		// serial data from micro to first si5324
	input				si5324_1_miso,  	// serial data from first si5324 to micro
	input				si5324_1_c1b,		// clkin invalid from first si5324 

	// Si5335 IOs
	input 			si5335_los,			// si5335 los of signal
	output 			si5335_reset,		// reset for si5335
	output 			si5335_oeb0,		// output enable for clk135
	output 			si5335_oeb2,		// output enable for rx_ref_clk2
	output 			si5335_oeb3,		// output enable for rx_ref_clk
	output 			si5335_fs1,			// frequency plan select
	
   // Cable IOs
	input 			eq_1_cd,				// EQ1 Carrier Detect
	input 			eq_2_cd,				// EQ2 Carrier Detect	
	output 			cd_1_eq_en,			// enable equalization for cable driver
	
	// Audio Direction IOs
	output			q2_on,				// turn on input termination for AES1
	output 			q4_on,				// turn on input termination for AES3
	output 			grp_1_in_en,		// configure group1 as input
	output 			grp_2_in_en,		// configure group2 as input
	output 			grp_1_out_en,		// configure group1 as output
	output 			grp_2_out_en		// configure group2 as output
);

   // addressable reristers 
   reg [7:0] 	   deviceID;    		//R  00
   reg [7:0] 	   versionID;   		//R  01 
   reg [7:0] 	   scratch1;    		//RW 02
   reg [7:0] 	   scratch2;    		//RW 03

	reg [7:0]		si5324_stat;		//R  04
	reg [7:0]		si5324_ctrl;		//RW 05
	reg [7:0]		si5335_stat;		//R  06
	reg [7:0]		si5335_ctrl;		//RW 07
   reg [7:0]		cable_stat;			//R  08
	reg [7:0]		cable_ctrl;			//RW 09
	reg [7:0]		ex_aud_ctrl_a;		//RW 0A
	reg [7:0]		ex_aud_ctrl_b; 	//RW 0B
	
	// internal regs and signals
   reg [7:0] 	   shift_in;  			// Data from micro
   reg [7:0] 	   shift_out; 			// Data to micro
   reg [3:0] 	   cnt;       			// count 8 bits
   reg [6:0] 	   address;   			// address from 0x00 to 0x7F is valid
   reg 		  		rw;        			// read 1   write 0
   reg 		  		da;        			// data 1   address 0		   
   reg 		  		ack;       			// ack anck error		   
   reg            fpga_miso;
   
	
	assign		si5324_1_reset = si5324_ctrl[0];
	assign		si5324_1_cs 	= ~(si5324_ctrl[1] & ~cs);
	assign		si5324_1_sclk 	= (sclk | ~(si5324_ctrl[1]));
	assign 		si5324_1_mosi 	= (si5324_ctrl[1] & mosi);
	
	assign 		si5335_reset = si5335_ctrl[0];
	assign		si5335_oeb0  = si5335_ctrl[1];
	assign		si5335_oeb2  = si5335_ctrl[2];
	assign		si5335_oeb3  = si5335_ctrl[3];
	assign		si5335_fs1	 = si5335_ctrl[4];
	
	assign		cd_1_eq_en = cable_ctrl[0];
	
	assign		q2_on 		 = ex_aud_ctrl_a[0];
	assign		q4_on 		 = ex_aud_ctrl_a[2];
	assign 		grp_1_in_en  = ex_aud_ctrl_b[0];
	assign		grp_2_in_en  = ex_aud_ctrl_b[1];
	assign		grp_1_out_en = ex_aud_ctrl_b[4];
	assign		grp_2_out_en = ex_aud_ctrl_b[5];

	assign 		miso = ((cs & fpga_miso) | (si5324_ctrl[1] & si5324_1_miso));
   
   always @(posedge sclk or negedge reset_n) 
	begin  
		if (reset_n == 0) 
		begin                   
			//reset state
			deviceID  		<= 8'h01;
			versionID 		<= 8'h00;
			scratch1  		<= 8'h00;
			scratch2  		<= 8'hFF;
			
			si5324_stat 	<= 8'h01;
			si5324_ctrl		<= 8'h01;
			si5335_stat		<= 8'h01;
			si5335_ctrl		<= 8'h0F;
			cable_stat		<= 8'h00;
			cable_ctrl		<= 8'h00;
			ex_aud_ctrl_a 	<= 8'h00;
			ex_aud_ctrl_b  <= 8'h30;
			
			rw        		<= 1'b0;
			da        		<= 1'b0;
			address   		<= 7'h00;
         ack       		<= 1'b0;
			cnt       		<= 4'h0;
      end 
		else 
		begin
			// out of reset ( mission mode)
			si5324_stat[0] <= si5324_1_c1b;
			si5335_stat[0] <= si5335_los;
			cable_stat[0]  <= eq_1_cd;
			cable_stat[1]  <= eq_2_cd;
			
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
							7'h00: shift_out[7:0] <= deviceID[7:0];
							7'h01: shift_out[7:0] <= versionID[7:0];
							7'h02: shift_out[7:0] <= scratch1[7:0];
							7'h03: shift_out[7:0] <= scratch2[7:0];
							7'h04: shift_out[7:0] <= si5324_stat[7:0];
							7'h05: shift_out[7:0] <= si5324_ctrl[7:0];
							7'h06: shift_out[7:0] <= si5335_stat[7:0];
							7'h07: shift_out[7:0] <= si5335_ctrl[7:0];
							7'h08: shift_out[7:0] <= cable_stat[7:0];
							7'h09: shift_out[7:0] <= cable_ctrl[7:0];
							7'h0A: shift_out[7:0] <= ex_aud_ctrl_a[7:0];
							7'h0B: shift_out[7:0] <= ex_aud_ctrl_b[7:0];
						endcase 
					end // if (rw == 1'b1)
				end // if (cnt[3:0] == 4'b0111)
				else if (cnt[3:0] == 4'b1111) 
				begin
					cnt[3:0] <= 4'b0000;
					if (rw == 1'b0) // write
					begin 
						case (address)
							7'h02: scratch1[7:0]      <= {shift_in[6:0],mosi};
							7'h03: scratch2[7:0]      <= {shift_in[6:0],mosi};
							7'h05: si5324_ctrl[7:0]   <= {shift_in[6:0],mosi};
							7'h07: si5335_ctrl[7:0]   <= {shift_in[6:0],mosi};
							7'h09: cable_ctrl[7:0]    <= {shift_in[6:0],mosi};
							7'h0A: ex_aud_ctrl_a[7:0] <= {shift_in[6:0],mosi};
							7'h0B: ex_aud_ctrl_b[7:0] <= {shift_in[6:0],mosi};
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

	 

 	    