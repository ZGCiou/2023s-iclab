// Behavioural stand-in for the course SRAM macros, for lint and RTL simulation only.
// Written from the port list: synchronous, active-low CEN/WEN/OEN, write-through read.
// It has no timing checks and is not the foundry model.

module RA1SH (
    output [127:0] Q,
    input  CLK, CEN, WEN,
    input  [8:0] A,
    input  [127:0] D,
    input  OEN
);
    reg [127:0] mem [0:511];
    reg [127:0] q;
    assign Q = OEN ? {128{1'bz}} : q;
    always @(posedge CLK) if (!CEN) begin
        if (!WEN) mem[A] <= D;
        q <= WEN ? mem[A] : D;
    end
endmodule

module RA1SH3 (
    output [19:0] Q,
    input  CLK, CEN, WEN,
    input  [7:0] A,
    input  [19:0] D,
    input  OEN
);
    reg [19:0] mem [0:255];
    reg [19:0] q;
    assign Q = OEN ? {20{1'bz}} : q;
    always @(posedge CLK) if (!CEN) begin
        if (!WEN) mem[A] <= D;
        q <= WEN ? mem[A] : D;
    end
endmodule
