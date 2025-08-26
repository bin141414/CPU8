`timescale 1ns / 1ps
// 程序存储器（RAM）

module RAM(
    input wire CEn, // 使能
    input wire WE, // 写使能
    input wire SE, // 选择
    input wire [4:0] addr_se, // 选择地址
    input wire [4:0] addr, // 地址
    input wire [7:0] din,   // 数据输入
    output reg [7:0] data   // 数据输出
);

    // 定义32x8位的存储器
    reg [7:0] mem [0:31];
    integer i;

    // 初始化存储器
    initial begin
        mem[0] = 8'b1000_0000; // LD(80)
        mem[1] = 8'b0000_0011; // 3(03)
        mem[2] = 8'b0010_0000; // ADD(20)
        mem[3] = 8'b0000_0100; // 4(04) 
        mem[4] = 8'b0001_0000; // SUB(10)
        mem[5] = 8'b0000_0010; // 2(02)
        mem[6] = 8'b0100_0000; // MOV(40)
        mem[7] = 8'b0000_0000; // 0(00)
        mem[8] = 8'b1100_0000; // SHL(C0)
        mem[9] = 8'b0000_0001; // 1(01)
        mem[10] = 8'b1010_0000; // SHR(A0)
        mem[11] = 8'b0000_0001; // 1(01)
        mem[12] = 8'b1001_0000; // AND(90)
        mem[13] = 8'b0000_0011; // 3(03)
        mem[14] = 8'b1110_0000; // JMP(E0)
        mem[15] = 8'b0001_0010; // 18(12)
        mem[16] = 8'b0010_0000; // ADD(20)
        mem[17] = 8'b0000_0100; // 4(04)
        mem[18] = 8'b1101_0000; // SWAP(D0)
        mem[19] = 8'b0000_0000; // 0(00)
        mem[20] = 8'b0110_0000; // OR(60)
        mem[21] = 8'b0000_0011; // 3(03)
        mem[22] = 8'b0101_0000; // NOT(50)
        mem[23] = 8'b0000_0000; // 0(00)
        mem[24] = 8'b0011_0000; // XOR(30)
        mem[25] = 8'b1111_1111; // 255(FF)
        mem[26] = 8'b1111_0000; // HALT(F0)
        // 初始化其余地址为HALT
        for (i = 27; i < 32; i = i + 1) begin
            mem[i] = 8'b1111_0000;
        end
    end

    // 读写操作
    always @(*) begin
        if (CEn) begin
            data = 8'bzzzz_zzzz; // 高阻态
        end else if (WE) begin
            // 直接写
            data = din;
        end else begin
            // 读
            data = mem[addr];
        end
        if (SE) begin
            // 选择写
            mem[addr_se] = din;
        end
    end

endmodule
