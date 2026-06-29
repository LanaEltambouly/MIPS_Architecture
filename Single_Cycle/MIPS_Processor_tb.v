module MIPS_Processor_tb();
reg clk, reset_n;

MIPS_Processor DUT_MIPS (clk, reset_n);

//clk geneeration first 
initial begin
    clk = 0;
    forever #1 clk = ~clk;
end

initial begin
    //MEM File for instructions:
    $readmemh("C:/Users/LENOVO/Documents/MIPS_Verilog/Single_Cycle/Test1.mem", DUT_MIPS.instruction_mem.mem);
    // reset all at beginning for initialization
    reset_n = 0;
    @(negedge clk);
    @(negedge clk);
    reset_n = 1;
    #300
    $stop;
end

endmodule

