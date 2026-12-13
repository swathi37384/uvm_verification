   class fa_driver extends uvm_driver#(fa_sequence_item);
  `uvm_component_utils (fa_driver)
  
  virtual fa_interface vif;
  
  function new(string name ,uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase (uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db #(virtual fa_interface)::get(this,"","vif",vif))
      `uvm_fatal("DRIVER","Interface not found")
      
   endfunction
      
      task run_phase(uvm_phase phase);
    fa_sequence_item tr;
    
     vif.valid = 1'b0;

    forever begin
      
      seq_item_port.get_next_item(tr);
      @(negedge vif.clk);
      vif.valid=1'b1;
      vif.a=tr.a;
      vif.b=tr.b;
      vif.cin=tr.cin;
      
      @(negedge vif.clk);
      vif.valid=1'b0;
      seq_item_port.item_done();
    end
    endtask
    
    endclass
    
                        
