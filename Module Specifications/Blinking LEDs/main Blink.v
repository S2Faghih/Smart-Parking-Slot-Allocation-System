`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:46:10 12/22/2024 
// Design Name: 
// Module Name:    main 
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
module mainBlink(
	input opendoor,
	input full,
    input clk,   
    input rst,       
    output led_open,
	 output led_full,
	 output enable
    );
	 
	 wire led_open_bad;
	 wire led_full_bad;
	 wire clk_open;
	 wire clk_full;
	 
	 FreqOPENDOOR freqopen(clk, clk_open);
	 FreqFull freqfull(clk, clk_full);
	 
	 
	 LED_Blink blink1(opendoor, full, clk_open, rst, led_open, led_full_bad);
	 LED_Blink blink2(opendoor, full, clk_full, rst, led_open_bad, led_full);

endmodule
