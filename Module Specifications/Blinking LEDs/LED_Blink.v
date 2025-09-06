`timescale 1ps/1ps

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
