
class fa_coverage extends uvm_subscriber #(fa_sequence_item);

    `uvm_component_utils(fa_coverage)
    bit a, b, cin;
    covergroup fa_cg;
        coverpoint a {
            bins zero = {0};
            bins one  = {1};
        }

        coverpoint b {
            bins zero = {0};
            bins one  = {1};
        }

        coverpoint cin {
            bins zero = {0};
            bins one  = {1};
        }

        cross a, b, cin;

    endgroup

    function new(string name, uvm_component parent);
        super.new(name, parent);
        fa_cg = new();
    endfunction

    virtual function void write(fa_sequence_item t);

        a   = t.a;
        b   = t.b;
        cin = t.cin;

        fa_cg.sample();

    endfunction

    virtual function void report_phase(uvm_phase phase);

        `uvm_info("COVERAGE",$sformatf("Full Adder Coverage = %0.2f%%", fa_cg.get_coverage()), UVM_NONE)

    endfunction

endclass
