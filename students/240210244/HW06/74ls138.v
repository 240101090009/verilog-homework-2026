`timescale 1ns/1ns
// 74LS138 三线—八线译码器（输出低有效）
module ls138 (A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input  A, B, C;
    input  G1, G2A, G2B;
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    wire enable;
    wire [7:0] decoded;

    // G1 高有效，G2A、G2B 低有效，三者同时满足时芯片才工作
    assign enable = G1 & ~G2A & ~G2B;

    // 选中的通道输出 0，其余输出 1
    assign decoded = enable ? ~(8'b0000_0001 << {C, B, A}) : 8'b1111_1111;

    assign {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = decoded;
endmodule
