`timescale 1ns / 1ps

module display_driver (
    input            clk,
    input            reset,          
    input      [3:0] char0, char1, char2, char3,
    output reg [3:0] an,            
    output           a, b, c, d, e, f, g,
    output           dp
);


reg [2:0] count;

reg [2:0] state;


always @(posedge clk or negedge reset) 
begin
    if (!reset) begin
        count <= 3'd0;
        state <= 3'd0;
    end else if (count == 3'd7) begin
        count <= 3'd0;
        state <= state + 3'd1;
    end else begin
        count <= count + 3'd1;
    end
end



wire [1:0] sel = state[2:1];   
wire       gap = ~ state[0];     


reg [3:0] cur_char;
always @(*) begin
    if (!reset)
        cur_char = 4'b1010;       
    else begin
        case (sel)
            2'd0: cur_char = char0;
            2'd1: cur_char = char1;
            2'd2: cur_char = char2;
            2'd3: cur_char = char3;
        endcase
    end
end


always @(*) begin
    if (gap)
        an = 4'b1111;               
    else begin
        case (sel)
            2'd0: an = 4'b1110;
            2'd1: an = 4'b1101;
            2'd2: an = 4'b1011;
            2'd3: an = 4'b0111;
        endcase
    end
end

wire [6:0] led;
led_decoder dec (.char(cur_char), .led(led));

assign {g, f, e, d, c, b, a} = led;
assign dp = 1'b1;                   

endmodule