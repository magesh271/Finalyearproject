module full_adder_seq (
    input  wire clk,       // clock
    input  wire rst_n,     // active-low reset
    input  wire a,
    input  wire b,
    input  wire cin,
    output reg  sum,
    output reg  cout
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum  <= 1'b0;
            cout <= 1'b0;
        end 
        else begin
            sum  <= a ^ b ^ cin;
            cout <= (a & b) | (b & cin) | (a & cin);
        end
    end

endmodule