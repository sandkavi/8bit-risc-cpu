`timescale 1ns/100ps
module pc_TB;

reg clk,reset,halt;
wire [2:0] P_addr;

pc pc1(.P_addr(P_addr),.clk(clk),.halt(halt),.reset(reset));

always #5 clk = ~clk;

initial begin
    $monitor("Time=%d P_addr=%b (%d),halt = %b,reset = %b",$time,P_addr,P_addr,halt,reset);
    halt = 1'b0;
    clk = 1'b0;
    reset = 1'b1;
    #15
    reset = 1'b0;
    #100

    reset = 1'b1;
    #15
    reset = 1'b0;
    #30
    halt = 1'b1;
    #50
    halt = 1'b1;
    reset = 1'b1;
    #30
    $finish;
end

endmodule