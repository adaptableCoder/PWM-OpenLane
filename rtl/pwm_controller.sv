`timescale 1ns / 1ps

module pwm_controller #(
    // Parameterized resolution (8-bit means counter goes 0 to 255)
    parameter RESOLUTION = 8
)(
    input  logic clk,
    input  logic rst_n,       // Active-low reset (standard for ASIC flows)
    input  logic en,          // Enable signal
    input  logic [RESOLUTION-1:0] duty_cycle, // Threshold for PWM high time
    output logic pwm_out      // Final PWM signal
);

    // Internal counter register
    logic [RESOLUTION-1:0] counter;

    // Sequential Logic: The Time Base (Infers D-Flip-Flops)
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= '0;
        end else if (en) begin
            counter <= counter + 1'b1;
        end
    end

    // Combinational Logic: The Comparator (Infers Logic Gates)
    always_comb begin
        if (en) begin
            // If counter is less than duty cycle, output is HIGH
            pwm_out = (counter < duty_cycle) ? 1'b1 : 1'b0;
        end else begin
            pwm_out = 1'b0;
        end
    end

endmodule