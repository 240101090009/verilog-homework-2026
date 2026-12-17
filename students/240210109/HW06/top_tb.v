module top_tb;
    reg G1, G2A_n, G2B_n, A, B, C;
    wire Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n;

    ls138 uut (
        G1, G2A_n, G2B_n, A, B, C,
        Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n
    );

    initial begin
        $dumpfile("ls138.vcd");
        $dumpvars(0);

        {G1,G2A_n,G2B_n} = 3'b000; #10;
        {G1,G2A_n,G2B_n} = 3'b110; #10;
        {G1,G2A_n,G2B_n} = 3'b101; #10;

        {G1,G2A_n,G2B_n} = 3'b100;
        {C,B,A} = 3'd0; #10;
        {C,B,A} = 3'd1; #10;
        {C,B,A} = 3'd2; #10;
        {C,B,A} = 3'd3; #10;
        {C,B,A} = 3'd4; #10;
        {C,B,A} = 3'd5; #10;
        {C,B,A} = 3'd6; #10;
        {C,B,A} = 3'd7; #10;

        $finish;
    end
endmodule
