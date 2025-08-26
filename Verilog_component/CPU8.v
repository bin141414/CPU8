`timescale 1ns / 1ps
//8位模型机

module CPU8(
    input wire CLK,
    input wire CLRn,
    input wire WE,
    input wire SE,
    input wire [4:0] addr_se,
    input wire [7:0] din,
    output wire T0,T1,T2,T3,T4,T5,T6,T7,
    output wire LD,
    output wire MOV,
    output wire ADD,
    output wire SUB,
    output wire SHL,
    output wire SHR,
    output wire AND,
    output wire OR,
    output wire NOT,
    output wire XOR,
    output wire JMP,
    output wire SWAP,
    output wire HALT,
    output wire EDR,
    output wire IDR,
    output wire IPC,
    output wire IMARn,
    output wire IAn,
    output wire EAn,
    output wire ESRn,
    output wire IMOVn,
    output wire IADDn,
    output wire ISUBn,
    output wire ISHLn,
    output wire ISHRn,
    output wire IANDn,
    output wire IORn,
    output wire INOTn,
    output wire IXORn,
    output wire IJMPn,
    output wire ISWAPn,
    output wire IIRn,
    output wire [7:0] Dout_ACC,
    output wire [4:0] Q_PC,
    output wire [4:0] ABUS,
    output wire [7:0] DBUS_rom,
    output wire [7:0] dbus_DR,
    output wire [7:0] BX,
    output wire [7:0] Dsrin
);

    PC u1(
        .CLK(CLK),
        .IPC(IPC),
        .CLRn(CLRn),
        .IJMPn(IJMPn),
        .J(dbus_DR),
        .Q(Q_PC)
    );

    MAR u2(
        .CLK(CLK),
        .IMARn(IMARn),
        .D(Q_PC),
        .ABUS(ABUS)
    );

    RAM u3(
        .CEn(1'b0),
        .WE(WE),
        .SE(SE),
        .addr_se(addr_se),
        .addr(ABUS),
        .din(din),
        .data(DBUS_rom)
    );

    DR u4(
        .CLK(CLK),
        .EDR(EDR),
        .IDR(IDR),
        .DBUS(DBUS_rom),
        .dbus(dbus_DR)
    );

    PULSE u5(
        .CLK(CLK),
        .CLRn(CLRn),
        .T0(T0),
        .T1(T1),
        .T2(T2),
        .T3(T3),
        .T4(T4),
        .T5(T5),
        .T6(T6),
        .T7(T7)
    );

    CONTROL u6(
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
        .T0(T0),
        .T1(T1),
        .T2(T2),
        .T3(T3),
        .T4(T4),
        .T5(T5),
        .T6(T6),
        .T7(T7),
        .IMARn(IMARn),
        .IIRn(IIRn),
        .IAn(IAn),
        .IDR(IDR),
        .IPC(IPC),
        .IMOVn(IMOVn),
        .IADDn(IADDn),
        .ISUBn(ISUBn),
        .ISHLn(ISHLn),
        .ISHRn(ISHRn),
        .IANDn(IANDn),
        .IORn(IORn),
        .INOTn(INOTn),
        .IXORn(IXORn),
        .IJMPn(IJMPn),
        .ISWAPn(ISWAPn),
        .ESRn(ESRn),
        .EAn(EAn),
        .EDR(EDR)
    );

    ACC u7(
        .CLK(CLK),
        .IAn(IAn),
        .EAn(EAn),
        .IMOVn(IMOVn),
        .ISWAPn(ISWAPn),
        .DinA(dbus_DR),
        .DinB(Dsrin),
        .Dout(dbus_DR),
        .QA(Dout_ACC),
        .QB(BX)
    );

    ALU u8(
        .IADDn(IADDn),
        .ISUBn(ISUBn),
        .ISHLn(ISHLn),
        .ISHRn(ISHRn),
        .IANDn(IANDn),
        .IORn(IORn),
        .INOTn(INOTn),
        .IXORn(IXORn),
        .IJMPn(IJMPn),
        .IMOVn(IMOVn),
        .ISWAPn(ISWAPn),
        .Din(dbus_DR),
        .DinA(Dout_ACC),
        .Dout(Dsrin)
    );

    SR u9(
        .CLK(CLK),
        .IADDn(IADDn),
        .ISUBn(ISUBn),
        .ISHLn(ISHLn),
        .ISHRn(ISHRn),
        .IANDn(IANDn),
        .IORn(IORn),
        .INOTn(INOTn),
        .IXORn(IXORn),
        .IJMPn(IJMPn),
        .ESRn(ESRn),
        .Dsrin(Dsrin),
        .Dout(dbus_DR)
    );

    IR u10(
        .CLK(CLK),
        .IIRn(IIRn),
        .Din(dbus_DR),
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

endmodule
