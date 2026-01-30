`timescale 1ns/1ps

module tb;
    parameter WIDTH = 8;
    logic [WIDTH-1:0] bin;
    logic [WIDTH-1:0] gray;


    b2g #(WIDTH) dut_b2g (
        .bin (bin),
        .gray(gray)
    ); 

    // g2b #(WIDTH) dut_g2b (
    //     .gray(gray),
    //     .bin (bin)
    // );


    function automatic logic [WIDTH-1:0] gray2bin_ref (
        input logic [WIDTH-1:0] gray
        );
        logic [WIDTH-1:0] bin_ref;
        begin
            bin_ref[WIDTH-1] = gray[WIDTH-1];
            for (int i = WIDTH-2; i >= 0; i--)
                bin_ref[i] = bin_ref[i+1] ^ gray[i];
            return bin_ref;
        end
    endfunction

    initial begin
        for(int i=0 ; i<16 ; i++) begin
            bin = 8'b0000_0000 + i;
            #5;
            if(bin == gray2bin_ref (gray))
                $display("Data Match");
            #5;
        end
    end


    initial begin
        $monitor("Time = %t | bin = %b | gray = %b", $time, bin, gray);
    end

endmodule

