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
