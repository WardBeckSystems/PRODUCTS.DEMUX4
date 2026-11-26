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

	//Push Button IOs
	input				pb1,
	input				pb2,
	input				pb3,
	input				pb4,
	input				pb5,
	input				pb6
);
	parameter [6:0]		
		A_REG_DEVICE_ID						= 7'h00,
		A_REG_VERSION_ID					= 7'h01,
		A_REG_SCRATCH1						= 7'h02,
		A_REG_SCRATCH2						= 7'h03,
		A_REG_PUSHBUTTON					= 7'h04;
		
	// addressable reristers 
	reg [7:0] 		deviceID;    		//R  00
	reg [7:0] 	   	versionID;   		//R  01 
	reg [7:0] 	   	scratch1;    		//RW 02
	reg [7:0] 	   	scratch2;    		//RW 03

	reg [7:0]		pushbutton;			//R  04, {pb4|pb3|pb2|pb1|-|pb6|pb5|-}

	// internal regs and signals
	reg [7:0] 	   	shift_in;  			// Data from micro
	reg [7:0] 	   	shift_out; 			// Data to micro
	reg [3:0] 	   	cnt;       			// count 8 bits
	reg [6:0] 	   	address;   			// address from 0x00 to 0x7F is valid
	reg 	 		rw;        			// read 1   write 0
	reg 	  		da;        			// data 1   address 0		   
	reg 	  		ack;       			// ack anck error		   
	reg   	        fpga_miso;

	assign 		miso = (cs & fpga_miso);

	always @(posedge sclk or negedge reset_n) 
	begin  
		if (reset_n == 0) 
		begin                   
			//reset state
			deviceID 	 			<= 8'h01;
			versionID 				<= 8'h00;
			scratch1  				<= 8'hAA;
			scratch2		  		<= 8'h55;

			pushbutton 				<= 8'h00;
			
			rw        				<= 1'b0;
			da        				<= 1'b0;
			address   				<= 7'h00;
			ack     	  			<= 1'b0;
			cnt		       			<= 4'h0;
		end 
		else 
		begin
			// out of reset ( mission mode)
			pushbutton[7]			<= ~pb4;
			pushbutton[6]			<= ~pb3;
			pushbutton[5]			<= ~pb2;
			pushbutton[4]			<= ~pb1;
			pushbutton[2]			<= ~pb6;
			pushbutton[1]			<= ~pb5;
			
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
							A_REG_DEVICE_ID: 			shift_out[7:0] <= deviceID[7:0];
							A_REG_VERSION_ID: 			shift_out[7:0] <= versionID[7:0];
							A_REG_SCRATCH1: 			shift_out[7:0] <= scratch1[7:0];
							A_REG_SCRATCH2: 			shift_out[7:0] <= scratch2[7:0];
							A_REG_PUSHBUTTON:			shift_out[7:0] <= pushbutton[7:0];
						endcase 
					end // if (rw == 1'b1)
				end // if (cnt[3:0] == 4'b0111)
				else if (cnt[3:0] == 4'b1111) 
				begin
					cnt[3:0] <= 4'b0000;
					if (rw == 1'b0) // write
					begin 
						case (address)
							A_REG_SCRATCH1: scratch1[7:0]     					<= {shift_in[6:0],mosi};
							A_REG_SCRATCH2: scratch2[7:0]						<= {shift_in[6:0],mosi};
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

	 

 	    
 	    