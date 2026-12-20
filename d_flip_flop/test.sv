
class d_test extends uvm_test;

  `uvm_component_utils(d_test)

    d_environment env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = d_environment::type_id::create("env", this);

    endfunction

    task run_phase(uvm_phase phase);

        d_sequence seq;
        phase.raise_objection(this);
        seq = d_sequence::type_id::create("seq");
        seq.start(env.agent.seqr);

        #10;

        phase.drop_objection(this);

    endtask
  
function void final_phase(uvm_phase phase);

    super.final_phase(phase);

    `uvm_info("TEST","Simulation Completed",UVM_LOW)

endfunction
  
endclass
