`timescale 1ns / 1ps
//程序计数器

module PC(
    input wire CLK, // 时钟
    input wire IPC, // 计数使能
    input wire CLRn, // 异步清除信号
    input wire IJMPn, // 跳转
    input wire [7:0] J, // 跳转地址
    output reg [4:0] Q // 3位输出地址
);

    always @(posedge CLK or negedge CLRn) begin
        if (!CLRn) begin
            Q <= 5'b00000;
        end
        else if (!IJMPn) begin
            Q <= J[4:0]; // 取低5位作为新地址
        end
        else if (IPC) begin
            Q <= Q + 1;
        end
    end

endmodule
