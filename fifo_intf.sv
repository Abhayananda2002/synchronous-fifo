
interface fifo_intf(input clk_i,rst_i);
 bit wr_en_i;
 bit rd_en_i;
  bit [WIDTH-1:0] wdata_i;
  bit [WIDTH-1:0]rdata_o;
 bit full_o,empty_o,overflow_o,underflow_o;
  
  
  
   clocking bfm_cb @( posedge clk_i);
    default input #0 output #1;
    input rdata_o;
    input  full_o;
    input  empty_o;
    input  overflow_o;
    input  underflow_o;
    output  wr_en_i;
    output rd_en_i;
    output wdata_i;
  endclocking
  clocking mon_cb @( posedge clk_i);
    default input #1;
   input rdata_o;
    input  full_o;
    input  empty_o;
    input  overflow_o;
    input  underflow_o;
    input wr_en_i;
    input rd_en_i;
    input wdata_i;
  endclocking
  
  
  

endinterface
