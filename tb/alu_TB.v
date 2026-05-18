`timescale 1ns/100ps
module alu_TB;

reg [7:0] A,B;
reg [2:0] ALU_Opcode;
wire [7:0] Result;
wire Zero,Cout,Overflow;

alu alu1(.Result(Result),.Zero(Zero),.Cout(Cout),.Overflow(Overflow),.A(A),.B(B),.ALU_Opcode(ALU_Opcode));

initial begin
    $monitor("time=%d A=%b B=%b A=%d B=%d opcode=%d Result=%d Cout=%d Overflow=%d Zero=%d",
         $time, A, B, A, B, ALU_Opcode, Result, Cout, Overflow, Zero);

    //To test zero addition
    A = 8'b0;
    B = 8'b0;
    ALU_Opcode = 3'b0;
    #10

    //To test Overflow
    A = 8'd127;
    B = 8'd1;
    #10  
    
    A = -8'd128;
    B = -8'd1;
    #10  

    // to Test Zero during addition
    A = 8'd50;
    B = -8'd50;
    #10  

    // To test -ve ans in addition
    A = -8'd128;
    B = 8'd1;
    #10  
    // To test Cout
    A = 8'd255;
    B = 8'd1;
    #10

    // To test SUB
    ALU_Opcode = 3'b001;
    A = 8'd5;
    B = 8'd2;
    #10

    // To test Sub to get -ve ans
    A = 8'd3;
    B = 8'd5;
    #10

    // To test Sub to get zero ans
    A = 8'd5;
    B = 8'd5;
    #10  

    A = -8'd5;
    B = 8'd5;
    #10 
    
    A = 8'd0;
    B = 8'd0;
    #10

    A = 8'd0;
    B = 8'd1;
    #10


    ALU_Opcode = 3'b010;
    A = 8'b10101010;
    B = 8'b01010101;
    #10

    
    ALU_Opcode = 3'b011;
    #10

    #10 $finish;

end
endmodule

