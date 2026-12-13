`timescale 1ns/1ps
`include "package.sv"
`include "interface.sv"
module fa_top;

    import uvm_pkg::*;
    import fa_uvm_pkg::*;

    bit clk = 0;
    always #5 clk = ~clk;

    fa_interface intf(clk);

    full_adder dut (
        .a    (intf.a),
        .b    (intf.b),
        .cin  (intf.cin),
        .sum  (intf.sum),
        .cout (intf.cout)
    );

    initial begin

        uvm_config_db#(virtual fa_interface)::set(null,"*","vif",intf);
        run_test("fa_test");

    end

endmodule
