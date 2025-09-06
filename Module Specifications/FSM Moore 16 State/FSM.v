`timescale 1ns / 1ps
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
