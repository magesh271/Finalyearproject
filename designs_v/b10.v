

module b10
  (input  r_button,
   input  g_button,
   input  key,
   input  start,
   input  reset,
   input  test,
   input  rts,
   input  rtr,
   input  clock,
   input  [3:0] v_in,
   output cts,
   output ctr,
   output [3:0] v_out);
  reg [3:0] n3_stato;
  reg n3_voto0;
  reg n3_voto1;
  reg n3_voto2;
  reg n3_voto3;
  reg [3:0] n3_sign;
  reg n3_last_g;
  reg n3_last_r;
  wire n14_o;
  wire [3:0] n17_o;
  wire [3:0] n19_o;
  wire n21_o;
  wire [3:0] n23_o;
  wire n25_o;
  wire n27_o;
  wire n29_o;
  wire n31_o;
  wire n33_o;
  wire n34_o;
  wire n36_o;
  wire n38_o;
  wire n39_o;
  wire n40_o;
  wire n41_o;
  wire n42_o;
  wire n43_o;
  wire n44_o;
  wire n45_o;
  wire n46_o;
  wire n47_o;
  wire n49_o;
  wire n51_o;
  wire n53_o;
  wire n55_o;
  wire n56_o;
  wire n57_o;
  wire [3:0] n59_o;
  wire n60_o;
  wire n61_o;
  wire n62_o;
  wire n63_o;
  wire n64_o;
  wire n65_o;
  wire n67_o;
  wire n68_o;
  wire n69_o;
  wire n71_o;
  wire n72_o;
  wire n73_o;
  wire n74_o;
  wire n75_o;
  wire n76_o;
  wire [3:0] n79_o;
  wire n81_o;
  wire [3:0] n82_o;
  wire [3:0] n83_o;
  wire [3:0] n84_o;
  wire n86_o;
  wire n87_o;
  wire n89_o;
  wire [3:0] n91_o;
  wire n93_o;
  wire n94_o;
  wire n95_o;
  wire n96_o;
  wire n97_o;
  wire n99_o;
  wire [3:0] n101_o;
  wire n102_o;
  wire n103_o;
  wire n104_o;
  wire n105_o;
  wire n107_o;
  wire n108_o;
  wire n110_o;
  wire [3:0] n112_o;
  wire n114_o;
  wire n115_o;
  wire n117_o;
  wire [3:0] n119_o;
  wire n121_o;
  wire n122_o;
  wire n123_o;
  wire n124_o;
  wire n125_o;
  wire n126_o;
  wire n127_o;
  wire n128_o;
  wire [3:0] n130_o;
  wire n132_o;
  wire n142_o;
  wire n144_o;
  wire n146_o;
  wire [10:0] n147_o;
  reg n150_o;
  reg n153_o;
  reg [3:0] n155_o;
  reg [3:0] n159_o;
  reg n163_o;
  reg n166_o;
  reg n169_o;
  reg n172_o;
  reg [3:0] n175_o;
  reg n177_o;
  reg n179_o;
  reg [3:0] n214_q;
  reg n215_q;
  reg n216_q;
  reg n217_q;
  reg n218_q;
  reg [3:0] n219_q;
  reg n220_q;
  reg n221_q;
  reg n222_q;
  reg n223_q;
  reg [3:0] n224_q;
  assign cts = n222_q;
  assign ctr = n223_q;
  assign v_out = n224_q;
  /* b10.vhd:37:26  */
  always @*
    n3_stato = n214_q; // (isignal)
  initial
    n3_stato = 4'b1010;
  /* b10.vhd:38:26  */
  always @*
    n3_voto0 = n215_q; // (isignal)
  initial
    n3_voto0 = 1'b0;
  /* b10.vhd:38:32  */
  always @*
    n3_voto1 = n216_q; // (isignal)
  initial
    n3_voto1 = 1'b0;
  /* b10.vhd:38:38  */
  always @*
    n3_voto2 = n217_q; // (isignal)
  initial
    n3_voto2 = 1'b0;
  /* b10.vhd:38:44  */
  always @*
    n3_voto3 = n218_q; // (isignal)
  initial
    n3_voto3 = 1'b0;
  /* b10.vhd:39:26  */
  always @*
    n3_sign = n219_q; // (isignal)
  initial
    n3_sign = 4'b0000;
  /* b10.vhd:40:26  */
  always @*
    n3_last_g = n220_q; // (isignal)
  initial
    n3_last_g = 1'b0;
  /* b10.vhd:41:26  */
  always @*
    n3_last_r = n221_q; // (isignal)
  initial
    n3_last_r = 1'b0;
  /* b10.vhd:66:47  */
  assign n14_o = ~test;
  /* b10.vhd:66:37  */
  assign n17_o = n14_o ? 4'b1001 : 4'b0001;
  /* b10.vhd:66:37  */
  assign n19_o = n14_o ? 4'b0000 : n3_sign;
  /* b10.vhd:60:20  */
  assign n21_o = n3_stato == 4'b0000;
  /* b10.vhd:77:37  */
  assign n23_o = start ? 4'b0010 : n3_stato;
  /* b10.vhd:77:37  */
  assign n25_o = start ? 1'b0 : n3_voto0;
  /* b10.vhd:77:37  */
  assign n27_o = start ? 1'b0 : n3_voto1;
  /* b10.vhd:77:37  */
  assign n29_o = start ? 1'b0 : n3_voto2;
  /* b10.vhd:77:37  */
  assign n31_o = start ? 1'b0 : n3_voto3;
  /* b10.vhd:85:37  */
  assign n33_o = rtr ? 1'b1 : n222_q;
  /* b10.vhd:88:44  */
  assign n34_o = ~rtr;
  /* b10.vhd:88:37  */
  assign n36_o = n34_o ? 1'b0 : n33_o;
  /* b10.vhd:77:20  */
  assign n38_o = n3_stato == 4'b0001;
  /* b10.vhd:92:47  */
  assign n39_o = ~start;
  /* b10.vhd:96:55  */
  assign n40_o = g_button ^ n3_last_g;
  /* b10.vhd:97:43  */
  assign n41_o = g_button & n40_o;
  /* b10.vhd:98:52  */
  assign n42_o = ~n3_voto1;
  /* b10.vhd:96:40  */
  assign n43_o = n41_o ? n42_o : n3_voto1;
  /* b10.vhd:100:55  */
  assign n44_o = r_button ^ n3_last_r;
  /* b10.vhd:101:43  */
  assign n45_o = r_button & n44_o;
  /* b10.vhd:102:52  */
  assign n46_o = ~n3_voto2;
  /* b10.vhd:100:40  */
  assign n47_o = n45_o ? n46_o : n3_voto2;
  /* b10.vhd:94:37  */
  assign n49_o = key ? key : 1'b0;
  /* b10.vhd:94:37  */
  assign n51_o = key ? n43_o : 1'b0;
  /* b10.vhd:94:37  */
  assign n53_o = key ? n47_o : 1'b0;
  /* b10.vhd:94:37  */
  assign n55_o = key ? n3_voto3 : 1'b0;
  /* b10.vhd:94:37  */
  assign n56_o = key ? g_button : n3_last_g;
  /* b10.vhd:94:37  */
  assign n57_o = key ? r_button : n3_last_r;
  /* b10.vhd:92:38  */
  assign n59_o = n39_o ? 4'b0011 : n3_stato;
  /* b10.vhd:92:38  */
  assign n60_o = n39_o ? n3_voto0 : n49_o;
  /* b10.vhd:92:38  */
  assign n61_o = n39_o ? n3_voto1 : n51_o;
  /* b10.vhd:92:38  */
  assign n62_o = n39_o ? n3_voto2 : n53_o;
  /* b10.vhd:92:38  */
  assign n63_o = n39_o ? n3_voto3 : n55_o;
  /* b10.vhd:92:38  */
  assign n64_o = n39_o ? n3_last_g : n56_o;
  /* b10.vhd:92:38  */
  assign n65_o = n39_o ? n3_last_r : n57_o;
  /* b10.vhd:92:20  */
  assign n67_o = n3_stato == 4'b0010;
  /* b10.vhd:113:63  */
  assign n68_o = n3_voto1 ^ n3_voto2;
  /* b10.vhd:113:52  */
  assign n69_o = n3_voto0 ^ n68_o;
  /* b10.vhd:113:20  */
  assign n71_o = n3_stato == 4'b0011;
  /* b10.vhd:122:50  */
  assign n72_o = ~n3_voto0;
  /* b10.vhd:122:56  */
  assign n73_o = n3_voto1 & n72_o;
  /* b10.vhd:122:72  */
  assign n74_o = n3_voto2 & n73_o;
  /* b10.vhd:122:98  */
  assign n75_o = ~n3_voto3;
  /* b10.vhd:122:88  */
  assign n76_o = n75_o & n74_o;
  /* b10.vhd:122:41  */
  assign n79_o = n76_o ? 4'b1000 : 4'b0101;
  /* b10.vhd:116:37  */
  assign n81_o = rtr ? 1'b1 : n222_q;
  assign n82_o = {n3_voto3, n3_voto2, n3_voto1, n3_voto0};
  /* b10.vhd:116:37  */
  assign n83_o = rtr ? n82_o : n224_q;
  /* b10.vhd:116:37  */
  assign n84_o = rtr ? n79_o : n3_stato;
  /* b10.vhd:116:20  */
  assign n86_o = n3_stato == 4'b0100;
  /* b10.vhd:128:44  */
  assign n87_o = ~rts;
  /* b10.vhd:128:37  */
  assign n89_o = n87_o ? 1'b1 : n223_q;
  /* b10.vhd:128:37  */
  assign n91_o = n87_o ? 4'b0110 : n3_stato;
  /* b10.vhd:128:20  */
  assign n93_o = n3_stato == 4'b0101;
  /* b10.vhd:133:53  */
  assign n94_o = v_in[0];
  /* b10.vhd:134:53  */
  assign n95_o = v_in[1];
  /* b10.vhd:135:53  */
  assign n96_o = v_in[2];
  /* b10.vhd:136:53  */
  assign n97_o = v_in[3];
  /* b10.vhd:132:37  */
  assign n99_o = rts ? 1'b0 : n223_q;
  /* b10.vhd:132:37  */
  assign n101_o = rts ? 4'b0111 : n3_stato;
  /* b10.vhd:132:37  */
  assign n102_o = rts ? n94_o : n3_voto0;
  /* b10.vhd:132:37  */
  assign n103_o = rts ? n95_o : n3_voto1;
  /* b10.vhd:132:37  */
  assign n104_o = rts ? n96_o : n3_voto2;
  /* b10.vhd:132:37  */
  assign n105_o = rts ? n97_o : n3_voto3;
  /* b10.vhd:132:20  */
  assign n107_o = n3_stato == 4'b0110;
  /* b10.vhd:140:44  */
  assign n108_o = ~rtr;
  /* b10.vhd:140:37  */
  assign n110_o = n108_o ? 1'b0 : n222_q;
  /* b10.vhd:140:37  */
  assign n112_o = n108_o ? 4'b0100 : n3_stato;
  /* b10.vhd:140:20  */
  assign n114_o = n3_stato == 4'b0111;
  /* b10.vhd:144:44  */
  assign n115_o = ~rtr;
  /* b10.vhd:144:37  */
  assign n117_o = n115_o ? 1'b0 : n222_q;
  /* b10.vhd:144:37  */
  assign n119_o = n115_o ? 4'b0001 : n3_stato;
  /* b10.vhd:144:20  */
  assign n121_o = n3_stato == 4'b1000;
  /* b10.vhd:149:50  */
  assign n122_o = v_in[0];
  /* b10.vhd:150:50  */
  assign n123_o = v_in[1];
  /* b10.vhd:151:50  */
  assign n124_o = v_in[2];
  /* b10.vhd:152:50  */
  assign n125_o = v_in[3];
  /* b10.vhd:154:52  */
  assign n126_o = n123_o & n122_o;
  /* b10.vhd:154:68  */
  assign n127_o = n124_o & n126_o;
  /* b10.vhd:154:84  */
  assign n128_o = n125_o & n127_o;
  /* b10.vhd:154:37  */
  assign n130_o = n128_o ? 4'b1010 : n3_stato;
  /* b10.vhd:149:20  */
  assign n132_o = n3_stato == 4'b1001;
  /* b10.vhd:161:58  */
  assign n142_o = n3_sign[3];
  /* b10.vhd:161:50  */
  assign n144_o = 1'b1 ^ n142_o;
  /* b10.vhd:158:20  */
  assign n146_o = n3_stato == 4'b1010;
  assign n147_o = {n146_o, n132_o, n121_o, n114_o, n107_o, n93_o, n86_o, n71_o, n67_o, n38_o, n21_o};
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n150_o = n222_q;
      11'b01000000000: n150_o = n222_q;
      11'b00100000000: n150_o = n117_o;
      11'b00010000000: n150_o = n110_o;
      11'b00001000000: n150_o = n222_q;
      11'b00000100000: n150_o = n222_q;
      11'b00000010000: n150_o = n81_o;
      11'b00000001000: n150_o = n222_q;
      11'b00000000100: n150_o = n222_q;
      11'b00000000010: n150_o = n36_o;
      11'b00000000001: n150_o = 1'b0;
      default: n150_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n153_o = n223_q;
      11'b01000000000: n153_o = n223_q;
      11'b00100000000: n153_o = n223_q;
      11'b00010000000: n153_o = n223_q;
      11'b00001000000: n153_o = n99_o;
      11'b00000100000: n153_o = n89_o;
      11'b00000010000: n153_o = n223_q;
      11'b00000001000: n153_o = n223_q;
      11'b00000000100: n153_o = n223_q;
      11'b00000000010: n153_o = n223_q;
      11'b00000000001: n153_o = 1'b0;
      default: n153_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n155_o = n224_q;
      11'b01000000000: n155_o = n224_q;
      11'b00100000000: n155_o = n224_q;
      11'b00010000000: n155_o = n224_q;
      11'b00001000000: n155_o = n224_q;
      11'b00000100000: n155_o = n224_q;
      11'b00000010000: n155_o = n83_o;
      11'b00000001000: n155_o = n224_q;
      11'b00000000100: n155_o = n224_q;
      11'b00000000010: n155_o = n224_q;
      11'b00000000001: n155_o = n224_q;
      default: n155_o = 4'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n159_o = 4'b0100;
      11'b01000000000: n159_o = n130_o;
      11'b00100000000: n159_o = n119_o;
      11'b00010000000: n159_o = n112_o;
      11'b00001000000: n159_o = n101_o;
      11'b00000100000: n159_o = n91_o;
      11'b00000010000: n159_o = n84_o;
      11'b00000001000: n159_o = 4'b0100;
      11'b00000000100: n159_o = n59_o;
      11'b00000000010: n159_o = n23_o;
      11'b00000000001: n159_o = n17_o;
      default: n159_o = 4'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n163_o = n144_o;
      11'b01000000000: n163_o = n122_o;
      11'b00100000000: n163_o = n3_voto0;
      11'b00010000000: n163_o = n3_voto0;
      11'b00001000000: n163_o = n102_o;
      11'b00000100000: n163_o = n3_voto0;
      11'b00000010000: n163_o = n3_voto0;
      11'b00000001000: n163_o = 1'b0;
      11'b00000000100: n163_o = n60_o;
      11'b00000000010: n163_o = n25_o;
      11'b00000000001: n163_o = 1'b0;
      default: n163_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n166_o = n3_voto1;
      11'b01000000000: n166_o = n123_o;
      11'b00100000000: n166_o = n3_voto1;
      11'b00010000000: n166_o = n3_voto1;
      11'b00001000000: n166_o = n103_o;
      11'b00000100000: n166_o = n3_voto1;
      11'b00000010000: n166_o = n3_voto1;
      11'b00000001000: n166_o = n3_voto1;
      11'b00000000100: n166_o = n61_o;
      11'b00000000010: n166_o = n27_o;
      11'b00000000001: n166_o = 1'b0;
      default: n166_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n169_o = n3_voto2;
      11'b01000000000: n169_o = n124_o;
      11'b00100000000: n169_o = n3_voto2;
      11'b00010000000: n169_o = n3_voto2;
      11'b00001000000: n169_o = n104_o;
      11'b00000100000: n169_o = n3_voto2;
      11'b00000010000: n169_o = n3_voto2;
      11'b00000001000: n169_o = n3_voto2;
      11'b00000000100: n169_o = n62_o;
      11'b00000000010: n169_o = n29_o;
      11'b00000000001: n169_o = 1'b0;
      default: n169_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n172_o = n3_voto3;
      11'b01000000000: n172_o = n125_o;
      11'b00100000000: n172_o = n3_voto3;
      11'b00010000000: n172_o = n3_voto3;
      11'b00001000000: n172_o = n105_o;
      11'b00000100000: n172_o = n3_voto3;
      11'b00000010000: n172_o = n3_voto3;
      11'b00000001000: n172_o = n69_o;
      11'b00000000100: n172_o = n63_o;
      11'b00000000010: n172_o = n31_o;
      11'b00000000001: n172_o = 1'b0;
      default: n172_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n175_o = n3_sign;
      11'b01000000000: n175_o = 4'b1000;
      11'b00100000000: n175_o = n3_sign;
      11'b00010000000: n175_o = n3_sign;
      11'b00001000000: n175_o = n3_sign;
      11'b00000100000: n175_o = n3_sign;
      11'b00000010000: n175_o = n3_sign;
      11'b00000001000: n175_o = n3_sign;
      11'b00000000100: n175_o = n3_sign;
      11'b00000000010: n175_o = n3_sign;
      11'b00000000001: n175_o = n19_o;
      default: n175_o = 4'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n177_o = n3_last_g;
      11'b01000000000: n177_o = n3_last_g;
      11'b00100000000: n177_o = n3_last_g;
      11'b00010000000: n177_o = n3_last_g;
      11'b00001000000: n177_o = n3_last_g;
      11'b00000100000: n177_o = n3_last_g;
      11'b00000010000: n177_o = n3_last_g;
      11'b00000001000: n177_o = n3_last_g;
      11'b00000000100: n177_o = n64_o;
      11'b00000000010: n177_o = n3_last_g;
      11'b00000000001: n177_o = n3_last_g;
      default: n177_o = 1'bX;
    endcase
  /* b10.vhd:58:17  */
  always @*
    case (n147_o)
      11'b10000000000: n179_o = n3_last_r;
      11'b01000000000: n179_o = n3_last_r;
      11'b00100000000: n179_o = n3_last_r;
      11'b00010000000: n179_o = n3_last_r;
      11'b00001000000: n179_o = n3_last_r;
      11'b00000100000: n179_o = n3_last_r;
      11'b00000010000: n179_o = n3_last_r;
      11'b00000001000: n179_o = n3_last_r;
      11'b00000000100: n179_o = n65_o;
      11'b00000000010: n179_o = n3_last_r;
      11'b00000000001: n179_o = n3_last_r;
      default: n179_o = 1'bX;
    endcase
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n214_q <= 4'b0000;
    else
      n214_q <= n159_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n215_q <= 1'b0;
    else
      n215_q <= n163_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n216_q <= 1'b0;
    else
      n216_q <= n166_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n217_q <= 1'b0;
    else
      n217_q <= n169_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n218_q <= 1'b0;
    else
      n218_q <= n172_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n219_q <= 4'b0000;
    else
      n219_q <= n175_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n220_q <= 1'b0;
    else
      n220_q <= n177_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n221_q <= 1'b0;
    else
      n221_q <= n179_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n222_q <= 1'b0;
    else
      n222_q <= n150_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n223_q <= 1'b0;
    else
      n223_q <= n153_o;
  /* b10.vhd:56:13  */
  always @(posedge clock or posedge reset)
    if (reset)
      n224_q <= 4'b0000;
    else
      n224_q <= n155_o;
endmodule

