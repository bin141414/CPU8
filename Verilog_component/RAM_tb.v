`timescale 1ns / 1ps
// 程序存储器（RAM）仿真

module RAM_tb;

    reg CEn;
    reg WE;
    reg SE;
    reg [4:0] addr_se;
    reg [4:0] addr;
    reg [7:0] din;

    wire [7:0] data;

    integer i;

    RAM uut (
        .CEn(CEn),
        .WE(WE),
        .SE(SE),
        .addr_se(addr_se),
        .addr(addr),
        .din(din),
        .data(data)
    );

    initial begin

        // 初始化信号
        CEn = 1;
        WE = 0;
        SE = 0;
        addr_se = 5'b00000;
        addr = 5'b00000;
        din = 8'b00000000;

        // 测试1: 验证初始化内容
        #10 CEn = 0;
        for (i = 0; i < 27; i = i + 1) begin
            addr = i[4:0];
            #10;
        end

        // 测试2: 写入操作
        #10 WE = 1;
        addr = 5'b11111; // 选择地址31
        din = 8'b11111111;
        #10;

        // 测试3: 读取刚才写入的内容
        WE = 0;
        #10;

        // 测试4: 选择写入操作
        #10 SE = 1;
        addr_se = 5'b11110; // 选择地址30
        din = 8'b10101010;
        #10;

        // 测试5: 读取刚才选择写入的内容
        SE = 0;
        addr = 5'b11110;
        #10;

        // 测试6: 使能信号为高时的高阻态
        #10 CEn = 1;
        #10;
        
        $finish;
    end
endmodule
