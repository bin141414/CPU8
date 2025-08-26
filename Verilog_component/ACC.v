`timescale 1ns / 1ps
//寄存器组

module ACC(
    input CLK, // 时钟
    input IAn, // AX输入使能
    input EAn, // AX输出使能
    input IMOVn, // 移动
    input ISWAPn, // 交换
    input [7:0] DinA, // 输入数据总线
    input [7:0] DinB, // 输入数据总线
    output reg [7:0] QA, // AX寄存器输出
    output reg [7:0] QB, // BX寄存器输出
    output [7:0] Dout // 数据输出总线
);

    always @(posedge CLK) begin
        if (!IAn) begin
            QA <= DinA;
        end
        if (!IMOVn) begin
            QB <= QA;
        end
        if (!ISWAPn) begin
            QA <= QB;
            QB <= DinB;
        end
    end

    assign Dout = !EAn ? QA : 8'bzzzz_zzzz;

endmodule
