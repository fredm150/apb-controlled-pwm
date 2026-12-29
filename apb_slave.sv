
module apb_slave (
    // Peripheral Signals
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

    // these three go into the pwm 
    output logic enable,
    output logic [7:0] duty,
    output logic [7:0] period
);

    // instantiate registers ; RAM[0x00]  = ctrl/enable , duty = RAM[0x04], period  = RAM [0x08]

    logic ctrl_reg;         // this basically means 3 registers in memeory space each of width 32 bits
    logic [7:0] duty_reg;
    logic [7:0] period_reg;

    // get a value for PREADY
    assign PREADY = 1;

    // assign PSLVERR to sero for now
    assign PSLVERR = 0;
    
    // read from the addresses logic (still trying to undeerstand what Im doing here)
    always_comb begin
        case (PADDR)
            8'h00: PRDATA = ctrl_reg ;
            8'h04: PRDATA = period_reg;
            8'h08: PRDATA = duty_reg ; 
            default: PRDATA = 8'h00;
        endcase        
    end

    // write state logic
    always_ff @(posedge PCLK) begin
        if (!PRESETn) begin

        // reset the registers
            ctrl_reg <= 0;
            duty_reg <= 0;
            period_reg <= 8'hFF;
        end 
        else if (PSEL && PENABLE && PWRITE) begin
            case (PADDR)
                8'h00: ctrl_reg <= PWDATA[0];
                8'h04: period_reg <= PWDATA[7:0];
                8'h08: duty_reg <= PWDATA[7:0]; 
                default: ;
            endcase
        end
    end

    // assign statements
    assign enable = ctrl_reg;

    assign duty = duty_reg;
    
    assign period  = period_reg;


endmodule
