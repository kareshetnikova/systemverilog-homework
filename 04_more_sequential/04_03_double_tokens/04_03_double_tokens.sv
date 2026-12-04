//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module double_tokens
(
    input    logic    clk,
    input    logic    rst,
    input   logic     a,
    output  logic     b,
    output logic overflow
);
    // Task:
    // Implement a serial module that doubles each incoming token '1' two times.
    // The module should handle doubling for at least 200 tokens '1' arriving in a row.
    //
    // In case module detects more than 200 sequential tokens '1', it should assert
    // an overflow error. The overflow error should be sticky. Once the error is on,
    // the only way to clear it is by using the "rst" reset signal.
    //
    // Note:
    // Check the waveform diagram in the README for better understanding.
    //
    // Example:
    // a -> 10010011000110100001100100
    // b -> 11011011110111111001111110

    logic [7:0] cnt_1;
    always_comb begin
        b = (cnt_1 != 0) || a;
    end


    always_ff @(posedge clk) begin
        if (rst) begin
            cnt_1 <= '0;
            overflow <= '0;
        end
        else begin
            if (cnt_1 == 8'd200)
                overflow <= 1'b1;
            else begin
                if (a)
                    cnt_1 = cnt_1 + 2'd2; 
                if (b) 
                    cnt_1 = cnt_1 - 1'd21;
            end
        end

    end


endmodule
