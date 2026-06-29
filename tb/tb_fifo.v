`timescale 1ns/1ps

module tb_fifo;

reg clk;
reg reset_n;

reg we;
reg re;

reg [15:0] din;
wire [15:0] dout;

wire full;
wire empty;

fifo #(
    .DEPTH(10),
    .DWIDTH(16)
)
dut(
    .clk_w_i(clk),
    .reset_w_ni(reset_n),

    .we_i(we),
    .din_i(din),

    .re_i(re),
    .dout_o(dout),

    .empty_o(empty),
    .full_o(full)
);

always #5 clk = ~clk;

integer i;

initial begin
    //--------------------------------------------------
    // Initialise
    //--------------------------------------------------

    clk = 0;

    reset_n = 0;
    we = 0;
    re = 0;
    din = 0;

    #20;

    reset_n = 1;

    //--------------------------------------------------
    // Fill FIFO
    //--------------------------------------------------

    $display("Writing...");

    for(i=0;i<16;i=i+1)
    begin
        din = i;
        we = 1;

        @(posedge clk);

        $display("Write %0d  full=%0d empty=%0d",
                 i, full, empty);
    end
    
    @(posedge clk);
    
    we = 0;

    $display("After fill:");
    $display("full=%0d empty=%0d", full, empty);

    //--------------------------------------------------
    // Read FIFO
    //--------------------------------------------------

    $display("Reading...");

    for(i=0;i<8;i=i+1)
    begin

        re = 1;

        @(posedge clk);

        $display("Read %0d  dout=%0d full=%0d empty=%0d",
                 i, dout, full, empty);
    end

    re = 0;

    @(posedge clk);

    $display("After empty:");
    $display("full=%0d empty=%0d", full, empty);

    #50;

    $finish;
end

endmodule