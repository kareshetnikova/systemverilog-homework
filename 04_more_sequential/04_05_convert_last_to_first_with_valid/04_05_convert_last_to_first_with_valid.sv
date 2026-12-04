//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module conv_last_to_first
# (
    parameter width = 8
)
(
    input                clock,
    input                reset,

    input                up_valid,
    input                up_last,
    input  [width - 1:0] up_data,

    output               down_valid,
    output               down_first,
    output [width - 1:0] down_data
);
    // Task:
    // Implement a module that converts 'last' input status signal
    // to the 'first' output status signal.
    //
    // See README for full description of the task with timing diagram.

    logic flag_up_first_detected;

    assign down_data = up_data;
    assign down_valid = up_valid;
    assign down_first = flag_up_first_detected && down_valid;

    always_ff @(posedge clock) begin
        if (reset) 
            flag_up_first_detected <= 1'b1;

        else if (up_valid)
            flag_up_first_detected <= up_last;
        
    end
endmodule
