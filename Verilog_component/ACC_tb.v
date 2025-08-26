`timescale 1ns / 1ps
//寄存器组仿真

module ACC_tb;

    reg CLK;
    reg IAn, EAn, IMOVn, ISWAPn;
    reg [7:0] DinA, DinB;
    wire [7:0] QA, QB, Dout;

    ACC uut (
        .CLK(CLK),
        .IAn(IAn),
        .EAn(EAn),
        .IMOVn(IMOVn),
        .ISWAPn(ISWAPn),
        .DinA(DinA),
        .DinB(DinB),
        .QA(QA),
        .QB(QB),
        .Dout(Dout)
    );

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin

        IAn = 1; EAn = 1; IMOVn = 1; ISWAPn = 1;
        DinA = 8'h00; DinB = 8'h00;

        // 测试1：输入到QA
        #20 IAn = 0; DinA = 8'hA5;
        #20 IAn = 1;
        #20;

        // 测试2：从QA移动到QB
        #20 IMOVn = 0;
        #20 IMOVn = 1;
        #20;

        // 测试3：交换QA和QB
        #20 DinB = 8'h3C; ISWAPn = 0;
        #20 ISWAPn = 1;
        #20;

        // 测试4：输出使能
        #20 EAn = 0;
        #20;
        #20 EAn = 1;

        #20;
        $finish;
    end

endmodule
