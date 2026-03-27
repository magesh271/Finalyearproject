

module fsm_traffic_controller (
    input  wire clk,
    input  wire rst,
    output reg  [1:0] light
);
    localparam G=2'd0, Y=2'd1, R=2'd2;
    reg [1:0] state, next;

    always @(posedge clk) begin
        if (rst) state <= G;
        else     state <= next;
    end

    always @* begin
        next = state;
        case (state)
            G: next = Y;
            Y: next = R;
            R: next = G;
        endcase
    end

    always @(posedge clk) begin
        light <= state;
    end
endmodule
