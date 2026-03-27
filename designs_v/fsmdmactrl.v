

module fsm_dma_ctrl (
    input  wire clk,
    input  wire rst,
    input  wire start,
    output reg  busy
);
    localparam IDLE=1'b0, RUN=1'b1;
    reg state;

    always @(posedge clk) begin
        if (rst) begin state<=IDLE; busy<=0; end
        else begin
            case (state)
                IDLE: if (start) begin state<=RUN; busy<=1; end
                RUN:  begin state<=IDLE; busy<=0; end
            endcase
        end
    end
endmodule
