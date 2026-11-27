class counter_wrap_sequence extends counter_sequence;
  `uvm_object_utils(counter_wrap_sequence)
  //counter_seq_item tr;
  function new(string name="counter_wrap_sequence");
    super.new(name);
  endfunction
  
  task body();
    tr=counter_seq_item::type_id::create("tr");
    wait_for_grant();
    tr.rst_n=1'b0;
    tr.enable=1'b0;
    send_request(tr);
    wait_for_item_done();
    
    repeat(16) begin
      tr=counter_seq_item::type_id::create("tr");
      wait_for_grant();
      tr.rst_n=1'b1;
      tr.enable=1'b1;
      send_request(tr);
      wait_for_item_done();
    end
  endtask
endclass

    