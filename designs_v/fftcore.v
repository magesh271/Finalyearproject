

module fft_core #(
    parameter integer W = 16
)(
    input  wire                 clk,
    input  wire signed [W-1:0]  a_real,
    input  wire signed [W-1:0]  a_imag,
    input  wire signed [W-1:0]  b_real,
    input  wire signed [W-1:0]  b_imag,
    output reg  signed [W:0]    y0_real,
    output reg  signed [W:0]    y0_imag,
    output reg  signed [W:0]    y1_real,
    output reg  signed [W:0]    y1_imag
);
    always @(posedge clk) begin
        // Radix-2 butterfly (no twiddle for simplicity)
        y0_real <= a_real + b_real;
        y0_imag <= a_imag + b_imag;
        y1_real <= a_real - b_real;
        y1_imag <= a_imag - b_imag;
    end
endmodule
