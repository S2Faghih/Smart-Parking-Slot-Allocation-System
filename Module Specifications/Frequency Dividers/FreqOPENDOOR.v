`timescale 1ps/1ps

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
