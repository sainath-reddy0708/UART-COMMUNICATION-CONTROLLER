`timescale 1ns/1ps

module uart_tb;

    reg clk = 0;
    reg reset = 1;
    reg tx_start = 0;
    reg [7:0] tx_data = 8'hA5;

    wire tx;
    wire [7:0] rx_data;
    wire rx_done;

    uart_top dut(
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .rx(tx),
        .rx_data(rx_data),
        .rx_done(rx_done)
    );

    always #10 clk = ~clk;

    initial begin
        $dumpfile("uart.vcd");
        $dumpvars(0, uart_tb);

        #100 reset = 0;
        #100 tx_start = 1;
        #20 tx_start = 0;

        wait(rx_done);
        $display("Transmitted Data = %h", tx_data);
        $display("Received Data    = %h", rx_data);

        if (rx_data == tx_data)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        #100 $finish;
    end

endmodule
