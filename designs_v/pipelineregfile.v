

module pipeline_regfile #(
    parameter W=32, R=8
)(
    input  wire                 clk,
    input  wire [$clog2(R)-1:0] ra, rb, rw,
    input  wire                 we,
    input  wire [W-1:0]         wd,
    output reg  [W-1:0]         qa, qb
);
    reg [W-1:0] rf [0:R-1];

    always @(posedge clk) begin
        if (we) rf[rw] <= wd;
        qa <= rf[ra];
        qb <= rf[rb];
    end
endmodule
