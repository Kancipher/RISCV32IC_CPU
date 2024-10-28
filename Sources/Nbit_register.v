`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2024 07:50:09 AM
// Design Name: 
// Module Name: Nbit_register
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Nbit_register #(parameter n=32)(input clk,
 input rst,
 input load,
 input [n-1:0] D,
 output [n-1:0] Q
 );
wire [n-1:0] out_mux;    
    genvar i; 
    generate 
    
    for(i=0;i<n;i=i+1)begin
        TwoByOne_mux mux(.A(D[i]),.B(Q[i]),.sel(load),.Q(out_mux[i]));
        DFlipFlop DFFa(.clk(clk),.rst(rst),.D(out_mux[i]),.Q(Q[i]));

    end 
    endgenerate
    
endmodule
