`timescale 1ns/1ps



module adder(
    input logic [3:0] a,
    input logic [3:0] b,
    output logic [4:0] sum
);
    always_comb begin
        sum = a + b;
    end
endmodule

module addder_data(
    input logic  a,
    input logic  b,
    output logic sum,
    output logic carry
);
    assign sum = a ^ b;
    assign carry = a & b;
    assign sum = a + b;
endmodule


module half_adder_gate(
    input logic  a,
    input logic  b,
    output logic sum,
    output logic carry
);
    xor (sum, a, b);
    and (carry, a, b);

endmodule


module full_adder_gate(
    input logic  a,
    input logic  b,
    input logic  cin,
    output logic sum,
    output logic carry
);
    logic sum1, carry1, carry2;

    half_adder_gate ha1 (
        .a(a),
        .b(b),
        .sum(sum1),
        .carry(carry1)
    );

    half_adder_gate ha2 (
        .a(sum1),
        .b(cin),
        .sum(sum),
        .carry(carry2)
    );

    or (carry, carry1, carry2);

endmodule