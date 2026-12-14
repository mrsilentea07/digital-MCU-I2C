`timescale 1ns / 1ps

module tb_display;

reg clk = 0, reset = 0;
reg [3:0] char0, char1, char2, char3;
wire [3:0] an;
wire a, b, c, d, e, f, g, dp;

display_driver dut (
    .clk(clk), .reset(reset),
    .char0(char0), .char1(char1), .char2(char2), .char3(char3),
    .an(an), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .dp(dp)
);

always #5 clk = ~clk;   
initial begin
    $dumpfile("tb_display.vcd");
    $dumpvars(0, tb_display);

    {char3, char2, char1, char0} = 16'h0000;
    #30 reset = 1;                                  

    {char3, char2, char1, char0} = 16'hB194;#640;   // " 194"
    {char3, char2, char1, char0} = 16'hBB10;#640;   // "  10"
    {char3, char2, char1, char0} = 16'hAB32;#640;   // "- 32"
    {char3, char2, char1, char0} = 16'hFFFF;#640;   // "FFFF" 
    $finish;
end

endmodule