class counter_agent extends uvm_agent;
  `uvm_component_utils(counter_agent)
  counter_sequencer seqr;
  counter_driver dri;
  counter_monitor mon;
  
  function new(string name="uvm_agent",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon=counter_monitor::type_id::create("mon",this);
    if(is_active==UVM_ACTIVE) begin
      seqr=counter_sequencer::type_id::create("seqr",this);
      dri=counter_driver::type_id::create("dri",this);
    end
  endfunction
  function void connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (is_active == UVM_ACTIVE) begin
    dri.seq_item_port.connect(seqr.seq_item_export);
  end
endfunction
  
endclass