class fifo_mon;
   fifo_tx tx;
  virtual fifo_intf vif;
	function new();
      vif=$root.fifo_top.pif;
	endfunction
	task run();
		$display("inside monitor");
               wait(vif.rst_i==0);

		forever begin
			$display("inside the the forever loop of monitor");
          @(vif.mon_cb);
           tx=new();
            tx.wr_en=vif.mon_cb.wr_en_i;
            tx.rd_en=vif.mon_cb.rd_en_i;

          if(tx.wr_en)begin
            tx.wdata=vif.mon_cb.wdata_i;
            tx.full=vif.mon_cb.full_o;
           tx.overflow=vif.mon_cb.overflow_o;
      
          end
     //     @(vif.mon_cb);
          if(tx.rd_en)begin
            tx.rdata=vif.mon_cb.rdata_o;
            tx.empty=vif.mon_cb.empty_o;
            tx.underflow=vif.mon_cb.underflow_o;
          end
            fifo_common::mon2cov.put(tx);
          fifo_common::mon2scb.put(tx);
          tx.print("MON");
            
        
          
        end
endtask
endclass
