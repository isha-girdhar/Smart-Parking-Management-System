`timescale 1ns / 1ps

module servo_pwm_controller #(
    parameter CLK_FREQ = 100_000_000  // 100 MHz
)(
    input wire clk,
    input wire rst,

    input wire [3:0] available_slots,  // from population counter

    output reg servo_pwm
);

    // ==========================
    // PWM Timing Parameters
    // ==========================
    localparam PERIOD = CLK_FREQ / 50;         // 20 ms period
    localparam PULSE_OPEN  = CLK_FREQ / 50 * 2 / 20;  // ~2 ms
    localparam PULSE_CLOSE = CLK_FREQ / 50 * 1 / 20;  // ~1 ms

    reg [31:0] counter;
    reg [31:0] pulse_width;

    // ==========================
    // Decide OPEN / CLOSE
    // ==========================
    always @(*) begin
        if (available_slots > 0)
            pulse_width = PULSE_OPEN;   // OPEN gate
        else
            pulse_width = PULSE_CLOSE;  // CLOSE gate
    end

    // ==========================
    // PWM Generator
    // ==========================
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            servo_pwm <= 0;
        end
        else begin
            if (counter < PERIOD)
                counter <= counter + 1;
            else
                counter <= 0;

            // Generate PWM
            if (counter < pulse_width)
                servo_pwm <= 1;
            else
                servo_pwm <= 0;
        end
    end

endmodule