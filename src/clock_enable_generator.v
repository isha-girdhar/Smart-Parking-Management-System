`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.03.2026 23:46:38
// Design Name: 
// Module Name: clock_enable_generator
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


module clock_enable_generator #(
    parameter CLK_FREQ = 100_000_000   // 100 MHz
)(
    input  wire clk,     
    input  wire rst,    

    output reg tick_1hz,//debug LED
    output reg tick_1khz,//debounce timing
    output reg tick_50hz//debounce timing
);

    localparam COUNT_1HZ  = CLK_FREQ / 1;
    localparam COUNT_1KHZ = CLK_FREQ / 1000;
    localparam COUNT_50HZ = CLK_FREQ / 50;
    reg [31:0] cnt_1hz;
    reg [31:0] cnt_1khz;
    reg [31:0] cnt_50hz;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt_1hz <= 0;
            tick_1hz <= 0;
        end else begin
            if (cnt_1hz == COUNT_1HZ - 1) begin
                cnt_1hz <= 0;
                tick_1hz <= 1;
            end else begin
                cnt_1hz <= cnt_1hz + 1;
                tick_1hz <= 0;
            end
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt_1khz <= 0;
            tick_1khz <= 0;
        end else begin
            if (cnt_1khz == COUNT_1KHZ - 1) begin
                cnt_1khz <= 0;
                tick_1khz <= 1;
            end else begin
                cnt_1khz <= cnt_1khz + 1;
                tick_1khz <= 0;
            end
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt_50hz <= 0;
            tick_50hz <= 0;
        end else begin
            if (cnt_50hz == COUNT_50HZ - 1) begin
                cnt_50hz <= 0;
                tick_50hz <= 1;
            end else begin
                cnt_50hz <= cnt_50hz + 1;
                tick_50hz <= 0;
            end
        end
    end

endmodule
