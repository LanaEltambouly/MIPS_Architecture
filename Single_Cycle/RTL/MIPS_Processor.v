module MIPS_Processor(
    input clk,
    input reset_n
);

    //all are wires 
    wire [31:0] current_pc; 
    wire [31:0] instruction;
    wire RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg, Branch, Jump;
    wire [1:0] ALUOp;
    wire [4:0] reg_dest_selection;
    wire [31:0] write_data;
    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] sign_extend_out, aluSrc_selection;
    wire [3:0] alu_ctrl_out;
    wire [31:0] alu_out;
    wire zero;
    wire [31:0] ram_readData;
    wire branch_flag;
    wire [31:0] pc_plus_4, relative_pc, branch_pc_or_not;
    wire [31:0] next_pc;
    wire [31:0] jump_add; 


assign branch_flag = zero & Branch;
// Jump Part:
assign jump_add = {pc_plus_4[31:28], instruction[25:0] << 2};


inst_mem instruction_mem (current_pc[9:0], instruction);

control_unit control(instruction[31:26], RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg, Branch, Jump, ALUOp);

mux2_1 #(5) reg_dest_mux(instruction[20:16], instruction[15:11], RegDst, reg_dest_selection);

reg_file register_file(clk, reset_n, RegWrite, instruction[25:21], instruction[20:16], reg_dest_selection, write_data, read_data1, read_data2);

sign_extend sign_extend(instruction[15:0], sign_extend_out);

mux2_1 #(32) alu_src_mux(read_data2, sign_extend_out, ALUSrc, aluSrc_selection);

ALU_ctrl ALU_control(instruction[5:0], ALUOp, alu_ctrl_out);
ALU_32 ALU(read_data1, aluSrc_selection, alu_ctrl_out, alu_out, zero);


Data_Mem Data_Mem(clk, reset_n, alu_out[9:0], read_data2, ram_readData, MemRead, MemWrite);

mux2_1 #(32) mem_to_reg_mux(alu_out, ram_readData, MemtoReg, write_data);

ALU_adder #(32) Adder1 (current_pc, 'd4, pc_plus_4);

ALU_adder #(32) Adder2(sign_extend_out << 2, pc_plus_4, relative_pc);

mux2_1 #(32) branch_mux(pc_plus_4, relative_pc, branch_flag, branch_pc_or_not);

mux2_1 #(32) jump_mux(branch_pc_or_not, jump_add, Jump, next_pc);
    
pc pc_flipflop(clk, reset_n, next_pc, current_pc); 


endmodule

