`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: sync_fifo
// Description: Parameterized Synchronous FIFO for RTL-to-Graph analysis.
//              Features configurable depth and data width, with 
//              almost-full and almost-empty predictive flags.
//////////////////////////////////////////////////////////////////////////////////

module sync_fifo #(
    parameter DATA_WIDTH = 8,      // Width of each data word
    parameter DEPTH      = 16,     // Number of words in the FIFO (must be power of 2)
    parameter PTR_WIDTH  = 4       // log2(DEPTH) - Width of the pointers
)(
    input  wire                  clk,
    input  wire                  rst_n,
    
    // Write Interface
    input  wire                  wr_en,
    input  wire [DATA_WIDTH-1:0] data_in,
    output wire                  full,
    output wire                  almost_full,
    
    // Read Interface
    input  wire                  rd_en,
    output reg  [DATA_WIDTH-1:0] data_out,
    output wire                  empty,
    output wire                  almost_empty
);

    // =========================================================================
    // Internal Memory Array & Pointers
    // =========================================================================
    // The memory array will synthesize to a register bank or SRAM macro 
    // depending on the DEPTH parameter and synthesis tool constraints.
    reg [DATA_WIDTH-1:0] mem_array [0:DEPTH-1];
    
    reg [PTR_WIDTH-1:0]  wr_ptr;
    reg [PTR_WIDTH-1:0]  rd_ptr;
    
    // An extra bit is used for the counter to easily distinguish between
    // completely full and completely empty states when pointers wrap around.
    reg [PTR_WIDTH:0]    word_count;

    // =========================================================================
    // Write Logic
    // =========================================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr <= {PTR_WIDTH{1'b0}};
        end else if (wr_en && !full) begin
            mem_array[wr_ptr] <= data_in;
            wr_ptr            <= wr_ptr + 1'b1;
        end
    end

    // =========================================================================
    // Read Logic
    // =========================================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr   <= {PTR_WIDTH{1'b0}};
            data_out <= {DATA_WIDTH{1'b0}};
        end else if (rd_en && !empty) begin
            data_out <= mem_array[rd_ptr];
            rd_ptr   <= rd_ptr + 1'b1;
        end
    end

    // =========================================================================
    // Word Count Logic
    // =========================================================================
    // Tracking the exact number of elements currently in the FIFO
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            word_count <= {(PTR_WIDTH+1){1'b0}};
        end else begin
            case ({wr_en && !full, rd_en && !empty})
                2'b10: word_count <= word_count + 1'b1; // Write only
                2'b01: word_count <= word_count - 1'b1; // Read only
                2'b11: word_count <= word_count;        // Simultaneous Read/Write
                2'b00: word_count <= word_count;        // No operation
            endcase
        end
    end

    // =========================================================================
    // Flag Combinational Logic
    // =========================================================================
    // These create interesting combinational clouds for graph extraction
    assign empty        = (word_count == 0);
    assign full         = (word_count == DEPTH);
    
    // Predictive flags (useful for pipeline control logic)
    assign almost_empty = (word_count <= 2);
    assign almost_full  = (word_count >= DEPTH - 2);

endmodule