`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 17:43:20
// Design Name: 
// Module Name: Multiplexor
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


module Multiplexor(
    input [11:0] sw,
    input [3:0] sel,
    output reg [0:0] led_green,
    output reg [0:0] led_red
    );
    always @(*) begin
        if (sel >= 4'd12) begin
            led_red = 1'b1;
            led_green = 1'b0;
        end
        else begin
            led_red = 1'b0;
            led_green = sw[sel];
        end
   end
endmodule
