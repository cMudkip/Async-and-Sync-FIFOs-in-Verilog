module fifo (
  input clk,
  input rst,
  
  input wr, // write operation
  input rd, // read operation
  
  input [7:0] din,
  output reg [7:0] dout,
  
  output full,
  output empty
   
);
  
  reg [7:0] mem [0:3]; //array of 4 8bit registers for our fifo
  
  reg [1:0] wr_p;
  reg [1:0] rd_p;
  
  reg [2:0] count;
  
  //these are to flag if the fifo is full or empty
  assign empty = (count == 0);
  assign full = (count == 4);
  
  
  always @(posedge clk) begin
    
    if (rst) begin
      wr_p <= 0;
      rd_p <= 0;
      count <= 0;
      dout <= 0;
      
    end else begin
      
      if (wr && !full) begin // if we can write and fifo isnt full then we write new
        mem[wr_p] <= din;
    	wr_p <= wr_p + 1;
      end
      
      if (rd && !empty) begin // if we have things to read then we send to output
        dout <= mem[rd_p];
        rd_p <= rd_p + 1;
      end
      
      if (wr && !full && !(rd && !empty)) begin // if we can write and its not full and if we can't read and is empty then add 1 to count
        count <= count + 1;
      end
      
      else if (rd && !empty && !(wr && !full)) begin //else if we have things to read and its not empty and we can't write and is full then we remove from the count
        count <= count -1;
      end
        
      
    end
    
  end
