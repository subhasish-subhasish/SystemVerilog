`timescale 1ns/1ps

module dff(
    input logic din,clk,rst,
    output logic dout
);

    always_ff @(posedge clk) begin
        if(rst)begin
            dout <= 0;
        end
        else begin 
            dout <= din;
        end
    end

endmodule