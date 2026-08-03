`timescale 1ns / 1ps

module top_module(
    input wire clk,          // 100 MHz clock
    input wire rst,

    input wire sensor_A_raw,
    input wire sensor_B_raw,

    output wire servo_pwm,
    output wire [6:0] seg,
    output wire [3:0] an,
    output wire buzzer,
    output wire led
);
    // Internal Wires
    wire tick_1khz;

    wire sensor_A_clean, sensor_B_clean;

    wire vehicle_in, vehicle_out;

    wire [7:0] slot_status;

    wire [3:0] occupied_count;
    wire [3:0] available_slots;

    wire [2:0] nearest_slot;
    wire valid_slot;

    wire full_flag;
    wire err_flag;
    
    // 1. Clock Generator
    clock_enable_generator clk_gen (
        .clk(clk),
        .rst(rst),
        .tick_1khz(tick_1khz)
    );

    // 2. Sensor Interface
    sensor_interface sensor_A (
        .clk(clk),
        .rst(rst),
        .tick_1khz(tick_1khz),
        .sensor_raw(sensor_A_raw),
        .sensor_clean(sensor_A_clean)
    );

    sensor_interface sensor_B (
        .clk(clk),
        .rst(rst),
        .tick_1khz(tick_1khz),
        .sensor_raw(sensor_B_raw),
        .sensor_clean(sensor_B_clean)
    );

    // 3. Entry/Exit FSM
    entry_exit_fsm fsm (
        .clk(clk),
        .rst(rst),
        .sensor_A(sensor_A_clean),
        .sensor_B(sensor_B_clean),
        .vehicle_in(vehicle_in),
        .vehicle_out(vehicle_out)
    );

    // 4. Slot Register Bank
    slot_register_bank slots (
        .clk(clk),
        .rst(rst),
        .vehicle_in(vehicle_in),
        .vehicle_out(vehicle_out),
        .slot_in(nearest_slot),
        .slot_out(nearest_slot),   // simplified exit logic
        .slot_status(slot_status)
    );

    // 5. Population Counter
    population_counter pop_cnt (
        .slot_status(slot_status),
        .occupied_count(occupied_count),
        .available_slots(available_slots)
    );

    // 6. Priority Encoder
    priority_encoder encoder (
        .slots(slot_status),
        .slot_no(nearest_slot),
        .valid(valid_slot)
    );

    // 7. Servo Controller
    servo_pwm_controller servo (
        .clk(clk),
        .rst(rst),
        .available_slots(available_slots),
        .servo_pwm(servo_pwm)
    );

    // 8. Display Driver
    display_driver display (
        .clk(clk),
        .rst(rst),
        .number({4'b0000, available_slots}), // show available slots
        .seg(seg),
        .an(an)
    );

    // 9. Alert Logic
    assign full_flag = (available_slots == 0);
    assign err_flag  = ~valid_slot;

    alert_ctrl alert (
        .full_flag(full_flag),
        .err_flag(err_flag),
        .buzz(buzzer),
        .led_out(led)
    );

endmodule