module uart_rx(
    input clk,
    input reset,
    input baud_tick,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_done
);

    reg [3:0] bit_count;
    reg [7:0] shift_reg;
    reg receiving;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            rx_data <= 0;
            rx_done <= 0;
            bit_count <= 0;
            receiving <= 0;
            shift_reg <= 0;
        end
        else begin
            rx_done <= 0;

            if (!receiving && !rx) begin
                receiving <= 1;
                bit_count <= 0;
            end
            else if (receiving && baud_tick) begin
                if (bit_count < 8) begin
                    shift_reg <= {rx, shift_reg[7:1]};
                    bit_count <= bit_count + 1;
                end
                else begin
                    rx_data <= shift_reg;
                    rx_done <= 1;
                    receiving <= 0;
                end
            end
        end
    end

endmodule
