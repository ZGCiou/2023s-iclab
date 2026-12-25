// Behavioural stand-in for the course SRAM macros, for lint and RTL simulation only.
// Written from the port list: synchronous, active-low CEN/WEN/OEN, write-through read.
// It has no timing checks and is not the foundry model.

module RA1SH (
    output [19:0] Q,
    input  CLK, CEN, WEN,
    input  [9:0] A,
    input  [19:0] D,
    input  OEN
);
    reg [19:0] mem [0:1023];
    reg [19:0] q;
    assign Q = OEN ? {20{1'bz}} : q;
    always @(posedge CLK) if (!CEN) begin
        if (!WEN) mem[A] <= D;
        q <= WEN ? mem[A] : D;
    end
endmodule

module RA1SH_256_32 (
    output [31:0] Q,
    input  CLK, CEN, WEN,
    input  [7:0] A,
    input  [31:0] D,
    input  OEN
);
    reg [31:0] mem [0:255];
    reg [31:0] q;
    assign Q = OEN ? {32{1'bz}} : q;
    always @(posedge CLK) if (!CEN) begin
        if (!WEN) mem[A] <= D;
        q <= WEN ? mem[A] : D;
    end
endmodule
