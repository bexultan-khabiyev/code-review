module clock_spacer #(
    parameter integer INPUT_CLOCK_FREQ  = 100000000,    // Input clock frequency in Hz
    parameter integer OUTPUT_CLOCK_FREQ = 1             // Desired pulse frequency in Hz
)(
    input  wire clk_in,      // System clock
    input  wire reset,       // Active-high synchronous reset
    output reg  pulse_out    // One-clock-cycle pulse output
);

// Number of input clock cycles between output pulses
localparam integer DIVIDER = INPUT_CLOCK_FREQ / OUTPUT_CLOCK_FREQ;

// Counter width automatically sized using $clog2()
reg [$clog2(DIVIDER)-1:0] counter;

// Generate a single-cycle pulse every DIVIDER clock cycles
always @(posedge clk_in)
begin
    if (reset)
    begin
        counter   <= 0;
        pulse_out <= 0;
    end
    else
    begin
        // Default output state
        pulse_out <= 0;
        if (counter == DIVIDER-1)
        begin
            // Restart counter and generate pulse
            counter   <= 0;
            pulse_out <= 1;
        end
        else
        begin
            // Continue counting
            counter <= counter + 1;
        end
    end
end

endmodule