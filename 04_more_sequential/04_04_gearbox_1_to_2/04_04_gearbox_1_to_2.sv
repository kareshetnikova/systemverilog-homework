//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module gearbox_1_to_2
# (
    parameter width = 8
)
(
    input   logic                 clk,
    input   logic                 rst,

    input  logic                  up_vld,    // upstream
    input logic [    width - 1:0] up_data,

    output logic                  down_vld,  // downstream
    output logic [2 * width - 1:0] down_data
);
    // Task:
    // Implement a module that transforms a stream of data
    // from 'width' to the 2*'width' data width.
    //
    // The module should be capable to accept new data at each
    // clock cycle and produce concatenated 'down_data'
    // at each second clock cycle.
    //
    // The module should work properly with reset 'rst'
    // and valid 'vld' signals

    logic cnt_up_vld;
    always_ff @(posedge clk) begin
        if (rst) 
            cnt_up_vld <= 0;
        
        else if (up_vld) 
            cnt_up_vld <= ~cnt_up_vld;
    end


    logic [width - 1:0] up_data_reg;
    always_ff @(posedge clk) begin
        if (rst) 
            up_data_reg <= '0;
        
        else if (up_vld) 
            up_data_reg <= up_data;  
    end


    always_ff @(posedge clk) begin
        if (rst) begin
           down_data <= '0;
           down_vld <= 1'b0;
        end

        else if (up_vld && cnt_up_vld) begin
            down_data <= {up_data_reg, up_data};
            down_vld <= 1'b1;
        end

        else begin
            down_data <= '0;
            down_vld <= 1'b0;
        end
    end


endmodule
