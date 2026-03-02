module tb;
  reg clk = 0;
  reg  din = 0;
  reg rst = 0;
  wire dout;
  
  top dut (clk,rst,din,dout);
  
  always #5 clk = ~clk;
  
  initial begin
    #3;
    rst = 1;
    #30;
    rst = 0;
    din = 1;
    #45;
    din = 0;
    #25;
    rst = 1;
    #40;
    rst = 0;
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
    $assertvacuousoff(0);
    #180;
    $finish;    
  end
  
  //1) all states are one hot encoded
  state_encoding : assert property( @(posedge clk) 1'b1 |-> $onehot(dut.state));
  
   
  //2) if rst deasserts, system stays in idle state
  state_rst_high: assert property( @(posedge clk) rst |=> (dut.state == dut.idle));

    
  
    
  //3)system transistions to correct state
  
  sequence s1;
    (dut.state == dut.idle) ##1 (dut.state == dut.s0);
  endsequence
  
  sequence s2;
    (dut.state == dut.s0) ##1 (dut.state == dut.s1);
  endsequence
  
  sequence s3;
    (dut.state == dut.s1) ##1 (dut.state == dut.s0);
  endsequence
  
  sequence s4;
    (dut.state == dut.s0) ##1 (dut.state == dut.s0);
  endsequence
  
  sequence s5;
    (dut.state == dut.s1) ##1 (dut.state == dut.s1);
  endsequence
  
  property p1;
    @(posedge clk)
    if(din)
      (s1 or s2 or s3)
    else
      (s1 or s4 or s5);
  endproperty
  
  state_din: assert property( disable iff(rst) p1);
  
  
  //4) all states are covered
  initial assert property( @(posedge clk) (dut.state == dut.idle)[->1] |-> ##[1:18](dut.state == dut.s0) ##[1:18](dut.state == dut.s1));
      
    
  //5) output checks
    check_out: assert property( @(posedge clk) disable iff(rst) ((dut.next_state == dut.s0) && ($past(dut.next_state) == dut.s1)) |-> (dut.dout == 1'b1));
  
endmodule