
class fa_test extends uvm_test;

    `uvm_component_utils(fa_test)

    fa_environment env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        fa_sequence::type_id::set_type_override(fa_sequence_new::get_type());
        env = fa_environment::type_id::create("env", this);

    endfunction

    task run_phase(uvm_phase phase);

        fa_sequence seq;
        phase.raise_objection(this);
        seq = fa_sequence::type_id::create("seq");
        seq.start(env.agent.seqr);

        #10;

        phase.drop_objection(this);

    endtask
function void final_phase(uvm_phase phase);

    super.final_phase(phase);

    `uvm_info("TEST","Simulation Completed",UVM_LOW)

endfunction
  
endclass
