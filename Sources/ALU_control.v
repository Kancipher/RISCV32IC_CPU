`timescale 1ns / 1ps
`include "defines.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2024 10:25:58 AM
// Design Name: 
// Module Name: ALU_control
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


module ALU_control( input[1:0] AluOP, input [31:0] Inst, output reg [3:0]  ALU_sel);

//wire[3:0] ALUCont;

//assign ALUCont = {Ins_30,Inst};
//reg gowa;
//wire inst30gdeed;
//assign inst30gdeed = Ins_30;
always@(*)begin  
    case(AluOP)
    2'b00: ALU_sel=`ALU_SUB;
    2'b01: ALU_sel=`ALU_ADD;
    2'b10: begin 
          case(Inst[`IR_funct3])
          `F3_ADD : ALU_sel = (Inst[30]&Inst[5])? `ALU_SUB :`ALU_ADD;
          `F3_SLL : ALU_sel = `ALU_SLL;
          `F3_SLT : ALU_sel = `ALU_SLT;
          `F3_SLTU :ALU_sel = `ALU_SLTU;
          `F3_XOR : ALU_sel = `ALU_XOR;
          `F3_SRL : ALU_sel = (Inst[30])? `ALU_SRA : `ALU_SRL;
          `F3_OR  : ALU_sel = `ALU_OR;
          `F3_AND : ALU_sel = `ALU_AND;
          default: ALU_sel =4'd0;
           
           endcase
           
          
//        if(ALUCont ==4'b0000)ALU_sel=4'b0010 ;//Add
//        else if(ALUCont == 4'b1000) ALU_sel=4'b0110;//SUB
//        else if(ALUCont==4'b0111) ALU_sel=4'b0000;//AND 
//        else if(ALUCont==4'b0110 )ALU_sel=4'b0001;//OR
//        else if(ALUCont==4'b0100);     //XOR 
//        else if(ALUCont ==4'b0001);//SLL 
//        else if(ALUCont ==4'b0101);//SRL 
//        else if(ALUCont ==4'b1101);//SRA 
//        else if(ALUCont ==4'b0010);//SLT 
//        else if(ALUCont==4'b0011);//SLTU 
    end    
    default: ALU_sel=4'b0000;
    endcase   
end        
endmodule
