parameter WIDTH=8;
parameter DEPTH=8;
parameter PTR_WIDTH=$clog2(DEPTH);

class fifo_common;
	static string testcase;
  static mailbox gen2bfm=new();
  static mailbox mon2cov=new();
  static mailbox mon2scb=new();
	static int count=0;
  static int num_matches;
  static int num_mismatches;
endclass

