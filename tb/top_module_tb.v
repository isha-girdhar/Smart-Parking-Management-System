`timescale 1ns / 1ps

module top_module_tb;

    // Inputs
    reg clk;
    reg rst;
    reg sensor_A_raw;
    reg sensor_B_raw;

    // Outputs
    wire servo_pwm;
    wire [6:0] seg;
    wire [3:0] an;
    wire buzzer;
    wire led;

    // Instantiate DUT
    top_module uut (
        .clk(clk),
        .rst(rst),
        .sensor_A_raw(sensor_A_raw),
        .sensor_B_raw(sensor_B_raw),
        .servo_pwm(servo_pwm),
        .seg(seg),
        .an(an),
        .buzzer(buzzer),
        .led(led)
    );

    // Clock generation 
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        rst = 1;
        sensor_A_raw = 0;
        sensor_B_raw = 0;

        // Reset
        #50;
        rst = 0;
        // CAR ENTRY (A → B)
        #100;
        sensor_A_raw = 1;
        #100;
        sensor_B_raw = 1;
        #100;
        sensor_A_raw = 0;
        #100;
        sensor_B_raw = 0;
        //  ANOTHER ENTRY
        #200;
        sensor_A_raw = 1;
        #100;
        sensor_B_raw = 1;
        #100;
        sensor_A_raw = 0;
        #100;
        sensor_B_raw = 0;

        //  CAR EXIT (B → A)
        #300;
        sensor_B_raw = 1;
        #100;
        sensor_A_raw = 1;
        #100;
        sensor_B_raw = 0;
        #100;
        sensor_A_raw = 0;

        // END SIMULATION
        #500;
        $stop;
    end

endmodule