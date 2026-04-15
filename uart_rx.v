`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 10:11:04 AM
// Design Name: 
// Module Name: uart_rx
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


module uart_rx(input clk,
               input rstn,
               input rxd,
               input tick,
               output reg rx_done,
               output [7:0]data_out
               );
               
   parameter IDLE = 2'b00;
   parameter START = 2'b01;
   parameter TRANS = 2'b10;
   parameter STOP = 2'b11;

   
               
   reg [2:0]ps,ns;
   reg [7:0]sbuf_reg,sbuf_next;
   reg [2:0]count_reg,count_next;
   
   always@(posedge clk)
    begin 
     if(!rstn)
      begin
       ps = IDLE;
       sbuf_reg = 0;
       count_reg = 0;
      end
     else
      begin
       ps = ns;
       sbuf_reg = sbuf_next;
       count_reg = count_next;
      end
    end
    
    always@(*)
     begin
      ns = ps;
      sbuf_next = sbuf_reg;
      count_next = count_reg;
      
        case(ps)
         IDLE : 
          begin
           if(rxd == 0)
            begin
             ns = START;
            end
          end
          
         START : 
          begin
           if(tick)
            begin
             ns = TRANS;
             count_next = 0;
            end
          end
          
         TRANS : 
          begin
           if(tick)
            begin
             sbuf_next = {sbuf_reg[7:1],rxd};
              if(count_reg == 7)
                ns = STOP;
              else
               count_next = count_reg + 1;
            end
          end
          
          STOP :
           begin
            if(tick)
             begin
              ns = IDLE;
              rx_done = 1;
             end
            end
            
          default : ns = IDLE;
          
        endcase
          
     end
   
   
  assign data_out = sbuf_reg;             
               
               
endmodule
