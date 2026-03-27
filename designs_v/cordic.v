

module cordic #(
    parameter integer W = 16,
    parameter integer ITERS = 10
)(
    input  wire                   clk,
    input  wire signed [W-1:0]    x_in,
    input  wire signed [W-1:0]    y_in,
    input  wire signed [W-1:0]    z_in,
    output reg  signed [W-1:0]    x_out,
    output reg  signed [W-1:0]    y_out,
    output reg  signed [W-1:0]    z_out
);
    integer i;

    reg signed [W-1:0] x, y, z;

    always @(posedge clk) begin
        x <= x_in;
        y <= y_in;
        z <= z_in;

        for (i = 0; i < ITERS; i = i + 1) begin
            if (z[W-1] == 0) begin
                x <= x - (y >>> i);
                y <= y + (x >>> i);
                z <= z - (1 <<< (W-3-i));
            end else begin
                x <= x + (y >>> i);
                y <= y - (x >>> i);
                z <= z + (1 <<< (W-3-i));
            end
        end

        x_out <= x;
        y_out <= y;
        z_out <= z;
    end
endmodule
