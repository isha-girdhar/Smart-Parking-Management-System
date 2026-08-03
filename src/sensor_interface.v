`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.04.2026 19:12:13
// Design Name: 
// Module Name: sensor_interface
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


module sensor_interface #(
    parameter DEBOUNCE_MAX = 1000   // adjust based on clock (1kHz tick)
)(
    input  wire clk,
    input  wire rst,
    input  wire tick_1khz,      // from clock generator
    input  wire sensor_raw,     // direct IR sensor input

    output reg  sensor_clean    // filtered output
);

    //Synchronizer
    reg sync_0, sync_1;

    always @(posedge clk) begin
        sync_0 <= sensor_raw;
        sync_1 <= sync_0;
    end

    wire sensor_sync = sync_1;

    //Debounce Logic
    reg [15:0] counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            sensor_clean <= 0;
        end
        else if (tick_1khz) begin
            // If input same as output → reset counter
            if (sensor_sync == sensor_clean) begin
                counter <= 0;
            end
            else begin
                // Input changed → start counting
                if (counter < DEBOUNCE_MAX)
                    counter <= counter + 1;
                else begin
                    // stable for enough time → accept new value
                    sensor_clean <= sensor_sync;
                    counter <= 0;
                end
            end
        end
    end

endmodule
