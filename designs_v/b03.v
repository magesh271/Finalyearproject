

module b03
  (input  clock,
   input  reset,
   input  request1,
   input  request2,
   input  request3,
   input  request4,
   output [3:0] grant_o);
  reg [2:0] n1_coda0;
  reg [2:0] n1_coda1;
  reg [2:0] n1_coda2;
  reg [2:0] n1_coda3;
  reg [1:0] n1_stato;
  reg n1_ru1;
  reg n1_ru2;
  reg n1_ru3;
  reg n1_ru4;
  reg n1_fu1;
  reg n1_fu2;
  reg n1_fu3;
  reg n1_fu4;
  reg [3:0] n1_grant;
  wire n19_o;
  wire n20_o;
  wire [2:0] n22_o;
  wire [2:0] n23_o;
  wire [2:0] n24_o;
  wire [2:0] n25_o;
  wire n26_o;
  wire [2:0] n28_o;
  wire [2:0] n29_o;
  wire [2:0] n30_o;
  wire [2:0] n31_o;
  wire n32_o;
  wire [2:0] n34_o;
  wire [2:0] n35_o;
  wire [2:0] n36_o;
  wire [2:0] n37_o;
  wire n38_o;
  wire [2:0] n40_o;
  wire [2:0] n41_o;
  wire [2:0] n42_o;
  wire [2:0] n43_o;
  wire n44_o;
  wire n45_o;
  wire n46_o;
  wire n47_o;
  wire [2:0] n48_o;
  wire [2:0] n49_o;
  wire [2:0] n50_o;
  wire [2:0] n51_o;
  wire [2:0] n52_o;
  wire [2:0] n53_o;
  wire [2:0] n54_o;
  wire [2:0] n55_o;
  wire [2:0] n56_o;
  wire [2:0] n57_o;
  wire [2:0] n58_o;
  wire [2:0] n59_o;
  wire n61_o;
  wire n62_o;
  wire n63_o;
  wire n64_o;
  wire n66_o;
  wire n68_o;
  wire n70_o;
  wire n72_o;
  wire [3:0] n73_o;
  reg [3:0] n79_o;
  wire [2:0] n80_o;
  wire [2:0] n81_o;
  wire [2:0] n82_o;
  wire [2:0] n84_o;
  wire [3:0] n85_o;
  wire n87_o;
  wire [2:0] n88_o;
  reg [3:0] n90_o;
  reg [2:0] n92_o;
  reg [2:0] n94_o;
  reg [2:0] n96_o;
  reg [2:0] n98_o;
  reg [1:0] n103_o;
  reg n105_o;
  reg n107_o;
  reg n109_o;
  reg n111_o;
  reg n113_o;
  reg n115_o;
  reg n117_o;
  reg n119_o;
  reg [3:0] n121_o;
  reg [2:0] n168_q;
  reg [2:0] n169_q;
  reg [2:0] n170_q;
  reg [2:0] n171_q;
  reg [1:0] n172_q;
  reg n173_q;
  reg n174_q;
  reg n175_q;
  reg n176_q;
  reg n177_q;
  reg n178_q;
  reg n179_q;
  reg n180_q;
  reg [3:0] n181_q;
  reg [3:0] n182_q;
  assign grant_o = n182_q;
  /* b03.vhd:30:13  */
  always @*
    n1_coda0 = n168_q; // (isignal)
  initial
    n1_coda0 = 3'b000;
  /* b03.vhd:31:13  */
  always @*
    n1_coda1 = n169_q; // (isignal)
  initial
    n1_coda1 = 3'b000;
  /* b03.vhd:32:13  */
  always @*
    n1_coda2 = n170_q; // (isignal)
  initial
    n1_coda2 = 3'b000;
  /* b03.vhd:33:13  */
  always @*
    n1_coda3 = n171_q; // (isignal)
  initial
    n1_coda3 = 3'b000;
  /* b03.vhd:34:13  */
  always @*
    n1_stato = n172_q; // (isignal)
  initial
    n1_stato = 2'b10;
  /* b03.vhd:35:13  */
  always @*
    n1_ru1 = n173_q; // (isignal)
  initial
    n1_ru1 = 1'b0;
  /* b03.vhd:35:17  */
  always @*
    n1_ru2 = n174_q; // (isignal)
  initial
    n1_ru2 = 1'b0;
  /* b03.vhd:35:21  */
  always @*
    n1_ru3 = n175_q; // (isignal)
  initial
    n1_ru3 = 1'b0;
  /* b03.vhd:35:25  */
  always @*
    n1_ru4 = n176_q; // (isignal)
  initial
    n1_ru4 = 1'b0;
  /* b03.vhd:36:13  */
  always @*
    n1_fu1 = n177_q; // (isignal)
  initial
    n1_fu1 = 1'b0;
  /* b03.vhd:36:17  */
  always @*
    n1_fu2 = n178_q; // (isignal)
  initial
    n1_fu2 = 1'b0;
  /* b03.vhd:36:21  */
  always @*
    n1_fu3 = n179_q; // (isignal)
  initial
    n1_fu3 = 1'b0;
  /* b03.vhd:36:25  */
  always @*
    n1_fu4 = n180_q; // (isignal)
  initial
    n1_fu4 = 1'b0;
  /* b03.vhd:37:13  */
  always @*
    n1_grant = n181_q; // (isignal)
  initial
    n1_grant = 4'b0000;
  /* b03.vhd:59:17  */
  assign n19_o = n1_stato == 2'b00;
  /* b03.vhd:69:40  */
  assign n20_o = ~n1_fu1;
  /* b03.vhd:69:33  */
  assign n22_o = n20_o ? 3'b100 : n1_coda0;
  /* b03.vhd:69:33  */
  assign n23_o = n20_o ? n1_coda0 : n1_coda1;
  /* b03.vhd:69:33  */
  assign n24_o = n20_o ? n1_coda1 : n1_coda2;
  /* b03.vhd:69:33  */
  assign n25_o = n20_o ? n1_coda2 : n1_coda3;
  /* b03.vhd:76:40  */
  assign n26_o = ~n1_fu2;
  /* b03.vhd:76:33  */
  assign n28_o = n26_o ? 3'b010 : n1_coda0;
  /* b03.vhd:76:33  */
  assign n29_o = n26_o ? n1_coda0 : n1_coda1;
  /* b03.vhd:76:33  */
  assign n30_o = n26_o ? n1_coda1 : n1_coda2;
  /* b03.vhd:76:33  */
  assign n31_o = n26_o ? n1_coda2 : n1_coda3;
  /* b03.vhd:83:40  */
  assign n32_o = ~n1_fu3;
  /* b03.vhd:83:33  */
  assign n34_o = n32_o ? 3'b001 : n1_coda0;
  /* b03.vhd:83:33  */
  assign n35_o = n32_o ? n1_coda0 : n1_coda1;
  /* b03.vhd:83:33  */
  assign n36_o = n32_o ? n1_coda1 : n1_coda2;
  /* b03.vhd:83:33  */
  assign n37_o = n32_o ? n1_coda2 : n1_coda3;
  /* b03.vhd:90:40  */
  assign n38_o = ~n1_fu4;
  /* b03.vhd:89:25  */
  assign n40_o = n44_o ? 3'b111 : n1_coda0;
  /* b03.vhd:89:25  */
  assign n41_o = n45_o ? n1_coda0 : n1_coda1;
  /* b03.vhd:89:25  */
  assign n42_o = n46_o ? n1_coda1 : n1_coda2;
  /* b03.vhd:89:25  */
  assign n43_o = n47_o ? n1_coda2 : n1_coda3;
  /* b03.vhd:89:25  */
  assign n44_o = n38_o & n1_ru4;
  /* b03.vhd:89:25  */
  assign n45_o = n38_o & n1_ru4;
  /* b03.vhd:89:25  */
  assign n46_o = n38_o & n1_ru4;
  /* b03.vhd:89:25  */
  assign n47_o = n38_o & n1_ru4;
  /* b03.vhd:82:25  */
  assign n48_o = n1_ru3 ? n34_o : n40_o;
  /* b03.vhd:82:25  */
  assign n49_o = n1_ru3 ? n35_o : n41_o;
  /* b03.vhd:82:25  */
  assign n50_o = n1_ru3 ? n36_o : n42_o;
  /* b03.vhd:82:25  */
  assign n51_o = n1_ru3 ? n37_o : n43_o;
  /* b03.vhd:75:25  */
  assign n52_o = n1_ru2 ? n28_o : n48_o;
  /* b03.vhd:75:25  */
  assign n53_o = n1_ru2 ? n29_o : n49_o;
  /* b03.vhd:75:25  */
  assign n54_o = n1_ru2 ? n30_o : n50_o;
  /* b03.vhd:75:25  */
  assign n55_o = n1_ru2 ? n31_o : n51_o;
  /* b03.vhd:68:25  */
  assign n56_o = n1_ru1 ? n22_o : n52_o;
  /* b03.vhd:68:25  */
  assign n57_o = n1_ru1 ? n23_o : n53_o;
  /* b03.vhd:68:25  */
  assign n58_o = n1_ru1 ? n24_o : n54_o;
  /* b03.vhd:68:25  */
  assign n59_o = n1_ru1 ? n25_o : n55_o;
  /* b03.vhd:65:17  */
  assign n61_o = n1_stato == 2'b01;
  /* b03.vhd:106:34  */
  assign n62_o = n1_fu1 | n1_fu2;
  /* b03.vhd:106:41  */
  assign n63_o = n62_o | n1_fu3;
  /* b03.vhd:106:48  */
  assign n64_o = n63_o | n1_fu4;
  /* b03.vhd:108:41  */
  assign n66_o = n1_coda0 == 3'b100;
  /* b03.vhd:110:41  */
  assign n68_o = n1_coda0 == 3'b010;
  /* b03.vhd:112:41  */
  assign n70_o = n1_coda0 == 3'b001;
  /* b03.vhd:114:41  */
  assign n72_o = n1_coda0 == 3'b111;
  assign n73_o = {n72_o, n70_o, n68_o, n66_o};
  /* b03.vhd:107:33  */
  always @*
    case (n73_o)
      4'b1000: n79_o = 4'b0001;
      4'b0100: n79_o = 4'b0010;
      4'b0010: n79_o = 4'b0100;
      4'b0001: n79_o = 4'b1000;
      default: n79_o = 4'b0000;
    endcase
  /* b03.vhd:106:25  */
  assign n80_o = n64_o ? n1_coda1 : n1_coda0;
  /* b03.vhd:106:25  */
  assign n81_o = n64_o ? n1_coda2 : n1_coda1;
  /* b03.vhd:106:25  */
  assign n82_o = n64_o ? n1_coda3 : n1_coda2;
  /* b03.vhd:106:25  */
  assign n84_o = n64_o ? 3'b000 : n1_coda3;
  /* b03.vhd:106:25  */
  assign n85_o = n64_o ? n79_o : n1_grant;
  /* b03.vhd:105:17  */
  assign n87_o = n1_stato == 2'b10;
  assign n88_o = {n87_o, n61_o, n19_o};
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n90_o = n182_q;
      3'b010: n90_o = n1_grant;
      3'b001: n90_o = n182_q;
      default: n90_o = 4'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n92_o = n80_o;
      3'b010: n92_o = n56_o;
      3'b001: n92_o = n1_coda0;
      default: n92_o = 3'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n94_o = n81_o;
      3'b010: n94_o = n57_o;
      3'b001: n94_o = n1_coda1;
      default: n94_o = 3'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n96_o = n82_o;
      3'b010: n96_o = n58_o;
      3'b001: n96_o = n1_coda2;
      default: n96_o = 3'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n98_o = n84_o;
      3'b010: n98_o = n59_o;
      3'b001: n98_o = n1_coda3;
      default: n98_o = 3'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n103_o = 2'b01;
      3'b010: n103_o = 2'b10;
      3'b001: n103_o = 2'b01;
      default: n103_o = 2'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n105_o = request1;
      3'b010: n105_o = n1_ru1;
      3'b001: n105_o = request1;
      default: n105_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n107_o = request2;
      3'b010: n107_o = n1_ru2;
      3'b001: n107_o = request2;
      default: n107_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n109_o = request3;
      3'b010: n109_o = n1_ru3;
      3'b001: n109_o = request3;
      default: n109_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n111_o = request4;
      3'b010: n111_o = n1_ru4;
      3'b001: n111_o = request4;
      default: n111_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n113_o = n1_fu1;
      3'b010: n113_o = n1_ru1;
      3'b001: n113_o = n1_fu1;
      default: n113_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n115_o = n1_fu2;
      3'b010: n115_o = n1_ru2;
      3'b001: n115_o = n1_fu2;
      default: n115_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n117_o = n1_fu3;
      3'b010: n117_o = n1_ru3;
      3'b001: n117_o = n1_fu3;
      default: n117_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n119_o = n1_fu4;
      3'b010: n119_o = n1_ru4;
      3'b001: n119_o = n1_fu4;
      default: n119_o = 1'bX;
    endcase
  /* b03.vhd:58:9  */
  always @*
    case (n88_o)
      3'b100: n121_o = n85_o;
      3'b010: n121_o = n1_grant;
      3'b001: n121_o = n1_grant;
      default: n121_o = 4'bX;
    endcase
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n168_q <= 3'b000;
    else
      n168_q <= n92_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n169_q <= 3'b000;
    else
      n169_q <= n94_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n170_q <= 3'b000;
    else
      n170_q <= n96_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n171_q <= 3'b000;
    else
      n171_q <= n98_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n172_q <= 2'b00;
    else
      n172_q <= n103_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n173_q <= 1'b0;
    else
      n173_q <= n105_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n174_q <= 1'b0;
    else
      n174_q <= n107_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n175_q <= 1'b0;
    else
      n175_q <= n109_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n176_q <= 1'b0;
    else
      n176_q <= n111_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n177_q <= 1'b0;
    else
      n177_q <= n113_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n178_q <= 1'b0;
    else
      n178_q <= n115_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n179_q <= 1'b0;
    else
      n179_q <= n117_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n180_q <= 1'b0;
    else
      n180_q <= n119_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n181_q <= 4'b0000;
    else
      n181_q <= n121_o;
  /* b03.vhd:56:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n182_q <= 4'b0000;
    else
      n182_q <= n90_o;
endmodule

