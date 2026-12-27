module ALU_32(
    input [31:0] A,
    input [31:0] B,
    input [3:0] sel, //selector as input
    output reg [31:0] out, //its output is ALU result
    output zero_flag
);

assign zero_flag = (out == 0)? 1:0;

always @(*) begin
    case (sel)
        4'b0000: out = A & B;
        4'b0001: out = A | B;
        4'b0010: out = A + B;
        4'b0110: out = A - B;
        4'b0111: begin 
            out = (A < B)? 1:0;
        end
        4'b1100: out = ~(A | B);
        4'b1110: out = A ^ B;

        default: out = 0; 
    endcase
end
    
endmodule