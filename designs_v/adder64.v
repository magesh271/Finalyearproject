

module adder_64 (
    input  wire        clk,
    input  wire [63:0] a,
    input  wire [63:0] b,
    output reg  [63:0] sum
);
    always @(posedge clk) begin
        sum <= a + b;
    end
endmodule
