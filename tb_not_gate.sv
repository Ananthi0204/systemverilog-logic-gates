module test;
  logic a;
  logic y;
  not_gate dut(.a(a),.y(y));
  initial begin
    a=0;  #1
    a=1;  #1
    #30 $finish;
  end
  initial begin
    $monitor("a=%b y=%b",a,y);
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1);
  end
endmodule
  