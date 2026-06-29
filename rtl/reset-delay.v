module reset_delay #(
    parameter integer INPUT_CLOCK_FREQ  = 125000000,    // Input clock frequency in Hz
    parameter integer OUTPUT_CLOCK_FREQ = 10,           // Frequency of counter enable pulses
    parameter integer DELAY = 1                         // Delay before reset release (seconds)
)(
    input  wire clk_in,      // System clock
    input  wire reset,       // Active-high synchronous reset
    output reg  reset_out    // Active-high delayed reset output
);

wire pulse_out;

// Generate periodic enable pulses.
// Using a pulse avoids introducing a second clock domain.
clock_spacer #(
    .INPUT_CLOCK_FREQ(INPUT_CLOCK_FREQ),
    .OUTPUT_CLOCK_FREQ(OUTPUT_CLOCK_FREQ)
)
clock_spacer0 (
    .clk_in(clk_in),
    .reset(reset),
    .pulse_out(pulse_out)
);

// Total number of pulses required before releasing reset
localparam integer COUNT_MAX = DELAY * OUTPUT_CLOCK_FREQ;

// Counter width automatically sized using $clog2()
reg [$clog2(COUNT_MAX)-1:0] counter;

// Delay reset deassertion by COUNT_MAX pulse periods
always @(posedge clk_in)
begin
    if (reset)
    begin
        counter   <= 0;
        reset_out <= 1;
    end
    else
    begin
        // Increment counter only while reset is asserted
        if (reset_out && pulse_out)
        begin
            if (counter == COUNT_MAX-1)
            begin
                // Release reset after desired delay
                reset_out <= 0;
            end 
            else
            begin
                counter <= counter + 1;
            end         
        end
    end
end

endmodule