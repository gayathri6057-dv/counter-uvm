class counter_coverage extends uvm_component;
  `uvm_component_utils(counter_coverage)
  
  uvm_analysis_imp #(counter_seq_item,counter_coverage) imp;
  
covergroup counter_cg with function sample(
  logic enable,
  logic rst_n,
  logic [3:0] count
);

  option.per_instance = 1;

  cp_enable: coverpoint enable {
    bins disabled = {0};
    bins enabled  = {1};
  }

  cp_reset: coverpoint rst_n {
    bins asserted = {0};
    bins released = {1};
  }

  cp_count: coverpoint count iff (rst_n == 1'b1) {
    bins values[] = {[0:15]};
    bins wrap =(15=>0);
  }

endgroup
  
  function new(string name="counter_coverage",uvm_component parent=null);
    super.new(name,parent);
    imp=new("imp",this);
    counter_cg = new();
  endfunction
  
  function void write(counter_seq_item tr);
    counter_cg.sample(tr.enable,tr.rst_n,tr.count);
  `uvm_info("COV_RECEIVED",
    $sformatf("rst_n=%b enable=%b count=%0d",
              tr.rst_n, tr.enable, tr.count),
    UVM_MEDIUM)
 endfunction
  

  function void report_phase(uvm_phase phase);
  super.report_phase(phase);

  `uvm_info("COVERAGE",
    $sformatf("Enable coverage = %0.2f%%",
              counter_cg.cp_enable.get_inst_coverage()),
    UVM_LOW)

  `uvm_info("COVERAGE",
    $sformatf("Reset coverage = %0.2f%%",
              counter_cg.cp_reset.get_inst_coverage()),
    UVM_LOW)

  `uvm_info("COVERAGE",
    $sformatf("Count coverage = %0.2f%%",
              counter_cg.cp_count.get_inst_coverage()),
    UVM_LOW)

 endfunction
endclass

    
  
  