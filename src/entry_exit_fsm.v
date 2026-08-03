`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.04.2026 07:20:43
// Design Name: 
// Module Name: entry_exit_fsm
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

module entry_exit_fsm (
    input wire clk,
    input wire rst,

    input wire sensor_A,
    input wire sensor_B,

    output reg vehicle_in,
    output reg vehicle_out
);

    // State Encoding
parameter IDLE  = 3'b000;
parameter A_ON  = 3'b001;
parameter AB_ON = 3'b010;
parameter B_ON  = 3'b011;
parameter BA_ON = 3'b100;

// State registers
reg [2:0] current_state, next_state;

    // State Register
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end
    // Next State Logic
    always @(*) begin
        next_state = current_state;

        case (current_state)

            IDLE: begin
                if (sensor_A)
                    next_state = A_ON;
                else if (sensor_B)
                    next_state = B_ON;
            end

            A_ON: begin
                if (sensor_A && sensor_B)
                    next_state = AB_ON;
                else if (!sensor_A)//If A disappears → false trigger
                    next_state = IDLE;
            end

            AB_ON: begin
                if (!sensor_A && sensor_B)
                    next_state = B_ON;
            end

            B_ON: begin
                if (!sensor_B)
                    next_state = IDLE;
                else if (sensor_A && sensor_B)
                    next_state = BA_ON;
            end

            BA_ON: begin
                if (!sensor_B && sensor_A)
                    next_state = A_ON;
            end

            default: next_state = IDLE;

        endcase
    end

    // Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            vehicle_in  <= 0;
            vehicle_out <= 0;
        end
        else begin
            vehicle_in  <= 0;
            vehicle_out <= 0;

            // ENTRY detected
            if (current_state == AB_ON && next_state == B_ON)
                vehicle_in <= 1;

            // EXIT detected
            if (current_state == BA_ON && next_state == A_ON)
                vehicle_out <= 1;
        end
    end

endmodule
