`timescale 1ns / 1ps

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
