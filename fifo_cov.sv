class fifo_cov;
	fifo_tx tx;
bit wr_en;
bit rd_en;
bit [WIDTH-1:0] wdata;
bit [WIDTH-1:0]rdata;
bit full,empty,overflow,underflow;
      covergroup cg;
         option.per_instance=1;
          option.auto_bin_max=4;

				coverpoint wr_en
              {
                option.goal=100;
                bins write={1'b1};
               ignore_bins ignore={1'b0};
              
              }
        	        	
                coverpoint rd_en
              {
               option.goal=100;
                bins read={1'b1};
               ignore_bins ignore={1'b0};
              
              }

        	coverpoint wdata;
            coverpoint rdata;
        coverpoint full
        {
          option.goal=100;
          bins full={1'b1};
          bins not_full={1'b0};
        
        }
         coverpoint empty
        {
          option.goal=100;
          bins empty={1'b1};
          bins not_empty={1'b0};
        }
         coverpoint overflow{
          option.goal=100;
          bins overflow={1'b1};
          bins not_overflow={1'b0};
     
        }
         coverpoint underflow{
          option.goal=100;
          bins underflow={1'b1};
          bins not_underflow={1'b0};
        }
        
        cross wr_en,full;
        cross rd_en,empty;
        cross overflow,full;
        cross underflow,empty;
        
  endgroup
  
  
  
	function new();
      tx=new();
      cg=new();
	endfunction
     
  
	task run();
		$display("inside coverage");
		forever begin
			$display("inside the forever loop of coverage");
			#10;
          fifo_common::mon2cov.get(tx);
          wr_en=tx.wr_en;
          rd_en=tx.rd_en;
          wdata=tx.wdata;
          rdata=tx.rdata;
          full=tx.full;
          empty=tx.empty;
          underflow=tx.underflow;
          overflow=tx.overflow;
          cg.sample();
		end

 endtask
endclass
