`timescale 1ns/1ps
// Reads one bit per line (0/1) from stim.txt, runs the CIC, writes every valid output word to out.txt.
module tb_cic;
    parameter NBITS = 4096;
    reg clk = 0, rst_n = 0, din = 0;
    wire [14:0] w; wire v;
    wire [9:0] code; wire cv;
    reg [0:0] mem [0:NBITS-1];
    integer i, fo, fc;
    cic2 #(.LOG2R(7)) dut (.clk(clk), .rst_n(rst_n), .din(din), .dout(w), .dvalid(v));
    cic_adc_out dut2 (.clk(clk), .rst_n(rst_n), .din(din), .code(code), .code_valid(cv));
    always #488 clk = ~clk;   // ~1.024 MHz
    initial begin
        $readmemb("stim.txt", mem);
        fo = $fopen("out_word.txt", "w"); fc = $fopen("out_code.txt", "w");
        repeat (3) @(posedge clk); #1 rst_n = 1;
        for (i = 0; i < NBITS; i = i + 1) begin
            din = mem[i];
            @(posedge clk); #1;
            if (v)  $fdisplay(fo, "%0d", w);
            if (cv) $fdisplay(fc, "%0d", code);
        end
        repeat (2) @(posedge clk);
        $fclose(fo); $fclose(fc); $finish;
    end
endmodule
