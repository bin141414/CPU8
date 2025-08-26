`timescale 1ns / 1ps
//算术逻辑单元仿真

module ALU_tb;

    reg IADDn;
    reg ISUBn;
    reg ISHLn;
    reg ISHRn;
    reg IANDn;
    reg IORn;
    reg INOTn;
    reg IXORn;
    reg IJMPn;
    reg IMOVn;
    reg ISWAPn;
    reg [7:0] DinA;
    reg [7:0] Din;
    wire [7:0] Dout;

    ALU uut (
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
        .DinA(DinA),
        .Din(Din),
        .Dout(Dout)
    );

    initial begin

        IADDn = 1;
        ISUBn = 1;
        ISHLn = 1;
        ISHRn = 1;
        IANDn = 1;
        IORn = 1;
        INOTn = 1;
        IXORn = 1;
        IJMPn = 1;
        IMOVn = 1;
        ISWAPn = 1;
        DinA = 8'b00000000;
        Din = 8'b00000000;

        // 加法测试
        #10 DinA = 8'b00001111; Din = 8'b00000001; IADDn = 0;
        #10 IADDn = 1;

        // 减法测试
        #10 DinA = 8'b00001111; Din = 8'b00000001; ISUBn = 0;
        #10 ISUBn = 1;

        // 左移测试
        #10 DinA = 8'b00001111; Din = 8'b00000010; ISHLn = 0;
        #10 ISHLn = 1;

        // 右移测试
        #10 DinA = 8'b00001111; Din = 8'b00000010; ISHRn = 0;
        #10 ISHRn = 1;

        // 与操作测试
        #10 DinA = 8'b00001111; Din = 8'b11110000; IANDn = 0;
        #10 IANDn = 1;

        // 或操作测试
        #10 DinA = 8'b00001111; Din = 8'b11110000; IORn = 0;
        #10 IORn = 1;

        // 非操作测试
        #10 DinA = 8'b00001111; INOTn = 0;
        #10 INOTn = 1;

        // 异或操作测试
        #10 DinA = 8'b00001111; Din = 8'b11110000; IXORn = 0;
        #10 IXORn = 1;

        // 跳转测试
        #10 DinA = 8'b10101010; IJMPn = 0;
        #10 IJMPn = 1;

        // 传送操作测试
        #10 DinA = 8'b01010101; IMOVn = 0;
        #10 IMOVn = 1;

        // 交换操作测试
        #10 DinA = 8'b11001100; ISWAPn = 0;
        #10 ISWAPn = 1;

        #20 $finish;
    end

endmodule
