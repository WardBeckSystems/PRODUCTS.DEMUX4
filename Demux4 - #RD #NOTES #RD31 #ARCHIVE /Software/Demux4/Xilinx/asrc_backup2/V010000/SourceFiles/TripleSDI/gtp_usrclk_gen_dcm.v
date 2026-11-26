module gtp_usrclk_gen_dcm 
(
  input wire        gtpoutclk,        //input clock to PLL on dedicated clock routing
  input wire        dcm_reset_in,

  output wire       usrclk,           // output user clock at input clock rate
  output wire       usrclk2,          // output user clock at input clock /4
  output wire		usrclk2_out,	  //unbuffered version of clock
  output wire       dcm_locked_out 
);                                                 
    
//************************** Signal Declarations ****************************

// Instantiate the module
usrclk_dcm usrclk_dcm_i (
    .CLK0_OUT(usrclk2), 
    .CLK2_OUT(usrclk),
	.CLK3_OUT(usrclk2_out),
    .CLK_IN(gtpoutclk), 
    .DCM_LOCKED_OUT(dcm_locked_out), 
    .DCM_RESET_IN(dcm_reset_in)
    );

endmodule
