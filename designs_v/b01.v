

module b01
  (input  line1,
   input  line2,
   input  reset,
   input  clock,
   output outp,
   output overflw);
  reg [2:0] n2_stato;
  wire n6_o;
  wire [2:0] n9_o;
  wire n10_o;
  wire n12_o;
  wire n13_o;
  wire [2:0] n16_o;
  wire n17_o;
  wire n19_o;
  wire n20_o;
  wire [2:0] n23_o;
  wire n24_o;
  wire n26_o;
  wire n27_o;
  wire [2:0] n30_o;
  wire n31_o;
  wire n32_o;
  wire n34_o;
  wire n35_o;
  wire [2:0] n38_o;
  wire n39_o;
  wire n41_o;
  wire n42_o;
  wire [2:0] n45_o;
  wire n46_o;
  wire n47_o;
  wire n49_o;
  wire n50_o;
  wire [2:0] n53_o;
  wire n54_o;
  wire n56_o;
  wire n57_o;
  wire [2:0] n60_o;
  wire n61_o;
  wire n62_o;
  wire n64_o;
  wire [7:0] n65_o;
  reg n67_o;
  reg n77_o;
  reg [2:0] n79_o;
  reg [2:0] n90_q;
  reg n91_q;
  reg n92_q;
  assign outp = n91_q;
  assign overflw = n92_q;
  /* b01.vhd:25:18  */
  always @*
    n2_stato = n90_q; // (isignal)
  initial
    n2_stato = 3'b111;
  /* b01.vhd:35:38  */
  assign n6_o = line2 & line1;
  /* b01.vhd:35:25  */
  assign n9_o = n6_o ? 3'b100 : 3'b001;
  /* b01.vhd:40:39  */
  assign n10_o = line1 ^ line2;
  /* b01.vhd:34:17  */
  assign n12_o = n2_stato == 3'b000;
  /* b01.vhd:43:38  */
  assign n13_o = line2 & line1;
  /* b01.vhd:43:25  */
  assign n16_o = n13_o ? 3'b100 : 3'b001;
  /* b01.vhd:48:39  */
  assign n17_o = line1 ^ line2;
  /* b01.vhd:42:17  */
  assign n19_o = n2_stato == 3'b011;
  /* b01.vhd:51:41  */
  assign n20_o = line2 & line1;
  /* b01.vhd:51:28  */
  assign n23_o = n20_o ? 3'b101 : 3'b010;
  /* b01.vhd:56:39  */
  assign n24_o = line1 ^ line2;
  /* b01.vhd:50:16  */
  assign n26_o = n2_stato == 3'b001;
  /* b01.vhd:59:41  */
  assign n27_o = line1 | line2;
  /* b01.vhd:59:28  */
  assign n30_o = n27_o ? 3'b101 : 3'b010;
  /* b01.vhd:64:43  */
  assign n31_o = line1 ^ line2;
  /* b01.vhd:64:33  */
  assign n32_o = ~n31_o;
  /* b01.vhd:58:16  */
  assign n34_o = n2_stato == 3'b100;
  /* b01.vhd:67:41  */
  assign n35_o = line2 & line1;
  /* b01.vhd:67:28  */
  assign n38_o = n35_o ? 3'b111 : 3'b110;
  /* b01.vhd:72:39  */
  assign n39_o = line1 ^ line2;
  /* b01.vhd:66:16  */
  assign n41_o = n2_stato == 3'b010;
  /* b01.vhd:75:41  */
  assign n42_o = line1 | line2;
  /* b01.vhd:75:28  */
  assign n45_o = n42_o ? 3'b111 : 3'b110;
  /* b01.vhd:80:43  */
  assign n46_o = line1 ^ line2;
  /* b01.vhd:80:33  */
  assign n47_o = ~n46_o;
  /* b01.vhd:74:16  */
  assign n49_o = n2_stato == 3'b101;
  /* b01.vhd:83:41  */
  assign n50_o = line2 & line1;
  /* b01.vhd:83:28  */
  assign n53_o = n50_o ? 3'b011 : 3'b000;
  /* b01.vhd:88:39  */
  assign n54_o = line1 ^ line2;
  /* b01.vhd:82:16  */
  assign n56_o = n2_stato == 3'b110;
  /* b01.vhd:91:41  */
  assign n57_o = line1 | line2;
  /* b01.vhd:91:28  */
  assign n60_o = n57_o ? 3'b011 : 3'b000;
  /* b01.vhd:96:43  */
  assign n61_o = line1 ^ line2;
  /* b01.vhd:96:33  */
  assign n62_o = ~n61_o;
  /* b01.vhd:90:16  */
  assign n64_o = n2_stato == 3'b111;
  assign n65_o = {n64_o, n56_o, n49_o, n41_o, n34_o, n26_o, n19_o, n12_o};
  /* b01.vhd:33:17  */
  always @*
    case (n65_o)
      8'b10000000: n67_o = n62_o;
      8'b01000000: n67_o = n54_o;
      8'b00100000: n67_o = n47_o;
      8'b00010000: n67_o = n39_o;
      8'b00001000: n67_o = n32_o;
      8'b00000100: n67_o = n24_o;
      8'b00000010: n67_o = n17_o;
      8'b00000001: n67_o = n10_o;
      default: n67_o = 1'bX;
    endcase
  /* b01.vhd:33:17  */
  always @*
    case (n65_o)
      8'b10000000: n77_o = 1'b0;
      8'b01000000: n77_o = 1'b0;
      8'b00100000: n77_o = 1'b0;
      8'b00010000: n77_o = 1'b0;
      8'b00001000: n77_o = 1'b0;
      8'b00000100: n77_o = 1'b0;
      8'b00000010: n77_o = 1'b1;
      8'b00000001: n77_o = 1'b0;
      default: n77_o = 1'bX;
    endcase
  /* b01.vhd:33:17  */
  always @*
    case (n65_o)
      8'b10000000: n79_o = n60_o;
      8'b01000000: n79_o = n53_o;
      8'b00100000: n79_o = n45_o;
      8'b00010000: n79_o = n38_o;
      8'b00001000: n79_o = n30_o;
      8'b00000100: n79_o = n23_o;
      8'b00000010: n79_o = n16_o;
      8'b00000001: n79_o = n9_o;
      default: n79_o = 3'bX;
    endcase
  /* b01.vhd:32:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n90_q <= 3'b000;
    else
      n90_q <= n79_o;
  /* b01.vhd:32:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n91_q <= 1'b0;
    else
      n91_q <= n67_o;
  /* b01.vhd:32:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n92_q <= 1'b0;
    else
      n92_q <= n77_o;
endmodule

