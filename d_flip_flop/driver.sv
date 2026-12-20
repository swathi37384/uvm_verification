class d_driver extends uvm_driver #(d_sequence_item);
  `uvm_component_utils(d_driver)
  
  virtual d_interface vif;
  
  function new(string name, uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db #(virtual d_interface)::get(this,"","vif",vif))
      `uvm_fatal("DRIVER","interface not found")
      endfunction
      
      task run_phase(uvm_phase phase);
    d_sequence_item tr;
    
    forever begin
      seq_item_port.get_next_item(tr);
      @(negedge vif.clk);
      vif.valid = 1;
      vif.rst=tr.rst;
      vif.din=tr.din;
      @(negedge vif.clk);
      vif.valid = 0;

      seq_item_port.item_done();
    end
    endtask
    endclass
