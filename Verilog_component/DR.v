`timescale 1ns / 1ps
//数据寄存器

module DR(
    input wire CLK, // 时钟
    input wire EDR, // 使能数据输出的控制信号，低电平有效
    input wire IDR, // 数据输入使能信号，高电平有效
    input wire [7:0] DBUS, // 输入数据总线
    output wire [7:0] dbus // 输出数据总线
);

    wire LE;
    assign LE = CLK & IDR;

    reg [7:0] QF;
    assign dbus = ~EDR ? QF : 8'bzzzz_zzzz;
    always @(LE or DBUS) begin
        if (LE)
            QF <= DBUS;
    end

endmodule
