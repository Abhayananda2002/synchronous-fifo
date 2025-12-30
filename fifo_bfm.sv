class fifo_bfm;
	fifo_tx tx;
  virtual fifo_intf vif;
	function new();
      vif=$root.fifo_top.pif;
	endfunction
  
	task run();
		 $display("inside bfm");
        wait(vif.rst_i==0);
		forever begin
		  $display("iniside forever loop of bfm");
          tx=new();
          fifo_common::gen2bfm.get(tx);
          drive_tx(tx);
          tx.print("BFM");
        end
	endtask
  
  task drive_tx(fifo_tx tx);
      $display("inside drive task of bfm");
      //vif.bfm_cb.wr_en_i<=tx.wr_en;
//       tx.full=vif.full_o;
//       tx.empty=vif.empty_o;
//       tx.overflow=vif.overflow_o;
//       tx.underflow=vif.underflow_o;
           @(vif.bfm_cb);      

            vif.bfm_cb.wr_en_i<=tx.wr_en;
            vif.bfm_cb.rd_en_i<=tx.rd_en;

      if(tx.wr_en)begin
        vif.bfm_cb.wdata_i<=tx.wdata;
        tx.full=vif.bfm_cb.full_o;
        tx.overflow=vif.bfm_cb.overflow_o;
      end
        if(tx.rd_en)begin
        tx.rdata=vif.bfm_cb.rdata_o;
        tx.empty=vif.bfm_cb.empty_o;
        tx.underflow=vif.bfm_cb.underflow_o;
        end
        @(vif.bfm_cb);      

        vif.bfm_cb.wr_en_i<=0;
        vif.bfm_cb.rd_en_i<=0;    
	endtask
endclass
