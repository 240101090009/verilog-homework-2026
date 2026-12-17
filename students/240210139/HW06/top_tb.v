`timescale 1ns/1ps

module top_tb;
	reg [2:0] addr;
	reg G1, G2A, G2B;
	wire [7:0] Y;
	integer i;

	ls138 u_ls138(addr[0], addr[1], addr[2], G1, G2A, G2B, Y);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
	end

	initial
	begin
		addr = 3'b000;
		G1 = 1;
		G2A = 0;
		G2B = 0;
		for(i = 0; i < 8; i = i + 1)
		begin
			addr = i;
			#20;
		end

		G1 = 0;
		#20;
		G1 = 1;
		G2A = 1;
		#20;
		G2A = 0;
		G2B = 1;
		#20;
		$finish;
	end
endmodule
