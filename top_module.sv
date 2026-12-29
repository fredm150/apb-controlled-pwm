
module top_module (
    // All APB Signals
    input logic PCLK,
    input logic PRESETn,

    // input signals
    input logic [7:0]  PADDR,
    input logic PWRITE,
    input logic PSEL,
    input logic PENABLE,
    input logic [31:0] PWDATA,

    // output signals
    output logic PREADY,
    output logic [31:0] PRDATA,
    output logic PSLVERR,

   
    
    // pwm output signal
    output logic pwm_o
);

     // // these three go into the pwm 
    logic enable;
    logic [7:0] duty;
    logic [7:0] period;

    // instantiate PWM 
    pulse_width pwm_main (
        .clk (PCLK),
        .rst_n (PRESETn),
        .enable (enable),
        .duty (duty),
        .period (period),
        .pwm_o (pwm_o)

    );

    // instantiate APB slave
    apb_slave apb_main (
        .PCLK (PCLK),
        .PRESETn (PRESETn),
        .PADDR (PADDR),
        .PWRITE (PWRITE),
        .PSEL (PSEL),
        .PENABLE (PENABLE),
        .PWDATA (PWDATA),
        .PREADY (PREADY),
        .PRDATA (PRDATA),
        .PSLVERR (PSLVERR),
        .enable (enable),
        .duty (duty),
        .period (period)
    );

endmodule
