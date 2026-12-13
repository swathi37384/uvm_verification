class fa_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(fa_scoreboard)
  
  uvm_analysis_imp #(fa_sequence_item,fa_scoreboard)analysis_export;
  
  int pass_count=0;
  int fail_count=0;
  
  function new(string name ,uvm_component parent);
    super.new(name, parent);
    analysis_export=new("analysis_export",this);
  endfunction
  
  function void write(fa_sequence_item tr);
    bit expected_sum;
    bit expected_cout;
    
    expected_sum=tr.a^ tr.b^ tr.cin;
    
    expected_cout=(tr.a & tr.b) |(tr.b & tr.cin) |(tr.a & tr.cin);
    
    if((tr.sum ===expected_sum) &&(tr.cout === expected_cout)) begin
      pass_count++;
      
      `uvm_info("SCOREBOARD",
                $sformatf("PASS: A=%0b B=%0b Cin=%0b Sum=%0b Cout=%0b",tr.a, tr.b, tr.cin, tr.sum, tr.cout),UVM_MEDIUM)
    end
    else begin 
      fail_count++;
      `uvm_error("SCOREBOARD",
                $sformatf("FAIL: A=%0b B=%0b Cin=%0b Expected Sum=%0b Cout=%0b Actual Sum=%0b Cout=%0b", tr.a, tr.b, tr.cin,expected_sum, expected_cout,tr.sum, tr.cout))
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
