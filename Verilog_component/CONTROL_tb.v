`timescale 1ns / 1ps
//操作控制器仿真

module CONTROL_tb();

    reg LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP;
    reg T0, T1, T2, T3, T4, T5, T6, T7;

    wire IMARn, IIRn, IAn, IDR, IPC, IMOVn, IADDn, ISUBn, ISHLn, ISHRn;
    wire IANDn, IORn, INOTn, IXORn, IJMPn, ISWAPn, EAn, ESRn, EDR;

    CONTROL uut (
        .LD(LD), .MOV(MOV), .ADD(ADD), .SUB(SUB), .SHL(SHL), .SHR(SHR),
        .AND(AND), .OR(OR), .NOT(NOT), .XOR(XOR), .JMP(JMP), .SWAP(SWAP),
        .T0(T0), .T1(T1), .T2(T2), .T3(T3), .T4(T4), .T5(T5), .T6(T6), .T7(T7),
        .IMARn(IMARn), .IIRn(IIRn), .IAn(IAn), .IDR(IDR), .IPC(IPC),
        .IMOVn(IMOVn), .IADDn(IADDn), .ISUBn(ISUBn), .ISHLn(ISHLn), .ISHRn(ISHRn),
        .IANDn(IANDn), .IORn(IORn), .INOTn(INOTn), .IXORn(IXORn),
        .IJMPn(IJMPn), .ISWAPn(ISWAPn), .EAn(EAn), .ESRn(ESRn), .EDR(EDR)
    );

    initial begin

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b100000000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b010000000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b001000000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000100000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000010000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000001000000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000100000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000010000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000001000;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000000100;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000000010;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

    {LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP} = 12'b000000000001;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b10000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b01000000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00100000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00010000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00001000;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000100;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000010;
    #10;
    {T0, T1, T2, T3, T4, T5, T6, T7} = 8'b00000001;
    #10;

        $finish;
    end

endmodule
