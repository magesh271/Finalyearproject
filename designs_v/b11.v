

module b11
  (input  [5:0] x_in,
   input  stbi,
   input  clock,
   input  reset,
   output [5:0] x_out);
  reg [5:0] n1_r_in;
  reg [3:0] n1_stato;
  reg [5:0] n1_cont;
  reg [8:0] n1_cont1;
  wire n9_o;
  wire [3:0] n12_o;
  wire n14_o;
  wire [31:0] n15_o;
  wire n17_o;
  wire [31:0] n18_o;
  wire n20_o;
  wire n21_o;
  wire [31:0] n22_o;
  wire n24_o;
  wire [31:0] n25_o;
  wire [31:0] n27_o;
  wire [5:0] n28_o;
  wire [5:0] n30_o;
  wire [8:0] n31_o;
  wire [31:0] n32_o;
  wire n34_o;
  wire [3:0] n37_o;
  wire [3:0] n39_o;
  wire [5:0] n40_o;
  wire [8:0] n41_o;
  wire n43_o;
  wire [31:0] n44_o;
  wire n45_o;
  wire [31:0] n46_o;
  wire n48_o;
  wire [31:0] n49_o;
  wire [31:0] n51_o;
  wire [8:0] n52_o;
  wire [8:0] n53_o;
  wire [8:0] n54_o;
  wire n56_o;
  wire [31:0] n57_o;
  wire [1:0] n58_o;
  wire [31:0] n59_o;
  wire [31:0] n61_o;
  wire n63_o;
  wire [31:0] n64_o;
  wire [31:0] n65_o;
  wire [31:0] n66_o;
  wire [8:0] n67_o;
  wire [31:0] n68_o;
  wire [31:0] n69_o;
  wire [31:0] n70_o;
  wire [8:0] n71_o;
  wire [3:0] n74_o;
  wire [8:0] n75_o;
  wire n77_o;
  wire [31:0] n78_o;
  wire n80_o;
  wire [31:0] n81_o;
  wire [31:0] n83_o;
  wire [8:0] n84_o;
  wire [3:0] n87_o;
  wire [8:0] n88_o;
  wire n90_o;
  wire [31:0] n91_o;
  wire n93_o;
  wire [31:0] n94_o;
  wire [31:0] n96_o;
  wire [8:0] n97_o;
  wire [3:0] n100_o;
  wire [8:0] n101_o;
  wire n103_o;
  wire [31:0] n104_o;
  wire [31:0] n106_o;
  wire [1:0] n107_o;
  wire [31:0] n108_o;
  wire n110_o;
  wire [31:0] n111_o;
  wire [31:0] n113_o;
  wire [8:0] n114_o;
  wire [31:0] n115_o;
  wire [31:0] n117_o;
  wire [1:0] n118_o;
  wire [31:0] n119_o;
  wire n121_o;
  wire [31:0] n122_o;
  wire [31:0] n124_o;
  wire [8:0] n125_o;
  wire [31:0] n126_o;
  wire [31:0] n128_o;
  wire [1:0] n129_o;
  wire [31:0] n130_o;
  wire n132_o;
  wire [31:0] n133_o;
  wire [31:0] n135_o;
  wire [8:0] n136_o;
  wire [31:0] n137_o;
  wire [31:0] n139_o;
  wire [8:0] n140_o;
  wire [8:0] n141_o;
  wire [8:0] n142_o;
  wire [8:0] n143_o;
  wire n145_o;
  wire [31:0] n146_o;
  wire n148_o;
  wire [31:0] n149_o;
  wire [31:0] n150_o;
  wire [5:0] n151_o;
  wire [31:0] n153_o;
  wire [5:0] n154_o;
  wire [5:0] n156_o;
  wire n158_o;
  wire [8:0] n159_o;
  reg [5:0] n162_o;
  reg [5:0] n164_o;
  reg [3:0] n170_o;
  reg [5:0] n173_o;
  reg [8:0] n175_o;
  reg [5:0] n192_q;
  reg [3:0] n193_q;
  reg [5:0] n194_q;
  reg [8:0] n195_q;
  reg [5:0] n196_q;
  assign x_out = n196_q;
  /* b11.vhd:25:26  */
  always @*
    n1_r_in = n192_q; // (isignal)
  initial
    n1_r_in = 6'b111111;
  /* b11.vhd:26:26  */
  always @*
    n1_stato = n193_q; // (isignal)
  initial
    n1_stato = 4'b1000;
  /* b11.vhd:27:26  */
  always @*
    n1_cont = n194_q; // (isignal)
  initial
    n1_cont = 6'b111111;
  /* b11.vhd:28:26  */
  always @*
    n1_cont1 = n195_q; // (isignal)
  initial
    n1_cont1 = 9'b011111111;
  /* b11.vhd:38:33  */
  assign n9_o = n1_stato == 4'b0000;
  /* b11.vhd:45:41  */
  assign n12_o = stbi ? 4'b0001 : 4'b0010;
  /* b11.vhd:43:33  */
  assign n14_o = n1_stato == 4'b0001;
  /* b11.vhd:51:48  */
  assign n15_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:51:48  */
  assign n17_o = n15_o == 32'b00000000000000000000000000000000;
  /* b11.vhd:51:58  */
  assign n18_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:51:58  */
  assign n20_o = n18_o == 32'b00000000000000000000000000111111;
  /* b11.vhd:51:51  */
  assign n21_o = n17_o | n20_o;
  /* b11.vhd:52:56  */
  assign n22_o = {26'b0, n1_cont};  //  uext
  /* b11.vhd:52:56  */
  assign n24_o = $signed(n22_o) < $signed(32'b00000000000000000000000000011001);
  /* b11.vhd:53:67  */
  assign n25_o = {26'b0, n1_cont};  //  uext
  /* b11.vhd:53:67  */
  assign n27_o = n25_o + 32'b00000000000000000000000000000001;
  /* b11.vhd:53:57  */
  assign n28_o = n27_o[5:0];  // trunc
  /* b11.vhd:52:49  */
  assign n30_o = n24_o ? n28_o : 6'b000000;
  /* b11.vhd:57:49  */
  assign n31_o = {3'b0, n1_r_in};  //  uext
  /* b11.vhd:59:51  */
  assign n32_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:59:51  */
  assign n34_o = $signed(n32_o) <= $signed(32'b00000000000000000000000000011010);
  /* b11.vhd:59:41  */
  assign n37_o = n34_o ? 4'b0011 : 4'b0001;
  /* b11.vhd:51:41  */
  assign n39_o = n21_o ? 4'b1000 : n37_o;
  /* b11.vhd:51:41  */
  assign n40_o = n21_o ? n30_o : n1_cont;
  /* b11.vhd:51:41  */
  assign n41_o = n21_o ? n31_o : n1_cont1;
  /* b11.vhd:50:33  */
  assign n43_o = n1_stato == 4'b0010;
  /* b11.vhd:65:50  */
  assign n44_o = {26'b0, n1_r_in};  //  uext
  assign n45_o = n44_o[0];
  /* b11.vhd:65:50  */
  assign n46_o = {31'b0, n45_o};  //  uext
  /* b11.vhd:65:56  */
  assign n48_o = n46_o == 32'b00000000000000000000000000000001;
  /* b11.vhd:66:61  */
  assign n49_o = {26'b0, n1_cont};  //  uext
  /* b11.vhd:66:61  */
  assign n51_o = n49_o * 32'b00000000000000000000000000000010; // smul
  /* b11.vhd:66:49  */
  assign n52_o = n51_o[8:0];  // trunc
  /* b11.vhd:68:49  */
  assign n53_o = {3'b0, n1_cont};  //  uext
  /* b11.vhd:65:41  */
  assign n54_o = n48_o ? n52_o : n53_o;
  /* b11.vhd:64:33  */
  assign n56_o = n1_stato == 4'b0011;
  /* b11.vhd:72:51  */
  assign n57_o = {26'b0, n1_r_in};  //  uext
  assign n58_o = n57_o[1:0];
  /* b11.vhd:72:51  */
  assign n59_o = {30'b0, n58_o};  //  uext
  /* b11.vhd:72:57  */
  assign n61_o = n59_o / 32'b00000000000000000000000000000010; // sdiv
  /* b11.vhd:72:60  */
  assign n63_o = n61_o == 32'b00000000000000000000000000000001;
  /* b11.vhd:73:60  */
  assign n64_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:73:60  */
  assign n65_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:73:60  */
  assign n66_o = n64_o + n65_o;
  /* b11.vhd:73:49  */
  assign n67_o = n66_o[8:0];  // trunc
  /* b11.vhd:76:60  */
  assign n68_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:76:60  */
  assign n69_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:76:60  */
  assign n70_o = n68_o - n69_o;
  /* b11.vhd:76:49  */
  assign n71_o = n70_o[8:0];  // trunc
  /* b11.vhd:72:41  */
  assign n74_o = n63_o ? 4'b0101 : 4'b0110;
  /* b11.vhd:72:41  */
  assign n75_o = n63_o ? n67_o : n71_o;
  /* b11.vhd:71:33  */
  assign n77_o = n1_stato == 4'b0100;
  /* b11.vhd:80:49  */
  assign n78_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:80:49  */
  assign n80_o = $signed(n78_o) > $signed(32'b00000000000000000000000000011010);
  /* b11.vhd:81:61  */
  assign n81_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:81:61  */
  assign n83_o = n81_o - 32'b00000000000000000000000000011010;
  /* b11.vhd:81:49  */
  assign n84_o = n83_o[8:0];  // trunc
  /* b11.vhd:80:41  */
  assign n87_o = n80_o ? 4'b0101 : 4'b0111;
  /* b11.vhd:80:41  */
  assign n88_o = n80_o ? n84_o : n1_cont1;
  /* b11.vhd:79:33  */
  assign n90_o = n1_stato == 4'b0101;
  /* b11.vhd:87:49  */
  assign n91_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:87:49  */
  assign n93_o = $signed(n91_o) > $signed(32'b00000000000000000000000000111111);
  /* b11.vhd:88:61  */
  assign n94_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:88:61  */
  assign n96_o = n94_o + 32'b00000000000000000000000000011010;
  /* b11.vhd:88:49  */
  assign n97_o = n96_o[8:0];  // trunc
  /* b11.vhd:87:41  */
  assign n100_o = n93_o ? 4'b0110 : 4'b0111;
  /* b11.vhd:87:41  */
  assign n101_o = n93_o ? n97_o : n1_cont1;
  /* b11.vhd:86:33  */
  assign n103_o = n1_stato == 4'b0110;
  /* b11.vhd:94:50  */
  assign n104_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:94:50  */
  assign n106_o = n104_o / 32'b00000000000000000000000000000100; // sdiv
  assign n107_o = n106_o[1:0];
  /* b11.vhd:94:54  */
  assign n108_o = {30'b0, n107_o};  //  uext
  /* b11.vhd:94:60  */
  assign n110_o = n108_o == 32'b00000000000000000000000000000000;
  /* b11.vhd:95:62  */
  assign n111_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:95:62  */
  assign n113_o = n111_o - 32'b00000000000000000000000000010101;
  /* b11.vhd:95:49  */
  assign n114_o = n113_o[8:0];  // trunc
  /* b11.vhd:96:53  */
  assign n115_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:96:53  */
  assign n117_o = n115_o / 32'b00000000000000000000000000000100; // sdiv
  assign n118_o = n117_o[1:0];
  /* b11.vhd:96:57  */
  assign n119_o = {30'b0, n118_o};  //  uext
  /* b11.vhd:96:63  */
  assign n121_o = n119_o == 32'b00000000000000000000000000000001;
  /* b11.vhd:97:62  */
  assign n122_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:97:62  */
  assign n124_o = n122_o - 32'b00000000000000000000000000101010;
  /* b11.vhd:97:49  */
  assign n125_o = n124_o[8:0];  // trunc
  /* b11.vhd:98:53  */
  assign n126_o = {26'b0, n1_r_in};  //  uext
  /* b11.vhd:98:53  */
  assign n128_o = n126_o / 32'b00000000000000000000000000000100; // sdiv
  assign n129_o = n128_o[1:0];
  /* b11.vhd:98:57  */
  assign n130_o = {30'b0, n129_o};  //  uext
  /* b11.vhd:98:63  */
  assign n132_o = n130_o == 32'b00000000000000000000000000000010;
  /* b11.vhd:99:62  */
  assign n133_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:99:62  */
  assign n135_o = n133_o + 32'b00000000000000000000000000000111;
  /* b11.vhd:99:49  */
  assign n136_o = n135_o[8:0];  // trunc
  /* b11.vhd:101:62  */
  assign n137_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:101:62  */
  assign n139_o = n137_o + 32'b00000000000000000000000000011100;
  /* b11.vhd:101:49  */
  assign n140_o = n139_o[8:0];  // trunc
  /* b11.vhd:98:41  */
  assign n141_o = n132_o ? n136_o : n140_o;
  /* b11.vhd:96:41  */
  assign n142_o = n121_o ? n125_o : n141_o;
  /* b11.vhd:94:41  */
  assign n143_o = n110_o ? n114_o : n142_o;
  /* b11.vhd:93:33  */
  assign n145_o = n1_stato == 4'b0111;
  /* b11.vhd:105:50  */
  assign n146_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:105:50  */
  assign n148_o = $signed(n146_o) < $signed(32'b00000000000000000000000000000000);
  /* b11.vhd:108:52  */
  assign n149_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  /* b11.vhd:108:52  */
  assign n150_o = -n149_o;
  assign n151_o = n150_o[5:0];
  /* b11.vhd:112:59  */
  assign n153_o = {{23{n1_cont1[8]}}, n1_cont1}; // sext
  assign n154_o = n153_o[5:0];
  /* b11.vhd:105:41  */
  assign n156_o = n148_o ? n151_o : n154_o;
  /* b11.vhd:104:33  */
  assign n158_o = n1_stato == 4'b1000;
  assign n159_o = {n158_o, n145_o, n103_o, n90_o, n77_o, n56_o, n43_o, n14_o, n9_o};
  /* b11.vhd:37:25  */
  always @*
    case (n159_o)
      9'b100000000: n162_o = n156_o;
      9'b010000000: n162_o = n196_q;
      9'b001000000: n162_o = n196_q;
      9'b000100000: n162_o = n196_q;
      9'b000010000: n162_o = n196_q;
      9'b000001000: n162_o = n196_q;
      9'b000000100: n162_o = n196_q;
      9'b000000010: n162_o = n196_q;
      9'b000000001: n162_o = 6'b000000;
      default: n162_o = 6'bX;
    endcase
  /* b11.vhd:37:25  */
  always @*
    case (n159_o)
      9'b100000000: n164_o = n1_r_in;
      9'b010000000: n164_o = n1_r_in;
      9'b001000000: n164_o = n1_r_in;
      9'b000100000: n164_o = n1_r_in;
      9'b000010000: n164_o = n1_r_in;
      9'b000001000: n164_o = n1_r_in;
      9'b000000100: n164_o = n1_r_in;
      9'b000000010: n164_o = x_in;
      9'b000000001: n164_o = x_in;
      default: n164_o = 6'bX;
    endcase
  /* b11.vhd:37:25  */
  always @*
    case (n159_o)
      9'b100000000: n170_o = 4'b0001;
      9'b010000000: n170_o = 4'b1000;
      9'b001000000: n170_o = n100_o;
      9'b000100000: n170_o = n87_o;
      9'b000010000: n170_o = n74_o;
      9'b000001000: n170_o = 4'b0100;
      9'b000000100: n170_o = n39_o;
      9'b000000010: n170_o = n12_o;
      9'b000000001: n170_o = 4'b0001;
      default: n170_o = 4'bX;
    endcase
  /* b11.vhd:37:25  */
  always @*
    case (n159_o)
      9'b100000000: n173_o = n1_cont;
      9'b010000000: n173_o = n1_cont;
      9'b001000000: n173_o = n1_cont;
      9'b000100000: n173_o = n1_cont;
      9'b000010000: n173_o = n1_cont;
      9'b000001000: n173_o = n1_cont;
      9'b000000100: n173_o = n40_o;
      9'b000000010: n173_o = n1_cont;
      9'b000000001: n173_o = 6'b000000;
      default: n173_o = 6'bX;
    endcase
  /* b11.vhd:37:25  */
  always @*
    case (n159_o)
      9'b100000000: n175_o = n1_cont1;
      9'b010000000: n175_o = n143_o;
      9'b001000000: n175_o = n101_o;
      9'b000100000: n175_o = n88_o;
      9'b000010000: n175_o = n75_o;
      9'b000001000: n175_o = n54_o;
      9'b000000100: n175_o = n41_o;
      9'b000000010: n175_o = n1_cont1;
      9'b000000001: n175_o = n1_cont1;
      default: n175_o = 9'bX;
    endcase
  /* b11.vhd:36:17  */
  always @(posedge clock or posedge reset)
    if (reset)
      n192_q <= 6'b000000;
    else
      n192_q <= n164_o;
  /* b11.vhd:36:17  */
  always @(posedge clock or posedge reset)
    if (reset)
      n193_q <= 4'b0000;
    else
      n193_q <= n170_o;
  /* b11.vhd:36:17  */
  always @(posedge clock or posedge reset)
    if (reset)
      n194_q <= 6'b000000;
    else
      n194_q <= n173_o;
  /* b11.vhd:36:17  */
  always @(posedge clock or posedge reset)
    if (reset)
      n195_q <= 9'b000000000;
    else
      n195_q <= n175_o;
  /* b11.vhd:36:17  */
  always @(posedge clock or posedge reset)
    if (reset)
      n196_q <= 6'b000000;
    else
      n196_q <= n162_o;
endmodule

