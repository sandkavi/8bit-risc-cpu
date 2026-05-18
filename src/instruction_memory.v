module instruction_memory (Instruction,P_addr);

input [2:0] P_addr;
output [15:0] Instruction;


localparam ADD = 3'b000;
localparam SUB = 3'b001;
localparam AND = 3'b010;
localparam OR = 3'b011;
localparam ADD_I = 3'b100;
localparam STORE_I = 3'b101;
localparam NOP = 3'b110;
localparam HALT = 3'b111;

localparam R0 = 2'b00;
localparam R1 = 2'b01;
localparam R2 = 2'b10;
localparam R3 = 2'b11;


function [15:0] encode_R_type;
    input [2:0] Opcode;
    input [1:0] rd, rs1, rs2;
    begin
        encode_R_type = {Opcode,rd,rs1,rs2,7'b0};
    end    
endfunction


function [15:0] encode_I_type;
    input [2:0] Opcode;
    input [1:0] rd,rs1;
    input [8:0] Data_I;

    begin
        encode_I_type = {Opcode,rd,rs1,Data_I};
    end    
endfunction


function [15:0] encode_M_type;
    input [2:0] Opcode;
    input [1:0] rd;
    input [10:0] Data_M;
    begin
        encode_M_type = {Opcode,rd,Data_M};
    end    
endfunction

reg [15:0] Instruction_Memory [7:0];

assign Instruction =Instruction_Memory[P_addr] ;
initial begin

    Instruction_Memory[0] = encode_M_type(STORE_I,R1,11'd5);
    Instruction_Memory[1] = encode_M_type(STORE_I,R2,11'd3);
    Instruction_Memory[2] = encode_R_type(ADD,R3,R1,R2);
    Instruction_Memory[3] = encode_R_type(SUB,R0,R1,R2);
    Instruction_Memory[4] = encode_R_type(AND,R3,R1,R2);
    Instruction_Memory[5] = encode_R_type(OR,R0,R1,R2);
    Instruction_Memory[6] = encode_I_type(ADD_I,R0,R1,9'd5);
    Instruction_Memory[7] = {HALT,13'b0};
    
end

    
endmodule