class fa_environment extends uvm_env;
  `uvm_component_utils(fa_environment)
  
  fa_agent agent;
  fa_scoreboard scb;
  fa_coverage cov;
  
  function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
  
  function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agent = fa_agent::type_id::create("agent", this);
        scb   = fa_scoreboard::type_id::create("scb", this);
        cov   = fa_coverage::type_id::create("cov", this);

    endfunction

  function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        agent.mon.ap.connect(scb.analysis_export);
        agent.mon.ap.connect(cov.analysis_export);

    endfunction

  function void end_of_elaboration_phase(uvm_phase phase);

    super.end_of_elaboration_phase(phase);

    `uvm_info("ENV","End of Elaboration Phase",UVM_LOW)

    uvm_top.print_topology();

endfunction
endclass
