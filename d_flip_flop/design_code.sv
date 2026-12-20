`timescale 1ns/1ps
module d_ff(input logic clk,
            input logic rst,
            input logic din,
            output reg dout);
 
  always@(posedge clk)begin
    if(rst)
      dout<=0;
    else
      dout<=din;
  end
endmodule
