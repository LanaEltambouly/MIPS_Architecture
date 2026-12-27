module inst_mem(
    input [9:0] address, //for 1024 depth: 2 power 10 
    output [31:0] instruction
);
    //mem is array of registers too
    reg[7:0] mem[0:1023]; //depth

//no write, combinational read
//for byte addressable instructions
//little endian 
assign instruction = {mem[address+3], mem[address+2], mem[address+1], mem[address]};

endmodule