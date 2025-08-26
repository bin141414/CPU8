`timescale 1ns / 1ps
//数据寄存器仿真

module DR_tb;

    reg CLK;
    reg EDR;
    reg IDR;
    reg [7:0] DBUS;
    wire [7:0] dbus;

    DR uut (
        .CLK(CLK),
        .EDR(EDR),
        .IDR(IDR),
        .DBUS(DBUS),
        .dbus(dbus)
    );

    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    initial begin

        DBUS = 8'h00;
        EDR = 0;
        IDR = 1;
        #13;

        DBUS = 8'h07;
        #10;

        DBUS = 8'h05;
        #10;

        DBUS = 8'h76;
        #10;

        DBUS = 8'hc0;
        #7;

        DBUS = 8'hc0;
        EDR = 1;
        #3;

        DBUS = 8'h80;
        #17;

        EDR = 0;
        #20;
        
        $finish;
    end

endmodule
