

module arbiter_round_robin (
    input  wire       clk,
    input  wire [3:0] req,
    output reg  [3:0] gnt
);
    reg [1:0] last;

    always @(posedge clk) begin
        gnt <= 4'b0000;
        if (req[(last+1)%4]) begin gnt[(last+1)%4] <= 1'b1; last <= (last+1)%4; end
        else if (req[(last+2)%4]) begin gnt[(last+2)%4] <= 1'b1; last <= (last+2)%4; end
        else if (req[(last+3)%4]) begin gnt[(last+3)%4] <= 1'b1; last <= (last+3)%4; end
        else if (req[last])       begin gnt[last]       <= 1'b1; end
    end
endmodule
