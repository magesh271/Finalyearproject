

module fir_filter #(
    parameter integer TAPS = 8,
    parameter integer W    = 16
)(
    input  wire                 clk,
    input  wire signed [W-1:0]  din,
    output reg  signed [W+7:0]  dout
);
    integer i;

    reg signed [W-1:0] shift [0:TAPS-1];
    reg signed [W-1:0] coeff [0:TAPS-1];

    initial begin
        for (i = 0; i < TAPS; i = i + 1) begin
            coeff[i] = 1;   // simple unity coefficients
            shift[i] = 0;
        end
    end

    always @(posedge clk) begin
        shift[0] <= din;
        for (i = 1; i < TAPS; i = i + 1)
            shift[i] <= shift[i-1];

        dout <= 0;
        for (i = 0; i < TAPS; i = i + 1)
            dout <= dout + shift[i] * coeff[i];
    end
endmodule
