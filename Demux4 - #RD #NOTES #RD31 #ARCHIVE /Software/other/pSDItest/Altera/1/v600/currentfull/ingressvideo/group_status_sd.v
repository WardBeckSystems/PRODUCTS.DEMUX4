module group_status_sd
(
	input wire clk,
	input wire group1_status,
	input wire group2_status,
	input wire group3_status,
	input wire group4_status,
	output reg [3:0] group_status

);

 always @(posedge clk) begin
	group_status[3] <= group4_status;
	group_status[2] <= group3_status;
	group_status[1] <= group2_status;
	group_status[0] <= group1_status;
	
 end
endmodule