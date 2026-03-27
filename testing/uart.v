`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: uart_core
// Description: Full UART Transceiver (Tx and Rx) with parameterized baud rate.
//              Includes 16x oversampling for the receiver.
//              Designed for synthesis and RTL analysis.
//////////////////////////////////////////////////////////////////////////////////

module uart_core #(
    parameter CLK_FREQ   = 50000000, // 50 MHz System Clock
    parameter BAUD_RATE  = 115200    // Target Baud Rate
)(
    input  wire        clk,          // System clock
    input  wire        rst_n,        // Active-low asynchronous reset
    
    // Transmitter Interface
    input  wire [7:0]  tx_data_in,   // Byte to transmit
    input  wire        tx_start,     // Trigger transmission
    output reg         tx_busy,      // High when transmitting
    output reg         tx_out,       // UART TX serial line
    
    // Receiver Interface
    input  wire        rx_in,        // UART RX serial line
    output reg [7:0]   rx_data_out,  // Received byte
    output reg         rx_valid      // High for 1 clock cycle when data is ready
);

    // =========================================================================
    // 1. Baud Rate Generator (16x Oversampling for RX)
    // =========================================================================
    localparam OVERSAMPLE = 16;
    localparam BAUD_DIVIDER = CLK_FREQ / (BAUD_RATE * OVERSAMPLE);
    
    reg [15:0] baud_counter;
    reg        tick_16x;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            baud_counter <= 16'd0;
            tick_16x     <= 1'b0;
        end else begin
            if (baud_counter == BAUD_DIVIDER - 1) begin
                baud_counter <= 16'd0;
                tick_16x     <= 1'b1;
            end else begin
                baud_counter <= baud_counter + 1'b1;
                tick_16x     <= 1'b0;
            end
        end
    end

    // =========================================================================
    // 2. UART Transmitter (TX) FSM
    // =========================================================================
    localparam TX_IDLE  = 2'b00;
    localparam TX_START = 2'b01;
    localparam TX_DATA  = 2'b10;
    localparam TX_STOP  = 2'b11;

    reg [1:0] tx_state, tx_next_state;
    reg [3:0] tx_tick_cnt; // Counts to 16 for one full baud period
    reg [2:0] tx_bit_cnt;  // Counts the 8 data bits
    reg [7:0] tx_shift_reg;

    

    // TX Sequential Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_state     <= TX_IDLE;
            tx_tick_cnt  <= 4'd0;
            tx_bit_cnt   <= 3'd0;
            tx_shift_reg <= 8'd0;
            tx_out       <= 1'b1; // Line idle high
            tx_busy      <= 1'b0;
        end else begin
            tx_state <= tx_next_state;
            
            if (tx_state == TX_IDLE && tx_start) begin
                tx_shift_reg <= tx_data_in;
                tx_busy      <= 1'b1;
            end
            
            if (tick_16x) begin
                case (tx_state)
                    TX_IDLE: begin
                        tx_out      <= 1'b1;
                        tx_tick_cnt <= 4'd0;
                    end
                    TX_START: begin
                        tx_out <= 1'b0; // Start bit is low
                        if (tx_tick_cnt == 15)
                            tx_tick_cnt <= 4'd0;
                        else
                            tx_tick_cnt <= tx_tick_cnt + 1'b1;
                    end
                    TX_DATA: begin
                        tx_out <= tx_shift_reg[0]; // Send LSB first
                        if (tx_tick_cnt == 15) begin
                            tx_tick_cnt  <= 4'd0;
                            tx_shift_reg <= {1'b0, tx_shift_reg[7:1]};
                            tx_bit_cnt   <= tx_bit_cnt + 1'b1;
                        end else begin
                            tx_tick_cnt <= tx_tick_cnt + 1'b1;
                        end
                    end
                    TX_STOP: begin
                        tx_out <= 1'b1; // Stop bit is high
                        if (tx_tick_cnt == 15) begin
                            tx_tick_cnt <= 4'd0;
                            tx_busy     <= 1'b0;
                        end else begin
                            tx_tick_cnt <= tx_tick_cnt + 1'b1;
                        end
                    end
                endcase
            end
        end
    end

    // TX Next State Logic
    always @(*) begin
        tx_next_state = tx_state;
        case (tx_state)
            TX_IDLE: begin
                if (tx_start) tx_next_state = TX_START;
            end
            TX_START: begin
                if (tick_16x && tx_tick_cnt == 15) tx_next_state = TX_DATA;
            end
            TX_DATA: begin
                if (tick_16x && tx_tick_cnt == 15 && tx_bit_cnt == 7) tx_next_state = TX_STOP;
            end
            TX_STOP: begin
                if (tick_16x && tx_tick_cnt == 15) tx_next_state = TX_IDLE;
            end
            default: tx_next_state = TX_IDLE;
        endcase
    end

    // =========================================================================
    // 3. UART Receiver (RX) FSM
    // =========================================================================
    localparam RX_IDLE  = 2'b00;
    localparam RX_START = 2'b01;
    localparam RX_DATA  = 2'b10;
    localparam RX_STOP  = 2'b11;

    reg [1:0] rx_state, rx_next_state;
    reg [3:0] rx_tick_cnt;
    reg [2:0] rx_bit_cnt;
    reg [7:0] rx_shift_reg;
    reg       rx_sync_1, rx_sync_2; // Double-flop synchronizer for metastability

    

    // Synchronize async RX input
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_sync_1 <= 1'b1;
            rx_sync_2 <= 1'b1;
        end else begin
            rx_sync_1 <= rx_in;
            rx_sync_2 <= rx_sync_1;
        end
    end

    // RX Sequential Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_state    <= RX_IDLE;
            rx_tick_cnt <= 4'd0;
            rx_bit_cnt  <= 3'd0;
            rx_data_out <= 8'd0;
            rx_valid    <= 1'b0;
        end else begin
            rx_state <= rx_next_state;
            rx_valid <= 1'b0; // Default to 0, pulse high when done
            
            if (tick_16x) begin
                case (rx_state)
                    RX_IDLE: begin
                        rx_tick_cnt <= 4'd0;
                        rx_bit_cnt  <= 3'd0;
                    end
                    RX_START: begin
                        if (rx_tick_cnt == 7) begin // Sample at middle of start bit
                            rx_tick_cnt <= 4'd0;
                        end else begin
                            rx_tick_cnt <= rx_tick_cnt + 1'b1;
                        end
                    end
                    RX_DATA: begin
                        if (rx_tick_cnt == 15) begin
                            rx_tick_cnt  <= 4'd0;
                            rx_shift_reg <= {rx_sync_2, rx_shift_reg[7:1]};
                            rx_bit_cnt   <= rx_bit_cnt + 1'b1;
                        end else begin
                            rx_tick_cnt <= rx_tick_cnt + 1'b1;
                        end
                    end
                    RX_STOP: begin
                        if (rx_tick_cnt == 15) begin
                            rx_tick_cnt <= 4'd0;
                            rx_data_out <= rx_shift_reg;
                            rx_valid    <= 1'b1; // Output valid data
                        end else begin
                            rx_tick_cnt <= rx_tick_cnt + 1'b1;
                        end
                    end
                endcase
            end
        end
    end

    // RX Next State Logic
    always @(*) begin
        rx_next_state = rx_state;
        case (rx_state)
            RX_IDLE: begin
                if (~rx_sync_2) rx_next_state = RX_START; // Detect falling edge
            end
            RX_START: begin
                if (tick_16x && rx_tick_cnt == 7) begin
                    if (~rx_sync_2) rx_next_state = RX_DATA; // Verify it's still low
                    else            rx_next_state = RX_IDLE; // Glitch detected
                end
            end
            RX_DATA: begin
                if (tick_16x && rx_tick_cnt == 15 && rx_bit_cnt == 7) rx_next_state = RX_STOP;
            end
            RX_STOP: begin
                if (tick_16x && rx_tick_cnt == 15) rx_next_state = RX_IDLE;
            end
            default: rx_next_state = RX_IDLE;
        endcase
    end

endmodule