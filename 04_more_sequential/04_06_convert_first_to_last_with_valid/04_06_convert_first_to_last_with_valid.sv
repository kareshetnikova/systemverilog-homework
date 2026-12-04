//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module conv_first_to_last_no_ready
# (
    parameter width = 8
)
(
    input                clock,
    input                reset,

    input  logic              up_valid,
    input  logic              up_first,
    input logic [width - 1:0] up_data,

    output   logic            down_valid,
    output  logic             down_last,
    output logic [width - 1:0] down_data
);
    // Task:
    // Implement a module that converts 'first' input status signal
    // to the 'last' output status signal.
    //
    // See README for full description of the task with timing diagram.

     logic [width-1:0] up_data_reg;
    logic up_valid_reg;
    
    
    
    always_ff @(posedge clock) begin
        down_valid <= 1'b0;
        down_last <= 1'b0;
        
        if (reset) begin
            up_data_reg <= '0;
            up_valid_reg <= 1'b0;
            
        end

        else if (up_valid) begin
           
            up_valid_reg <= 1'b1;
            up_data_reg <= up_data;
                
            down_last <= up_first;
                
            down_valid <= up_valid_reg;
            down_data <= up_data_reg;
            
            end
     end



endmodule
