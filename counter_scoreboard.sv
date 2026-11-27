class counter_scoreboard extends uvm_scoreboard ;
  `uvm_component_utils(counter_scoreboard)
  logic [3:0] expected_count;
  bit         expected_valid = 0;
  counter_seq_item tr;
  uvm_analysis_imp #(counter_seq_item,counter_scoreboard) imp;
  
  function new(string name="counter_scoreboard",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    imp=new("imp",this);
  endfunction
  
  function void write(counter_seq_item tr);
  // Asynchronous reset clears count before the sampled clock edge.
  if (tr.rst_n === 1'b0) begin
    expected_count = 4'd0;
    expected_valid = 1;
  end

  // Wait until reset establishes a known starting value.
  if (!expected_valid)
    return;

  // Compare the count sampled BEFORE this rising edge.
  if (tr.count !== expected_count) begin
    `uvm_error("COUNT_MISMATCH",
      $sformatf("Expected=%0d Actual=%0d rst_n=%b enable=%b",
                expected_count, tr.count, tr.rst_n, tr.enable))
  end
  else begin
    `uvm_info("COUNT_MATCH",
      $sformatf("Expected=%0d Actual=%0d",
                expected_count, tr.count),
      UVM_MEDIUM)
  end

  // Predict the result of this rising edge for the next sample.
  if (tr.rst_n === 1'b0)
    expected_count = 4'd0;
  else if (tr.enable === 1'b1)
    expected_count = expected_count + 4'd1;

endfunction
  
endclass

  
  