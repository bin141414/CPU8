`timescale 1ns / 1ps
//时钟信号源

module CLOCK(
    input clk,
    output reg cp
);
    reg [27:0] cnt = 27'd0;
    initial begin
        cp = 0;
    end

    always @(posedge clk) begin
        if (cnt < 12999999)
            cnt <= cnt + 1'b1;
        else begin
            cnt <= 28'd0;
            cp <= ~cp;
        end
    end

endmodule