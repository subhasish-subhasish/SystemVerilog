

class Generator;

    rand bit [7:0] addr;
    rand bit [7:0] data;
    rand bit       wr_en;

    constraint addr_c { addr inside {[0:255]}; }  
    constraint data_c { data inside {[0:255]}; }
    constraint wr_en_c { wr_en inside {[0:1]}; }

    task gen();
        if (!this.randomize()) begin
            $display("Randomization failed");
        end
    endtask

    task display();
        $display("Address: %0d, Data: %0d, Write Enable: %0b", addr, data, wr_en);
    endtask

endclass


module tb;

    initial begin
        Generator gen_obj;
        gen_obj = new();

        // Generate and display 5 random configurations
        repeat (5) begin
            gen_obj.gen();
            gen_obj.display();
        end
    end
endmodule