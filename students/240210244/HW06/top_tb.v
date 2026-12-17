`timescale 1ns/1ns
module top_tb;
    reg  A, B, C;
    reg  G1, G2A, G2B;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    ls138 uut (A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);

        // 使能条件：G1=1，G2A=0，G2B=0
        G1 = 1; G2A = 0; G2B = 0;

        {C, B, A} = 3'd0; #20;
        {C, B, A} = 3'd1; #20;
        {C, B, A} = 3'd2; #20;
        {C, B, A} = 3'd3; #20;
        {C, B, A} = 3'd4; #20;
        {C, B, A} = 3'd5; #20;
        {C, B, A} = 3'd6; #20;
        {C, B, A} = 3'd7; #20;

        // 三个使能端分别失效时，输出应全为 1
        G1 = 0;  #20;
        G1 = 1; G2A = 1; #20;
        G2A = 0; G2B = 1; #20;
        G2B = 0;

        // 恢复使能，选通 3 号通道
        {C, B, A} = 3'd3; #20;

        $finish;
    end
endmodule
