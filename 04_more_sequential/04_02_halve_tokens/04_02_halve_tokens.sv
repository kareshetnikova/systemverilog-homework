//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module halve_tokens
(
    input logic clk,
    input logic rst,
    input logic  a,
    output logic b
);
    // Task:
    // Implement a serial module that reduces amount of incoming '1' tokens by half.
    //
    // Note:
    // Check the waveform diagram in the README for better understanding.
    //
    // Example:
    // a -> 110_011_101_000_1111
    // b -> 010_001_001_000_0101
    logic prev_a;
    always_ff @(posedge clk) begin
        if (rst) begin
            prev_a <= 1'b0;
            b <= 1'b0;
        end
        else begin
            b <= prev_a && a;
            if (a)
                prev_a <= ~prev_a; 
        end
    end


endmodule
