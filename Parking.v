`timescale 1ns / 1ps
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



// This debounces the push buttons in board FPGA (Active High):
module Debouncer(
    input CLK,       
    input Push, 
    output reg Debounced_Push 
);

    // Reg variables:
    reg [19:0] Counter; 

    // Initialize the counter and Debounced_Push
    initial begin
        Counter = 0;
        Debounced_Push = 0;
    end

    // Debounce logic
    always @(posedge CLK) begin
        if (Push == 1) begin  // If button is pressed (Active High)
            if (Counter < 80000) begin         // 20 milliseconds Debounce time
                Counter <= Counter + 1;
            end
        end 
        else begin
            // If button is released, reset the counter
            Counter <= 0;                       
        end
        
        // Change the output after debounce time
        if (Counter == 80000) begin
            Debounced_Push <= 1;  // Button has been stable for debounce time
        end
        else begin
            Debounced_Push <= 0;  // Reset output while waiting for stable signal
        end
    end

endmodule

module displaySeg(
        input [2:0] display1, display2, display3, display4,
        input clk,
        input reset,
        output [7:0] seg,
        output reg [3:0] digit
    );
    reg [1:0] count = 2'd0;
    reg [2:0] switch = 3'd0;
    reg [7:0] temp = 8'd0;

    assign seg = temp;  

    always @(posedge clk or negedge reset) begin
        if (reset == 0) begin
            count <= 2'd0;
            temp <= 8'b00000000;
            digit <= 4'b0000;
        end else begin
            count <= count + 2'd1;
            case (count)
                2'b00: begin
                    switch <= display1;
                    digit <= 4'b0001;
                end
                2'b01: begin
                    switch <= display2;
                    digit <= 4'b0010;
                end
                2'b10: begin
                    switch <= display3;
                    digit <= 4'b0100;
                end
                2'b11: begin
                    switch <= display4;
                    digit <= 4'b1000;
                end
            endcase
          
            case (switch)
               3'b000: temp <= 8'b00111111;
					3'b001: temp <= 8'b00000110;
					3'b010: temp <= 8'b01011011;
					3'b011: temp <= 8'b01001111;
					3'b100: temp <= 8'b01100110;
					3'b101: temp <= 8'b01101101;
					3'b110: temp <= 8'b01111101;
					3'b111: temp <= 8'b01000000;
            endcase
        end
    end
endmodule


//this is a frequency divider to slow the clock cycle in one second:
module Freq_Divider_Mux (input clk_in, output reg clk_out);

    reg [25:0] counter = 0;

    always @(posedge clk_in) begin
        if (counter == 40000 - 1) begin // 500 Hz 
            counter <= 0;           
            clk_out <= ~clk_out;    
        end
        else begin
            counter <= counter + 1;
        end
    end

endmodule

//this is a frequency divider to slow the clock cycle in one second:
module Freq_Divider_FSM (input clk_in, output reg clk_out);

    reg [25:0] counter = 0;

    always @(posedge clk_in) begin
        if (counter == 10000000 - 1) begin
            counter <= 0;           
            clk_out <= ~clk_out;    
        end
        else begin
            counter <= counter + 1;
        end
    end

endmodule


module FreqFull (
    input clk_in, 
	 output reg clk_out
);
    reg [25:0] counter_clk = 0; 
	 
    always @(posedge clk_in) begin
        if (counter_clk == 20000000 - 1) begin  
            counter_clk <= 0;
            clk_out <= ~clk_out; 
        end else begin
            counter_clk <= counter_clk + 1;
        end
    end

endmodule


module FreqOPENDOOR (
    input clk_in,  
    output reg clk_out 
);

    reg [25:0] counter_clk = 0;

    always @(posedge clk_in) begin
        if (counter_clk == 10000000 - 1) begin 
            counter_clk <= 0;
            clk_out <= ~clk_out;  
        end else begin
            counter_clk <= counter_clk + 1;
        end
    end


endmodule


module FSM(
    input Entry_sensor,
    input Exit_sensor,
    input CLK,
    input RST,
    input [1:0] Out_Location, // Shows which car wants to leave parking
    output reg FULL,
    output reg DOOR_OPEN,
    output reg [2:0] Capacity,
    output reg [2:0] Best_Location,
    output reg [3:0] present_state
);

// State Encoding (Moore FSM with 16 states)
parameter S0  = 4'b0000, S1  = 4'b0001, S2  = 4'b0010, S3  = 4'b0011,
          S4  = 4'b0100, S5  = 4'b0101, S6  = 4'b0110, S7  = 4'b0111,
          S8  = 4'b1000, S9  = 4'b1001, S10 = 4'b1010, S11 = 4'b1011,
          S12 = 4'b1100, S13 = 4'b1101, S14 = 4'b1110, S15 = 4'b1111;



// Outputs depend only on the state (Moore FSM)
always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        // Reset state and outputs
        present_state <= S0;
        FULL <= 1'b0;
        DOOR_OPEN <= 1'b0;
        Capacity <= 3'b100; // Maximum 4 slots
        Best_Location <= 3'b000; // Default to Slot 0
    end else begin
        // State transition
        // Outputs based on the current state
        case (present_state)
            S0: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S1;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b011;
						  Best_Location <= 3'b001; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b100; Best_Location <= 3'b000; end
						default: begin
							present_state <= S0;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b100;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S0;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b100;
						  Best_Location <= 3'b000; 
					 end
            end
            S1: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S3;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b010; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b001; end
							2'b11: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b001; end
						default: begin
							present_state <= S1;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b011;
							Best_Location <= 3'b001;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S1;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b011;
						  Best_Location <= 3'b001; 
					 end
            end
            S2: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S3;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b010; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
						default: begin
							present_state <= S2;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b011;
							Best_Location <= 3'b000;
            end
						endcase
						end
						else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S2;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b011;
						  Best_Location <= 3'b000; 
					 end
				end
            S3: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S7;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b011; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S3; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b010; end
							2'b11: begin present_state <= S3; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b010; end
						default: begin
							present_state <= S3;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b010;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S3;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b010; 
					 end
				end
            S4: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S5;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b001; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b100; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
						default: begin
							present_state <= S4;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b011;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S4;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b011;
						  Best_Location <= 3'b000; 
					 end
				end
            S5:begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S7;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b011; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S5; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b001; end
							2'b11: begin present_state <= S5; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b001; end
						default: begin
							present_state <= S5;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b001;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S5;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b001; 
					 end
				end
            S6: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S7;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b011; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S6; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S6; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
						default: begin
							present_state <= S6;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S6;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b000; 
					 end
				end
            S7: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S6; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S5; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S3; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b010; end
							2'b11: begin present_state <= S7; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b001; Best_Location <= 3'b011; end
						default: begin
							present_state <= S7;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b001;
							Best_Location <= 3'b011;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S7;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b011; 
					 end
				end
            S8: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S9;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b001; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S0; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b100; Best_Location <= 3'b000; end
						default: begin
							present_state <= S8;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b011;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S8;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b011;
						  Best_Location <= 3'b000; 
					 end
				end
            S9: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S11;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b010; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S9; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S9; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b11: begin present_state <= S1; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b001; end
						default: begin
							present_state <= S9;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b001;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S9;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b001; 
					 end
				end
            S10: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S11;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b010; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S10; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S10; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S2; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
						default: begin
							present_state <= S10;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S10;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b000; 
					 end
				end
            S11: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S10; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S9; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S11; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b001; Best_Location <= 3'b010; end
							2'b11: begin present_state <= S3; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b010; end
						default: begin
							present_state <= S11;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b001;
							Best_Location <= 3'b010;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S11;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b010; 
					 end
				end
            S12: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S13;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b001; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S12; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S12; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S8; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S4; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b011; Best_Location <= 3'b000; end
						default: begin
							present_state <= S12;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b010;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S12;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b010;
						  Best_Location <= 3'b000; 
					 end
				end
            S13: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S12; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S13; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b001; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S9; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b001; end
							2'b11: begin present_state <= S5; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b001; end
						default: begin
							present_state <= S13;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b001;
							Best_Location <= 3'b001;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S13;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b001; 
					 end
				end
            S14: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 0;
						  DOOR_OPEN <= 1;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S14; FULL <= 0; DOOR_OPEN <= 0; Capacity <= 3'b001; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S12; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b001; Best_Location <= 3'b000; end
							2'b10: begin present_state <= S10; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b000; end
							2'b11: begin present_state <= S6; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b010; Best_Location <= 3'b000; end
						default: begin
							present_state <= S14;
						   FULL <= 0;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b001;
							Best_Location <= 3'b000;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S14;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b001;
						  Best_Location <= 3'b000; 
					 end
				end
            S15: begin
                if (Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 1;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
					 else if (!Entry_sensor && Exit_sensor)begin
						case (Out_Location)
							2'b00: begin present_state <= S14; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b001; Best_Location <= 3'b000; end
							2'b01: begin present_state <= S13; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b001; Best_Location <= 3'b001; end
							2'b10: begin present_state <= S11; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b001; Best_Location <= 3'b010; end
							2'b11: begin present_state <= S7; FULL <= 0; DOOR_OPEN <= 1; Capacity <= 3'b001; Best_Location <= 3'b011; end
						default: begin
							present_state <= S15;
						   FULL <= 1;
					  	   DOOR_OPEN <= 0;
							Capacity <= 3'b000;
							Best_Location <= 3'b111;
            end
						endcase
					 end
					 else if (!Entry_sensor && !Exit_sensor)begin
						  present_state <= S15;
						  FULL <= 0;
						  DOOR_OPEN <= 0;
						  Capacity <= 3'b000;
						  Best_Location <= 3'b111; 
					 end
				end
            default: begin
				    present_state <= S0;
                FULL <= 0;
                DOOR_OPEN <= 0;
                Capacity <= 3'b100;
                Best_Location <= 3'b000;
            end
        endcase
		 end 
    end
endmodule


module LED_Blink (
    input opendoor,
    input full,
    input clk,   
    input rst,       
    output reg led_open,	 
    output reg led_full
);

    reg enableOpen, enableFull;      
    reg [4:0] counterOpen, counterFull;

    always @(posedge clk or negedge rst) begin
        if (rst == 0) begin
            counterOpen <= 0;
				counterFull <= 0;
            led_open <= 0; 
            led_full <= 0;
            enableOpen <= 0; 
				enableFull <= 0;
        end else begin
            if (opendoor && !full && enableOpen == 0) begin
                enableOpen <= 1;  
                counterOpen <= 0; 
            end

            if (enableOpen) begin
                if (counterOpen < 20) begin
                    led_open <= ~led_open; 
                    counterOpen <= counterOpen + 1;
                end else begin
                    enableOpen <= 0;  
                    led_open <= 0; 
                end
            end
            else if (full && !opendoor && enableFull == 0) begin
                enableFull <= 1;  
                counterFull <= 0; 
            end

            if (enableFull) begin
                if (counterFull < 5) begin
                    led_full <= ~led_full; 
                    counterFull <= counterFull + 1;
                end else begin
                    enableFull <= 0;  
                    led_full <= 0;
                end
            end
        end
    end

endmodule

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


module parking_display(
        input clk,
        input reset,
        input [2:0] capacity,
        input [2:0] best_slot,
        output [7:0] seg,
        output [3:0] digit
    );
    reg [2:0] display1;
    reg [2:0] display2;
    reg [2:0] display3;
    reg [2:0] display4;
    wire clkO;
    
    // Freq_Divider 
    Freq_Divider_Mux  f(
        .clk_in(clk),
        .clk_out(clkO)
    );
    
    always @(posedge clkO or negedge reset) begin
        if (reset == 0) begin
             display1 <= 3'b111;
             display2 <= 3'b000;
             display3 <= 3'b000;
             display4 <= 3'b111;
        end else begin
            display1 <= 3'b000;
            display2 <= capacity;
            
            if (capacity == 3'd0) begin
                display1 <= 3'b111;
                display2 <= 3'b000;
                display3 <= 3'b000;
                display4 <= 3'b111;
            end else begin
                display3 <= 3'b000;
                display4 <= best_slot;
            end
        end
    end
    
    displaySeg d1(
        .display1(display1),
        .display2(display2),
        .display3(display3),
        .display4(display4),
        .clk(clkO),
        .reset(reset),
        .seg(seg),
        .digit(digit)
    );

endmodule

/*
NET "RST" LOC = P161;
NET "CLK" LOC = P184;

NET "Entry_sensor" LOC = P189;
NET "Exit_sensor" LOC = P185;
NET "Out_Location[0]" LOC = P183;
NET "Out_Location[1]" LOC = P182;

NET "LED_open" LOC = P71;
NET "LED_full" LOC = P68;

NET "LED0" LOC = P42;
NET "LED1" LOC = P43;
NET "LED2" LOC = P44;
NET "LED3" LOC = P45;

NET "seg[0]" LOC = P10;
NET "seg[1]" LOC = P7;
NET "seg[2]" LOC = P11;
NET "seg[3]" LOC = P5;
NET "seg[4]" LOC = P4;
NET "seg[5]" LOC = P12;
NET "seg[6]" LOC = P9;
NET "seg[7]" LOC = P3;

NET "digit[0]" LOC = P15;
NET "digit[1]" LOC = P20;
NET "digit[2]" LOC = P19;
NET "digit[3]" LOC = P18;
*/
