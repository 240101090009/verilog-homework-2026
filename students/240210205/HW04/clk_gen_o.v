module clk_gen_o(zkb,zq,clk);
input  [7:0] zkb;  
input  [7:0] zq;    
output reg clk;

initial begin
    clk = 1'b0;
    forever begin
        # (zq - zkb)   clk = 1'b1;  
        # zkb          clk = 1'b0;  
    end
end

endmodule