module Data_Mem(
    input clk,
    input reset_n,
    input [9:0] address, //for 1024 depth
    input  [31:0] write_data,
    output [31:0] read_data,
    input memRead,
    input memWrite
);

//reg is just 8-bit as 1 byte for byte-addressable 
reg[7:0] mem[0:1023]; //depth

//combinational read becuse it's single-cycle 
assign read_data = (memRead == 1)? {mem[address+3],mem[address+2],mem[address+1],mem[address]}  : 0;

integer i;
//seq write to change only at clk edges 
always @(posedge clk or negedge reset_n) begin
    if(~reset_n) begin
        for(i = 0; i < 1024; i = i+1) mem[i] <= 0;
    end
    else if(reset_n && memWrite) begin
        mem[address]   <= write_data[7:0];
        mem[address+1] <= write_data[15:8];
        mem[address+2] <= write_data[23:16];
        mem[address+3] <= write_data[31:24];
    end
end
endmodule

//word is byte addressable so we will divide a word to 4 bytes of 8-width 
//width: 8 for 1 byte access then take the next 3 with you for every data
//depth is 1024 as 2 power 10 - width of the address 