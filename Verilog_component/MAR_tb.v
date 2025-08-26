`timescale 1ns / 1ps
//地址寄存器仿真

module MAR_tb;

    reg CLK;
    reg [2:0] D;
    reg IMARn;
    wire [2:0] ABUS;

    MAR uut (
        .CLK(CLK),
        .D(D),
        .IMARn(IMARn),
        .ABUS(ABUS)
    );

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin

        D = 3'b000;
        IMARn = 1;
        #40;

        D = 3'b001;
        IMARn = 1;
        #7;

        D = 3'b001;
        IMARn = 0;
        #3;

        D = 3'b010;
        #10;

        D = 3'b011;
        #10;

        D = 3'b100;
        #10;

        D = 3'b101;
        #10;

        D = 3'b110;
        #7;

        IMARn = 1;
        #23;

        $finish;
    end

endmodule
