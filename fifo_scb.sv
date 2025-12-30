class fifo_scb;
	fifo_tx tx;
  bit[WIDTH-1:0]mem[$];
  bit[WIDTH-1:0]actual_output ,expected_output;
	function new();
	endfunction
	task run();
      forever begin
		$display("inside scoreboard");
        fifo_common::mon2scb.get(tx);
       //reference logic 
        if(tx.wr_en==1)begin
        mem.push_back(tx.wdata);
        end
        else begin
          if(tx.rd_en==1 )begin
            if(mem.size()>0)begin
            actual_output=tx.rdata;
            expected_output=mem.pop_front();
          end
          end
        //checker
        if(expected_output==actual_output)begin
          fifo_common::num_matches++;
        end
        else begin
         fifo_common::num_mismatches++;
        end
    end
end
	endtask
endclass
