class fifo_env;
	fifo_agent agent;
	fifo_scb scb;
	function new();

		agent=new();
		scb=new();
           endfunction

		task run();
			$display("inside environment");
			fork 
				agent.run();
				scb.run();
			join
		endtask

endclass
