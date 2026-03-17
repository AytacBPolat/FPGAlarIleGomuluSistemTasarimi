`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 16:08:22
// Design Name: 
// Module Name: EvenOddExtended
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


module EvenOddExtended(
    input [7:0] sw,
    input [3:0] btn ,
    output [1:0] led_sw,
    output [0:0] led_btn
    );
    assign led_sw = (^sw) ? 2'b01 : 2'b11;
    assign led_btn = ~(^btn);
endmodule
