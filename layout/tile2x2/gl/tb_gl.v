`timescale 1ns/1ps
// Gate-level check of the hardened decimator: the post-layout netlist of tt_um_cic2_decimator (sky130_fd_sc_hd, functional models, no delays)
// and the RTL cic_adc_out get the same 4096-bit record (stim.txt, one bit per line). Every clock the 10-bit code {uio_out[1:0], uo_out} must equal the RTL code.
module tb_gl;
  parameter NBITS = 4096;
  reg clk=0, rst_n=0, din=0; reg [0:0] mem [0:NBITS-1];
  wire [7:0] uo, uio, oe; wire [9:0] code_r; wire cv; integer i, fo, mism=0, n=0;
  tt_um_cic2_decimator g (.clk(clk), .ena(1'b1), .rst_n(rst_n), .ui_in({7'b0,din}), .uio_in(8'b0), .uio_oe(oe), .uio_out(uio), .uo_out(uo));
  cic_adc_out r (.clk(clk), .rst_n(rst_n), .din(din), .code(code_r), .code_valid(cv));
  always #488 clk=~clk;
  task chk; begin if ({uio[1:0],uo} !== code_r) mism=mism+1; if (cv) begin $fdisplay(fo,"%0d",{uio[1:0],uo}); n=n+1; end end endtask
  initial begin
    $readmemb("stim.txt", mem); fo=$fopen("gl_code.txt","w");
    repeat(3) @(posedge clk); #1 rst_n=1;
    for (i=0;i<NBITS;i=i+1) begin din=mem[i]; @(posedge clk); #5; chk; end
    repeat(2) begin @(posedge clk); #5; chk; end
    $display("cycles compared %0d, mismatches gate-level vs RTL %0d, output updates %0d", NBITS+2, mism, n); $fclose(fo); $finish;
  end
endmodule
