`timescale 1ns / 1ps
//8位模型机仿真

module CPU8_tb;

    reg CLK;
    reg CLRn;
    reg WE;
    reg SE;
    reg [4:0] addr_se;
    reg [7:0] din;
    wire T0, T1, T2, T3, T4, T5, T6, T7;
    wire LD, MOV, ADD, SUB, SHL, SHR, AND, OR, NOT, XOR, JMP, SWAP, HALT;
    wire EDR, IDR, IPC, IMARn, IAn, EAn, ESRn, IMOVn, IADDn, ISUBn, ISHLn, ISHRn, IANDn, IORn, INOTn, IXORn, IJMPn, ISWAPn, IIRn;
    wire [4:0] Q_PC;
    wire [4:0] ABUS;
    wire [7:0] DBUS_rom;
    wire [7:0] dbus_DR;
    wire [7:0] Dout_ACC;
    wire [7:0] BX;
    

    CPU8 uut(
        .CLK(CLK),
        .CLRn(CLRn),
        .SE(SE),
        .WE(WE),
        .addr_se(addr_se),
        .din(din),
        .T0(T0), .T1(T1), .T2(T2), .T3(T3), .T4(T4), .T5(T5), .T6(T6), .T7(T7),
        .LD(LD), .MOV(MOV), .ADD(ADD), .SUB(SUB), .SHL(SHL), .SHR(SHR), .AND(AND), .OR(OR), .NOT(NOT), .XOR(XOR), .JMP(JMP), .SWAP(SWAP), .HALT(HALT),
        .EDR(EDR), .IDR(IDR), .IPC(IPC), .IMARn(IMARn), .IAn(IAn), .EAn(EAn), .ESRn(ESRn), .IMOVn(IMOVn), .IADDn(IADDn), .ISUBn(ISUBn), .ISHLn(ISHLn), .ISHRn(ISHRn), .IANDn(IANDn), .IORn(IORn), .INOTn(INOTn), .IXORn(IXORn), .IJMPn(IJMPn), .ISWAPn(ISWAPn), .IIRn(IIRn),
        .Q_PC(Q_PC),
        .ABUS(ABUS),
        .DBUS_rom(DBUS_rom),
        .dbus_DR(dbus_DR),
        .Dout_ACC(Dout_ACC),
        .BX(BX)
    );

    initial begin
        CLK = 1;
        forever #5 CLK = ~CLK;
    end

    initial begin

        CLRn = 1;
        #8;

        CLRn = 0;
        #7;

        CLRn = 1;

        WE = 1;
        din = 8'b1000_0000;
        #30;

        WE = 1;
        din = 8'b0000_0100;
        #50;

        WE = 1;
        din = 8'b0010_0000;
        #40;

        WE = 1;
        din = 8'b0000_0011;
        #50;

        WE = 0;

        SE = 1;
        addr_se = 5'b11010;
        din = 8'b0010_0000;
        #20;

        addr_se = 5'b11011;
        din = 8'b0000_0001;
        #20;

        addr_se = 5'b11100;
        din = 8'b1111_0000;
        #20;

        SE = 0;

        #1000;
        $finish;

    end
endmodule
