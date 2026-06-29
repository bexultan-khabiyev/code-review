`timescale 1ns/1ps

module fifo #(
    parameter DEPTH  = 8,
    parameter DWIDTH = 16
)(  
    // Core signals
    input                   clk_w_i,
    input                   reset_w_ni,
    
    //Write signals
    input                   we_i,
    input  [DWIDTH-1:0]     din_i,
    
    // Read signals
    input                   re_i,
    output reg [DWIDTH-1:0] dout_o,
    
    // FIFO status flags
    output                  empty_o,
    output                  full_o
);

// Parameter validity check.
// DEPTH must be at least 2 to ensure valid pointer widths.
initial begin
    if (DEPTH < 2)
        $fatal("DEPTH must be >= 2");
end

localparam PTR_W = $clog2(DEPTH); // Width of read and write pointers

reg [PTR_W-1:0] wptr_bus;           // Write pointer
reg [PTR_W-1:0] rptr_bus;           // Read pointer
reg [DWIDTH-1:0] fifo [0:DEPTH-1];  // Storage array
reg [$clog2(DEPTH+1)-1:0] count;    // Number of valid words currently stored in the FIFO

// Define conditions for FIFO status flags
assign empty_o = (count == 0);
assign full_o  = (count == DEPTH);

// Write and read data in FIFO
always @(posedge clk_w_i)
begin
    if (!reset_w_ni)
    begin
        // Initialise all signals
        wptr_bus <= 0;
        rptr_bus <= 0;
        count    <= 0;
        dout_o   <= 0;
    end
    else
    begin
        //--------------------------------------------------
        // WRITE
        //--------------------------------------------------
        if (we_i && !full_o)
        begin
            // Store input data
            fifo[wptr_bus] <= din_i;
        
            // Wrap pointer when end of memory is reached
            if (wptr_bus == DEPTH-1)
                wptr_bus <= 0;
            else
                wptr_bus <= wptr_bus + 1;
        end

        //--------------------------------------------------
        // READ
        //--------------------------------------------------
        if (re_i && !empty_o)
        begin
            // Present oldest entry at output
            dout_o <= fifo[rptr_bus];
        
            // Advance read pointer
            if (rptr_bus == DEPTH-1)
                rptr_bus <= 0;
            else
                rptr_bus <= rptr_bus + 1;
        end

        //--------------------------------------------------
        // OCCUPANCY COUNTER
        //--------------------------------------------------
        // Count increases on write only,
        // decreases on read only,
        // and remains unchanged during simultaneous read/write.
        case ({we_i && !full_o,
               re_i && !empty_o})
            2'b10:
                count <= count + 1;
            2'b01:
                count <= count - 1;   
            default:
                count <= count;            
        endcase
    end
end

endmodule