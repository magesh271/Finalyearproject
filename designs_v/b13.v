

module b13
  (input  reset,
   input  eoc,
   input  clock,
   input  [7:0] data_in,
   input  dsr,
   output soc,
   output load_dato,
   output add_mpx2,
   output [3:0] canale,
   output mux_en,
   output error,
   output data_out);
  wire [2:0] s1;
  wire [1:0] s2;
  wire mpx;
  wire rdy;
  wire send_data;
  wire confirm;
  wire shot;
  wire send_en;
  wire tre;
  wire [7:0] out_reg;
  wire [3:0] next_bit;
  wire tx_end;
  wire [1:0] itfc_state;
  wire send;
  wire load;
  wire [9:0] tx_conta;
  reg [3:0] n7_conta_tmp;
  wire n12_o;
  wire n14_o;
  wire n16_o;
  wire n18_o;
  wire n20_o;
  wire [2:0] n23_o;
  wire n25_o;
  wire [31:0] n26_o;
  wire [31:0] n28_o;
  wire [3:0] n29_o;
  wire [31:0] n30_o;
  wire n32_o;
  wire [3:0] n34_o;
  wire n36_o;
  wire n38_o;
  wire n40_o;
  wire n41_o;
  wire [2:0] n44_o;
  wire n46_o;
  wire n48_o;
  wire [7:0] n49_o;
  reg n52_o;
  reg n54_o;
  reg [3:0] n55_o;
  reg n57_o;
  reg [2:0] n64_o;
  reg n66_o;
  reg [3:0] n67_o;
  reg [3:0] n90_q;
  wire [1:0] n96_o;
  wire n98_o;
  wire n100_o;
  wire n102_o;
  wire n103_o;
  wire n104_o;
  wire n106_o;
  wire [1:0] n109_o;
  wire n112_o;
  wire n114_o;
  wire n115_o;
  wire [1:0] n117_o;
  wire n118_o;
  wire n119_o;
  wire n121_o;
  wire n123_o;
  wire n125_o;
  wire [3:0] n126_o;
  reg n127_o;
  reg [1:0] n130_o;
  reg n131_o;
  reg n132_o;
  reg n134_o;
  wire [1:0] n156_o;
  wire n158_o;
  wire n160_o;
  wire n162_o;
  wire n164_o;
  wire n166_o;
  wire [1:0] n168_o;
  wire n170_o;
  wire [3:0] n171_o;
  reg n173_o;
  reg [1:0] n176_o;
  reg n179_o;
  reg n181_o;
  wire n199_o;
  wire n201_o;
  wire n202_o;
  wire n205_o;
  wire n207_o;
  wire n209_o;
  wire n210_o;
  wire n211_o;
  wire n212_o;
  wire n213_o;
  wire n214_o;
  wire n217_o;
  wire n219_o;
  wire n220_o;
  wire n221_o;
  wire [31:0] n238_o;
  wire n240_o;
  wire n242_o;
  wire n243_o;
  wire n245_o;
  wire n246_o;
  wire n248_o;
  wire n249_o;
  wire n251_o;
  wire n252_o;
  wire n254_o;
  wire n255_o;
  wire n257_o;
  wire n258_o;
  wire n260_o;
  wire n261_o;
  wire n263_o;
  wire n264_o;
  wire n266_o;
  wire n268_o;
  wire [9:0] n269_o;
  reg n273_o;
  reg [3:0] n285_o;
  reg n289_o;
  wire [31:0] n290_o;
  wire [31:0] n292_o;
  wire [9:0] n293_o;
  wire n295_o;
  wire n298_o;
  wire [9:0] n300_o;
  wire n302_o;
  wire n304_o;
  wire n306_o;
  reg [2:0] n322_q;
  reg [1:0] n323_q;
  reg n324_q;
  reg n325_q;
  reg n326_q;
  reg n327_q;
  reg n328_q;
  reg n329_q;
  reg n330_q;
  wire [7:0] n331_o;
  reg [7:0] n332_q;
  wire [3:0] n333_o;
  reg [3:0] n334_q;
  reg n335_q;
  reg [1:0] n336_q;
  reg n337_q;
  reg n338_q;
  wire [9:0] n339_o;
  reg [9:0] n340_q;
  reg n341_q;
  reg n342_q;
  reg n343_q;
  reg [3:0] n344_q;
  reg n345_q;
  reg n346_q;
  reg n347_q;
  assign soc = n341_q;
  assign load_dato = n342_q;
  assign add_mpx2 = n343_q;
  assign canale = n344_q;
  assign mux_en = n345_q;
  assign error = n346_q;
  assign data_out = n347_q;
  /* b13.vhd:53:16  */
  assign s1 = n322_q; // (signal)
  /* b13.vhd:54:16  */
  assign s2 = n323_q; // (signal)
  /* b13.vhd:56:16  */
  assign mpx = n324_q; // (signal)
  /* b13.vhd:57:16  */
  assign rdy = n325_q; // (signal)
  /* b13.vhd:58:16  */
  assign send_data = n326_q; // (signal)
  /* b13.vhd:60:16  */
  assign confirm = n327_q; // (signal)
  /* b13.vhd:61:16  */
  assign shot = n328_q; // (signal)
  /* b13.vhd:63:17  */
  assign send_en = n329_q; // (signal)
  /* b13.vhd:64:17  */
  assign tre = n330_q; // (signal)
  /* b13.vhd:65:17  */
  assign out_reg = n332_q; // (signal)
  /* b13.vhd:66:17  */
  assign next_bit = n334_q; // (signal)
  /* b13.vhd:67:17  */
  assign tx_end = n335_q; // (signal)
  /* b13.vhd:68:17  */
  assign itfc_state = n336_q; // (signal)
  /* b13.vhd:69:17  */
  assign send = n337_q; // (signal)
  /* b13.vhd:69:23  */
  assign load = n338_q; // (signal)
  /* b13.vhd:71:17  */
  assign tx_conta = n340_q; // (signal)
  /* b13.vhd:76:25  */
  always @*
    n7_conta_tmp = n90_q; // (isignal)
  initial
    n7_conta_tmp = 4'b1000;
  /* b13.vhd:88:25  */
  assign n12_o = s1 == 3'b000;
  /* b13.vhd:91:25  */
  assign n14_o = s1 == 3'b001;
  /* b13.vhd:93:25  */
  assign n16_o = s1 == 3'b010;
  /* b13.vhd:97:33  */
  assign n18_o = eoc ? n342_q : 1'b1;
  /* b13.vhd:97:33  */
  assign n20_o = eoc ? n345_q : 1'b0;
  /* b13.vhd:97:33  */
  assign n23_o = eoc ? 3'b101 : 3'b110;
  /* b13.vhd:96:25  */
  assign n25_o = s1 == 3'b101;
  /* b13.vhd:107:55  */
  assign n26_o = {28'b0, n7_conta_tmp};  //  uext
  /* b13.vhd:107:55  */
  assign n28_o = n26_o + 32'b00000000000000000000000000000001;
  /* b13.vhd:107:33  */
  assign n29_o = n28_o[3:0];  // trunc
  /* b13.vhd:108:46  */
  assign n30_o = {28'b0, n29_o};  //  uext
  /* b13.vhd:108:46  */
  assign n32_o = n30_o == 32'b00000000000000000000000000001000;
  /* b13.vhd:108:33  */
  assign n34_o = n32_o ? 4'b0000 : n29_o;
  /* b13.vhd:104:25  */
  assign n36_o = s1 == 3'b110;
  /* b13.vhd:113:25  */
  assign n38_o = s1 == 3'b111;
  /* b13.vhd:116:25  */
  assign n40_o = s1 == 3'b100;
  /* b13.vhd:119:40  */
  assign n41_o = ~rdy;
  /* b13.vhd:119:33  */
  assign n44_o = n41_o ? 3'b011 : 3'b000;
  /* b13.vhd:119:33  */
  assign n46_o = n41_o ? send_data : 1'b0;
  /* b13.vhd:118:25  */
  assign n48_o = s1 == 3'b011;
  assign n49_o = {n48_o, n40_o, n38_o, n36_o, n25_o, n16_o, n14_o, n12_o};
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n52_o = n341_q;
      8'b01000000: n52_o = n341_q;
      8'b00100000: n52_o = n341_q;
      8'b00010000: n52_o = 1'b0;
      8'b00001000: n52_o = n341_q;
      8'b00000100: n52_o = 1'b1;
      8'b00000010: n52_o = n341_q;
      8'b00000001: n52_o = n341_q;
      default: n52_o = n341_q;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n54_o = n342_q;
      8'b01000000: n54_o = n342_q;
      8'b00100000: n54_o = n342_q;
      8'b00010000: n54_o = 1'b0;
      8'b00001000: n54_o = n18_o;
      8'b00000100: n54_o = n342_q;
      8'b00000010: n54_o = n342_q;
      8'b00000001: n54_o = n342_q;
      default: n54_o = n342_q;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n55_o = n344_q;
      8'b01000000: n55_o = n344_q;
      8'b00100000: n55_o = n344_q;
      8'b00010000: n55_o = n34_o;
      8'b00001000: n55_o = n344_q;
      8'b00000100: n55_o = n344_q;
      8'b00000010: n55_o = n344_q;
      8'b00000001: n55_o = n344_q;
      default: n55_o = n344_q;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n57_o = n345_q;
      8'b01000000: n57_o = n345_q;
      8'b00100000: n57_o = n345_q;
      8'b00010000: n57_o = n345_q;
      8'b00001000: n57_o = n20_o;
      8'b00000100: n57_o = n345_q;
      8'b00000010: n57_o = n345_q;
      8'b00000001: n57_o = 1'b1;
      default: n57_o = n345_q;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n64_o = n44_o;
      8'b01000000: n64_o = 3'b011;
      8'b00100000: n64_o = 3'b100;
      8'b00010000: n64_o = 3'b111;
      8'b00001000: n64_o = n23_o;
      8'b00000100: n64_o = 3'b101;
      8'b00000010: n64_o = 3'b010;
      8'b00000001: n64_o = 3'b001;
      default: n64_o = s1;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n66_o = n46_o;
      8'b01000000: n66_o = send_data;
      8'b00100000: n66_o = 1'b1;
      8'b00010000: n66_o = send_data;
      8'b00001000: n66_o = send_data;
      8'b00000100: n66_o = send_data;
      8'b00000010: n66_o = send_data;
      8'b00000001: n66_o = send_data;
      default: n66_o = send_data;
    endcase
  /* b13.vhd:87:17  */
  always @*
    case (n49_o)
      8'b10000000: n67_o = n7_conta_tmp;
      8'b01000000: n67_o = n7_conta_tmp;
      8'b00100000: n67_o = n7_conta_tmp;
      8'b00010000: n67_o = n34_o;
      8'b00001000: n67_o = n7_conta_tmp;
      8'b00000100: n67_o = n7_conta_tmp;
      8'b00000010: n67_o = n7_conta_tmp;
      8'b00000001: n67_o = n7_conta_tmp;
      default: n67_o = n7_conta_tmp;
    endcase
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n90_q <= 4'b0000;
    else
      n90_q <= n67_o;
  /* b13.vhd:141:33  */
  assign n96_o = send_data ? 2'b01 : 2'b00;
  /* b13.vhd:141:33  */
  assign n98_o = send_data ? 1'b1 : rdy;
  /* b13.vhd:140:25  */
  assign n100_o = s2 == 2'b00;
  /* b13.vhd:147:25  */
  assign n102_o = s2 == 2'b01;
  /* b13.vhd:151:44  */
  assign n103_o = ~confirm;
  /* b13.vhd:155:48  */
  assign n104_o = ~mpx;
  /* b13.vhd:155:41  */
  assign n106_o = n104_o ? 1'b1 : n343_q;
  /* b13.vhd:155:41  */
  assign n109_o = n104_o ? 2'b01 : 2'b11;
  /* b13.vhd:155:41  */
  assign n112_o = n104_o ? 1'b1 : 1'b0;
  /* b13.vhd:155:41  */
  assign n114_o = n104_o ? rdy : 1'b0;
  /* b13.vhd:151:33  */
  assign n115_o = n103_o ? n343_q : n106_o;
  /* b13.vhd:151:33  */
  assign n117_o = n103_o ? 2'b10 : n109_o;
  /* b13.vhd:151:33  */
  assign n118_o = n103_o ? mpx : n112_o;
  /* b13.vhd:151:33  */
  assign n119_o = n103_o ? rdy : n114_o;
  /* b13.vhd:151:33  */
  assign n121_o = n103_o ? 1'b0 : shot;
  /* b13.vhd:150:25  */
  assign n123_o = s2 == 2'b10;
  /* b13.vhd:165:25  */
  assign n125_o = s2 == 2'b11;
  assign n126_o = {n125_o, n123_o, n102_o, n100_o};
  /* b13.vhd:139:17  */
  always @*
    case (n126_o)
      4'b1000: n127_o = n343_q;
      4'b0100: n127_o = n115_o;
      4'b0010: n127_o = n343_q;
      4'b0001: n127_o = n343_q;
      default: n127_o = n343_q;
    endcase
  /* b13.vhd:139:17  */
  always @*
    case (n126_o)
      4'b1000: n130_o = 2'b00;
      4'b0100: n130_o = n117_o;
      4'b0010: n130_o = 2'b10;
      4'b0001: n130_o = n96_o;
      default: n130_o = s2;
    endcase
  /* b13.vhd:139:17  */
  always @*
    case (n126_o)
      4'b1000: n131_o = mpx;
      4'b0100: n131_o = n118_o;
      4'b0010: n131_o = mpx;
      4'b0001: n131_o = mpx;
      default: n131_o = mpx;
    endcase
  /* b13.vhd:139:17  */
  always @*
    case (n126_o)
      4'b1000: n132_o = rdy;
      4'b0100: n132_o = n119_o;
      4'b0010: n132_o = rdy;
      4'b0001: n132_o = n98_o;
      default: n132_o = rdy;
    endcase
  /* b13.vhd:139:17  */
  always @*
    case (n126_o)
      4'b1000: n134_o = shot;
      4'b0100: n134_o = n121_o;
      4'b0010: n134_o = 1'b1;
      4'b0001: n134_o = shot;
      default: n134_o = shot;
    endcase
  /* b13.vhd:183:33  */
  assign n156_o = shot ? 2'b01 : 2'b00;
  /* b13.vhd:183:33  */
  assign n158_o = shot ? 1'b1 : load;
  /* b13.vhd:182:25  */
  assign n160_o = itfc_state == 2'b00;
  /* b13.vhd:191:25  */
  assign n162_o = itfc_state == 2'b01;
  /* b13.vhd:195:25  */
  assign n164_o = itfc_state == 2'b10;
  /* b13.vhd:199:33  */
  assign n166_o = tx_end ? 1'b1 : confirm;
  /* b13.vhd:199:33  */
  assign n168_o = tx_end ? 2'b00 : itfc_state;
  /* b13.vhd:198:25  */
  assign n170_o = itfc_state == 2'b11;
  assign n171_o = {n170_o, n164_o, n162_o, n160_o};
  /* b13.vhd:181:17  */
  always @*
    case (n171_o)
      4'b1000: n173_o = n166_o;
      4'b0100: n173_o = confirm;
      4'b0010: n173_o = confirm;
      4'b0001: n173_o = 1'b0;
      default: n173_o = confirm;
    endcase
  /* b13.vhd:181:17  */
  always @*
    case (n171_o)
      4'b1000: n176_o = n168_o;
      4'b0100: n176_o = 2'b11;
      4'b0010: n176_o = 2'b10;
      4'b0001: n176_o = n156_o;
      default: n176_o = itfc_state;
    endcase
  /* b13.vhd:181:17  */
  always @*
    case (n171_o)
      4'b1000: n179_o = send;
      4'b0100: n179_o = 1'b0;
      4'b0010: n179_o = 1'b1;
      4'b0001: n179_o = send;
      default: n179_o = send;
    endcase
  /* b13.vhd:181:17  */
  always @*
    case (n171_o)
      4'b1000: n181_o = load;
      4'b0100: n181_o = load;
      4'b0010: n181_o = 1'b0;
      4'b0001: n181_o = n158_o;
      default: n181_o = load;
    endcase
  /* b13.vhd:216:17  */
  assign n199_o = tx_end ? 1'b0 : send_en;
  /* b13.vhd:216:17  */
  assign n201_o = tx_end ? 1'b1 : tre;
  /* b13.vhd:222:32  */
  assign n202_o = ~tre;
  /* b13.vhd:222:25  */
  assign n205_o = n202_o ? 1'b0 : 1'b1;
  /* b13.vhd:221:17  */
  assign n207_o = n210_o ? 1'b1 : n201_o;
  /* b13.vhd:221:17  */
  assign n209_o = load ? n205_o : n346_q;
  /* b13.vhd:221:17  */
  assign n210_o = n202_o & load;
  /* b13.vhd:221:17  */
  assign n211_o = n202_o & load;
  /* b13.vhd:232:32  */
  assign n212_o = ~tre;
  /* b13.vhd:232:45  */
  assign n213_o = ~dsr;
  /* b13.vhd:232:38  */
  assign n214_o = n212_o | n213_o;
  /* b13.vhd:232:25  */
  assign n217_o = n214_o ? 1'b1 : 1'b0;
  /* b13.vhd:232:25  */
  assign n219_o = n214_o ? n199_o : 1'b1;
  /* b13.vhd:231:17  */
  assign n220_o = send ? n217_o : n209_o;
  /* b13.vhd:231:17  */
  assign n221_o = send ? n219_o : n199_o;
  /* b13.vhd:255:37  */
  assign n238_o = {22'b0, tx_conta};  //  uext
  /* b13.vhd:255:37  */
  assign n240_o = $signed(n238_o) > $signed(32'b00000000000000000000000001101000);
  /* b13.vhd:257:41  */
  assign n242_o = next_bit == 4'b0000;
  /* b13.vhd:261:68  */
  assign n243_o = out_reg[7];
  /* b13.vhd:260:41  */
  assign n245_o = next_bit == 4'b0010;
  /* b13.vhd:264:68  */
  assign n246_o = out_reg[6];
  /* b13.vhd:263:41  */
  assign n248_o = next_bit == 4'b0011;
  /* b13.vhd:267:68  */
  assign n249_o = out_reg[5];
  /* b13.vhd:266:41  */
  assign n251_o = next_bit == 4'b0100;
  /* b13.vhd:270:68  */
  assign n252_o = out_reg[4];
  /* b13.vhd:269:41  */
  assign n254_o = next_bit == 4'b0101;
  /* b13.vhd:273:68  */
  assign n255_o = out_reg[3];
  /* b13.vhd:272:41  */
  assign n257_o = next_bit == 4'b0110;
  /* b13.vhd:276:68  */
  assign n258_o = out_reg[2];
  /* b13.vhd:275:41  */
  assign n260_o = next_bit == 4'b0111;
  /* b13.vhd:279:68  */
  assign n261_o = out_reg[1];
  /* b13.vhd:278:41  */
  assign n263_o = next_bit == 4'b1000;
  /* b13.vhd:282:68  */
  assign n264_o = out_reg[0];
  /* b13.vhd:281:41  */
  assign n266_o = next_bit == 4'b1001;
  /* b13.vhd:284:41  */
  assign n268_o = next_bit == 4'b0001;
  assign n269_o = {n268_o, n266_o, n263_o, n260_o, n257_o, n254_o, n251_o, n248_o, n245_o, n242_o};
  /* b13.vhd:256:33  */
  always @*
    case (n269_o)
      10'b1000000000: n273_o = 1'b1;
      10'b0100000000: n273_o = n264_o;
      10'b0010000000: n273_o = n261_o;
      10'b0001000000: n273_o = n258_o;
      10'b0000100000: n273_o = n255_o;
      10'b0000010000: n273_o = n252_o;
      10'b0000001000: n273_o = n249_o;
      10'b0000000100: n273_o = n246_o;
      10'b0000000010: n273_o = n243_o;
      10'b0000000001: n273_o = 1'b0;
      default: n273_o = 1'bX;
    endcase
  /* b13.vhd:256:33  */
  always @*
    case (n269_o)
      10'b1000000000: n285_o = 4'b0000;
      10'b0100000000: n285_o = 4'b0001;
      10'b0010000000: n285_o = 4'b1001;
      10'b0001000000: n285_o = 4'b1000;
      10'b0000100000: n285_o = 4'b0111;
      10'b0000010000: n285_o = 4'b0110;
      10'b0000001000: n285_o = 4'b0101;
      10'b0000000100: n285_o = 4'b0100;
      10'b0000000010: n285_o = 4'b0011;
      10'b0000000001: n285_o = 4'b0010;
      default: n285_o = 4'bX;
    endcase
  /* b13.vhd:256:33  */
  always @*
    case (n269_o)
      10'b1000000000: n289_o = 1'b1;
      10'b0100000000: n289_o = 1'b0;
      10'b0010000000: n289_o = 1'b0;
      10'b0001000000: n289_o = 1'b0;
      10'b0000100000: n289_o = 1'b0;
      10'b0000010000: n289_o = 1'b0;
      10'b0000001000: n289_o = 1'b0;
      10'b0000000100: n289_o = 1'b0;
      10'b0000000010: n289_o = 1'b0;
      10'b0000000001: n289_o = 1'b0;
      default: n289_o = 1'bX;
    endcase
  /* b13.vhd:291:53  */
  assign n290_o = {22'b0, tx_conta};  //  uext
  /* b13.vhd:291:53  */
  assign n292_o = n290_o + 32'b00000000000000000000000000000001;
  /* b13.vhd:291:45  */
  assign n293_o = n292_o[9:0];  // trunc
  /* b13.vhd:255:25  */
  assign n295_o = n240_o ? n273_o : 1'b1;
  /* b13.vhd:255:25  */
  assign n298_o = n240_o ? n289_o : 1'b0;
  /* b13.vhd:255:25  */
  assign n300_o = n240_o ? 10'b0000000000 : n293_o;
  /* b13.vhd:254:17  */
  assign n302_o = send_en ? n295_o : 1'b1;
  /* b13.vhd:254:17  */
  assign n304_o = n240_o & send_en;
  /* b13.vhd:254:17  */
  assign n306_o = send_en ? n298_o : 1'b0;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n322_q <= 3'b000;
    else
      n322_q <= n64_o;
  /* b13.vhd:138:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n323_q <= 2'b00;
    else
      n323_q <= n130_o;
  /* b13.vhd:138:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n324_q <= 1'b0;
    else
      n324_q <= n131_o;
  /* b13.vhd:138:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n325_q <= 1'b0;
    else
      n325_q <= n132_o;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n326_q <= 1'b0;
    else
      n326_q <= n66_o;
  /* b13.vhd:180:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n327_q <= 1'b0;
    else
      n327_q <= n173_o;
  /* b13.vhd:138:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n328_q <= 1'b0;
    else
      n328_q <= n134_o;
  /* b13.vhd:215:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n329_q <= 1'b0;
    else
      n329_q <= n221_o;
  /* b13.vhd:215:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n330_q <= 1'b0;
    else
      n330_q <= n207_o;
  /* b13.vhd:215:9  */
  assign n331_o = n211_o ? data_in : out_reg;
  /* b13.vhd:215:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n332_q <= 8'b00000000;
    else
      n332_q <= n331_o;
  /* b13.vhd:251:9  */
  assign n333_o = n304_o ? n285_o : next_bit;
  /* b13.vhd:251:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n334_q <= 4'b0000;
    else
      n334_q <= n333_o;
  /* b13.vhd:251:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n335_q <= 1'b0;
    else
      n335_q <= n306_o;
  /* b13.vhd:180:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n336_q <= 2'b00;
    else
      n336_q <= n176_o;
  /* b13.vhd:180:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n337_q <= 1'b0;
    else
      n337_q <= n179_o;
  /* b13.vhd:180:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n338_q <= 1'b0;
    else
      n338_q <= n181_o;
  /* b13.vhd:251:9  */
  assign n339_o = send_en ? n300_o : tx_conta;
  /* b13.vhd:251:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n340_q <= 10'b0000000000;
    else
      n340_q <= n339_o;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n341_q <= 1'b0;
    else
      n341_q <= n52_o;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n342_q <= 1'b0;
    else
      n342_q <= n54_o;
  /* b13.vhd:138:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n343_q <= 1'b0;
    else
      n343_q <= n127_o;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n344_q <= 4'b0000;
    else
      n344_q <= n55_o;
  /* b13.vhd:86:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n345_q <= 1'b0;
    else
      n345_q <= n57_o;
  /* b13.vhd:215:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n346_q <= 1'b0;
    else
      n346_q <= n220_o;
  /* b13.vhd:251:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n347_q <= 1'b0;
    else
      n347_q <= n302_o;
endmodule

