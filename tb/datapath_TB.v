`timescale 1ns/100ps
module datapath_TB;

reg clk,write_enable,alu_b_src,wb_select,reset_rf;
reg [1:0] read_adr1,read_adr2,write_adr;
reg [2:0] alu_opcode;
reg [7:0] inm_b_data;
wire zero,cout,overflow;
wire [7:0] alu_a_inp,alu_b_inp,read_data1_op,read_data2_op,write_data_op,alu_result_op;
wire [2:0] alu_opcode_inp;

datapath datapath1(.zero(zero),.cout(cout),.overflow(overflow),.alu_a_inp(alu_a_inp),.alu_b_inp(alu_b_inp),.alu_opcode_inp(alu_opcode_inp),.read_data1_op(read_data1_op),.read_data2_op(read_data2_op),.write_data_op(write_data_op),.alu_result_op(alu_result_op),.clk(clk),.write_enable(write_enable),.read_adr1(read_adr1),.read_adr2(read_adr2),.write_adr(write_adr),.alu_opcode(alu_opcode),.alu_b_src(alu_b_src),.inm_b_data(inm_b_data),.wb_select(wb_select),.reset_rf(reset_rf));

always #5 clk = ~clk;

initial begin
    $monitor("\ntime=%0d clk=%b reset_rf=%b read_adr1=%b read_adr2=%b write_adr=%b write_enable=%b alu_opcode=%b alu_b_src=%b inm_b_data=%0d wb_select=%b zero=%b cout=%b overflow=%b alu_a_inp=%0d alu_b_inp=%0d alu_opcode_inp=%b read_data1_op=%0d read_data2_op=%0d write_data_op=%0d alu_result_op=%0d",
    $time,clk,reset_rf,read_adr1,read_adr2,write_adr,write_enable,alu_opcode,alu_b_src,inm_b_data,wb_select,zero,cout,overflow,alu_a_inp,alu_b_inp,alu_opcode_inp,read_data1_op,read_data2_op,write_data_op,alu_result_op);

    // Phase 1 Initialization
    clk = 0;
    reset_rf = 1;
    wb_select = 0;
    write_enable = 0;
    alu_b_src = 0;
    read_adr1 = 2'b00;
    read_adr2 = 2'b00;
    write_adr = 2'b00;
    alu_opcode = 3'b000;
    inm_b_data = 8'd0;
    #10

    reset_rf = 0;
    #10

    // Phase 2 Write A=5 into reg[01]
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd5;
    #10

    read_adr1 = 2'b01;
    write_enable = 1'b0;
    #10

    // Phase 2 Write B=3 into reg[10]
    write_adr = 2'b10;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd3;
    #10

    read_adr2 = 2'b10;
    write_enable = 1'b0;
    #10

    // Phase 3 ADD A+B store in reg[11]
    alu_opcode = 3'b000;
    write_adr = 2'b11;
    write_enable = 1'b1;
    wb_select = 1'b0;
    inm_b_data = 8'd0;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    #10

    read_adr1 = 2'b11;
    read_adr2 = 2'b11;
    write_enable = 1'b0;
    #10

    // Phase 4 SUB A-B store in reg[00]
    alu_opcode = 3'b001;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_adr = 2'b00;
    write_enable = 1'b1;
    wb_select = 1'b0;
    #10

    read_adr1 = 2'b00;
    read_adr2 = 2'b00;
    write_enable = 1'b0;
    #10

    // Phase 5 Overflow: A=127 B=1
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd127;
    #10

    write_adr = 2'b10;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd1;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_enable = 1'b0;
    #10

    alu_opcode = 3'b000;
    write_adr = 2'b11;
    write_enable = 1'b1;
    wb_select = 1'b0;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    #10

    read_adr1 = 2'b11;
    read_adr2 = 2'b11;
    write_enable = 1'b0;
    #10

    // Phase 6 Cout: A=255 B=1
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd255;
    #10

    write_adr = 2'b10;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd1;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_enable = 1'b0;
    #10

    alu_opcode = 3'b000;
    write_adr = 2'b00;
    write_enable = 1'b1;
    wb_select = 1'b0;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    #10

    read_adr1 = 2'b00;
    read_adr2 = 2'b00;
    write_enable = 1'b0;
    #10

    // Phase 7 Immediate: A=4, ADD A+imm(4)
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd4;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b01;
    write_enable = 1'b0;
    #10

    alu_opcode = 3'b000;
    write_adr = 2'b10;
    write_enable = 1'b1;
    alu_b_src = 1'b1;
    inm_b_data = 8'd4;
    wb_select = 1'b0;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_enable = 1'b0;
    #10

    // Phase 8 Bitwise AND and OR
    alu_b_src = 1'b0;
    inm_b_data = 8'd0;
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'b01010101;
    #10

    write_adr = 2'b10;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'b10101010;
    #10

    alu_opcode = 3'b010;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_adr = 2'b11;
    write_enable = 1'b1;
    wb_select = 1'b0;
    #10

    read_adr1 = 2'b11;
    read_adr2 = 2'b11;
    write_enable = 1'b0;
    #10

    alu_opcode = 3'b011;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_adr = 2'b00;
    write_enable = 1'b1;
    wb_select = 1'b0;
    #10

    read_adr1 = 2'b00;
    read_adr2 = 2'b00;
    write_enable = 1'b0;
    #10

    // Phase 9 Accumulate A = A + B
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd8;
    #10

    write_adr = 2'b10;
    write_enable = 1'b1;
    wb_select = 1'b1;
    inm_b_data = 8'd9;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_enable = 1'b0;
    #10

    alu_opcode = 3'b000;
    read_adr1 = 2'b01;
    read_adr2 = 2'b10;
    write_adr = 2'b01;
    write_enable = 1'b1;
    wb_select = 1'b0;
    #10

    read_adr1 = 2'b01;
    read_adr2 = 2'b01;
    write_enable = 1'b0;
    #10

    $finish;
end

endmodule