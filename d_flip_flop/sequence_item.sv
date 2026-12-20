class d_sequence_item extends uvm_sequence_item;
  rand bit rst;
  rand bit din;
  bit dout;
  
  `uvm_object_utils_begin(d_sequence_item)
  `uvm_field_int(rst,UVM_ALL_ON)
  `uvm_field_int(din,UVM_ALL_ON)
  `uvm_field_int(dout,UVM_ALL_ON)
  `uvm_object_utils_end
  
  function new(string name="d_sequence_item");
    super.new(name);
  endfunction
  
endclass
