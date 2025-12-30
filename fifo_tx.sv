class fifo_tx;
	//clk,rst,valid,ready,wr_rd,wdata,rdata,address
	//clk,rst->these are continuous signals,so we cant able to bring here
	//valid,ready->handshaking signals,not all class need this,we wont write
	//here
	//wr_rd,address,wdata,rdata->we will all 4 variable in our trx class.
	


rand bit wr_en;
rand bit rd_en;

rand bit [WIDTH-1:0] wdata;
bit [WIDTH-1:0]rdata;
bit full,empty,overflow,underflow;




function void print(string name="MEM TX");
$display("######### printing tx from %0s ########",name);
$display("#######################################");
$display("\ttime:\ttransaction type:\t\t %0s",wr_en?"WRITE":"IGNORE");
$display("\ttime:\ttransaction type:\t\t %0s",rd_en?"READ":"IGNORE");
  $display("wdata=%0d",wdata);
  $display("rdata=%0d",rdata);
$display("full=%b",full);
$display("empty=%b",empty);
$display("overflow=%b",overflow);
$display("underflow=%b",underflow);
endfunction
endclass
