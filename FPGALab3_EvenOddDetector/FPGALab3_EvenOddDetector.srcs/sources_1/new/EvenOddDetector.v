`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 14:13:54
// Design Name: 
// Module Name: EvenOddDetector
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


module EvenOddDetector(
    input [7:0] sw,
    output [1:0] led
    );
    assign led = ~(^sw) ? 2'b01 : 2'b11;

endmodule
