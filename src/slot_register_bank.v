`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.04.2026 06:49:51
// Design Name: 
// Module Name: slot_register_bank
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

module slot_register_bank #(
    parameter NUM_SLOTS = 8
)(
    input wire clk,
    input wire rst,

    // Control signals
    input wire vehicle_in,    // pulse when car enters
    input wire vehicle_out,   // pulse when car exits

    // Slot numbers
    input wire [$clog2(NUM_SLOTS)-1:0] slot_in,   // slot to occupy $clog2(NUM_SLOTS)-1it calculates no. of bits required to store the given no. of slots
    input wire [$clog2(NUM_SLOTS)-1:0] slot_out,  // slot to free

    // Output
    output reg [NUM_SLOTS-1:0] slot_status
);

    // Main Register Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initially all slots are free
            slot_status <= 0;
        end
        else begin
            //Car Enter → mark slot occupied
            if (vehicle_in) begin
                slot_status[slot_in] <= 1'b1;
            end

            // Car Exit → free the slot
            if (vehicle_out) begin
                slot_status[slot_out] <= 1'b0;
            end
        end
    end

endmodule