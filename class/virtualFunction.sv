

class Base;
    virtual function void display();
        $display("Base class display function");
    endfunction
    function void show();
        $display("Base class show function");
    endfunction
endclass


class Derived extends Base;
    // Overriding the virtual function
    virtual function void display();
        $display("Derived class display function");
    endfunction
    // Hiding the non-virtual function
    function void show();
        $display("Derived class show function");
    endfunction

endclass


module tb;

    initial begin

        Base base_obj,base_ref;
        Derived derived_obj,derived_ref;

        base_obj = new();
        derived_obj = new();

        base_ref = base_obj;
        base_ref.display();
        base_ref.show();    

        base_ref = derived_obj;
        base_ref.display(); 
        base_ref.show();    

        derived_ref = derived_obj;
        derived_ref.display(); 
        derived_ref.show();

    end
endmodule

