//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module serial_to_parallel
# (
    parameter width = 8
)
(
    input                      clk,
    input                      rst,

    input                      serial_valid,
    input                      serial_data,

    output logic               parallel_valid,
    output logic [width - 1:0] parallel_data
);


    logic [$clog2(width):0] bit_count;
    logic [width - 1:0]     shift_reg;

    always_ff @ (posedge clk)
        if (rst) 
        begin
            bit_count      <= width - 1;
            parallel_data  <= '0;
            parallel_valid <= 1'b0;
            shift_reg      <='0;
        end
        else 
        begin
            parallel_valid <= 1'b0;
            if (serial_valid)
                begin
                shift_reg <= {serial_data, shift_reg[width - 1:1]}; 
                if  (bit_count == '0)
                    begin
                    bit_count      <= width - 1;
                    parallel_data  <= {serial_data, shift_reg[width - 1:1]};
                    parallel_valid <= 1'b1;
                    end
                
                else
                    bit_count <= bit_count - 1'd1;
                end
        end

        
endmodule
/* Реализуйте модуль, который преобразует набор последовательных данных
в единое многоразрядное значение.

Модуль должен принимать одноразрядные значения с "valid" интерфейсом последовательным образом.
После накопления `width` битов, модуль должен выставить сигнал `parallel_valid` и выставить данные на шину `parallel_data`. */
// Task:
    // Implement a module that converts single-bit serial data to the multi-bit parallel value.
    //
    // The module should accept one-bit values with valid interface in a serial manner.
    // After accumulating 'width' bits and receiving last 'serial_valid' input,
    // the module should assert the 'parallel_valid' at the same clock cycle
    // and output 'parallel_data' value.
    //
    // Note:
    // Check the waveform diagram in the README for better understanding.