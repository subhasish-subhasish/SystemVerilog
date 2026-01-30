`timescale 1ns/1ps

module mux(
    input logic [7:0] data_in,
    input logic [2:0] sel,
    output logic data_out
);
    always_comb begin
        case(sel)
            3'b000: data_out = data_in[0];
            3'b001: data_out = data_in[1];
            3'b010: data_out = data_in[2];
            3'b011: data_out = data_in[3];
            3'b100: data_out = data_in[4];
            3'b101: data_out = data_in[5];
            3'b110: data_out = data_in[6];
            3'b111: data_out = data_in[7];
        endcase
    end
endmodule




