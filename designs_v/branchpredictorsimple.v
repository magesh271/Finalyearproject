

module branch_predictor_simple (
    input  wire clk,
    input  wire rst,
    input  wire update,
    input  wire taken,
    output reg  predict
);
    reg [1:0] ctr;

    always @(posedge clk) begin
        if (rst) ctr <= 2'b01;
        else if (update) begin
            if (taken && ctr!=2'b11) ctr <= ctr + 1'b1;
            else if (!taken && ctr!=2'b00) ctr <= ctr - 1'b1;
        end
        predict <= ctr[1];
    end
endmodule
