`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:25:16 12/22/2024 
// Design Name: 
// Module Name:    LED_Slots 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module LED_Slots(
	input clk,
	input reset,
	input [3:0] state,
	output reg LED0,
	output reg LED1,
	output reg LED2,
	output reg LED3
    );
	 
	 always @(posedge clk or negedge reset) begin
		 if(reset == 0) begin
			LED0 <= 1;
			LED1 <= 1;
			LED2 <= 1;
			LED3 <= 1;
		 end else begin
			LED0 <= ~state[0];
			LED1 <= ~state[1];
			LED2 <= ~state[2];
			LED3 <= ~state[3];
		 end
	 end


endmodule
