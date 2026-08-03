`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.04.2026 07:18:55
// Design Name: 
// Module Name: population_counter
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
module population_counter #(
    parameter NUM_SLOTS = 8
)(
    input wire [NUM_SLOTS-1:0] slot_status,
    output reg [$clog2(NUM_SLOTS+1)-1:0] occupied_count,
    output reg [$clog2(NUM_SLOTS+1)-1:0] available_slots
);

    integer i;

    always @(*) begin
        occupied_count = 0;
        // Count number of 1's
        for (i = 0; i < NUM_SLOTS; i = i + 1) begin
            if (slot_status[i] == 1'b1)
                occupied_count = occupied_count + 1;
        end

        // Calculate available slots
        available_slots = NUM_SLOTS - occupied_count;
    end

endmodule