`timescale 1ns / 1ps
//节拍发生器仿真

module PULSE_tb;

    reg CLK;
    reg CLRn;
    wire T0, T1, T2, T3, T4, T5, T6, T7;

    PULSE uut(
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

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin

        CLRn = 1;
        #5;

        CLRn = 0;
        #10;

        CLRn = 1;
        #100;

        $finish;
    end

endmodule
