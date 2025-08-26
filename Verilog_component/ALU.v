`timescale 1ns / 1ps
//算术逻辑单元

module ALU(
    input IADDn, // 加
    input ISUBn, // 减
    input ISHLn, // 左移
    input ISHRn, // 右移
    input IANDn, // 与
    input IORn, // 或
    input INOTn, // 非
    input IXORn, // 异或
    input IJMPn, // 跳转
    input IMOVn, // 传送
    input ISWAPn, // 交换
    input [7:0] DinA,
    input [7:0] Din,
    output reg [7:0] Dout
);

    wire [7:0] Dout_add;
    wire [7:0] Dout_sub;
    wire [7:0] Dout_shl;
    wire [7:0] Dout_shr;
    wire [7:0] Dout_and;
    wire [7:0] Dout_or;
    wire [7:0] Dout_not;
    wire [7:0] Dout_xor;
    wire [7:0] Dout_jmp;
    wire [7:0] Dout_mov;
    wire [7:0] Dout_swap;

    assign Dout_add = DinA + Din;
    assign Dout_sub = DinA - Din;
    assign Dout_shl = DinA << Din;
    assign Dout_shr = DinA >> Din;
    assign Dout_and = DinA & Din;
    assign Dout_or = DinA | Din;
    assign Dout_not = ~DinA;
    assign Dout_xor = DinA ^ Din;
    assign Dout_jmp = DinA;
    assign Dout_mov = DinA;
    assign Dout_swap = DinA;

    always @(*) begin
        if (!IADDn)
            Dout <= Dout_add;
        else if (!ISUBn)
            Dout <= Dout_sub;
        else if (!ISHLn)
            Dout <= Dout_shl;
        else if (!ISHRn)
            Dout <= Dout_shr;
        else if (!IANDn)
            Dout <= Dout_and;
        else if (!IORn)
            Dout <= Dout_or;
        else if (!INOTn)
            Dout <= Dout_not;
        else if (!IXORn)
            Dout <= Dout_xor;
        else if (!IJMPn)
            Dout <= Dout_jmp;
        else if (!IMOVn)
            Dout <= Dout_mov;
        else if (!ISWAPn)
            Dout <= Dout_swap;
        else
            Dout <= 8'b0;
    end
    
endmodule
