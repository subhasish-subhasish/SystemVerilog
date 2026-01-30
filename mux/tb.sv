`timescale 1ns/1ps

module tb;
    logic [7:0] data_in;
    logic [2:0] sel;
    logic       data_out;

    mux dut (
        .data_in (data_in),
        .sel     (sel),
        .data_out(data_out)
    );

    initial begin
        data_in = 8'b1010_1101; // mixed pattern

        for (int i = 0; i < 8; i++) begin
            sel = i;
            #5;

            if (data_out !== data_in[i]) begin
                $error("FAIL @ %0t : sel=%0d expected=%b got=%b", $time, i, data_in[i], data_out);
            end else begin
                $display("PASS @ %0t : sel=%0d data_out=%b", $time, i, data_out);
            end
        end

        $finish;
    end

endmodule
