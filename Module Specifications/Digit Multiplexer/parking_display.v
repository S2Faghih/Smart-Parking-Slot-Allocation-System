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
