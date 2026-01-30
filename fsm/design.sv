//1101 sequence detector


`timescale 1ns/1ps


module fsm(
    input logic clk,
    input logic rst_n,
    input logic in_bit,
    output logic detected
);

    typedef enum logic [2:0] {
        S0, // Initial state
        S1, // Detected first '1'
        S2, // Detected '11'
        S3  // Detected '1101'
    } state_t;

    state_t current_state, next_state;

    // State transition
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= S0;
        else
            current_state <= next_state;
    end

    // Next state logic
    always_comb begin
        case (current_state)
            S0: next_state = (in_bit) ? S1 : S0;
            S1: next_state = (in_bit) ? S2 : S0;
            S2: next_state = (in_bit) ? S2 : S0;
            default: next_state = S0;
        endcase
    end

    // Output logic
    always_comb begin
        detected = (current_state == S2);
    end


