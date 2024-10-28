`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2024 09:19:18 AM
// Design Name: 
// Module Name: registerFile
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


module registerFile #(parameter N=32)
(clk, rst, Rs1_data, Rs2_data, Write_Rd_data, 
Rs1_addr, Rs2_addr, Rd_addr, writeControl);
input clk, rst;
output[31:0] Rs1_data, Rs2_data;
input[31:0] Write_Rd_data;
input[4:0] Rs1_addr, Rs2_addr, Rd_addr;
input writeControl;
reg[N-1:0] Registers[0:31];
assign Rs1_data = Registers[Rs1_addr];
assign Rs2_data = Registers[Rs2_addr];
integer i; 

always @ (posedge clk||rst) begin
Registers[0] = 32'd0;
if(rst == 0)begin
    if(Rd_addr&&writeControl) 
        Registers[Rd_addr] = Write_Rd_data;
 end
  else begin
    for(i=0;i<32;i=i+1)begin
        Registers[i]=32'd0;
    end
  end 
  end
endmodule
