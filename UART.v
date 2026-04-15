`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/28/2025 08:39:33 PM
// Design Name: 
// Module Name: UART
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


module UART(input clk,
            input rstn,
            input tx_start,
            input [7:0]data_in,
            output txd,
            output tx_done,
            output [7:0]data_out,
            output rx_done
           );
           
      wire tick_w;
           
     baudrate_gen BG(.clk(clk),
                     .rstn(rstn),
                     .tick(tick_w) 
                     );
                     
    
    uart_tx TX(.clk(clk),
               .rstn(rstn),
               .tx_start(tx_start),
               .data_in(data_in),
               .tick(tick_w),
               .txd(txd),
               .tx_done(tx_done)
              );                 
                     
      uart_rx RX(.clk(clk),
                 .rstn(rstn),
                 .rxd(txd),
                 .tick(tick_w),
                 .rx_done(rx_done),
                 .data_out(data_out)
               );               
                     
                     
endmodule
