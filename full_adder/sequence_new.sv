class fa_sequence_new extends fa_sequence ;
  
  `uvm_object_utils(fa_sequence_new)
  
  function new(string name ="fa_sequence_new");
    super.new(name);
  endfunction
  
  task body();
    `uvm_info("NEW_SEQ", "New Sequence Executed", UVM_LOW)

    repeat(8)begin
      tr=fa_sequence_item::type_id::create("tr");
      start_item(tr);
      assert(tr.randomize() with {
        a==1;
        b inside {0,1};
        cin inside {0,1};
      });
       
      `uvm_info("SEQ",
    $sformatf("Generated A=%0d B=%0d Cin=%0d",tr.a, tr.b, tr.cin),UVM_LOW)
      finish_item(tr);
      
    end
  endtask
endclass
