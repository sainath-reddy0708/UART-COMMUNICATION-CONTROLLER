module uart_top(
    input clk,
    input reset,
    input tx_start,
    input [7:0] tx_data,
    output tx,
    input rx,
    output [7:0] rx_data,
    output rx_done
);

    wire baud_tick;
    wire tx_busy;

    baud_rate_generator baud_gen(
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick)
    );

    uart_tx transmitter(
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy)
    );

    uart_rx receiver(
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .rx(rx),
        .rx_data(rx_data),
        .rx_done(rx_done)
    );

endmodule
