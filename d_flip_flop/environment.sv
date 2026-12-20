class d_environment extends uvm_env;
  `uvm_component_utils(d_environment)
  
  d_agent agent;
  d_scoreboard scb;
  
  function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
  
  function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agent = d_agent::type_id::create("agent", this);
        scb   = d_scoreboard::type_id::create("scb", this);
        
    endfunction

  function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        agent.mon.ap.connect(scb.analysis_export);

    endfunction

  function void end_of_elaboration_phase(uvm_phase phase);

    super.end_of_elaboration_phase(phase);

    `uvm_info("ENV","End of Elaboration Phase",UVM_LOW)

    uvm_top.print_topology();

endfunction
endclass
