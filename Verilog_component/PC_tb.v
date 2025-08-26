`timescale 1ns / 1ps
//程序计数器仿真

module PC_tb;

    reg CLK;
    reg IPC;
    reg CLRn;
    reg IJMPn;
    reg [7:0] J;

    wire [4:0] Q;

    PC uut (
        .CLK(CLK),
        .IPC(IPC),
        .CLRn(CLRn),
        .IJMPn(IJMPn),
        .J(J),
        .Q(Q)
    );

    always #5 CLK = ~CLK;

    initial begin
        CLK = 0;
        IPC = 0;
        CLRn = 1;
        IJMPn = 1;
        J = 8'b00000000;

        #10 CLRn = 0;
        #10 CLRn = 1;
        #10;

        IPC = 1;
        #20;
        #20;
        #20;

        IJMPn = 0;
        J = 8'b00010100;
        #10 IJMPn = 1;
        #10;

        #20;
        #20;

        IJMPn = 0;
        J = 8'b00010100;
        #10 IJMPn = 1;
        #10;
        #20;
        #20;

        $finish;
    end

endmodule
