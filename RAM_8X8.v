
module RAM8_8(clk,rst,wr_enb,wr_address,rd_address,data_in,data_out);
  input clk,rst,wr_enb;
  input[7:0]data_in;
  input[2:0]wr_address,rd_address;
  output reg[7:0]data_out;
  
  //internal memory
  reg[7:0] mem[7:0];
  
  integer i;
  
  always@(posedge clk or rst)
    begin   
        if(rst)
            begin 
                 for(i=0;i<7;i=i+1)
                    mem[i] <= 0;
            end
            
        else if(wr_enb)  
               mem[wr_address] <= data_in;
               
        else if(wr_enb==0)  
               data_out <=  mem[rd_address];            
      
    end        
            
endmodule
