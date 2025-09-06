`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:14:07 12/22/2024 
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
module mainWrong(
	 input Entry_sensor,
    input Exit_sensor,
    input CLK,
    input RST,
    input [1:0] Out_Location,
	 output LED_open,
	 output LED_full,
    output [7:0] seg,
    output [3:0] digit,
	 output LED0,
	 output LED1,
	 output LED2,
	 output LED3
    );
	 wire [2:0] Capacity;
    wire [2:0] Best_Location;
	 wire FULL;
    wire DOOR_OPEN;
	 wire [3:0] present_state;
	 wire clk_out;
	 wire clk_open;
	 wire clk_full;
	 wire Entry_sensor_Debounced;
	 wire Exit_sensor_Debounced;
	 
	 Debouncer entry(
	 .CLK(CLK),
	 .Push(~Entry_sensor),
	 .Debounced_Push(Entry_sensor_Debounced)
	 );
	 
	 Debouncer exit(
	 .CLK(CLK),
	 .Push(~Exit_sensor),
	 .Debounced_Push(Exit_sensor_Debounced)
	 );
	 
	 Freq_Divider_FSM freq1(
		.clk_in(CLK),
		.clk_out(clk_out)
	 );
	 
	 FSM fsm(
		 .Entry_sensor(Entry_sensor_Debounced),
		 .Exit_sensor(Exit_sensor_Debounced),
		 .CLK(clk_out),
		 .RST(RST),
		 .Out_Location(Out_Location),
		 .FULL(FULL),
		 .DOOR_OPEN(DOOR_OPEN),
		 .Capacity(Capacity),
		 .Best_Location(Best_Location),
		 .present_state(present_state)
		);
	 
	 LED_Slots slots(
	 .clk(CLK),
	 .reset(RST),
	 .state(present_state),
	 .LED0(LED0),
	 .LED1(LED1),
	 .LED2(LED2),
	 .LED3(LED3)
	 );
	 
	 parking_display parking(
		 .clk(CLK),
		 .reset(RST),
		 .capacity(Capacity),
		 .best_slot(Best_Location),
		 .seg(seg),
		 .digit(digit)
	 );
	 
	 mainBlink blink(
	 .opendoor(DOOR_OPEN),
	 .full(FULL),
	 .clk(CLK),
	 .rst(RST),
	 .led_open(LED_open),
	 .led_full(LED_full),
	 .enable(enable)
	 );
	 


endmodule
