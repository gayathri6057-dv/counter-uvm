class counter_monitor extends uvm_monitor;
  virtual counter_intf vif;
  `uvm_component_utils(counter_monitor)
  counter_seq_item tr;
  uvm_analysis_port #(counter_seq_item) mp;
  function new(string name="counter_monitor",uvm_component parent=null);
    super.new(name,parent);
    mp=new("mp",this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual counter_intf)::get(this,"","vif",vif))
      `uvm_fatal("NO VIF","no virtual interface set for monitor");
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      tr=new();
      @(vif.mon_cb);
      tr.rst_n=vif.mon_cb.rst_n;
      tr.enable=vif.mon_cb.enable;
      tr.count=vif.mon_cb.count;
      mp.write(tr);
    end
  endtask
endclass
