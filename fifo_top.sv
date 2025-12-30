module fifo_top;
  parameter WIDTH=8;
parameter DEPTH=8;
parameter PTR_WIDTH=$clog2(DEPTH);

  reg clk,rst; 
  fifo_env env; 
  fifo_intf pif (.clk_i(clk),.rst_i(rst));
  fifo #(.WIDTH(WIDTH),.DEPTH(DEPTH),.PTR_WIDTH(PTR_WIDTH))  dut( .clk_i(pif.clk_i),
                                                                          .rst_i(pif.rst_i),
                                                                          .wr_en_i(pif.wr_en_i),
                                                                          .rd_en_i(pif.rd_en_i),
                                                                          .wdata_i(pif.wdata_i),
                                                                          .rdata_o(pif.rdata_o),
                                                                          .full_o(pif.full_o),
                                                                          .empty_o(pif.empty_o),
                                                                          .overflow_o(pif.overflow_o),
                                                                          .underflow_o(pif.underflow_o));


	always #5 clk=~clk;
initial begin
	clk=0;
	rst=1;
  repeat(2)@(posedge clk);
	rst=0;
	env=new();
	env.run();
  	$display("environment got created \n environment run task getting call");

end
initial begin
	if($value$plusargs("testcase=%0s",fifo_common::testcase))
		$display("testcase=%0s",fifo_common::testcase);
	else
   
		$display("testcase is not fetched");
end
initial begin
	$dumpfile("dump.vcd");
	$dumpvars;
  #1500;
  if(fifo_common::num_matches!=fifo_common::count && fifo_common::num_mismatches!=0)begin
    $display("testcase failed num_matches=%0d num_mismatches=%0d",fifo_common::num_matches,fifo_common::num_mismatches);
  end
    else begin
      $display("testcase passed num_matches=%0d num_mismatches=%0d",fifo_common::num_matches,fifo_common::num_mismatches);
    end
  #10;
  rst=1;
  #1;
  rst=0;
 // $display("%f",$get_coverage);
  //$stop;
 #1;$finish();
    
end
endmodule
