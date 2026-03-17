`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 20:51:33
// Design Name: 
// Module Name: MitermMultiplexor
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


module MitermMultiplexor(
    input [3:0]sw,
    output reg [0:0] led
    );
    wire in0, in1, in2, in3;
    assign in0 = (sw[0] & sw[1]);
    assign in1 = ~(sw[0]);
    assign in2 = ~(sw[1] & sw[0]);
    assign in3 = (~sw[1] & sw[0]);
    
    wire [1:0] sel;
    assign sel = sw[3:2];
    always @(*) begin
        case(sel)
            2'b00: led = in0;
            2'b01: led = in1;
            2'b10: led = in2;
            2'b11: led = in3;
            default: led = 1'b0;
        endcase
   end
endmodule
