`timescale 1ns / 1ps
//操作控制器

module CONTROL(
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
    input wire T0,T1,T2,T3,T4,T5,T6,T7,
    output wire IMARn,
    output wire IIRn,
    output wire IAn,
    output wire IDR,
    output wire IPC,
    output wire IMOVn,
    output wire IADDn,
    output wire ISUBn,
    output wire ISHLn,
    output wire ISHRn,
    output wire IANDn,
    output wire IORn,
    output wire INOTn,
    output wire IXORn,
    output wire IJMPn,
    output wire ISWAPn,
    output wire EAn,
    output wire ESRn,
    output wire EDR
);

    assign IPC = T2 | T5 & LD | T5 & MOV |T5 & ADD | T5 & SUB | T5 & SHL | T5 & SHR | T5 & AND | T5 & OR | T5 & NOT | T5 & XOR | T5 & JMP | T5 & SWAP;
    assign IMARn = ~(T0 | T3 & LD | T3 & MOV | T3 & ADD | T3 & SUB | T3 & SHL | T3 & SHR | T3 & AND | T3 & OR | T3 & NOT | T3 & XOR | T3 & JMP | T3 & SWAP);
    assign IDR = T1 | T4 & LD | T4 & MOV | T4 & ADD | T4 & SUB | T4 & SHL | T4 & SHR | T4 & AND | T4 & OR | T4 & NOT | T4 & XOR | T4 & JMP | T4 & SWAP;
    assign EDR = T6 & MOV | T7 & MOV | T6 & ADD | T7 & ADD | T6 & SUB | T7 & SUB | T6 & SHL | T7 & SHL | T6 & SHR | T7 & SHR | T6 & AND | T7 & AND | T6 & OR | T7 & OR | T6 & NOT | T7 & NOT | T6 & XOR | T7 & XOR | T6 & JMP | T7 & JMP | T6 & SWAP | T7 & SWAP;
    assign IAn = ~(T6 & LD | T6 & ADD | T6 & SUB | T6 & SHL | T6 & SHR | T6 & AND | T6 & OR | T6 & NOT | T6 & XOR | T6 & JMP);
    assign EAn = ~(T7 & ADD | T7 & SUB | T7 & SHL | T7 & SHR | T7 & AND | T7 & OR | T7 & NOT | T7 & XOR | T7 & JMP);
    assign IMOVn = ~(T5 & MOV);
    assign IADDn = ~(T5 & ADD);
    assign ISUBn = ~(T5 & SUB);
    assign ISHLn = ~(T5 & SHL);
    assign ISHRn = ~(T5 & SHR);
    assign IANDn = ~(T5 & AND);
    assign IORn = ~(T5 & OR);
    assign INOTn = ~(T5 & NOT);
    assign IXORn = ~(T5 & XOR);
    assign IJMPn = ~(T5 & JMP);
    assign ISWAPn = ~(T5 & SWAP);
    assign ESRn = ~(T6 & MOV | T6 & ADD | T6 & SUB | T6 & SHL | T6 & SHR | T6 & AND | T6 & OR | T6 & NOT | T6 & XOR | T6 & JMP | T6 & SWAP);
    assign IIRn = ~T2;
    
endmodule
