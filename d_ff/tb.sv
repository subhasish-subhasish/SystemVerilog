`timescale 1ns/1ps

module tb;

    logic din,clk,rst;
    logic dout;

    dff dut(.din(din),.clk(clk),.rst(rst),.dout(dout));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1;
        #10;
        rst = 0;
        #10;
        din = 1;
        #10;
        din = 0;
        #10;
        din = 1;
        #10;
        din = 0;
        #10;
        $finish;
    end

    initial begin
        $monitor("At time %0t: Din = %b, Dout = %b", $time, din, dout);
    end
endmodule