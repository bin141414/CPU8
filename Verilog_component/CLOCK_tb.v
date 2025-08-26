`timescale 1ns / 1ps
//时钟信号源仿真

module CLOCK_tb();

    reg clk;
    wire cp;

    CLOCK uut (
        .clk(clk),
        .cp(cp)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        #300000000;
        $finish;

    end

endmodule
