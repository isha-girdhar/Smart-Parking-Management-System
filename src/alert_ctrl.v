`timescale 1ns / 1ps
module alert_ctrl(
    input wire full_flag,
    input wire err_flag,
    output reg buzz,
    output reg led_out
);

always @(*) begin
buzz = 1'b0;
led_out = 1'b0;
    // parking full case
    if (full_flag)
    begin
        buzz = 1'b1;
        led_out = 1'b1;
    end
    // error condition
    else if (err_flag)
    begin
        buzz = 1'b1;
        led_out = 1'b0;
    end
end

endmodule