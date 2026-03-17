`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 13:52:21
// Design Name: 
// Module Name: LEDController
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


module LEDController(
    input [4:0] sw,
    output reg [0:0] led
    );
    localparam psw1 = 5'b10010;
    localparam psw2 = 5'b00101;
    localparam psw3 = 5'b11010;
    
always @(*) begin
        // Gelen pin değeri bu şifrelerden herhangi biriyle eşleşiyor mu?
         if (sw == psw1 || sw == psw2 || sw == psw3) begin
            led[0] = 1'b1;
        end else begin
            led[0] = 1'b0;
        end
    end

endmodule
