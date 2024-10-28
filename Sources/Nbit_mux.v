`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2024 08:18:11 AM
// Design Name: 
// Module Name: Nbit_mux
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


module Nbit_mux #(parameter n=8)(
input [n-1:0] A,
input [n-1:0] B,
input  sel,
output [n-1:0] out
    );    
genvar i;
generate 
for(i=0;i<n;i=1+i) begin 
TwoByOne_mux mux(.A(A[i]),.B(B[i]),.sel(sel),.Q(out[i]));
end
endgenerate      
endmodule
