

module fsm_elevator (
    input  wire clk,
    input  wire rst,
    input  wire up,
    input  wire down,
    output reg  [1:0] floor
);
    always @(posedge clk) begin
        if (rst) floor <= 2'd0;
        else if (up   && floor < 2'd3) floor <= floor + 1'b1;
        else if (down && floor > 2'd0) floor <= floor - 1'b1;
    end
endmodule
