module ALU_adder #(parameter n = 32)(
    input [n-1:0] in1,
    input [n-1:0] in2,
    output [n-1:0] out
);

assign out = in1 + in2;

endmodule