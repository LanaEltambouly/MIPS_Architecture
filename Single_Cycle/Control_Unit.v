module control_unit(
    input [5:0] inst_opcode,
    output reg RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump,
    output reg [1:0] ALUOp
);

always @(*) begin
    case (inst_opcode)
        'd0: begin //R-Format
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump, ALUOp} = 10'b1010000010;
        end
        
        'd2: begin //j
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,Branch, Jump, ALUOp} = 10'b0000000100;
        end
        

        'd4: begin //beq
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg
            ,Branch, Jump, ALUOp} = 10'b0000001001; 
        end

        'd35: begin //lw
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump, ALUOp} = 10'b0111010000;
        end 
        'd43: begin //sw 
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump, ALUOp} = 10'b0100100000;
        end


        'd8: begin //addi
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump, ALUOp} = 10'b0110000000;
        end
      
        //lui, andi, ori, xori, slti, jr, shift, jal, lb.. are not supported 

        default: begin  
            {RegDst, ALUSrc, RegWrite, MemRead, MemWrite, MemtoReg,
            Branch, Jump, ALUOp} = 10'b0000000000;
        end
    endcase  
end
endmodule