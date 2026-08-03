`timescale 1ns / 1ps

module vehicle_counter #(
    parameter MAX_SLOTS = 8
)(
    input wire clk,
    input wire rst,
    input wire in_car,
    input wire out_car,

    output reg [$clog2(MAX_SLOTS+1)-1:0] car_count
);

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        car_count <= 0;   // reset count
    end
    else
    begin
        // Car entering
        if (in_car && !out_car)
        begin
            if (car_count < MAX_SLOTS)   // prevent overflow
                car_count <= car_count + 1;
        end

        // Car exiting
        else if (out_car && !in_car)
        begin
            if (car_count > 0)           // prevent underflow
                car_count <= car_count - 1;
        end

        // agar dono same ho to no change
    end
end

endmodule