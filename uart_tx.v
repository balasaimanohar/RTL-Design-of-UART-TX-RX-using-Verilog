`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/27/2025 11:30:47 PM
// Design Name: 
// Module Name: uart_tx
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module uart_tx(input clk,
               input rstn,
               input tx_start,
               input [7:0]data_in,
               input tick,
               output txd,
               output reg tx_done
              );
              
parameter IDLE = 2'b00;
parameter START = 2'b01;
parameter TRANS = 2'b10;
parameter STOP = 2'b11;

reg [1:0]ps,ns;

reg [7:0]sbuf_reg,sbuf_next;
reg [2:0]count_reg,count_next;
reg tx_reg,tx_next;


  always@(posedge clk)
   begin
    if(!rstn)
     begin
      ps <= IDLE;
      sbuf_reg <= 0;
      count_reg <= 0;
      tx_reg  <= 0;
     end
    else
     begin
      ps <= ns;
      sbuf_reg <= sbuf_next;
      count_reg <= count_next;
      tx_reg  <= tx_next;
     end
    end
    
   always@(*)
    begin
     ns=ps;
     sbuf_next = sbuf_reg;
     count_next = count_reg;
     tx_next = tx_reg;
     case(ps)
       IDLE :
        begin
         tx_next = 1;
         tx_done = 0;
          if(tx_start)
           ns = START;
        end  
       
       START :
        begin
         tx_next = 0;
          if(tick)
           begin
            sbuf_next = data_in;
            count_next = 0;
            ns = TRANS;
           end      
        end  
       
       TRANS :
        begin
         tx_next = sbuf_reg[0];
          if(tick)
           begin
            sbuf_next = {1'b0,sbuf_reg[7:1]};
             if(count_reg == 7)
              ns = STOP;
             else
              count_next = count_reg + 1;
           end
        end
        
        STOP :
         begin
          tx_next = 1;
           if(tick)
            begin
             tx_done = 1;
             ns = IDLE;
            end
         end
           
        default : ns = IDLE;
         
      endcase
    end
 
 assign txd = tx_reg;   

endmodule
