

module b09
  (input  reset,
   input  clock,
   input  x,
   output y);
  wire [8:0] d_in;
  wire [7:0] d_out;
  wire [7:0] old;
  reg [1:0] n1_stato;
  wire n6_o;
  wire n7_o;
  wire [7:0] n8_o;
  wire [7:0] n9_o;
  wire [7:0] n10_o;
  wire [8:0] n11_o;
  wire n13_o;
  wire [8:0] n15_o;
  wire [7:0] n16_o;
  wire [7:0] n17_o;
  wire [1:0] n20_o;
  wire n22_o;
  wire n23_o;
  wire [6:0] n24_o;
  wire [7:0] n26_o;
  wire n27_o;
  wire n29_o;
  wire [7:0] n30_o;
  wire [1:0] n33_o;
  wire [7:0] n34_o;
  wire [8:0] n35_o;
  wire n37_o;
  wire n38_o;
  wire [7:0] n39_o;
  wire n40_o;
  wire [7:0] n41_o;
  wire n44_o;
  wire [8:0] n47_o;
  wire [7:0] n48_o;
  wire [1:0] n51_o;
  wire [7:0] n52_o;
  wire [7:0] n53_o;
  wire [8:0] n54_o;
  wire n56_o;
  wire [8:0] n57_o;
  wire [7:0] n58_o;
  wire [7:0] n59_o;
  wire [1:0] n61_o;
  wire n63_o;
  wire [3:0] n64_o;
  reg n67_o;
  reg [8:0] n70_o;
  reg [7:0] n73_o;
  reg [7:0] n76_o;
  reg [1:0] n79_o;
  reg [1:0] n96_q;
  reg [8:0] n97_q;
  reg [7:0] n98_q;
  reg [7:0] n99_q;
  reg n100_q;
  assign y = n100_q;
  /* b09.vhd:17:10  */
  assign d_in = n97_q; // (signal)
  /* b09.vhd:18:10  */
  assign d_out = n98_q; // (signal)
  /* b09.vhd:19:10  */
  assign old = n99_q; // (signal)
  /* b09.vhd:25:12  */
  always @*
    n1_stato = n96_q; // (isignal)
  initial
    n1_stato = 2'b11;
  /* b09.vhd:43:9  */
  assign n6_o = n1_stato == 2'b00;
  /* b09.vhd:52:25  */
  assign n7_o = d_in[0];
  /* b09.vhd:53:36  */
  assign n8_o = d_in[8:1];
  /* b09.vhd:55:38  */
  assign n9_o = d_in[8:1];
  /* b09.vhd:59:41  */
  assign n10_o = d_in[8:1];
  /* b09.vhd:59:35  */
  assign n11_o = {x, n10_o};
  /* b09.vhd:52:17  */
  assign n13_o = n7_o ? 1'b1 : n100_q;
  /* b09.vhd:52:17  */
  assign n15_o = n7_o ? 9'b100000000 : n11_o;
  /* b09.vhd:52:17  */
  assign n16_o = n7_o ? n9_o : d_out;
  /* b09.vhd:52:17  */
  assign n17_o = n7_o ? n8_o : old;
  /* b09.vhd:52:17  */
  assign n20_o = n7_o ? 2'b10 : 2'b01;
  /* b09.vhd:51:9  */
  assign n22_o = n1_stato == 2'b01;
  /* b09.vhd:65:25  */
  assign n23_o = d_in[0];
  /* b09.vhd:69:50  */
  assign n24_o = d_out[7:1];
  /* b09.vhd:69:43  */
  assign n26_o = {1'b0, n24_o};
  /* b09.vhd:70:35  */
  assign n27_o = d_out[0];
  /* b09.vhd:65:17  */
  assign n29_o = n23_o ? 1'b0 : n27_o;
  /* b09.vhd:65:17  */
  assign n30_o = n23_o ? d_out : n26_o;
  /* b09.vhd:65:17  */
  assign n33_o = n23_o ? 2'b11 : 2'b10;
  /* b09.vhd:73:33  */
  assign n34_o = d_in[8:1];
  /* b09.vhd:73:27  */
  assign n35_o = {x, n34_o};
  /* b09.vhd:64:9  */
  assign n37_o = n1_stato == 2'b10;
  /* b09.vhd:77:21  */
  assign n38_o = d_in[0];
  /* b09.vhd:79:33  */
  assign n39_o = d_in[8:1];
  /* b09.vhd:79:46  */
  assign n40_o = n39_o == old;
  /* b09.vhd:85:46  */
  assign n41_o = d_in[8:1];
  /* b09.vhd:79:25  */
  assign n44_o = n40_o ? 1'b0 : 1'b1;
  /* b09.vhd:79:25  */
  assign n47_o = n40_o ? 9'b000000000 : 9'b100000000;
  /* b09.vhd:79:25  */
  assign n48_o = n40_o ? d_out : n41_o;
  /* b09.vhd:79:25  */
  assign n51_o = n40_o ? 2'b11 : 2'b10;
  /* b09.vhd:89:36  */
  assign n52_o = d_in[8:1];
  /* b09.vhd:91:41  */
  assign n53_o = d_in[8:1];
  /* b09.vhd:91:35  */
  assign n54_o = {x, n53_o};
  /* b09.vhd:77:13  */
  assign n56_o = n38_o ? n44_o : 1'b0;
  /* b09.vhd:77:13  */
  assign n57_o = n38_o ? n47_o : n54_o;
  /* b09.vhd:77:13  */
  assign n58_o = n38_o ? n48_o : d_out;
  /* b09.vhd:77:13  */
  assign n59_o = n38_o ? n52_o : old;
  /* b09.vhd:77:13  */
  assign n61_o = n38_o ? n51_o : 2'b11;
  /* b09.vhd:76:9  */
  assign n63_o = n1_stato == 2'b11;
  assign n64_o = {n63_o, n37_o, n22_o, n6_o};
  /* b09.vhd:41:9  */
  always @*
    case (n64_o)
      4'b1000: n67_o = n56_o;
      4'b0100: n67_o = n29_o;
      4'b0010: n67_o = n13_o;
      4'b0001: n67_o = 1'b0;
      default: n67_o = 1'bX;
    endcase
  /* b09.vhd:41:9  */
  always @*
    case (n64_o)
      4'b1000: n70_o = n57_o;
      4'b0100: n70_o = n35_o;
      4'b0010: n70_o = n15_o;
      4'b0001: n70_o = 9'b000000000;
      default: n70_o = 9'bX;
    endcase
  /* b09.vhd:41:9  */
  always @*
    case (n64_o)
      4'b1000: n73_o = n58_o;
      4'b0100: n73_o = n30_o;
      4'b0010: n73_o = n16_o;
      4'b0001: n73_o = 8'b00000000;
      default: n73_o = 8'bX;
    endcase
  /* b09.vhd:41:9  */
  always @*
    case (n64_o)
      4'b1000: n76_o = n59_o;
      4'b0100: n76_o = old;
      4'b0010: n76_o = n17_o;
      4'b0001: n76_o = 8'b00000000;
      default: n76_o = 8'bX;
    endcase
  /* b09.vhd:41:9  */
  always @*
    case (n64_o)
      4'b1000: n79_o = n61_o;
      4'b0100: n79_o = n33_o;
      4'b0010: n79_o = n20_o;
      4'b0001: n79_o = 2'b01;
      default: n79_o = 2'bX;
    endcase
  /* b09.vhd:40:3  */
  always @(posedge clock or posedge reset)
    if (reset)
      n96_q <= 2'b00;
    else
      n96_q <= n79_o;
  /* b09.vhd:40:3  */
  always @(posedge clock or posedge reset)
    if (reset)
      n97_q <= 9'b000000000;
    else
      n97_q <= n70_o;
  /* b09.vhd:40:3  */
  always @(posedge clock or posedge reset)
    if (reset)
      n98_q <= 8'b00000000;
    else
      n98_q <= n73_o;
  /* b09.vhd:40:3  */
  always @(posedge clock or posedge reset)
    if (reset)
      n99_q <= 8'b00000000;
    else
      n99_q <= n76_o;
  /* b09.vhd:40:3  */
  always @(posedge clock or posedge reset)
    if (reset)
      n100_q <= 1'b0;
    else
      n100_q <= n67_o;
endmodule

