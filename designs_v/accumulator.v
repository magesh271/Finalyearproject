module accumulator (
    input clk,
    input rst,
    input [7:0] in,
    output reg [15:0] acc
);

always @(posedge clk or posedge rst) begin
    if (rst)
        acc <= 16'd0;
    else
        acc <= acc + in;
end

endmodule
