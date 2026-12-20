class d_sequence extends uvm_sequence #(d_sequence_item);
  
  `uvm_object_utils(d_sequence)
  d_sequence_item tr;
  
  function new(string name="d_sequence");
    super.new(name);
  endfunction

  task body();
    repeat(10)begin
      tr=d_sequence_item::type_id::create("tr");
      start_item(tr);
      if(!tr.randomize())
        `uvm_error("SEQ","Randomization failed")
      finish_item(tr);
      
    end
  endtask
endclass
