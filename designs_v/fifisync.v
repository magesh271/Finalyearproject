

module fifo_sync #(
    parameter W=8, D=16
)(
    input  wire           clk,
    input  wire           rst,
    input  wire           wr,
    input  wire           rd,
    input  wire [W-1:0]   din,
    output reg  [W-1:0]   dout,
    output reg            full,
    output reg            empty
);
    reg [W-1:0] mem [0:D-1];
    reg [$clog2(D):0] wptr, rptr, count;

    always @(posedge clk) begin
        if (rst) begin
            wptr<=0; rptr<=0; count<=0; full<=0; empty<=1;
        end else begin
            if (wr && !full) begin
                mem[wptr[$clog2(D)-1:0]] <= din;
                wptr <= wptr + 1'b1;
                count <= count + 1'b1;
            end
            if (rd && !empty) begin
                dout <= mem[rptr[$clog2(D)-1:0]];
                rptr <= rptr + 1'b1;
                count <= count - 1'b1;
            end
            full  <= (count == D);
            empty <= (count == 0);
        end
    end
endmodule
