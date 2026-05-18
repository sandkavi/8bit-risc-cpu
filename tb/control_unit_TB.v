module control_unit_TB;
reg [2:0] P_addr;
wire [15:0] Instruction;
wire write_enable,wb_select,alu_b_src,halt;
wire [1:0] write_adr,read_adr1,read_adr2; 
wire [2:0]alu_opcode;
wire [7:0] inm_data;

instruction_memory instruction_memory_1(.Instruction(Instruction),.P_addr(P_addr));

control_unit control_unit1(.alu_opcode(alu_opcode),.write_adr(write_adr),.read_adr1(read_adr1),.read_adr2(read_adr2),.inm_data(inm_data),.write_enable(write_enable),.wb_select(wb_select),.alu_b_src(alu_b_src),.halt(halt),.Instruction(Instruction));

initial
begin

    $monitor("\nTime = %d \t PC_Address = %b \n Instruction = %b\n alu_opcode = %b\n write_adr =%b,read_adr1 = %b, read_adr2 = %b\n inm_data = %d\n write_enable = %b, wb_select = %b, alu_b_src = %b, halt = %b\n\n\n",$time,P_addr,Instruction,alu_opcode,write_adr,read_adr1,read_adr2,inm_data,write_enable,wb_select,alu_b_src,halt);

    P_addr = 3'b000;
    #10
     repeat(7)
    begin
        #10 P_addr = P_addr + 1;
    end

    $finish;
    
end

endmodule
