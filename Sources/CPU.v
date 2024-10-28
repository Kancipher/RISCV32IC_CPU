`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/23/2024 06:48:50 PM
// Design Name: 
// Module Name: CPU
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


module CPU(
input clk, 
input rst
);

reg[31:0]data;
wire andgate;
reg [31:0] pcount;
wire [31:0]in2;

wire [31:0] instructions;
wire [31:0] A_data;
wire [31:0] B_data;
wire regwrite;
wire MemtoReg;
wire MemWrite;
wire MemRead;
wire Branch;
wire [1:0] ALUop;
wire ALUsrc;
wire Zflag;
wire Cflag;
wire Vflag;// Oflag
wire Sflag; //Nflag
wire [31:0] ALUout;
wire [31:0] immgenout;
wire [31:0] shiftedimm;
wire [31:0] branchpc;
wire [31:0] pc4;
wire cout;
wire [3:0] ALUCoutput;
wire [31:0] outmem;
wire Branchout;
wire [1:0] Jumpcontrol;
wire LUI;
wire AUIPC;
wire test;
wire [2:0] pcselect;
wire [31:0] pcout;
wire [31:0] outmux;
wire [1:0] dataselect;

assign pcselect = {Jumpcontrol,Branchout}; 

Nbit_register #(32) nbitreg(clk,rst,1'b1,pcount,pcout);

Inst_memory insmod(.addr(pcout[7:2]),.data_out(instructions));

assign pc4 = pcout+4;

 ControlUnit CU(.opcode(instructions[6:0]),.RegWrite(regwrite),.MemtoReg(MemtoReg),.MemWrite(MemWrite),.MemRead(MemRead),
 .Branch(Branch),.ALUSrc(ALUsrc),.ALUop(ALUop),.Jump(Jumpcontrol),.LUI(LUI),.AUIPC(AUIPC),.test(test));
 
 
registerFile rgf(.clk(clk),.rst(rst),.Rs1_data(A_data),.Rs2_data(B_data),.Write_Rd_data(data), 
.Rs1_addr(instructions[19:15]),.Rs2_addr(instructions[24:20]),.Rd_addr(instructions[11:7]),.writeControl(regwrite));

ImmGen immgenMOD(.IR(instructions),.Imm(immgenout));

assign branchpc=pcout+immgenout;

assign in2=(ALUsrc)? immgenout : B_data; 

ALU_control ALUC(.AluOP(ALUop),.Inst(instructions),.ALU_sel(ALUCoutput));

prv32_ALU ALUmod(.a(A_data),.b(in2),.shamt(in2[4:0]),.r(ALUout),.cf(Cflag),.zf(Zflag),.vf(Vflag),.sf(Sflag),.alufn(ALUCoutput));

Branch_control_unit BCUmod(.fun3(instructions[14:12]),.branch(Branch),.cf(Cflag),.zf(Zflag),.vf(Vflag),.sf(Sflag),.result(Branchout));

Data_memory Datamem(.clk(clk),.Memread(MemRead),.memwrite(MemWrite),.Addr(ALUout[4:0]),.datain(B_data),.dataout(outmem),.sel(instructions[14:12]));

assign outmux = (MemtoReg)? outmem : ALUout;

assign dataselect={(Jumpcontrol[0]||Jumpcontrol[1]),LUI};

always@(clk||rst) begin
    if(rst == 1) begin
        pcount <=32'd0;
        end
    else if(test==1) begin
         pcount <=pcount;
        end
        else begin
        case(pcselect)
        3'b001: pcount <= branchpc;
        3'b000: pcount <= pc4; 
        3'b010: pcount <=pcout+immgenout;          
        3'b100: pcount <=outmux;         
        endcase
       end
end

assign outmux=(MemtoReg)? outmem: ALUout;

always@(*) begin
    if(AUIPC)
        data=pcout+immgenout;
     else begin
    case(dataselect)
        2'b00: data=outmux ;
        2'b01: data=immgenout;
        2'b10: data=pc4;
    endcase 
    end
end
endmodule
