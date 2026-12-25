// Behavioural stand-in for the course SRAM macros, for lint and RTL simulation only.
// Written from the port list: synchronous, active-low CEN/WEN/OEN, write-through read.
// It has no timing checks and is not the foundry model.

module RA1SH_256_16 (
    output [15:0] Q,
    input  CLK, CEN, WEN,
    input  [7:0] A,
    input  [15:0] D,
    input  OEN
);
    reg [15:0] mem [0:255];
    reg [15:0] q;
    assign Q = OEN ? {16{1'bz}} : q;
    always @(posedge CLK) if (!CEN) begin
        if (!WEN) mem[A] <= D;
        q <= WEN ? mem[A] : D;
    end
endmodule
