`timescale 1ns / 1ps

//***********************************Entity Declaration*******************************
module usrclk_dcm
(
    output wire         CLK0_OUT,
    output wire         CLK2_OUT,
	output wire			CLK3_OUT,
    input  wire         CLK_IN,
    output wire         DCM_LOCKED_OUT,
    input  wire         DCM_RESET_IN
);

//*********************************Wire Declarations**********************************
    wire            tied_to_ground_i;
    wire            clkout0_i;
    wire            clkout2_i;

//*********************************** Beginning of Code *******************************

    //  Static signal Assigments    
    assign tied_to_ground_i             = 1'b0;

    // Instantiate a DCM module to divide the reference clock. 


   DCM_SP #(
      .CLKDV_DIVIDE(2.0),                   // CLKDV divide value
                                            // (1.5,2,2.5,3,3.5,4,4.5,5,5.5,6,6.5,7,7.5,8,9,10,11,12,13,14,15,16).
      .CLKFX_DIVIDE(1),                     // Divide value on CLKFX outputs - D - (1-32)
	  .CLKFX_MULTIPLY(2),                   // Multiply value on CLKFX outputs - M - (2-32)
      .CLKIN_DIVIDE_BY_2("TRUE"),          // CLKIN divide by two (TRUE/FALSE)
//      .CLKIN_PERIOD(6.734006),                  // Input clock period specified in nS
      .CLKIN_PERIOD(3.367003),                  // Input clock period specified in nS
      .CLKOUT_PHASE_SHIFT("NONE"),          // Output phase shift (NONE, FIXED, VARIABLE)
      .CLK_FEEDBACK("1X"),                  // Feedback source (NONE, 1X, 2X)
      .DESKEW_ADJUST("SYSTEM_SYNCHRONOUS"), // SYSTEM_SYNCHRNOUS or SOURCE_SYNCHRONOUS
      .DFS_FREQUENCY_MODE("LOW"),           // Unsupported - Do not change value
      .DLL_FREQUENCY_MODE("LOW"),           // Unsupported - Do not change value
      .DSS_MODE("NONE"),                    // Unsupported - Do not change value
      .DUTY_CYCLE_CORRECTION("TRUE"),       // Unsupported - Do not change value
      .FACTORY_JF(16'hc080),                // Unsupported - Do not change value
      .PHASE_SHIFT(0),                      // Amount of fixed phase shift (-255 to 255)
      .STARTUP_WAIT("FALSE")                // Delay config DONE until DCM_SP LOCKED (TRUE/FALSE)
   )
   DCM_SP_inst (
      
	  .CLK0(clkout0_i),        		// 1-bit output: 0 degree clock output
      .CLK180(),    				// 1-bit output: 180 degree clock output
      .CLK270(),     				// 1-bit output: 270 degree clock output
      .CLK2X(clkout2_i),       		// 1-bit output: 2X clock frequency clock output
      .CLK2X180(), 					// 1-bit output: 2X clock frequency, 180 degree clock output
      .CLK90(),       				// 1-bit output: 90 degree clock output
      .CLKDV(),      			 	// 1-bit output: Divided clock output
      .CLKFX(),       				// 1-bit output: Digital Frequency Synthesizer output (DFS)
      .CLKFX180(), 					// 1-bit output: 180 degree CLKFX output
      .LOCKED(DCM_LOCKED_OUT),     	// 1-bit output: DCM_SP Lock Output
      .PSDONE(),     				// 1-bit output: Phase shift done output
      .STATUS(),     				// 8-bit output: DCM_SP status output
      .CLKFB(CLK0_OUT),       		// 1-bit input: Clock feedback input
      .CLKIN(CLK_IN),       		// 1-bit input: Clock input
      .DSSEN(tied_to_ground_i),     // 1-bit input: Unsupported, specify to GND.
      .PSCLK(tied_to_ground_i),     // 1-bit input: Phase shift clock input
      .PSEN(tied_to_ground_i),      // 1-bit input: Phase shift enable
      .PSINCDEC(tied_to_ground_i), 	// 1-bit input: Phase shift increment/decrement input
      .RST(DCM_RESET_IN)            // 1-bit input: Active high reset input
   );
    
    BUFG clkout0_bufg_i  
    (
        .O              (CLK0_OUT), 
        .I              (clkout0_i)
    ); 

    BUFG clkout2_bufg_i 
    (
        .O              (CLK2_OUT),
        .I              (clkout2_i)
    );
    
	assign CLK3_OUT = clkout0_i;
    
endmodule

