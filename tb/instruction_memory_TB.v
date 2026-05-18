`timescale 1ns/100ps
module instruction_memory_TB;

reg [2:0] P_addr;
wire [15:0] Instruction;

instruction_memory instruction_memory_1(.Instruction(Instruction),.P_addr(P_addr));

initial
begin

    $monitor("\nTime = %d \t PC_Address = %b \n Instruction = %b\n",$time,P_addr,Instruction);

    P_addr = 3'b000;
    #10

    repeat(7)
    begin
        #10 P_addr = P_addr + 1;
    end

    $finish;
    
end

endmodule