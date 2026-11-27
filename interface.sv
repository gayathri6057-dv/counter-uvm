interface counter_intf(input bit clk);
  logic rst_n;
  logic enable;
  logic [3:0]count;
  
  clocking dri_cb@(posedge clk);
    default input #1 output #1;
    output rst_n;
    output enable;
    input count;
  endclocking
  
  clocking mon_cb@(posedge clk);
    default input #1 output #1;
    input rst_n;
    input enable;
    input count;
  endclocking
  
  modport dri_mp(clocking dri_cb,input clk);
  modport mon_mp(clocking mon_cb,input clk);
endinterface
    