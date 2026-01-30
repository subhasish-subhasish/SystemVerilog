

class base;
  rand a[3:0];
  rand b[3:0];
  rand c[3:0];
  
  
  task gen;
    assert(a.randomize())      
    else $display("Randomization Failed");    
  endtask
  
  task print;
    $display("a=%0d b=%0d c=%0d", a, b, c);
  endtask

endmodule


module tb;

  initial begin
    base b1;
    b1 = new();

    repeat(5) begin
      b1.gen();
      b1.print();
    end

endmodule