`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 21:38:54
// Design Name: 
// Module Name: Segment_Display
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


module Segment_Display(
    input clk,             // 100 MHz Sistem Saati
    input [7:0] sw,        // 8 adet switch
    output reg [6:0] seg,  // 7-Segment ledleri (ortak katot/anot uçları)
    output reg [3:0] an    // Hangi basamağın yanacağını seçen Anot pinleri
);

    reg [19:0] sayaci;
    always @(posedge clk) begin
        sayaci <= sayaci + 1;
    end
    
    wire ekran_secici = sayaci[19]; 
    reg [3:0] gosterilecek_hex; // O an ekrana gönderilecek 4 bitlik sayı

    always @(*) begin
        if (ekran_secici == 1'b0) begin
            // Sağdaki 1. Ekranı Aktif Et (Basys-3'te 0 aktiftir, 1 pasiftir)
            an = 4'b1110; 
            gosterilecek_hex = sw[3:0]; // İlk 4 switchi al
        end 
        else begin
            // Sağdan 2. Ekranı Aktif Et
            an = 4'b1101; 
            gosterilecek_hex = sw[7:4]; // Son 4 switchi al
        end
    end

    always @(*) begin
        case(gosterilecek_hex)
            4'h0: seg = 7'b1000000; // 0
            4'h1: seg = 7'b1111001; // 1
            4'h2: seg = 7'b0100100; // 2
            4'h3: seg = 7'b0110000; // 3
            4'h4: seg = 7'b0011001; // 4
            4'h5: seg = 7'b0010010; // 5
            4'h6: seg = 7'b0000010; // 6
            4'h7: seg = 7'b1111000; // 7
            4'h8: seg = 7'b0000000; // 8
            4'h9: seg = 7'b0010000; // 9
            4'hA: seg = 7'b0001000; // A
            4'hB: seg = 7'b0000011; // b
            4'hC: seg = 7'b1000110; // C
            4'hD: seg = 7'b0100001; // d
            4'hE: seg = 7'b0000110; // E
            4'hF: seg = 7'b0001110; // F
            default: seg = 7'b1111111; // Hata durumunda her şeyi söndür
        endcase
    end

endmodule
