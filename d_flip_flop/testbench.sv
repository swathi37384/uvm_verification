`timescale 1ns/1ps
`include "package.sv"
`include "interface.sv"
module fa_top;

    import uvm_pkg::*;
    import d_uvm_pkg::*;

    bit clk = 0;
    always #5 clk = ~clk;

    d_interface intf(clk);

    d_ff dut (
      .clk(intf.clk),
      .rst    (intf.rst),
      .din   (intf.din),
      .dout  (intf.dout)
    );

    initial begin

      uvm_config_db#(virtual d_interface)::set(null,"*","vif",intf);
      run_test("d_test");

    end

endmodule
