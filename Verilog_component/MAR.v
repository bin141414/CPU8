`timescale 1ns / 1ps
// 地址寄存器

module MAR(
    input wire CLK, // 时钟信号
    input wire IMARn, // 使能信号
    input wire [4:0] D, // 输入数据（地址位）
    output reg [4:0] ABUS // 地址总线输出
);

    always @(posedge CLK) begin
        if (!IMARn) begin
            ABUS <= D;
        end
    end

endmodule
