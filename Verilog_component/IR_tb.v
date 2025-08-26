`timescale 1ns / 1ps
// 指令寄存器

module IR_tb;

    reg CLK;
    reg IIRn;
    reg [7:0] Din;

    wire LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP, HALT;

    IR uut (
        .CLK(CLK),
        .IIRn(IIRn),
        .Din(Din),
        .LD(LD),
        .MOV(MOV),
        .ADD(ADD),
        .SUB(SUB),
        .SHL(SHL),
        .SHR(SHR),
        .AND(AND),
        .OR(OR),
        .NOT(NOT),
        .XOR(XOR),
        .JMP(JMP),
        .SWAP(SWAP),
        .HALT(HALT)
    );

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin

        IIRn = 0;
        Din = 8'h80;
        #20;

        Din = 8'h40;
        #20;

        Din = 8'h20;
        #20;

        Din = 8'h10;
        #20;

        Din = 8'hC0;
        #20;

        Din = 8'hA0;
        #20;

        Din = 8'h90;
        #20;

        Din = 8'hE0;
        #20;

        Din = 8'hD0;
        #20;

        Din = 8'h60;
        #20;

        Din = 8'h50;
        #20;

        Din = 8'h30;
        #20;

        Din = 8'hF0;
        #20;
        
        $finish;
    end


endmodule
