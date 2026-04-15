`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/26/2025 08:17:37 PM
// Design Name: 
// Module Name: baudrate_gen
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


module baudrate_gen(input clk,
                    input rstn,
                    output reg [11:0]q,
                    output tick 
                  );
                  
        wire [11:0]q_next;
        
        always@(posedge clk)
         begin
          if(!rstn)
           q <= 0;         
          else
           q <= q_next;
         end

     assign q_next = (q == 2604) ? 0 : q+1;
     assign tick = (q == 2604) ? 1 : 0;
     
endmodule        
        
        
        
        
        
        
        
             
