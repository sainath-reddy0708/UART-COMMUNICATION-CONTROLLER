module baud_rate_generator #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD_RATE = 9600
)(
    input clk,
    input reset,
    output reg baud_tick
);

    localparam DIVISOR = CLK_FREQ / BAUD_RATE;

    reg [31:0] count;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count <= 0;
            baud_tick <= 0;
        end
        else if (count == DIVISOR - 1) begin
            count <= 0;
            baud_tick <= 1;
        end
        else begin
            count <= count + 1;
            baud_tick <= 0;
        end
    end

endmodule
