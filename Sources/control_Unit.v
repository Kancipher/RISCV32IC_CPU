`timescale 1ns / 1ps
/***********************
*
* Module: Controlunit.v
* Project: RISCV_CPU
* Author: Omar Ahmed Ganna, omarganna@aucegypt.edu
* Description: This module is the control unit of the RISCV CPU and determine the flow of the instruction and the control signals.
*
* Change history: 12/05/24: Created the Program data
************************/


module ControlUnit (
    input [6:0] opcode,
    output reg RegWrite,
    output reg MemtoReg,
    output reg MemWrite,
    output reg MemRead,
    output reg Branch,
    output reg [1:0] Jump,
    output reg  ALUSrc,
    output reg LUI,//
    output reg [1:0]ALUop,
    output reg AUIPC,//
    output  reg test// returns 1 if the opcode is for the ecall
    );
initial begin
test=0;
end
always @(*) begin
    case(opcode[6:2])   
        5'b01100: begin //R-type
            RegWrite = 1;//
            MemtoReg = 0;//
            MemWrite = 0;//
            MemRead = 0;//
            Branch <= 0;//
            Jump <= 2'b00;//
            ALUSrc <= 0;//
            ALUop <=2'b10;//
            LUI <= 0;//
            AUIPC <= 0;//
        end
        5'b00100: begin//I-type
            RegWrite = 1;//
            MemtoReg = 0;//
            MemWrite = 0;//
            MemRead = 0;//
            Branch <= 0;//
            Jump <= 2'b00;//
            ALUSrc <= 1;//
            ALUop <=2'b10;//
            LUI <= 0;//
            AUIPC <= 0;//
        end
        5'b11000: begin //B-type
            RegWrite = 1;//
            MemtoReg = 1'b0;//
            MemWrite = 0;//
            MemRead = 0;//
            Branch <= 1;//
            Jump <= 2'b00; 
            ALUSrc <= 0;//
            ALUop <=2'b00;//
            LUI <= 0;//
            AUIPC <= 0;//
        end
        5'b00000: begin //U-type
            RegWrite = 1;//
            MemtoReg = 1;//
            MemWrite = 0;//
            MemRead = 1;//
            Branch <= 0;//
            Jump = 2'b00;//
            ALUSrc <= 1;//
            LUI <= 0;//
            AUIPC <= 0;//
            ALUop <=0;//
        end
        5'b01000: begin //S-type
            RegWrite <= 0;//
            MemtoReg <= 1'b0;//
            MemWrite <= 1;//
            MemRead <= 0;//
            Branch <= 0;//
            Jump <= 2'b00;//
            ALUSrc <= 1;//
            LUI <= 0;//
            AUIPC <= 0;//
            ALUop <=0;//
        end
        5'b01101: begin //LUI
            RegWrite <= 1;//
            MemtoReg <= 1'b0;//
            MemWrite <= 0;//
            MemRead <= 0;//
            Branch <= 0;//
            Jump <= 2'b00;//
            ALUSrc <= 1;
            LUI <= 1;//
            AUIPC <= 0;//
        end
        5'b00101: begin //AUIPC
            RegWrite <= 1;//
            MemtoReg <= 1'b0;//
            MemWrite <= 0;//
            MemRead <= 0;//
            Branch <= 0;//
            Jump <= 2'b00;//
            LUI <= 0;//
            AUIPC <= 1;//
        end
        5'b11011: begin //Jal
            RegWrite <= 1;//
            MemtoReg <= 1'b0;//
            MemWrite <= 0;//
            MemRead <= 0;//
            Branch <= 0;//
            Jump <= 2'b01;//
            LUI <= 0;//
            AUIPC <= 0;//
        end
        5'b11001: begin //jalr
            RegWrite <= 1;//
            MemtoReg <= 1'b0;//
            MemWrite <= 0;//
            MemRead <= 0;//
            Branch <= 0;//
            Jump <= 2'b10;//
            ALUSrc <= 1;//
            LUI <= 0;//
            AUIPC <= 0;//
            ALUop <=1'b01;//
        end
        5'b11100:begin
            test=1;
        end
        default: begin
            test=1;
        end
endcase
end
endmodule
