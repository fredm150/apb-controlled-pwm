module apb_slave (
    // Peripheral Signals
    input logic PCLK,
    input logic PRESETn,

    // input signals
    input logic [31:0]  PADDR,
    input logic PWRITE,
    input logic PSEL,
    input logic PENABLE,
    input logic [31:0] PWDATA,

    // output signals
    output logic PREADY,

    output logic ENABLE,
    output logic [7:0] DUTY,
    ouput logic [7:0] PERIOD
);

    // instantiate registers ; RAM[0] :  ctrl/enable , RAM[1] : duty, RAM[2] : period

    logic [31:0] RAM [0:2];         // this basically means 3 registers in memeory space each of width 32 bits
    
    // read state logic 
    always_comb begin
        RAM[PADDR] = PRDATA;
    end

    // write state logic
    always_ff @(posedge clk) begin
        if (PRESETn) begin
            PWDATA <= 0;
            PWRITE <= 0;
            PENABLE <= 0;
            PSEL <= 0;
        end 
        else if (PSEL & PENABLE & PWRITE) begin
            PWDATA <= RAM[PADDR];
        end
    end



endmodule