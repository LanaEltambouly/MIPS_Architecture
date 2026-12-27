module mux2_1 #(parameter n = 32)(
    input [n-1:0] in1,
    input [n-1:0] in2,
    input sel,
    output [n-1:0] out
);

assign out = (sel == 0)? in1 : in2;  //order 

endmodule