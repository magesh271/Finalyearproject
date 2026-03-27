module adder_enable (
    input clk,
    input rst,
    input en,
    input [7:0] a,
    input [7:0] b,
    output reg [8:0] sum
);

always @(posedge clk or posedge rst) begin
    if (rst)
        sum <= 9'd0;
    else if (en)
        sum <= a + b;
    else
        sum <= sum;   // hold value
end

endmodule
