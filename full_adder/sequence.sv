class fa_sequence extends uvm_sequence #(fa_sequence_item) ;
  
  `uvm_object_utils(fa_sequence)
  fa_sequence_item tr;
  
  function new(string name ="fa_sequence");
    super.new(name);
  endfunction
  
  task body();
    repeat(8)begin
      tr=fa_sequence_item::type_id::create("tr");
      start_item(tr);
      if(!tr.randomize())
        `uvm_error("SEQ","Randomization failed")
       
      finish_item(tr);
      
    end
  endtask
endclass
