module adder_sub (
    input clk,
    input rst,
    input sub,          // 0 = add, 1 = subtract
    input [7:0] a,
    input [7:0] b,
    output reg [8:0] result
);

always @(posedge clk or posedge rst) begin
    if (rst)
        result <= 9'd0;
    else if (sub)
        result <= a - b;
    else
        result <= a + b;
end

endmodule
