`timescale 1ns / 1ps
//结果寄存器

module SR(
    input CLK, // 时钟
    input IADDn, // 加
    input ISUBn, // 减
    input ISHLn, // 左移
    input ISHRn, // 右移
    input IANDn, // 与
    input IORn, // 或
    input INOTn, // 非
    input IXORn, // 异或
    input IJMPn, // 跳转
    input ESRn, // 输出使能信号
    input [7:0] Dsrin, // 来自ALU的输入数据
    output reg [7:0] Dout // 向外部总线输出数据
);

    reg [7:0] Dsrout;

    always @(posedge CLK) begin
        if (!IADDn || !ISUBn || !ISHLn || !ISHRn || !IANDn || !IORn || !INOTn || !IXORn || !IJMPn) begin
            Dsrout <= Dsrin;
        end
    end

    always @(*) begin
        if (!ESRn) begin
            Dout <= Dsrout;
        end else begin
            Dout <= 8'bz;
        end
    end
    
endmodule
