`timescale 1ns / 1ps
`include "defines.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/23/2024 08:34:46 PM
// Design Name: 
// Module Name: Branch_control_unit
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


module Branch_control_unit(input [2:0] fun3, input branch, input cf, zf, vf, sf, output reg result );

always@(*)begin
    if(branch==1'b1)begin 
    case(fun3)
    `BR_BEQ : result = zf; 
    `BR_BNE : result = !zf;
    `BR_BLT : result = sf != vf; 
    `BR_BGE : result = sf == vf;
    `BR_BLTU : result = !cf;
    `BR_BGEU : result = cf;
    default : result =0; 
    endcase
    end
    else 
    result=1'b0;

end 

endmodule
