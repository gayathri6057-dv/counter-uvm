class counter_driver extends uvm_driver #(counter_seq_item);
  virtual counter_intf vif;
  
  `uvm_component_utils(counter_driver)
  
  function new(string name="counter_driver",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual counter_intf)::get(this,"","vif",vif))
      `uvm_fatal("NO_VIF","no virtual interface set for counter driver");
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
    seq_item_port.get_next_item(req);
      @(vif.dri_cb);
    vif.dri_cb.rst_n<=req.rst_n;
    vif.dri_cb.enable<=req.enable;
      seq_item_port.item_done(); end
  endtask
  
endclass
