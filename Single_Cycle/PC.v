module pc(
    input clk,
    input reset_n,
    input [31:0] pc_next,
    output reg [31:0] pc
);

//sequential change at clk edge
always @(posedge clk or negedge reset_n) begin
    if(~reset_n)
        pc <= 0;
    else pc <= pc_next;
end
    
endmodule







