`timescale 1ns / 1ps
// 指令寄存器

module IR(
    input wire CLK, // 时钟
    input wire IIRn, // 指令输入使能
    input wire [7:0] Din, // 输入数据（操作码）
    output wire LD, // 加载
    output wire MOV, // 移动
    output wire ADD, // 加
    output wire SUB, // 减
    output wire SHL, // 左移
    output wire SHR, // 右移
    output wire AND, // 与
    output wire OR, // 或
    output wire NOT, // 非
    output wire XOR, // 异或
    output wire JMP, // 跳转
    output wire SWAP, // 交换
    output wire HALT // 停机
);

    reg [7:0] opcode;

    always @(posedge CLK) begin
        if (!IIRn) begin
            opcode <= Din;
        end
    end

    assign LD = opcode[7] & ~opcode[6] & ~opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign MOV = ~opcode[7] & opcode[6] & ~opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign ADD = ~opcode[7] & ~opcode[6] & opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign SUB = ~opcode[7] & ~opcode[6] & ~opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign SHL = opcode[7] & opcode[6] & ~opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign SHR = opcode[7] & ~opcode[6] & opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign AND = opcode[7] & ~opcode[6] & ~opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign OR = ~opcode[7] & opcode[6] & opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign NOT = ~opcode[7] & opcode[6] & ~opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign XOR = ~opcode[7] & ~opcode[6] & opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign JMP = opcode[7] & opcode[6] & opcode[5] & ~opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign SWAP = opcode[7] & opcode[6] & ~opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];
    assign HALT = opcode[7] & opcode[6] & opcode[5] & opcode[4] & ~opcode[3] & ~opcode[2] & ~opcode[1] & ~opcode[0];

endmodule
