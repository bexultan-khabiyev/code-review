`timescale 1ns/1ps

module tb_clock_spacer;

reg  clk;
reg  reset;
wire pulse_out;

clock_spacer #(
    .INPUT_CLOCK_FREQ(10),
    .OUTPUT_CLOCK_FREQ(1)
)
dut (
    .clk_in(clk),
    .reset(reset),
    .pulse_out(pulse_out)
);


// Generate 100 MHz clock (10 ns period)
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

//--------------------------------------------------
// Test sequence
//--------------------------------------------------

initial begin
    // Hold DUT in reset
    reset = 1;

    // Release reset after two clock cycles
    #20;
    reset = 0;

    // Run long enough to observe several output pulses
    #205;

    $finish;
end

endmodule