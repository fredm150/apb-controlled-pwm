module apb_slave (
    // Peripheral Signals
    input logic PCLK,
    input logic PRESETn,

    // input signals
    input logic [31:0]  PADDR,
    input logic PWRITE,
    input logic PSEL,
    input logic PENABLE,
    input logic [31:0] PRDATA,
    input logic [31:0] PWDATA,

    // output signals
    output logic PREADY,

    // these three go into the pwm 
    output logic enable,
    output logic [7:0] duty,
    ouput logic [7:0] period
);

    // instantiate registers ; RAM[0x00] :  ctrl/enable , RAM[0x04] : duty, RAM[0x08] : period

    logic [31:0] RAM [0:2];         // this basically means 3 registers in memeory space each of width 32 bits
    
    // read state logic 
    always_comb begin
        // read from the address in RAM
        PRDATA = RAM[PADDR];
    end

    // write state logic
    always_ff @(posedge PCLK) begin
        if (!PRESETn) begin

        // reset the registers
            RAM[0] <= 0;
            RAM[1] <= 0;
            RAM[2] <= 0;
        end 
        else if (PSEL && PENABLE && PWRITE) begin

            // write to RAM at address PADDR
            RAM[PADDR] <= PWDATA;
        end
    end



endmodule