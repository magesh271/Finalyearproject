module adder_16bit (
    input clk,
    input rst,
    input [15:0] a,
    input [15:0] b,
    output reg [16:0] sum
);

always @(posedge clk or posedge rst) begin
    if (rst)
        sum <= 17'd0;
    else
        sum <= a + b;
end

endmodule
