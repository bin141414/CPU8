`default_nettype none `timescale 1ns / 1ps

module lcd_top (
    input wire clk_50M,
    input wire reset_btn,
    input wire [3:0] countA_shi,
    input wire [3:0] countA_ge,
    input wire [3:0] countB_shi,
    input wire [3:0] countB_ge,
    input wire [3:0] countC_shi,
    input wire [3:0] countC_ge,
    input wire [3:0] countD_shi,
    input wire [3:0] countD_ge,
    input wire [3:0] countE_shi,
    input wire [3:0] countE_ge,
    input wire LD,
    input wire MOV,
    input wire ADD,
    input wire SUB,
    input wire SHL,
    input wire SHR,
    input wire AND,
    input wire OR,
    input wire NOT,
    input wire XOR,
    input wire JMP,
    input wire SWAP,
    input wire HALT,
     //图像输出信号
    output wire [2:0] video_red, //红色像素
    output wire [2:0] video_green, //绿色像素
    output wire [1:0] video_blue, //蓝色像素
    output wire video_hsync, //行同步
    output wire video_vsync, //场同步
    output wire video_clk, //像素时钟输出
    output wire video_de //行数据有效信号，用于区分消隐
);

    logic clk_pix;
    logic clk_pix_locked;


    clock_divider clock_div_inst (
        .clk(clk_50M),
        .rst(reset_btn),
        .clk_div(clk_pix)
    );

    wire [15:0] line_2_ascii;
    
    dvi_module dvi_inst (
    .clk(clk_pix),
    .clk_locked(reset_btn),
    .video_red(video_red),
    .video_green(video_green),
    .video_blue(video_blue),
    .video_hsync(video_hsync),
    .video_vsync(video_vsync),
    .video_clk(video_clk),
    .video_de(video_de),
    .line_0_ascii(line_0),
    .line_1_ascii(line_1),
    // .line_2_number()
    .line_2_number(number)
    // .line_2_ascii_to_top(line_2_ascii)
    );

    //line_2_ascii[15:0];

    wire [79:0] line_0;
    wire [79:0] line_1;

    wire [7:0] countA_shi_ascii;
    wire [7:0] countA_ge_ascii;
    wire [7:0] countB_shi_ascii;
    wire [7:0] countB_ge_ascii;
    wire [7:0] countC_shi_ascii;
    wire [7:0] countC_ge_ascii;
    wire [7:0] countD_shi_ascii;
    wire [7:0] countD_ge_ascii;
    wire [7:0] countE_shi_ascii;
    wire [7:0] countE_ge_ascii;
    reg [7:0] countF_1_ascii_reg;
    wire [7:0] countF_1_ascii = countF_1_ascii_reg;
    reg [7:0] countF_2_ascii_reg;
    wire [7:0] countF_2_ascii = countF_2_ascii_reg;
    reg [7:0] countF_3_ascii_reg;
    wire [7:0] countF_3_ascii = countF_3_ascii_reg;
    reg [7:0] countF_4_ascii_reg;
    wire [7:0] countF_4_ascii = countF_4_ascii_reg;
    assign countA_shi_ascii = (countA_shi < 4'd10) ? (countA_shi + 8'h30) : (countA_shi + 8'h37);
    assign countA_ge_ascii = (countA_ge < 4'd10) ? (countA_ge + 8'h30) : (countA_ge + 8'h37);
    assign countB_shi_ascii = (countB_shi < 4'd10) ? (countB_shi + 8'h30) : (countB_shi + 8'h37);
    assign countB_ge_ascii = (countB_ge < 4'd10) ? (countB_ge + 8'h30) : (countB_ge + 8'h37);
    assign countC_shi_ascii = (countC_shi < 4'd10) ? (countC_shi + 8'h30) : (countC_shi + 8'h37);
    assign countC_ge_ascii = (countC_ge < 4'd10) ? (countC_ge + 8'h30) : (countC_ge + 8'h37);
    assign countD_shi_ascii = (countD_shi < 4'd10) ? (countD_shi + 8'h30) : (countD_shi + 8'h37);
    assign countD_ge_ascii = (countD_ge < 4'd10) ? (countD_ge + 8'h30) : (countD_ge + 8'h37);
    assign countE_shi_ascii = (countE_shi < 4'd10) ? (countE_shi + 8'h30) : (countE_shi + 8'h37);
    assign countE_ge_ascii = (countE_ge < 4'd10) ? (countE_ge + 8'h30) : (countE_ge + 8'h37);

    always @(*) begin
    if (LD)        {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h4C, 8'h44, 8'h20, 8'h20}; // "LD  "
    else if (MOV)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h4D, 8'h4F, 8'h56, 8'h20}; // "MOV "
    else if (ADD)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h41, 8'h44, 8'h44, 8'h20}; // "ADD "
    else if (SUB)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h53, 8'h55, 8'h42, 8'h20}; // "SUB "
    else if (SHL)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h53, 8'h48, 8'h4C, 8'h20}; // "SHL "
    else if (SHR)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h53, 8'h48, 8'h52, 8'h20}; // "SHR "
    else if (AND)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h41, 8'h4E, 8'h44, 8'h20}; // "AND "
    else if (OR)   {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h4F, 8'h52, 8'h20, 8'h20}; // "OR  "
    else if (NOT)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h4E, 8'h4F, 8'h54, 8'h20}; // "NOT "
    else if (XOR)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h58, 8'h4F, 8'h52, 8'h20}; // "XOR "
    else if (JMP)  {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h4A, 8'h4D, 8'h50, 8'h20}; // "JMP "
    else if (SWAP) {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h53, 8'h57, 8'h41, 8'h50}; // "SWAP"
    else if (HALT) {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h48, 8'h41, 8'h4C, 8'h54}; // "HALT"
    else           {countF_1_ascii_reg,countF_2_ascii_reg,countF_3_ascii_reg,countF_4_ascii_reg} = {8'h20, 8'h20, 8'h20, 8'h20}; // "    "
end

    assign line_0 = {countC_shi_ascii,countC_ge_ascii,8'h20,countA_shi_ascii, countA_ge_ascii, 8'h20, countF_1_ascii,countF_2_ascii,countF_3_ascii,countF_4_ascii};
    assign line_1 = {countD_shi_ascii,countD_ge_ascii,8'h20,countB_shi_ascii, countB_ge_ascii, 8'h20, countE_shi_ascii,countE_ge_ascii,8'h20,8'h20};

localparam CNT_1S = 27'd50_000_000;
reg [26:0] cnt;
wire cnt_eq_1s;
assign cnt_eq_1s = cnt==(CNT_1S-1);
always @(posedge clk_50M)
begin
    if (reset_btn)
    begin
        cnt <= 27'd0;
    end
    else if (cnt_eq_1s)
    begin
        cnt <= 27'd0;
    end
    else
    begin
        cnt <= cnt + 1'b1;
    end
end

reg [7:0] ascii;
always @(posedge clk_50M)
begin
    if (reset_btn)
    begin
        ascii <= 8'd0;
    end
    else if (cnt_eq_1s)
    begin
        if (ascii == 8'd9)
        begin
            ascii <= 8'd0;
        end
        else
        begin
            ascii <= ascii + 1'b1;
        end
    end
end

reg [4:0] number;
always @(posedge clk_50M)
begin
    if (reset_btn)
    begin
        number <= 5'h0;
    end
    else if (cnt_eq_1s)
    begin
        number <= number + 5'b1;
    end
end

endmodule

module ascii_rom_async (
    input  wire  [10:0] addr,
    output reg   [7:0] data
);

always @(*) begin
    case (addr)
        // code x30 (0)
			11'h300: data = 8'b00000000;	//
			11'h301: data = 8'b00000000;	//
			11'h302: data = 8'b00111000;	//  ***  
			11'h303: data = 8'b01101100;	// ** **
			11'h304: data = 8'b11000110;	//**   **
			11'h305: data = 8'b11000110;	//**   **
			11'h306: data = 8'b11000110;	//**   **
			11'h307: data = 8'b11000110;	//**   **
			11'h308: data = 8'b11000110;	//**   **
			11'h309: data = 8'b11000110;	//**   **
			11'h30a: data = 8'b01101100;	// ** **
			11'h30b: data = 8'b00111000;	//  ***
			11'h30c: data = 8'b00000000;	//
			11'h30d: data = 8'b00000000;	//
			11'h30e: data = 8'b00000000;	//
			11'h30f: data = 8'b00000000;	//
			// code x31 (1)
			11'h310: data = 8'b00000000;	//
			11'h311: data = 8'b00000000;	//
			11'h312: data = 8'b00011000;	//   **  
			11'h313: data = 8'b00111000;	//  ***
			11'h314: data = 8'b01111000;	// ****
			11'h315: data = 8'b00011000;	//   **
			11'h316: data = 8'b00011000;	//   **
			11'h317: data = 8'b00011000;	//   **
			11'h318: data = 8'b00011000;	//   **
			11'h319: data = 8'b00011000;	//   **
			11'h31a: data = 8'b01111110;	// ******
			11'h31b: data = 8'b01111110;	// ******
			11'h31c: data = 8'b00000000;	//
			11'h31d: data = 8'b00000000;	//
			11'h31e: data = 8'b00000000;	//
			11'h31f: data = 8'b00000000;	//
			// code x32 (2)
			11'h320: data = 8'b00000000;	//
			11'h321: data = 8'b00000000;	//
			11'h322: data = 8'b11111110;	//*******  
			11'h323: data = 8'b11111110;	//*******
			11'h324: data = 8'b00000110;	//     **
			11'h325: data = 8'b00000110;	//     **
			11'h326: data = 8'b11111110;	//*******
			11'h327: data = 8'b11111110;	//*******
			11'h328: data = 8'b11000000;	//**
			11'h329: data = 8'b11000000;	//**
			11'h32a: data = 8'b11111110;	//*******
			11'h32b: data = 8'b11111110;	//*******
			11'h32c: data = 8'b00000000;	//
			11'h32d: data = 8'b00000000;	//
			11'h32e: data = 8'b00000000;	//
			11'h32f: data = 8'b00000000;	//
			// code x33 (3)
			11'h330: data = 8'b00000000;	//
			11'h331: data = 8'b00000000;	//
			11'h332: data = 8'b11111110;	//*******  
			11'h333: data = 8'b11111110;	//*******
			11'h334: data = 8'b00000110;	//     **
			11'h335: data = 8'b00000110;	//     **
			11'h336: data = 8'b00111110;	//  *****
			11'h337: data = 8'b00111110;	//  *****
			11'h338: data = 8'b00000110;	//     **
			11'h339: data = 8'b00000110;	//     **
			11'h33a: data = 8'b11111110;	//*******
			11'h33b: data = 8'b11111110;	//*******
			11'h33c: data = 8'b00000000;	//
			11'h33d: data = 8'b00000000;	//
			11'h33e: data = 8'b00000000;	//
			11'h33f: data = 8'b00000000;	//
			// code x34 (4)
			11'h340: data = 8'b00000000;	//
			11'h341: data = 8'b00000000;	//
			11'h342: data = 8'b11000110;	//**   **  
			11'h343: data = 8'b11000110;	//**   **
			11'h344: data = 8'b11000110;	//**   **
			11'h345: data = 8'b11000110;	//**   **
			11'h346: data = 8'b11111110;	//*******
			11'h347: data = 8'b11111110;	//*******
			11'h348: data = 8'b00000110;	//     **
			11'h349: data = 8'b00000110;	//     **
			11'h34a: data = 8'b00000110;	//     **
			11'h34b: data = 8'b00000110;	//     **
			11'h34c: data = 8'b00000000;	//
			11'h34d: data = 8'b00000000;	//
			11'h34e: data = 8'b00000000;	//
			11'h34f: data = 8'b00000000;	//
			// code x35 (5)
			11'h350: data = 8'b00000000;	//
			11'h351: data = 8'b00000000;	//
			11'h352: data = 8'b11111110;	//*******  
			11'h353: data = 8'b11111110;	//*******
			11'h354: data = 8'b11000000;	//**
			11'h355: data = 8'b11000000;	//**
			11'h356: data = 8'b11111110;	//*******
			11'h357: data = 8'b11111110;	//*******
			11'h358: data = 8'b00000110;	//     **
			11'h359: data = 8'b00000110;	//     **
			11'h35a: data = 8'b11111110;	//*******
			11'h35b: data = 8'b11111110;	//*******
			11'h35c: data = 8'b00000000;	//
			11'h35d: data = 8'b00000000;	//
			11'h35e: data = 8'b00000000;	//
			11'h35f: data = 8'b00000000;	//
			// code x36 (6)
			11'h360: data = 8'b00000000;	//
			11'h361: data = 8'b00000000;	//
			11'h362: data = 8'b11111110;	//*******  
			11'h363: data = 8'b11111110;	//*******
			11'h364: data = 8'b11000000;	//**
			11'h365: data = 8'b11000000;	//**
			11'h366: data = 8'b11111110;	//*******
			11'h367: data = 8'b11111110;	//*******
			11'h368: data = 8'b11000110;	//**   **
			11'h369: data = 8'b11000110;	//**   **
			11'h36a: data = 8'b11111110;	//*******
			11'h36b: data = 8'b11111110;	//*******
			11'h36c: data = 8'b00000000;	//
			11'h36d: data = 8'b00000000;	//
			11'h36e: data = 8'b00000000;	//
			11'h36f: data = 8'b00000000;	//
			// code x37 (7)
			11'h370: data = 8'b00000000;	//
			11'h371: data = 8'b00000000;	//
			11'h372: data = 8'b11111110;	//*******  
			11'h373: data = 8'b11111110;	//*******
			11'h374: data = 8'b00000110;	//     **
			11'h375: data = 8'b00000110;	//     **
			11'h376: data = 8'b00000110;	//     **
			11'h377: data = 8'b00000110;	//     **
			11'h378: data = 8'b00000110;	//     **
			11'h379: data = 8'b00000110;	//     **
			11'h37a: data = 8'b00000110;	//     **
			11'h37b: data = 8'b00000110;	//     **
			11'h37c: data = 8'b00000000;	//
			11'h37d: data = 8'b00000000;	//
			11'h37e: data = 8'b00000000;	//
			11'h37f: data = 8'b00000000;	//
			// code x38 (8)
			11'h380: data = 8'b00000000;	//
			11'h381: data = 8'b00000000;	//
			11'h382: data = 8'b11111110;	//*******  
			11'h383: data = 8'b11111110;	//*******
			11'h384: data = 8'b11000110;	//**   **
			11'h385: data = 8'b11000110;	//**   **
			11'h386: data = 8'b11111110;	//*******
			11'h387: data = 8'b11111110;	//*******
			11'h388: data = 8'b11000110;	//**   **
			11'h389: data = 8'b11000110;	//**   **
			11'h38a: data = 8'b11111110;	//*******
			11'h38b: data = 8'b11111110;	//*******
			11'h38c: data = 8'b00000000;	//
			11'h38d: data = 8'b00000000;	//
			11'h38e: data = 8'b00000000;	//
			11'h38f: data = 8'b00000000;	//
			// code x39 (9)
			11'h390: data = 8'b00000000;	//
			11'h391: data = 8'b00000000;	//
			11'h392: data = 8'b11111110;	//*******  
			11'h393: data = 8'b11111110;	//*******
			11'h394: data = 8'b11000110;	//**   **
			11'h395: data = 8'b11000110;	//**   **
			11'h396: data = 8'b11111110;	//*******
			11'h397: data = 8'b11111110;	//*******
			11'h398: data = 8'b00000110;	//     **
			11'h399: data = 8'b00000110;	//     **
			11'h39a: data = 8'b11111110;	//*******
			11'h39b: data = 8'b11111110;	//*******
			11'h39c: data = 8'b00000000;	//
			11'h39d: data = 8'b00000000;	//
			11'h39e: data = 8'b00000000;	//
			11'h39f: data = 8'b00000000;	//
			// code x3a (:)
			11'h3a0: data = 8'b00000000;	//
			11'h3a1: data = 8'b00000000;	//
			11'h3a2: data = 8'b00000000;	//
			11'h3a3: data = 8'b00000000;	//
			11'h3a4: data = 8'b00011000;	//   **
			11'h3a5: data = 8'b00011000;	//   **
			11'h3a6: data = 8'b00000000;	//
			11'h3a7: data = 8'b00000000;	//
			11'h3a8: data = 8'b00011000;	//   **
			11'h3a9: data = 8'b00011000;	//   **
			11'h3aa: data = 8'b00000000;	//   
			11'h3ab: data = 8'b00000000;	//   
			11'h3ac: data = 8'b00000000;	//
			11'h3ad: data = 8'b00000000;	//
			11'h3ae: data = 8'b00000000;	//
			11'h3af: data = 8'b00000000;	//
            // code x41 (A)
            11'h410: data = 8'b00000000;	//
            11'h411: data = 8'b00000000;	//
            11'h412: data = 8'b00011000;	//   **
            11'h413: data = 8'b00111100;	//  ****
            11'h414: data = 8'b01100110;	// **  **
            11'h415: data = 8'b01100110;	// **  **
            11'h416: data = 8'b01111110;	// ******
            11'h417: data = 8'b01111110;	// ******
            11'h418: data = 8'b01100110;	// **  **
            11'h419: data = 8'b01100110;	// **  **
            11'h41a: data = 8'b01100110;	// **  **
            11'h41b: data = 8'b01100110;	// **  **
            11'h41c: data = 8'b00000000;	//
            11'h41d: data = 8'b00000000;	//
            11'h41e: data = 8'b00000000;	//
            11'h41f: data = 8'b00000000;	//
            // code x42 (B)
            11'h420: data = 8'b00000000;    //
            11'h421: data = 8'b00000000;    //
            11'h422: data = 8'b11111100;    // ******
            11'h423: data = 8'b11000110;    // **   **
            11'h424: data = 8'b11000110;    // **   **
            11'h425: data = 8'b11000110;    // **   **
            11'h426: data = 8'b11111100;    // ******
            11'h427: data = 8'b11111100;    // ******
            11'h428: data = 8'b11000110;    // **   **
            11'h429: data = 8'b11000110;    // **   **
            11'h42A: data = 8'b11000110;    // **   **
            11'h42B: data = 8'b11111100;    // ******
            11'h42C: data = 8'b00000000;    //
            11'h42D: data = 8'b00000000;    //
            11'h42E: data = 8'b00000000;    //
            11'h42F: data = 8'b00000000;    //
            // code x43 (C)
            11'h430: data = 8'b00000000;    //
            11'h431: data = 8'b00000000;    //
            11'h432: data = 8'b00111100;    //   ****
            11'h433: data = 8'b01100110;    //  **  **
            11'h434: data = 8'b11000010;    // **    *
            11'h435: data = 8'b11000000;    // **
            11'h436: data = 8'b11000000;    // **
            11'h437: data = 8'b11000000;    // **
            11'h438: data = 8'b11000000;    // **    
            11'h439: data = 8'b11000010;    // **    *
            11'h43A: data = 8'b01100110;    //  **  **
            11'h43B: data = 8'b00111100;    //   ****
            11'h43C: data = 8'b00000000;    //
            11'h43D: data = 8'b00000000;    //
            11'h43E: data = 8'b00000000;    //
            11'h43F: data = 8'b00000000;    //
            // code x44 (D)
            11'h440: data = 8'b00000000;    //
            11'h441: data = 8'b00000000;    //
            11'h442: data = 8'b11110000;    // ****
            11'h443: data = 8'b11011000;    // ** **
            11'h444: data = 8'b11001100;    // **  **
            11'h445: data = 8'b11000110;    // **   **
            11'h446: data = 8'b11000110;    // **   **
            11'h447: data = 8'b11000110;    // **   **
            11'h448: data = 8'b11000110;    // **   **
            11'h449: data = 8'b11001100;    // **  **
            11'h44A: data = 8'b11011000;    // ** **
            11'h44B: data = 8'b11110000;    // ****
            11'h44C: data = 8'b00000000;    //
            11'h44D: data = 8'b00000000;    //
            11'h44E: data = 8'b00000000;    //
            11'h44F: data = 8'b00000000;    //
            // code x45 (E)
            11'h450: data = 8'b00000000;    //
            11'h451: data = 8'b00000000;    //
            11'h452: data = 8'b11111110;    // *******
            11'h453: data = 8'b11111110;    // *******
            11'h454: data = 8'b11000000;    // **
            11'h455: data = 8'b11000000;    // **
            11'h456: data = 8'b11111100;    // ******
            11'h457: data = 8'b11111100;    // ******
            11'h458: data = 8'b11000000;    // **
            11'h459: data = 8'b11000000;    // **
            11'h45A: data = 8'b11111110;    // *******
            11'h45B: data = 8'b11111110;    // *******
            11'h45C: data = 8'b00000000;    //
            11'h45D: data = 8'b00000000;    //
            11'h45E: data = 8'b00000000;    //
            11'h45F: data = 8'b00000000;    //
            // code x46 (F)
            11'h460: data = 8'b00000000;    //
            11'h461: data = 8'b00000000;    //
            11'h462: data = 8'b11111110;    // *******
            11'h463: data = 8'b11111110;    // *******
            11'h464: data = 8'b11000000;    // **
            11'h465: data = 8'b11000000;    // **
            11'h466: data = 8'b11111100;    // *****
            11'h467: data = 8'b11111100;    // *****
            11'h468: data = 8'b11000000;    // **
            11'h469: data = 8'b11000000;    // **
            11'h46A: data = 8'b11000000;    // **
            11'h46B: data = 8'b11000000;    // **
            11'h46C: data = 8'b00000000;    //
            11'h46D: data = 8'b00000000;    //
            11'h46E: data = 8'b00000000;    //
            11'h46F: data = 8'b00000000;    //
                    // code x47 (G)
            11'h470: data = 8'b00000000;    //
            11'h471: data = 8'b00000000;    //
            11'h472: data = 8'b00111110;    //   *****
            11'h473: data = 8'b01100011;    //  **   **
            11'h474: data = 8'b11000000;    // **
            11'h475: data = 8'b11000000;    // **
            11'h476: data = 8'b11001110;    // **  ***
            11'h477: data = 8'b11001110;    // **  ***
            11'h478: data = 8'b11000011;    // **    **
            11'h479: data = 8'b11000011;    // **    **
            11'h47A: data = 8'b01100011;    //  **   **
            11'h47B: data = 8'b00111110;    //   *****
            11'h47C: data = 8'b00000000;    //
            11'h47D: data = 8'b00000000;    //
            11'h47E: data = 8'b00000000;    //
            11'h47F: data = 8'b00000000;    //
                    // code x48 (H)
            11'h480: data = 8'b00000000;    //
            11'h481: data = 8'b00000000;    //
            11'h482: data = 8'b11000110;    // **   **
            11'h483: data = 8'b11000110;    // **   **
            11'h484: data = 8'b11000110;    // **   **
            11'h485: data = 8'b11000110;    // **   **
            11'h486: data = 8'b11111110;    // *******
            11'h487: data = 8'b11111110;    // *******
            11'h488: data = 8'b11000110;    // **   **
            11'h489: data = 8'b11000110;    // **   **
            11'h48A: data = 8'b11000110;    // **   **
            11'h48B: data = 8'b11000110;    // **   **
            11'h48C: data = 8'b00000000;    //
            11'h48D: data = 8'b00000000;    //
            11'h48E: data = 8'b00000000;    //
            11'h48F: data = 8'b00000000;    //
            // code x49 (I)
            11'h490: data = 8'b00000000;    //
            11'h491: data = 8'b00000000;    //
            11'h492: data = 8'b01111110;    //  ******
            11'h493: data = 8'b01111110;    //  ******
            11'h494: data = 8'b00011000;    //    **
            11'h495: data = 8'b00011000;    //    **
            11'h496: data = 8'b00011000;    //    **
            11'h497: data = 8'b00011000;    //    **
            11'h498: data = 8'b00011000;    //    **
            11'h499: data = 8'b00011000;    //    **
            11'h49A: data = 8'b01111110;    //  ******
            11'h49B: data = 8'b01111110;    //  ******
            11'h49C: data = 8'b00000000;    //
            11'h49D: data = 8'b00000000;    //
            11'h49E: data = 8'b00000000;    //
            11'h49F: data = 8'b00000000;    //
            // code x4A (J)
            11'h4A0: data = 8'b00000000;    //
            11'h4A1: data = 8'b00000000;    //
            11'h4A2: data = 8'b00011110;    //    ****
            11'h4A3: data = 8'b00011110;    //    ****
            11'h4A4: data = 8'b00000110;    //      **
            11'h4A5: data = 8'b00000110;    //      **
            11'h4A6: data = 8'b00000110;    //      **
            11'h4A7: data = 8'b00000110;    //      **
            11'h4A8: data = 8'b11000110;    // **   **
            11'h4A9: data = 8'b11000110;    // **   **
            11'h4AA: data = 8'b01101100;    //  ** **
            11'h4AB: data = 8'b00111100;    //   ****
            11'h4AC: data = 8'b00000000;    //
            11'h4AD: data = 8'b00000000;    //
            11'h4AE: data = 8'b00000000;    //
            11'h4AF: data = 8'b00000000;    //
            // code x4B (K)
            11'h4B0: data = 8'b00000000;    //
            11'h4B1: data = 8'b00000000;    //
            11'h4B2: data = 8'b11000111;    // **   ***
            11'h4B3: data = 8'b11001110;    // **  ***
            11'h4B4: data = 8'b11011100;    // ** ***
            11'h4B5: data = 8'b11111000;    // *****
            11'h4B6: data = 8'b11110000;    // ****
            11'h4B7: data = 8'b11111000;    // *****
            11'h4B8: data = 8'b11011100;    // ** ***
            11'h4B9: data = 8'b11001110;    // **  ***
            11'h4BA: data = 8'b11000111;    // **   ***
            11'h4BB: data = 8'b11000011;    // **    **
            11'h4BC: data = 8'b00000000;    //
            11'h4BD: data = 8'b00000000;    //
            11'h4BE: data = 8'b00000000;    //
            11'h4BF: data = 8'b00000000;    //
            // code x4C (L)
            11'h4C0: data = 8'b00000000;    //
            11'h4C1: data = 8'b00000000;    //
            11'h4C2: data = 8'b11000000;    // **
            11'h4C3: data = 8'b11000000;    // **
            11'h4C4: data = 8'b11000000;    // **
            11'h4C5: data = 8'b11000000;    // **
            11'h4C6: data = 8'b11000000;    // **
            11'h4C7: data = 8'b11000000;    // **
            11'h4C8: data = 8'b11000000;    // **
            11'h4C9: data = 8'b11000000;    // **
            11'h4CA: data = 8'b11111110;    // *******
            11'h4CB: data = 8'b11111110;    // *******
            11'h4CC: data = 8'b00000000;    //
            11'h4CD: data = 8'b00000000;    //
            11'h4CE: data = 8'b00000000;    //
            11'h4CF: data = 8'b00000000;    //
            // code x4D (M)
            11'h4D0: data = 8'b00000000;    //
            11'h4D1: data = 8'b00000000;    //
            11'h4D2: data = 8'b11000110;    // **   **
            11'h4D3: data = 8'b11101110;    // *** ***
            11'h4D4: data = 8'b11111110;    // *******
            11'h4D5: data = 8'b11010110;    // ** * **
            11'h4D6: data = 8'b11010110;    // ** * **
            11'h4D7: data = 8'b11000110;    // **   **
            11'h4D8: data = 8'b11000110;    // **   **
            11'h4D9: data = 8'b11000110;    // **   **
            11'h4DA: data = 8'b11000110;    // **   **
            11'h4DB: data = 8'b11000110;    // **   **
            11'h4DC: data = 8'b00000000;    //
            11'h4DD: data = 8'b00000000;    //
            11'h4DE: data = 8'b00000000;    //
            11'h4DF: data = 8'b00000000;    //
            // code x4E (N)
            11'h4E0: data = 8'b00000000;    //
            11'h4E1: data = 8'b00000000;    //
            11'h4E2: data = 8'b11000110;    // **   **
            11'h4E3: data = 8'b11000110;    // **   **
            11'h4E4: data = 8'b11100110;    // ***  **
            11'h4E5: data = 8'b11110110;    // **** **
            11'h4E6: data = 8'b11011110;    // ** ****
            11'h4E7: data = 8'b11001110;    // **  ***
            11'h4E8: data = 8'b11001110;    // **  ***
            11'h4E9: data = 8'b11000110;    // **   **
            11'h4EA: data = 8'b11000110;    // **   **
            11'h4EB: data = 8'b11000110;    // **   **
            11'h4EC: data = 8'b00000000;    //
            11'h4ED: data = 8'b00000000;    //
            11'h4EE: data = 8'b00000000;    //
            11'h4EF: data = 8'b00000000;    //
            // code x4F (O)
            11'h4F0: data = 8'b00000000;    //
            11'h4F1: data = 8'b00000000;    //
            11'h4F2: data = 8'b00111000;    //   ***
            11'h4F3: data = 8'b01101100;    //  ** **
            11'h4F4: data = 8'b11000110;    // **   **
            11'h4F5: data = 8'b11000110;    // **   **
            11'h4F6: data = 8'b11000110;    // **   **
            11'h4F7: data = 8'b11000110;    // **   **
            11'h4F8: data = 8'b11000110;    // **   **
            11'h4F9: data = 8'b11000110;    // **   **
            11'h4FA: data = 8'b01101100;    //  ** **
            11'h4FB: data = 8'b00111000;    //   ***
            11'h4FC: data = 8'b00000000;    //
            11'h4FD: data = 8'b00000000;    //
            11'h4FE: data = 8'b00000000;    //
            11'h4FF: data = 8'b00000000;    //
            // code x50 (P)
            11'h500: data = 8'b00000000;    //
            11'h501: data = 8'b00000000;    //
            11'h502: data = 8'b11111100;    // ******
            11'h503: data = 8'b11000110;    // **   **
            11'h504: data = 8'b11000110;    // **   **
            11'h505: data = 8'b11000110;    // **   **
            11'h506: data = 8'b11111100;    // ******
            11'h507: data = 8'b11000000;    // **
            11'h508: data = 8'b11000000;    // **
            11'h509: data = 8'b11000000;    // **
            11'h50A: data = 8'b11000000;    // **
            11'h50B: data = 8'b11000000;    // **
            11'h50C: data = 8'b00000000;    //
            11'h50D: data = 8'b00000000;    //
            11'h50E: data = 8'b00000000;    //
            11'h50F: data = 8'b00000000;    //
            // code x51 (Q)
            11'h510: data = 8'b00000000;    //
            11'h511: data = 8'b00000000;    //
            11'h512: data = 8'b00111000;    //   ***
            11'h513: data = 8'b01101100;    //  ** **
            11'h514: data = 8'b11000110;    // **   **
            11'h515: data = 8'b11000110;    // **   **
            11'h516: data = 8'b11000110;    // **   **
            11'h517: data = 8'b11000110;    // **   **
            11'h518: data = 8'b11010110;    // ** * **
            11'h519: data = 8'b11001110;    // **  ***
            11'h51A: data = 8'b01101100;    //  ** **
            11'h51B: data = 8'b00111010;    //   *** *
            11'h51C: data = 8'b00000000;    //
            11'h51D: data = 8'b00000000;    //
            11'h51E: data = 8'b00000000;    //
            11'h51F: data = 8'b00000000;    //
            // code x52 (R)
            11'h520: data = 8'b00000000;    //
            11'h521: data = 8'b00000000;    //
            11'h522: data = 8'b11111100;    // ******
            11'h523: data = 8'b11000110;    // **   **
            11'h524: data = 8'b11000110;    // **   **
            11'h525: data = 8'b11000110;    // **   **
            11'h526: data = 8'b11111100;    // ******
            11'h527: data = 8'b11111000;    // *****
            11'h528: data = 8'b11001100;    // **  **
            11'h529: data = 8'b11000110;    // **   **
            11'h52A: data = 8'b11000011;    // **    **
            11'h52B: data = 8'b11000011;    // **    **
            11'h52C: data = 8'b00000000;    //
            11'h52D: data = 8'b00000000;    //
            11'h52E: data = 8'b00000000;    //
            11'h52F: data = 8'b00000000;    //
            // code x53 (S)
            11'h530: data = 8'b00000000;    //
            11'h531: data = 8'b00000000;    //
            11'h532: data = 8'b01111100;    //  *****
            11'h533: data = 8'b11000110;    // **   **
            11'h534: data = 8'b11000000;    // **
            11'h535: data = 8'b11100000;    // **
            11'h536: data = 8'b01111000;    //  ****
            11'h537: data = 8'b00011100;    //    ***
            11'h538: data = 8'b00000110;    //      **
            11'h539: data = 8'b00000110;    //      **
            11'h53A: data = 8'b11000110;    // **   **
            11'h53B: data = 8'b01111100;    //  *****
            11'h53C: data = 8'b00000000;    //
            11'h53D: data = 8'b00000000;    //
            11'h53E: data = 8'b00000000;    //
            11'h53F: data = 8'b00000000;    //
            // code x54 (T)
            11'h540: data = 8'b00000000;    //
            11'h541: data = 8'b00000000;    //
            11'h542: data = 8'b11111111;    // ********
            11'h543: data = 8'b11111111;    // ********
            11'h544: data = 8'b00011000;    //    **
            11'h545: data = 8'b00011000;    //    **
            11'h546: data = 8'b00011000;    //    **
            11'h547: data = 8'b00011000;    //    **
            11'h548: data = 8'b00011000;    //    **
            11'h549: data = 8'b00011000;    //    **
            11'h54A: data = 8'b00011000;    //    **
            11'h54B: data = 8'b00011000;    //    **
            11'h54C: data = 8'b00000000;    //
            11'h54D: data = 8'b00000000;    //
            11'h54E: data = 8'b00000000;    //
            11'h54F: data = 8'b00000000;    //
            // code x55 (U)
            11'h550: data = 8'b00000000;    //
            11'h551: data = 8'b00000000;    //
            11'h552: data = 8'b11000110;    // **   **
            11'h553: data = 8'b11000110;    // **   **
            11'h554: data = 8'b11000110;    // **   **
            11'h555: data = 8'b11000110;    // **   **
            11'h556: data = 8'b11000110;    // **   **
            11'h557: data = 8'b11000110;    // **   **
            11'h558: data = 8'b11000110;    // **   **
            11'h559: data = 8'b11000110;    // **   **
            11'h55A: data = 8'b01101100;    //  ** **
            11'h55B: data = 8'b00111000;    //   ***
            11'h55C: data = 8'b00000000;    //
            11'h55D: data = 8'b00000000;    //
            11'h55E: data = 8'b00000000;    //
            11'h55F: data = 8'b00000000;    //
            // code x56 (V)
            11'h560: data = 8'b00000000;    //
            11'h561: data = 8'b00000000;    //
            11'h562: data = 8'b11000110;    // **   **
            11'h563: data = 8'b11000110;    // **   **
            11'h564: data = 8'b11000110;    // **   **
            11'h565: data = 8'b11000110;    // **   **
            11'h566: data = 8'b11000110;    // **   **
            11'h567: data = 8'b11000110;    // **   **
            11'h568: data = 8'b01101100;    //  ** **
            11'h569: data = 8'b01101100;    //  ** **
            11'h56A: data = 8'b00111000;    //   ***
            11'h56B: data = 8'b00010000;    //    *
            11'h56C: data = 8'b00000000;    //
            11'h56D: data = 8'b00000000;    //
            11'h56E: data = 8'b00000000;    //
            11'h56F: data = 8'b00000000;    //
            // code x57 (W)
            11'h570: data = 8'b00000000;    //
            11'h571: data = 8'b00000000;    //
            11'h572: data = 8'b11000110;    // **   **
            11'h573: data = 8'b11000110;    // **   **
            11'h574: data = 8'b11000110;    // **   **
            11'h575: data = 8'b11000110;    // **   **
            11'h576: data = 8'b11000110;    // **   **
            11'h577: data = 8'b11010110;    // ** * **
            11'h578: data = 8'b11010110;    // ** * **
            11'h579: data = 8'b11111110;    // *******
            11'h57A: data = 8'b11101110;    // *** ***
            11'h57B: data = 8'b11000110;    // **   **
            11'h57C: data = 8'b00000000;    //
            11'h57D: data = 8'b00000000;    //
            11'h57E: data = 8'b00000000;    //
            11'h57F: data = 8'b00000000;    //
            // code x58 (X)
            11'h580: data = 8'b00000000;    //
            11'h581: data = 8'b00000000;    //
            11'h582: data = 8'b11000110;    // **   **
            11'h583: data = 8'b11000110;    // **   **
            11'h584: data = 8'b01101100;    //  ** **
            11'h585: data = 8'b00111000;    //   ***
            11'h586: data = 8'b00010000;    //    *
            11'h587: data = 8'b00010000;    //    *
            11'h588: data = 8'b00111000;    //   ***
            11'h589: data = 8'b01101100;    //  ** **
            11'h58A: data = 8'b11000110;    // **   **
            11'h58B: data = 8'b11000110;    // **   **
            11'h58C: data = 8'b00000000;    //
            11'h58D: data = 8'b00000000;    //
            11'h58E: data = 8'b00000000;    //
            11'h58F: data = 8'b00000000;    //
            // code x59 (Y)
            11'h590: data = 8'b00000000;    //
            11'h591: data = 8'b00000000;    //
            11'h592: data = 8'b11000110;    // **   **
            11'h593: data = 8'b11000110;    // **   **
            11'h594: data = 8'b01101100;    //  ** **
            11'h595: data = 8'b00111000;    //   ***
            11'h596: data = 8'b00010000;    //    *
            11'h597: data = 8'b00010000;    //    *
            11'h598: data = 8'b00010000;    //    *
            11'h599: data = 8'b00010000;    //    *
            11'h59A: data = 8'b00010000;    //    *
            11'h59B: data = 8'b00010000;    //    *
            11'h59C: data = 8'b00000000;    //
            11'h59D: data = 8'b00000000;    //
            11'h59E: data = 8'b00000000;    //
            11'h59F: data = 8'b00000000;    //
            // code x5A (Z)
            11'h5A0: data = 8'b00000000;    //
            11'h5A1: data = 8'b00000000;    //
            11'h5A2: data = 8'b11111110;    // *******
            11'h5A3: data = 8'b11111110;    // *******
            11'h5A4: data = 8'b00001100;    //     **
            11'h5A5: data = 8'b00011000;    //    **
            11'h5A6: data = 8'b00110000;    //   **
            11'h5A7: data = 8'b01100000;    //  **
            11'h5A8: data = 8'b11000000;    // **
            11'h5A9: data = 8'b10000000;    // *
            11'h5AA: data = 8'b11111110;    // *******
            11'h5AB: data = 8'b11111110;    // *******
            11'h5AC: data = 8'b00000000;    //
            11'h5AD: data = 8'b00000000;    //
            11'h5AE: data = 8'b00000000;    //
            11'h5AF: data = 8'b00000000;    //

            default: data = 8'b00000000;
endcase
end
endmodule

module bin2bcd(
    input wire [4:0] bin,
    output wire [7:0] bcd
);

integer i;

reg [3:0] ones;
reg [3:0] tens;

always @(bin) begin
    ones = 4'b0;
    tens = 4'b0;

    for (i = 4; i >=0; i = i - 1) begin
        if (ones >= 5) begin
            ones = ones + 3;
        end
        if (tens >= 5) begin
            tens = tens + 3;
        end
        tens = {tens[2:0], ones[3]};
        ones = {ones[2:0], bin[i]};
    end
end
assign bcd = {tens, ones};

endmodule

module clock_divider(
    input wire clk,
    input wire rst,
    output reg clk_div
);
always @(posedge clk) begin
    if (rst) begin
        clk_div <= 1'b0;
    end else begin
        clk_div <= ~clk_div;
    end
end
    
endmodule

module dvi_module (
    input wire clk,
    input wire clk_locked,
    
    output wire [2:0] video_red,
    output wire [2:0] video_green,
    output wire [1:0] video_blue,
    output wire       video_hsync,
    output wire       video_vsync,
    output wire       video_clk,
    output wire       video_de,

    input wire [79:0] line_0_ascii,
    input wire [79:0] line_1_ascii,
    input wire [ 4:0] line_2_number,
    output wire [15:0] line_2_ascii_to_top
);

    assign line_2_ascii_to_top = line_2_ascii[15:0];
    wire [ 7:0] line_2_bcd;
    wire [79:0] line_2_ascii;
    bin2bcd bcd_inst (
        .bin(line_2_number),
        .bcd(line_2_bcd)
    );

    assign line_2_ascii[7:0]  = line_2_bcd[3:0] + 8'h30;
    assign line_2_ascii[15:8]  = line_2_bcd[7:4] + 8'h30;
    assign line_2_ascii[79:16] = 64'h0;

    // 显示同步信号和坐标
    localparam CORDW = 10;  // 屏幕坐标宽度（以位为单位）
    logic [CORDW-1:0] sx, sy;
    logic hsync, vsync, de;
    simple_480p display_inst (
        .clk_pix(clk),
        .rst_pix(clk_locked),  //等待时钟锁定
        .sx,
        .sy,
        .hsync,
        .vsync,
        .de
    );

    wire [3:0] column_from_left;
    wire [3:0] line_from_top;
    localparam MAX_COLUMN = 10;
    localparam MAX_LINE = 3;
    assign column_from_left = sx[9:6]; // 每列64位，640/64=10列（最大列）4'b1010
    assign line_from_top = sy[9:7];  // 480 / 128 = 3 lines (MAX line) 4'b0011

    wire [7:0] ascii;
    // wire []
    wire [6:0] column_location;
    assign column_location = column_from_left << 3;
    assign ascii = (line_from_top == 0) ? line_0_ascii[79-column_location -: 8] :
                    (line_from_top == 1) ? line_1_ascii[79-column_location -: 8] :
                    (line_from_top == 2) ? line_2_ascii[79-column_location -: 8] :
                8'b0;

    wire [7:0] ascii_rom_line;

    wire [2:0] ascii_column;
    wire [3:0] ascii_line;
    assign ascii_column = sx[5:3];
    assign ascii_line = sy[6:3];

    ascii_rom_async ascii_rom_inst (
        .addr({ascii[6:0], ascii_line}),
        .data(ascii_rom_line)
    );

    wire draw_ascii;
    assign draw_ascii = ascii_rom_line[7-ascii_column];

    //油漆颜色：黄色线条，蓝色背景
    logic [3:0] paint_r, paint_g, paint_b;
    always_comb begin
    if (line_from_top == 4'b0000) begin 
        // 默认为粉色字体，蓝色背景
        paint_r = (draw_ascii) ? 4'hF : 4'h1;
        paint_g = (draw_ascii) ? 4'h0 : 4'h3;
        paint_b = (draw_ascii) ? 4'h7 : 4'h7;
    end
    else if(line_from_top == 4'b0001) begin 
        // 默认为绿色字体，蓝色背景
        paint_r = (draw_ascii) ? 4'h0 : 4'h1;
        paint_g = (draw_ascii) ? 4'hC : 4'h3;
        paint_b = (draw_ascii) ? 4'h7 : 4'h7;
    end
end

//显示颜色：涂装颜色，但在消隐间隔内为黑色
    logic [3:0] display_r, display_g, display_b;
    always_comb begin
    display_r = (de) ? paint_r : 4'h0;
    display_g = (de) ? paint_g : 4'h0;
    display_b = (de) ? paint_b : 4'h0;
    end

    reg vga_hsync, vga_vsync;
    reg [3:0] vga_r, vga_g, vga_b;
    // VGA Pmod output
    always_ff @(posedge clk) begin
    vga_hsync <= hsync;
    vga_vsync <= vsync;
    vga_r <= display_r;
    vga_g <= display_g;
    vga_b <= display_b;
    end

    assign video_clk   = clk;
    assign video_hsync = hsync;
    assign video_vsync = vsync;
    assign video_red   = display_r[3:1];
    assign video_green = display_g[3:1];
    assign video_blue  = display_b[3:2];
    assign video_de    = de;

endmodule


module simple_480p (
    input  wire logic clk_pix,  // pixel clock
    input  wire logic rst_pix,  // reset in pixel clock domain   
    output      logic [9:0] sx, // horizontal screen position
    output      logic [9:0] sy, // vertical screen position
    output      logic hsync,    // horizontal sync
    output      logic vsync,    // vertical sync
    output      logic de        // data enable (low in blanking interval)
);
    // horizontal timings
    parameter HA_END = 639;          // end of active pixels
    parameter HS_STA = HA_END + 16; // sync starts after front porch 655
    parameter HS_END = HS_STA + 96; // SYNC ENDS 
    parameter LINE   = 799;         // last pixel on line (after back porch)

    // vertical timings
    parameter VA_END = 479;         // end of active pixels
    parameter VS_STA = VA_END + 10; // sync starts after front porch
    parameter VS_END = VS_STA + 2;  // sync ends
    parameter SCREEN = 524;         // last line on screen (after back porch)

    always_comb begin
        hsync = ~(sx >= HS_STA && sx < HS_END); // invert: negative polarity
        vsync = ~(sy >= VS_STA && sy < VS_END); // invert: negative polarity
        de = (sx <= HA_END && sy <= VA_END);
    end

    // CALCULATE HORIZONTAL AND VERTICAL SCREEN POSTITION
    always_ff @(posedge clk_pix) begin
        if (sx == LINE) begin // last pixel on line ?
            sx <= 0;
            sy <= (sy == SCREEN) ? 0 : sy + 1; // last line on screen ?
        end else begin
            sx <= sx + 1;
        end

        if (rst_pix) begin
            sx <= 0;
            sy <= 0;
        end
    end

endmodule