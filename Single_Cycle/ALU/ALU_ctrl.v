//its output is the selector for ALU 
module ALU_ctrl(
    input [5:0] funct,
    input [1:0] ALUOp,
    output reg [3:0] out
);

always @(*) begin
    case (ALUOp)
       2'b00: out = 4'b0010;
       2'b01: out = 4'b0110;
       2'b10: begin
        case (funct)
            'd32: out = 4'b0010;
            'd34: out = 4'b0110;
            'd36: out = 4'b0000;
            'd37: out = 4'b0001;  
            'd39: out = 4'b1100;
            'd42: out = 4'b0111;
            'd38: out = 4'b1110;

            default: out = 0;
        endcase
       end
        
        default: out = 0;
    endcase
end
    
endmodule