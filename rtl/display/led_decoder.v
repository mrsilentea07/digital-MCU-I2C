`timescale 1ns / 1ps

module led_decoder (
    input  [3:0] char,
    output reg [6:0] led   // {g,f,e,d,c,b,a}, active-low
);

always @(*) begin   // εκτελείται κάθε φορά που αλλάζει το char
    case (char)
        4'b0000: led = 7'b1000000; // 0
        4'b0001: led = 7'b1111001; // 1
        4'b0010: led = 7'b0100100; // 2
        4'b0011: led = 7'b0110000; // 3
        4'b0100: led = 7'b0011001; // 4
        4'b0101: led = 7'b0010010; // 5
        4'b0110: led = 7'b0000010; // 6
        4'b0111: led = 7'b1111000; // 7
        4'b1000: led = 7'b0000000; // 8
        4'b1001: led = 7'b0010000; // 9
        4'b1010: led = 7'b0111111; // -  (παύλα)
        4'b1011: led = 7'b1111111; //    (κενό)
        4'b1111: led = 7'b0001110; // F
        default: led = 7'b1111111; // σβηστό
    endcase
end

endmodule