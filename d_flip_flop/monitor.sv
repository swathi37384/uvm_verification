class d_monitor extends uvm_monitor;
  `uvm_component_utils(d_monitor)
  
  virtual d_interface vif;
  
  uvm_analysis_port #(d_sequence_item)ap;
  
   function new(string name ,uvm_component parent);
    super.new(name, parent);
     ap=new("ap",this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual d_interface)::get(this,"","vif",vif))
       `uvm_fatal("MONITOR","Interface not found")
       endfunction
       
       task run_phase(uvm_phase phase);
         d_sequence_item tr;

         forever begin
           
           @(posedge vif.clk);
          #1;
           if(vif.valid) begin
                tr= d_sequence_item::type_id::create("tr");
           
           tr.rst=vif.rst;
           tr.din=vif.din;
           tr.dout=vif.dout;
           
           ap.write(tr);
           
           `uvm_info("MONITOR",$sformatf("rst=%0b din=%0b dout=%0b " ,tr.rst,tr.din,tr.dout),UVM_MEDIUM)
         end
         end
       endtask
       endclass
