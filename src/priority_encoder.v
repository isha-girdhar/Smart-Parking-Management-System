`timescale 1ns / 1ps

module priority_encoder #(
    parameter NUM_SLOTS = 8
)(
    input  wire [NUM_SLOTS-1:0] slots,  // 1 = occupied, 0 = free
    output reg  [$clog2(NUM_SLOTS)-1:0] slot_no,
    output reg  valid
);

    integer i;

    always @(*) begin
        valid = 0;//koi free slot nahi mila
        slot_no = 0;//koi valid slot assign nahi hai

        // Check from lowest index → highest priority
        for (i = 0; i < NUM_SLOTS; i = i + 1) begin
            if (slots[i] == 1'b0 && valid == 0) begin
                slot_no = i;
                valid = 1;
            end
        end
    end

endmodule