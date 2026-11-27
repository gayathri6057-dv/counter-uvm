class counter_seq_item extends uvm_sequence_item;
  rand logic rst_n;
  rand logic enable;
  logic [3:0]count;
  `uvm_object_utils_begin(counter_seq_item)
  `uvm_field_int(rst_n,UVM_ALL_ON)
  `uvm_field_int(enable,UVM_ALL_ON)
  `uvm_field_int(count,UVM_ALL_ON)
  `uvm_object_utils_end
  
  function new(string name ="counter_seq_item");
    super.new(name);
  endfunction
  
endclass
