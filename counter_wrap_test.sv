class counter_wrap_test extends counter_test;
  `uvm_component_utils(counter_wrap_test)
 // counter_wrap_seq wrap_seq;
  function new(string name="counter_wrap_test",uvm_component parent=null);
  super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    set_type_override_by_type(counter_sequence::get_type(),counter_wrap_sequence::get_type());
    super.build_phase(phase);
  endfunction
  
endclass
