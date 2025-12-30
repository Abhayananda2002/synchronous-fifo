class fifo_gen;
  fifo_tx tx;
  int tx_t[$]; // Transaction queue to store written data

  function new();
  endfunction

  task run();
    $display("Inside Generator");

    case (fifo_common::testcase)
      
      
      "test_full_empty": begin
        // Write phase
        repeat (DEPTH) begin
          tx = new();
          assert(tx.randomize() with { tx.wr_en == 1;tx.rd_en==0;})
          fifo_common::gen2bfm.put(tx); 
          tx.print("GEN");
        end

        // Read phase
        repeat (DEPTH) begin
          tx = new();
          assert(tx.randomize() with {tx.rd_en == 1;tx.wr_en==0;tx.wdata==0;}) 
          fifo_common::gen2bfm.put(tx); 
          tx.print("GEN");
        end
      end
       
         "test_UNDERFLOW_EMPTY": begin
        // Write phase
          repeat (DEPTH) begin
          tx = new();
          assert(tx.randomize() with { tx.wr_en == 1; tx.rd_en==0;}) 
          fifo_common::gen2bfm.put(tx); 
          tx.print("GEN write");
        end

        // Read phase
           repeat (DEPTH+8) begin
          tx = new();
          assert(tx.randomize() with {
            tx.rd_en == 1;
            tx.wr_en==0;
            tx.wdata==0;
          }) 
          fifo_common::gen2bfm.put(tx); // Send read transaction to BFM
            tx.print("GEN read");
        end
      end
      
      
        "test_OVERFLOW_FULL": begin
        // Write phase
          repeat (DEPTH+8) begin
          tx = new();
          assert(tx.randomize() with { tx.wr_en == 1; tx.rd_en==0;}) 
          fifo_common::gen2bfm.put(tx); 
       tx.print("GEN write");
        end

        // Read phase
           repeat (DEPTH) begin
          tx = new();
          assert(tx.randomize() with {
            tx.rd_en == 1;
            tx.wr_en==0;
            tx.wdata==0;
          }) 
          fifo_common::gen2bfm.put(tx); 
            tx.print("GEN read");
        end
      end
    
            
        "test_OVERFLOW_UNDERFLOW": begin
        // Write phase
          repeat (DEPTH+8) begin
          tx = new();
          assert(tx.randomize() with { tx.wr_en == 1; tx.rd_en==0;}) 
          fifo_common::gen2bfm.put(tx); 
       tx.print("GEN write");
        end

        // Read phase
          repeat (DEPTH+8) begin
          tx = new();
          assert(tx.randomize() with {
            tx.rd_en == 1;
            tx.wr_en==0;
            tx.wdata==0;
          }) 
          fifo_common::gen2bfm.put(tx); 
            tx.print("GEN read");
        end
      end
    endcase
  endtask
endclass
