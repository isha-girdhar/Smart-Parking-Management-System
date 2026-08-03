`timescale 1ns / 1ps

module display_driver #(
    parameter CLK_FREQ = 100_000_000
)(
    input wire clk,
    input wire rst,
    input wire [7:0] number,   // input number (0-99)

    output reg [6:0] seg,      // 7-segment output
    output reg [3:0] an        // anode control
);

    // ==========================
    // Clock Divider for Refresh
    // ==========================
    reg [16:0] refresh_counter;
    wire refresh_tick;

    assign refresh_tick = refresh_counter[16];

    always @(posedge clk or posedge rst) begin
        if (rst)
            refresh_counter <= 0;
        else
            refresh_counter <= refresh_counter + 1;
    end

    // ==========================
    // Digit Selection (Multiplexing)
    // ==========================
    reg digit_sel;  // 0 = ones, 1 = tens

    always @(posedge refresh_tick or posedge rst) begin
        if (rst)
            digit_sel <= 0;
        else
            digit_sel <= ~digit_sel;
    end

    // ==========================
    // Split Number into Digits
    // ==========================
    wire [3:0] ones = number % 10;
    wire [3:0] tens = number / 10;

    reg [3:0] digit;

    // ==========================
    // Select Digit and Enable Display
    // ==========================
    always @(*) begin
        case (digit_sel)
            1'b0: begin
                digit = ones;
                an = 4'b1110;   // enable digit 0
            end
            1'b1: begin
                digit = tens;
                an = 4'b1101;   // enable digit 1
            end
        endcase
    end

    // ==========================
    // 7-Segment Decoder (Common Anode)
    // ==========================
    always @(*) begin
        case (digit)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111; // OFF
        endcase
    end

endmodule