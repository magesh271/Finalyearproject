

module b06
  (input  eql,
   input  clock,
   input  reset,
   input  cont_eql,
   output [1:0] cc_mux,
   output [1:0] uscite,
   output enable_count,
   output ackout);
  reg [2:0] n4_state;
  wire n10_o;
  wire n13_o;
  wire n15_o;
  wire [1:0] n18_o;
  wire [1:0] n21_o;
  wire [2:0] n24_o;
  wire n26_o;
  wire [1:0] n29_o;
  wire [1:0] n32_o;
  wire [2:0] n35_o;
  wire n37_o;
  wire [1:0] n40_o;
  wire [1:0] n43_o;
  wire n45_o;
  wire n47_o;
  wire [2:0] n50_o;
  wire n52_o;
  wire [2:0] n55_o;
  wire n57_o;
  wire [1:0] n60_o;
  wire [1:0] n63_o;
  wire [2:0] n66_o;
  wire n68_o;
  wire [1:0] n71_o;
  wire [1:0] n74_o;
  wire [2:0] n77_o;
  wire n79_o;
  wire [6:0] n80_o;
  reg [1:0] n84_o;
  reg [1:0] n88_o;
  reg n90_o;
  reg n92_o;
  reg [2:0] n95_o;
  reg [2:0] n112_q;
  reg [1:0] n113_q;
  reg [1:0] n114_q;
  reg n115_q;
  reg n116_q;
  assign cc_mux = n113_q;
  assign uscite = n114_q;
  assign enable_count = n115_q;
  assign ackout = n116_q;
  /* b06.vhd:25:18  */
  always @*
    n4_state = n112_q; // (isignal)
  initial
    n4_state = 3'b110;
  /* b06.vhd:41:9  */
  assign n10_o = cont_eql ? 1'b0 : 1'b1;
  /* b06.vhd:41:9  */
  assign n13_o = cont_eql ? 1'b0 : 1'b1;
  /* b06.vhd:51:10  */
  assign n15_o = n4_state == 3'b000;
  /* b06.vhd:57:10  */
  assign n18_o = eql ? 2'b11 : 2'b10;
  /* b06.vhd:57:10  */
  assign n21_o = eql ? 2'b00 : 2'b01;
  /* b06.vhd:57:10  */
  assign n24_o = eql ? 3'b010 : 3'b101;
  /* b06.vhd:56:10  */
  assign n26_o = n4_state == 3'b001;
  /* b06.vhd:68:10  */
  assign n29_o = eql ? 2'b11 : 2'b01;
  /* b06.vhd:68:10  */
  assign n32_o = eql ? 2'b00 : 2'b01;
  /* b06.vhd:68:10  */
  assign n35_o = eql ? 3'b100 : 3'b001;
  /* b06.vhd:67:10  */
  assign n37_o = n4_state == 3'b101;
  /* b06.vhd:79:10  */
  assign n40_o = eql ? 2'b11 : 2'b01;
  /* b06.vhd:79:10  */
  assign n43_o = eql ? 2'b00 : 2'b01;
  /* b06.vhd:79:10  */
  assign n45_o = eql ? n10_o : 1'b1;
  /* b06.vhd:79:10  */
  assign n47_o = eql ? n13_o : 1'b1;
  /* b06.vhd:79:10  */
  assign n50_o = eql ? 3'b010 : 3'b011;
  /* b06.vhd:78:10  */
  assign n52_o = n4_state == 3'b010;
  /* b06.vhd:92:10  */
  assign n55_o = eql ? 3'b011 : 3'b001;
  /* b06.vhd:91:10  */
  assign n57_o = n4_state == 3'b011;
  /* b06.vhd:103:10  */
  assign n60_o = eql ? 2'b11 : 2'b10;
  /* b06.vhd:103:10  */
  assign n63_o = eql ? 2'b00 : 2'b11;
  /* b06.vhd:103:10  */
  assign n66_o = eql ? 3'b100 : 3'b110;
  /* b06.vhd:102:10  */
  assign n68_o = n4_state == 3'b100;
  /* b06.vhd:114:10  */
  assign n71_o = eql ? 2'b10 : 2'b01;
  /* b06.vhd:114:10  */
  assign n74_o = eql ? 2'b11 : 2'b01;
  /* b06.vhd:114:10  */
  assign n77_o = eql ? 3'b110 : 3'b001;
  /* b06.vhd:113:10  */
  assign n79_o = n4_state == 3'b110;
  assign n80_o = {n79_o, n68_o, n57_o, n52_o, n37_o, n26_o, n15_o};
  /* b06.vhd:49:9  */
  always @*
    case (n80_o)
      7'b1000000: n84_o = n71_o;
      7'b0100000: n84_o = n60_o;
      7'b0010000: n84_o = 2'b01;
      7'b0001000: n84_o = n40_o;
      7'b0000100: n84_o = n29_o;
      7'b0000010: n84_o = n18_o;
      7'b0000001: n84_o = 2'b01;
      default: n84_o = 2'bX;
    endcase
  /* b06.vhd:49:9  */
  always @*
    case (n80_o)
      7'b1000000: n88_o = n74_o;
      7'b0100000: n88_o = n63_o;
      7'b0010000: n88_o = 2'b01;
      7'b0001000: n88_o = n43_o;
      7'b0000100: n88_o = n32_o;
      7'b0000010: n88_o = n21_o;
      7'b0000001: n88_o = 2'b01;
      default: n88_o = 2'bX;
    endcase
  /* b06.vhd:49:9  */
  always @*
    case (n80_o)
      7'b1000000: n90_o = n10_o;
      7'b0100000: n90_o = n10_o;
      7'b0010000: n90_o = n10_o;
      7'b0001000: n90_o = n45_o;
      7'b0000100: n90_o = n10_o;
      7'b0000010: n90_o = n10_o;
      7'b0000001: n90_o = n10_o;
      default: n90_o = 1'bX;
    endcase
  /* b06.vhd:49:9  */
  always @*
    case (n80_o)
      7'b1000000: n92_o = n13_o;
      7'b0100000: n92_o = n13_o;
      7'b0010000: n92_o = n13_o;
      7'b0001000: n92_o = n47_o;
      7'b0000100: n92_o = n13_o;
      7'b0000010: n92_o = n13_o;
      7'b0000001: n92_o = n13_o;
      default: n92_o = 1'bX;
    endcase
  /* b06.vhd:49:9  */
  always @*
    case (n80_o)
      7'b1000000: n95_o = n77_o;
      7'b0100000: n95_o = n66_o;
      7'b0010000: n95_o = n55_o;
      7'b0001000: n95_o = n50_o;
      7'b0000100: n95_o = n35_o;
      7'b0000010: n95_o = n24_o;
      7'b0000001: n95_o = 3'b001;
      default: n95_o = 3'bX;
    endcase
  /* b06.vhd:40:4  */
  always @(posedge clock or posedge reset)
    if (reset)
      n112_q <= 3'b000;
    else
      n112_q <= n95_o;
  /* b06.vhd:40:4  */
  always @(posedge clock or posedge reset)
    if (reset)
      n113_q <= 2'b00;
    else
      n113_q <= n84_o;
  /* b06.vhd:40:4  */
  always @(posedge clock or posedge reset)
    if (reset)
      n114_q <= 2'b00;
    else
      n114_q <= n88_o;
  /* b06.vhd:40:4  */
  always @(posedge clock or posedge reset)
    if (reset)
      n115_q <= 1'b0;
    else
      n115_q <= n90_o;
  /* b06.vhd:40:4  */
  always @(posedge clock or posedge reset)
    if (reset)
      n116_q <= 1'b0;
    else
      n116_q <= n92_o;
endmodule

