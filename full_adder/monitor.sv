class fa_monitor extends uvm_monitor;
  `uvm_component_utils(fa_monitor)
  
  virtual fa_interface vif;
  
  uvm_analysis_port #(fa_sequence_item)ap;
  
   function new(string name ,uvm_component parent);
    super.new(name, parent);
     ap=new("ap",this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual fa_interface)::get(this,"","vif",vif))
       `uvm_fatal("MONITOR","Interface not found")
       endfunction
       
       task run_phase(uvm_phase phase);
         fa_sequence_item tr;

         forever begin
           
           @(posedge vif.clk);
           if (vif.valid) begin
           tr=fa_sequence_item::type_id::create("tr");
           
           tr.a=vif.a;
           tr.b=vif.b;
           tr.cin=vif.cin;
           tr.sum=vif.sum;
           tr.cout=vif.cout;
           
           ap.write(tr);
           
           `uvm_info("MONITOR",$sformatf("A=%0b B=%0b cin=%0b sum=%0b cout=%0b",tr.a,tr.b,tr.cin,tr.sum,tr.cout),UVM_MEDIUM)
         end
         end
       endtask
       endclass
