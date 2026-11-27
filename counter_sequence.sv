class counter_sequence extends uvm_sequence#(counter_seq_item);
  `uvm_object_utils(counter_sequence)
  counter_seq_item tr;
  
  function new(string name="counter_sequence");
    super.new(name);
  endfunction
  
  task body();
    tr=counter_seq_item::type_id::create("tr");
    wait_for_grant();
    tr.rst_n=1'b0;
    tr.enable=1'b0;
    send_request(tr);
    wait_for_item_done();
    repeat(3) begin
      tr=counter_seq_item::type_id::create("tr");
      wait_for_grant();
      tr.rst_n=1'b1;
      tr.enable=1'b1;
      send_request(tr);
      wait_for_item_done();
    end
    repeat(2) begin
      tr=counter_seq_item::type_id::create("tr");
      wait_for_grant();
      tr.rst_n=1'b1;
      tr.enable=1'b0;
      send_request(tr);
      wait_for_item_done();
    end
    repeat(13) begin
      tr=counter_seq_item::type_id::create("tr");
      wait_for_grant();
      tr.rst_n=1'b1;
      tr.enable=1'b1;
      send_request(tr);
      wait_for_item_done();
    end
      
    
  endtask
endclass
