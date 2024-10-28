`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2024 08:11:32 AM
// Design Name: 
// Module Name: Data_memory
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


module Data_memory(
input clk, 
input Memread, 
input memwrite, 
input [5:0] Addr,
input [31:0] datain, 
output [31:0] dataout,
input [2:0] sel
);
reg [7:0] mem[0:63];
reg [31:0] datao;

initial begin
    mem[100]=8'd10;
    mem[101]=8'd0;
    mem[102]=8'd0;
    mem[103]=8'd0;
    end 
always @(*) begin
    if(Memread) begin
    case(sel)
        3'b000: begin 
            datao[7:0]<=mem[Addr];
            datao[31:8]<={24{datao[7]}};
        end
        3'b001:begin
            datao[7:0]<=mem[Addr];
            datao[15:8]<=mem[Addr+1];
            datao[31:16]<={16{datao[15]}};
        end
        3'b010: begin
            datao[7:0]<=mem[Addr];
            datao[15:8]<=mem[Addr+1];
            datao[23:16]<=mem[Addr+2];
            datao[31:16]<=mem[Addr+3];
        end 
        3'b100: datao={24'd0,mem[Addr]};
        3'b101: datao ={16'd0,mem[Addr+1],mem[Addr]};
    endcase
    end
    else 
    datao<= 32'd0;
end 
always@(posedge clk) begin
    if(memwrite == 1) begin
        case(sel)
            3'b000:mem[Addr]<=datain[7:0];
            3'b001: begin
                mem[Addr]<=datain[7:0];
                mem[Addr+1]<=datain[15:8];
            end
            3'b010: begin
                mem[Addr]<=datain[7:0];
                mem[Addr+1]<=datain[15:8];
                mem[Addr+2]<=datain[23:16];
                mem[Addr+3]<=datain[31:24];
            end
        endcase 
    end
end    
assign dataout=datao;
endmodule
