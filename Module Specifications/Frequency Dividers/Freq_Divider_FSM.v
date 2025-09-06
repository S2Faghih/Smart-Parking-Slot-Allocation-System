//this is a frequency divider to slow the clock cycle in one second:

`timescale 1ps/1ps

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
