`timescale 1ns / 1ps
//结果寄存器仿真

module SR_tb;

    reg CLK;
    reg IADDn;
    reg ISUBn;
    reg ISHLn;
    reg ISHRn;
    reg IANDn;
    reg IORn;
    reg INOTn;
    reg IXORn;
    reg IJMPn;
    reg ESRn;
    reg [7:0] Dsrin;
    wire [7:0] Dout;

    SR uut(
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
        .Dout(Dout)
    );

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin
        // 初始化所有输入信号
        IADDn = 1; ISUBn = 1; ISHLn = 1; ISHRn = 1;
        IANDn = 1; IORn = 1; INOTn = 1; IXORn = 1; IJMPn = 1;
        ESRn = 1;
        Dsrin = 8'h00;

        // 测试加法操作
        #20 IADDn = 0; 
        ESRn = 1;
        Dsrin = 8'h07;
        #10 IADDn = 1;
        #10 ESRn = 0;
        #10;

        // 测试减法操作
        #20 ISUBn = 0; 
        ESRn = 1;
        Dsrin = 8'h08;
        #10 ISUBn = 1;
        #10 ESRn = 0;
        #10;

        // 测试左移操作
        #20 ISHLn = 0; 
        ESRn = 1;
        Dsrin = 8'h09;
        #10 ISHLn = 1;
        #10 ESRn = 0;
        #10;

        // 测试右移操作
        #20 ISHRn = 0; 
        ESRn = 1;
        Dsrin = 8'h0A;
        #10 ISHRn = 1;
        #10 ESRn = 0;
        #10;

        // 测试与操作
        #20 IANDn = 0; 
        ESRn = 1;
        Dsrin = 8'h0B;
        #10 IANDn = 1;
        #10 ESRn = 0;
        #10;

        // 测试或操作
        #20 IORn = 0; 
        ESRn = 1;
        Dsrin = 8'h0C;
        #10 IORn = 1;
        #10 ESRn = 0;
        #10;

        // 测试非操作
        #20 INOTn = 0; 
        ESRn = 1;
        Dsrin = 8'h0D;
        #10 INOTn = 1;
        #10 ESRn = 0;
        #10;

        // 测试异或操作
        #20 IXORn = 0; 
        ESRn = 1;
        Dsrin = 8'h0E;
        #10 IXORn = 1;
        #10 ESRn = 0;
        #10;

        // 测试跳转操作
        #20 IJMPn = 0; 
        ESRn = 1;
        Dsrin = 8'h0F;
        #10 IJMPn = 1;
        #10 ESRn = 0;
        #10;

        // 测试高阻态
        #20 ESRn = 1;
        #10;

        $finish;
    end

endmodule