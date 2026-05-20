module test; 
  logic a,b;
  logic y;
  xnor_gate dut(.a(a),.b(b),.y(y));
  initial begin
    a=0; b=0; #1
    a=0; b=1; #1
    a=1; b=0; #1
    a=1; b=1; #1
    #30 $finish;
  end
  initial begin
    $monitor("a=%b b=%b y=%b",a,b,y);
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1);
  end
endmodule
  