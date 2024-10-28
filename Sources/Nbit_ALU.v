`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2024 08:18:21 AM
// Design Name: 
// Module Name: Nbit_ALU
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


module Nbit_ALU#(parameter n=32)(
input [n-1:0] A,
input [n-1:0] B,
input ALUop,
input [3:0] ALUcontrol, // 
output reg[n-1:0] result,
output Zflag,  NFlag, reg CFlag, reg OFlag
);

reg [n-1:0] new_B;

wire [n-1:0] result2;
wire out;




nbit_RCA#(n) add(.A(A),.B(new_B),.cin(ALUcontrol[2]),.sum(result2),.cout(out));

always@(*) begin
 new_B = (ALUcontrol[2])? (~B) : B;
    if(ALUop) begin
        case(ALUcontrol) 
            4'b0010: result = result2;   // add
            4'b0110: begin 
                result= result2;  // sub
            end
            4'b0000: result = A&B;  // and
            4'b0001:result = A|B;   // or
            
            default: result=32'd0;  // default case
            endcase
    end
end 

assign Zflag=(32'd0==result && ALUcontrol==4'b0110 );
assign NFlag = (result[31] == 1);
 



endmodule
