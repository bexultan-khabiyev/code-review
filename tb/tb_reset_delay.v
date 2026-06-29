`timescale 1ns/1ps

module tb_reset_delay;

reg  clk;
reg  reset;
wire reset_out;

reset_delay #(
    .INPUT_CLOCK_FREQ(10),
    .OUTPUT_CLOCK_FREQ(1),
    .DELAY(3)
)
dut (
    .clk_in(clk),
    .reset(reset),
    .reset_out(reset_out)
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
    // Assert reset at power-up
    reset = 1;

    // Release reset after two clock cycles
    #20;
    reset = 0;

    // Continue simulation long enough to observe delayed reset release
    #500;

    $finish;
end

endmodule