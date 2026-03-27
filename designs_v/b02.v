

module b02
  (input  reset,
   input  clock,
   input  linea,
   output u);
  reg [2:0] n1_stato;
  wire n6_o;
  wire n7_o;
  wire [2:0] n10_o;
  wire n12_o;
  wire n13_o;
  wire [2:0] n16_o;
  wire n18_o;
  wire n20_o;
  wire n22_o;
  wire n24_o;
  wire n25_o;
  wire [2:0] n28_o;
  wire n30_o;
  wire [6:0] n31_o;
  reg n40_o;
  reg [2:0] n46_o;
  reg [2:0] n54_q;
  reg n55_q;
  assign u = n55_q;
  /* b02.vhd:22:18  */
  always @*
    n1_stato = n54_q; // (isignal)
  initial
    n1_stato = 3'b110;
  /* b02.vhd:32:17  */
  assign n6_o = n1_stato == 3'b000;
  /* b02.vhd:36:30  */
  assign n7_o = ~linea;
  /* b02.vhd:36:22  */
  assign n10_o = n7_o ? 3'b010 : 3'b101;
  /* b02.vhd:35:17  */
  assign n12_o = n1_stato == 3'b001;
  /* b02.vhd:43:30  */
  assign n13_o = ~linea;
  /* b02.vhd:43:22  */
  assign n16_o = n13_o ? 3'b011 : 3'b110;
  /* b02.vhd:42:17  */
  assign n18_o = n1_stato == 3'b010;
  /* b02.vhd:49:17  */
  assign n20_o = n1_stato == 3'b011;
  /* b02.vhd:52:17  */
  assign n22_o = n1_stato == 3'b100;
  /* b02.vhd:55:17  */
  assign n24_o = n1_stato == 3'b101;
  /* b02.vhd:59:30  */
  assign n25_o = ~linea;
  /* b02.vhd:59:22  */
  assign n28_o = n25_o ? 3'b100 : 3'b000;
  /* b02.vhd:58:17  */
  assign n30_o = n1_stato == 3'b110;
  assign n31_o = {n30_o, n24_o, n22_o, n20_o, n18_o, n12_o, n6_o};
  /* b02.vhd:30:12  */
  always @*
    case (n31_o)
      7'b1000000: n40_o = 1'b0;
      7'b0100000: n40_o = 1'b0;
      7'b0010000: n40_o = 1'b1;
      7'b0001000: n40_o = 1'b0;
      7'b0000100: n40_o = 1'b0;
      7'b0000010: n40_o = 1'b0;
      7'b0000001: n40_o = 1'b0;
      default: n40_o = 1'bX;
    endcase
  /* b02.vhd:30:12  */
  always @*
    case (n31_o)
      7'b1000000: n46_o = n28_o;
      7'b0100000: n46_o = 3'b110;
      7'b0010000: n46_o = 3'b001;
      7'b0001000: n46_o = 3'b100;
      7'b0000100: n46_o = n16_o;
      7'b0000010: n46_o = n10_o;
      7'b0000001: n46_o = 3'b001;
      default: n46_o = 3'bX;
    endcase
  /* b02.vhd:29:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n54_q <= 3'b000;
    else
      n54_q <= n46_o;
  /* b02.vhd:29:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n55_q <= 1'b0;
    else
      n55_q <= n40_o;
endmodule

