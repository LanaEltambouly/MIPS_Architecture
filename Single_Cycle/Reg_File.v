module reg_file(
    input clk,
    input reset_n,
    input RegWrite,
    input [4:0] read_reg1,
    input [4:0] read_reg2,
    input [4:0] write_reg,
    input [31:0] write_data,
    output [31:0] read_data1,
    output [31:0] read_data2
);

//our reg file:
reg[31:0] registers [0:31]; 

//write operation is seq: needs clk edge to be done
//read in single cycle is combinatioal 

assign read_data1 = registers[read_reg1];
assign read_data2 = registers[read_reg2];

integer i;
always @(posedge clk or negedge reset_n) begin
    if(~reset_n) begin
        for(i = 0; i<32; i = i + 1) registers[i] <= 0;
    end
    else if(reset_n && RegWrite)
        registers[write_reg] <= write_data;
end
    
endmodule