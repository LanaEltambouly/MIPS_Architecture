module sign_extend(
    input [15:0] immediate,
    output [31:0] out
);

assign out = {{16{immediate[15]}} , immediate};

endmodule