`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/28/2025 08:46:36 PM
// Design Name: 
// Module Name: UART_tb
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


module UART_tb();

reg clk;
reg rstn;
reg tx_start;
reg [7:0]data_in;
wire txd;
wire tx_done;

   UART DUT(clk,
            rstn,
            tx_start,
            data_in,
            txd,
            tx_done
           );
           
    always #10 clk = ~clk;
    
    initial
     begin 
      clk = 0;
      rstn = 0;
      tx_start = 0;
      #50;
      rstn = 1;
      #40;
      tx_start = 1;
      data_in = 8'haa;
     end
      
           
endmodule
