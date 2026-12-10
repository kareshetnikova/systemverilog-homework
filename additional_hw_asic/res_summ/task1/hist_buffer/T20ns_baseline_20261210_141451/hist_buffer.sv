`timescale 1ns / 1ps


module hist_buffer
#(
    parameter integer BRIGHTNESS_LEVELS_NUM = 256,
    parameter integer BRIGHTNESS_WIDTH = $clog2(BRIGHTNESS_LEVELS_NUM),

    //parameter integer TOTAL_PIX_NUM = 2073600, // 1080*1920
    parameter integer TOTAL_PIX_NUM_DEVIDED_4 = 518400, // 1080*1920/4
    parameter integer HIST_CELL_WIDTH = $clog2(TOTAL_PIX_NUM_DEVIDED_4 + 1)
)


(
    input logic clk,
    input logic rst,

    // чтение
    input logic read_en,
    input logic [BRIGHTNESS_WIDTH-1:0] read_addr,
    output logic [HIST_CELL_WIDTH-1:0] data_out,

    // запись
    input logic write_en, 
    input logic [BRIGHTNESS_WIDTH-1:0] write_addr,
    input logic [HIST_CELL_WIDTH-1:0] data_in,

    // очистка
    input logic clear_start, 
    output logic clear_in_process,
    output logic clear_done
);


    logic [HIST_CELL_WIDTH-1:0] hist [0:BRIGHTNESS_LEVELS_NUM-1];
    logic [BRIGHTNESS_WIDTH-1:0] clear_cntr;


    // УПРАВЛЕНИЕ ОЧИСТКОЙ 
    always_ff @(posedge clk) 
    begin

        if (rst)
        begin
            clear_in_process <= 1'b0;
            clear_cntr       <= '0;
            clear_done       <= 1'b0;
        end

        else 
        begin
            clear_done <= 1'b0; // высокий ур будет длиться 1 такт только после окончания очистки 
                                // по умолчанию низкий ур

            if (clear_start & !clear_in_process) // clear_start держать 1 такт, чтоб очистка не началась поаторно после завершения
            begin
                clear_in_process <= 1'b1;
                clear_cntr <= 1'd0;
            end

            else if (clear_in_process)
            begin
                clear_cntr <= clear_cntr + 1'd1;

                if (clear_cntr == BRIGHTNESS_LEVELS_NUM - 1)
                begin
                    clear_in_process <= 1'b0;
                    clear_done <= 1'b1; // ? появится на BRIGHTNESS_LEVELS_NUM + 1 фронте ? 
                end
            end

        end
    end



    // ЗАПИСЬ 
    always_ff @(posedge clk) 
    begin    
        if (!rst) 
        begin
            // в процессе очистки запись в гистограмму запрещена 
            if (clear_in_process)
                hist[clear_cntr] <= 1'd0;

            else
            begin  
                // 2e усл - нет попытки записи в гистограмму, которая сейчас начнет очищаться (на след такт) 
                if (write_en && !clear_start)
                begin
                    hist[write_addr] <= data_in;
                end
            end
            
        end
    end
        

    // ЧТЕНИЕ 
    always_ff @(posedge clk) 
    begin    
        // TODO: учесть, что после rst clear_in_process = 0 чтение может быть из неинициализированной памяти 
        if (rst) 
            data_out <= '0;

        else
        begin
            // в процессе очистки чтение из гистграммы запрещено 
            if (!clear_in_process)
            begin  
                if (read_en)
                    data_out <= hist[read_addr];
            end
        end
    end

endmodule
