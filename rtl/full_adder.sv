`timescale 1ns/1ps

module full_adder (
    input  logic a,
    input  logic b,
    input  logic cin,
    output logic sum,
    output logic cout
);

    // TODO: Implement the 1-bit full adder logic
    assign {cout, sum}  = a + b + cin;

endmodule
