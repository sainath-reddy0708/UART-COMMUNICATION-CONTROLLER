module uart_tx(
    input clk,
    input reset,
    input baud_tick,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_busy
);

    reg [3:0] bit_count;
    reg [9:0] shift_reg;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            tx <= 1'b1;
            tx_busy <= 0;
            bit_count <= 0;
            shift_reg <= 10'b1111111111;
        end
        else if (tx_start && !tx_busy) begin
            shift_reg <= {1'b1, tx_data, 1'b0};
            tx_busy <= 1;
            bit_count <= 0;
        end
        else if (tx_busy && baud_tick) begin
            tx <= shift_reg[0];
            shift_reg <= {1'b1, shift_reg[9:1]};

            if (bit_count == 9) begin
                tx_busy <= 0;
                tx <= 1'b1;
            end
            else begin
                bit_count <= bit_count + 1;
            end
        end
    end

endmodule
