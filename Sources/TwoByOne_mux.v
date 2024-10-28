`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2024 08:05:52 AM
// Design Name: 
// Module Name: TwoByOne_mux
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


module TwoByOne_mux(input A,
input B,
input sel,
output Q
);

assign Q = ((sel==0)? B:A);

endmodule
