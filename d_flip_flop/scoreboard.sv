class d_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(d_scoreboard)
  
  uvm_analysis_imp #(d_sequence_item,d_scoreboard)analysis_export;
  
  int pass_count=0;
  int fail_count=0;
  
  function new(string name ,uvm_component parent);
    super.new(name, parent);
    analysis_export=new("analysis_export",this);
  endfunction
  
  function void write(d_sequence_item tr);
    bit expected_dout;
    
    if(tr.rst)
      expected_dout=0;
    else
      expected_dout=tr.din;
    
    if(tr.dout ===expected_dout) begin
      pass_count++;
      
      `uvm_info("SCOREBOARD",
                $sformatf("PASS: rst=%0b din=%0b dout=%0b ",tr.rst, tr.din, tr.dout),UVM_MEDIUM)
    end
    else begin 
      fail_count++;
      `uvm_error("SCOREBOARD",
                $sformatf("FAIL: rst=%0b din=%0b dout=%0b ",tr.rst, tr.din, tr.dout))
    end
    
  endfunction
  
  function void extract_phase(uvm_phase phase);

    super.extract_phase(phase);

    `uvm_info("SCB", "Extract Phase Executed",UVM_LOW)

endfunction
  
  function void check_phase(uvm_phase phase);

    super.check_phase(phase);

    if (fail_count == 0)
        `uvm_info("CHECK", "All Tests Passed", UVM_LOW)

    else
        `uvm_error("CHECK", "Some Tests Failed")

endfunction
      
  function void report_phase(uvm_phase phase);
    `uvm_info("RESULT",$sformatf("PASS COUNT =%0d | FAIL COUNT =%0d",pass_count,fail_count),UVM_NONE)
    endfunction
    
endclass
