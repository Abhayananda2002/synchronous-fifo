class fifo_agent;
	fifo_gen gen;
	fifo_bfm bfm;
	fifo_cov cov;
	fifo_mon mon;
	function new();
		gen=new();
		bfm=new();
		cov=new();
		mon=new();
	endfunction
	task run();
		$display("inside agent");
		fork
			gen.run();
			bfm.run();
			cov.run();
			mon.run();

		join

	endtask
endclass
