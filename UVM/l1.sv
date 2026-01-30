// Code your testbench here

`timescale 1ns/1ps
// or browse Examples
`include "uvm_macros.svh" 
import uvm_pkg::*;

class mem_seq_item extends uvm_sequence_item;
  rand bit[3:0] addr;
  rand bit wr_en;
  rand bit rd_en;
  
  //payload 
  rand bit[7:0] wdata;
  
  //analysis information
  bit [7:0] rdata;
  
  //utility mcaros
  `uvm_object_utils_begin(mem_seq_item)
  	`uvm_field_int(addr,UVM_ALL_ON)
  	`uvm_field_int(wr_en,UVM_ALL_ON)
  	`uvm_field_int(rd_en,UVM_ALL_ON)
  `uvm_object_utils_end
  
  
  function new(string name = "mem_seq_item");
    super.new(name);
  endfunction
  
  
  constraint wr_rd_c { wr_en != rd_en; }

  
endclass


module tb;
  mem_seq_item seq_item;
  
  initial begin 
    seq_item = mem_seq_item::type_id::create();    
    assert(seq_item.randomize()) else $error("Randomization failed ") ;    
    seq_item.print();
  end  
endmodule