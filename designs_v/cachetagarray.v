

module cache_tag_array #(
    parameter L=16, T=20
)(
    input  wire             clk,
    input  wire [$clog2(L)-1:0] idx,
    input  wire             we,
    input  wire [T-1:0]     tag_in,
    output reg  [T-1:0]     tag_out
);
    reg [T-1:0] tags [0:L-1];

    always @(posedge clk) begin
        if (we) tags[idx] <= tag_in;
        tag_out <= tags[idx];
    end
endmodule
