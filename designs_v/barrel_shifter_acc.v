// ============================================================
//  MasterRTL Demo Design: 8-Bit Barrel Shifter with Accumulator
//  - A completely NEW design NOT in any training dataset
//  - Contains DFFs (sequential), MUX gates, AND/OR logic 
// ============================================================
module barrel_shifter_acc (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] data_in,
    input  wire [2:0] shift_amt,
    input  wire       load,
    input  wire       accumulate,
    output reg  [7:0] result,
    output reg        overflow
);

    reg [7:0] shift_reg;
    reg [7:0] acc;
    wire [7:0] shifted;

    // 3-stage barrel shifter using MUX logic
    wire [7:0] stage1, stage2;

    // Shift stage 1: shift by 1 if shift_amt[0]
    assign stage1 = shift_amt[0]
        ? {data_in[6:0], 1'b0}
        : data_in;

    // Shift stage 2: shift by 2 if shift_amt[1]
    assign stage2 = shift_amt[1]
        ? {stage1[5:0], 2'b00}
        : stage1;

    // Shift stage 3: shift by 4 if shift_amt[2]
    assign shifted = shift_amt[2]
        ? {stage2[3:0], 4'b0000}
        : stage2;

    // Sequential logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            shift_reg <= 8'd0;
            acc       <= 8'd0;
            result    <= 8'd0;
            overflow  <= 1'b0;
        end else if (load) begin
            shift_reg <= shifted;
            acc       <= 8'd0;
            overflow  <= 1'b0;
        end else if (accumulate) begin
            {overflow, acc} <= acc + shift_reg;
            result          <= acc + shift_reg;
        end else begin
            result   <= shift_reg;
            overflow <= 1'b0;
        end
    end

endmodule
