`timescale 1ns / 1ps
// 节拍发生器

module PULSE(
    input wire CLK, // 时钟
    input wire CLRn, // 复位
    output reg T0, // 节拍T0
    output reg T1, // 节拍T1
    output reg T2, // 节拍T2
    output reg T3, // 节拍T3
    output reg T4, // 节拍T4
    output reg T5, // 节拍T5
    output reg T6, // 节拍T6
    output reg T7  // 节拍T7
);

    always @(posedge CLK or negedge CLRn) begin
        if (!CLRn) begin
            {T7, T6, T5, T4, T3, T2, T1, T0} <= 8'b0000_0001;
        end
        else begin
            {T7, T6, T5, T4, T3, T2, T1, T0} <= {T6, T5, T4, T3, T2, T1, T0, T7};
        end
    end

endmodule
