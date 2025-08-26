`timescale 1ns / 1ps
//8位模型机顶层模块

module CPU_top(
input wire clk,
input wire reset_btn,
input wire WE,
input wire SE,
input wire [4:0] addr_se,
input wire [7:0] din,
output wire LD,
output wire MOV,
output wire ADD,
output wire SUB,
output wire SHL,
output wire SHR,
output wire AND,
output wire OR,
output wire NOT,
output wire XOR,
output wire JMP,
output wire SWAP,
output wire HALT,
output wire [2:0] video_red, //红色像素
output wire [2:0] video_green, //绿色像素
output wire [1:0] video_blue, //蓝色像素
output wire video_hsync, //行同步（水平同步）信
output wire video_vsync, //场同步（垂直同步）信
output wire video_clk, //像素时钟输出
output wire video_de //行数据有效信号，用于区分消隐
);

wire [3:0] D0,D1,D2,D3,D4,D5,D6,D7,D8,D9;
wire [7:0] Dout_ACC;
wire [7:0] BX;
wire [4:0] Q_PC;
wire [4:0] ABUS;
wire [7:0] DBUS_rom;

assign D0 = Dout_ACC / 16;
assign D1 = Dout_ACC % 16;
assign D2 = BX / 16;
assign D3 = BX % 16;
assign D4 = Q_PC / 10;
assign D5 = Q_PC % 10;
assign D6 = ABUS / 10;
assign D7 = ABUS % 10;
assign D8 = DBUS_rom / 16;
assign D9 = DBUS_rom % 16;

CPU8 u1(
    .CLK(clk),
    .CLRn(reset_btn),
    .WE(WE),
    .SE(SE),
    .addr_se(addr_se),
    .din(din),
    .LD(LD),
    .MOV(MOV),
    .ADD(ADD),
    .SUB(SUB),
    .SHL(SHL),
    .SHR(SHR),
    .AND(AND),
    .OR(OR),
    .NOT(NOT),
    .XOR(XOR),
    .JMP(JMP),
    .SWAP(SWAP),
    .HALT(HALT),
    .Q_PC(Q_PC),
    .ABUS(ABUS),
    .DBUS_rom(DBUS_rom),
    .Dout_ACC(Dout_ACC),
    .BX(BX)
);

lcd_top u2(
    .clk_50M(clk),
    .reset_btn(~reset_btn),
    .countA_shi(D0),
    .countA_ge(D1),
    .countB_shi(D2),
    .countB_ge(D3),
    .countC_shi(D4),
    .countC_ge(D5),
    .countD_shi(D6),
    .countD_ge(D7),
    .countE_shi(D8),
    .countE_ge(D9),
    .LD(LD),
    .MOV(MOV),
    .ADD(ADD),
    .SUB(SUB),
    .SHL(SHL),
    .SHR(SHR),
    .AND(AND),
    .OR(OR),
    .NOT(NOT),
    .XOR(XOR),
    .JMP(JMP),
    .SWAP(SWAP),
    .HALT(HALT),
    //图像输出信号
    .video_red(video_red), //红色像素
    .video_green(video_green), //绿色像素
    .video_blue(video_blue), //蓝色像素
    .video_hsync(video_hsync), //行同步（水平同步）信
    .video_vsync(video_vsync), //场同步（垂直同步）信
    .video_clk(video_clk), //像素时钟输出
    .video_de(video_de) //行数据有效信号，用于区分消隐
);
endmodule 
