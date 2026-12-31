`timescale 1ns/1ps

module tb_fifo;
  reg clk = 0;
  reg rst;
  reg wr;
  reg rd;
  reg [7:0] din;
  
  wire [7:0] dout;
  wire full;
  wire empty;
  
  fifo inst1 (
    .clk(clk),
    .rst(rst),
    .wr(wr),
    .rd(rd),
    .din(din),
    .dout(dout),
    .full(full),
    .empty(empty)
    
  );
  
  always #5 clk = ~clk;
  
  initial begin
    clk = 0;
    rst = 1;
    wr = 0;
    rd = 0;
    din = 0;
    
    #10;
    rst = 0;
    $display("AFTER RESET: empty=%b full=%b", empty, full);
    
    //write 4 values
    wr = 1;
    din = 8'h11; #10; //17
    din = 8'h22; #10; //34
    din = 8'h33; #10; //51
    din = 8'h44; #10; //68
    $display("After 4 writes: empty=%b full=%b", empty, full);
    
    // this should be ignored since it should be full
    din = 8'h55; #10;
    wr = 0;
    
    rd = 1;
    #10; $display("Read %h (expected 11)", dout);
    #10; $display("Read %h (expected 22)", dout);
    #10; $display("Read %h (expected 33)", dout);
    #10; $display("Read %h (expected 44)", dout);
    $display("After 4 reads: empty=%b full=%b", empty, full);
    
    //tests what it does when empty (dout should stay the same)
    #10; $display("Read when empty: %h (expected 44)", dout);
    rd = 0; //turns off reads
    
    
    //this tests what happens if you read and write at the same time
    wr = 1;
    din = 8'hAA; #10;
    rd = 1;
    din = 8'hBB; #10;
    $display("Read %h (expected aa)", dout);
    wr = 0;
    #10; $display("Read %h (expected bb)", dout);
    rd = 0;
    
    $finish;
  end
endmodule
    
