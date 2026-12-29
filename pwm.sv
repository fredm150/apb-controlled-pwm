`timescale 1ns / 1ps

module pulse_width (
    input logic clk,
    input logic rst_n,
    input logic enable,
    input logic [7:0] duty,
    input logic [7:0] period,
    output logic pwm_o
);

    // internal counter
    logic [7:0] count;
    always_ff @(posedge clk ) begin
        if (!rst_n) begin
            count <=  8'b0;
        end

        // set to zero if its disabled
        else if (!enable) begin
            count <=  8'b0;
        end 

        // wrap around to zero when the count is equal to period        
        else if (count == period - 1) begin
            count <= 8'b0;
        end
        else begin
            count <= count + 1;
        end

    end

   

    // when is pwm_o high and when is it low?
   assign pwm_o = enable && (count < duty);  

endmodule
