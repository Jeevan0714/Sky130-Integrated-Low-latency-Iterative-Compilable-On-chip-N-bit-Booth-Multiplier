module wave;
reg clk;

initial begin
  $dumpfile("wave.vcd");
  $dumpvars(0, wave);
  clk = 0;
  #5 clk = 1;
  #5 clk = 0;
  #5 clk = 1;
  #5 $finish;
end
endmodule
