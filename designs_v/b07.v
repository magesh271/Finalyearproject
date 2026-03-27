

module b07
  (input  start,
   input  reset,
   input  clock,
   output [7:0] punti_retta);
  reg [2:0] n1_stato;
  reg [7:0] n1_cont;
  reg [7:0] n1_mar;
  reg [7:0] n1_x;
  reg [7:0] n1_y;
  reg [7:0] n1_t;
  wire n11_o;
  wire [7:0] n13_o;
  wire [2:0] n16_o;
  wire [7:0] n18_o;
  wire [7:0] n20_o;
  wire n22_o;
  wire [3:0] n23_o;
  wire [3:0] n25_o;
  wire n30_o;
  wire [31:0] n31_o;
  wire [31:0] n33_o;
  wire [3:0] n34_o;
  wire [7:0] n36_o;
  wire [31:0] n37_o;
  wire [6:0] n38_o;
  wire [31:0] n39_o;
  wire [31:0] n40_o;
  wire [6:0] n41_o;
  wire [31:0] n42_o;
  wire [31:0] n43_o;
  wire [7:0] n44_o;
  wire n46_o;
  wire [3:0] n47_o;
  wire [3:0] n49_o;
  wire [31:0] n53_o;
  wire [6:0] n54_o;
  wire [31:0] n55_o;
  wire [31:0] n56_o;
  wire [6:0] n57_o;
  wire [31:0] n58_o;
  wire [31:0] n59_o;
  wire [7:0] n60_o;
  wire n62_o;
  wire [31:0] n63_o;
  wire [6:0] n64_o;
  wire [31:0] n65_o;
  wire [31:0] n66_o;
  wire [6:0] n67_o;
  wire [31:0] n68_o;
  wire [31:0] n69_o;
  wire [7:0] n70_o;
  wire n72_o;
  wire [31:0] n73_o;
  wire n75_o;
  wire [31:0] n76_o;
  wire n78_o;
  wire [31:0] n79_o;
  wire [31:0] n81_o;
  wire [7:0] n82_o;
  wire [31:0] n84_o;
  wire [31:0] n86_o;
  wire [3:0] n87_o;
  wire [7:0] n89_o;
  wire [31:0] n90_o;
  wire [31:0] n92_o;
  wire [3:0] n93_o;
  wire [7:0] n95_o;
  wire [7:0] n96_o;
  wire [7:0] n97_o;
  wire n98_o;
  wire [31:0] n99_o;
  wire n101_o;
  wire [31:0] n102_o;
  wire [7:0] n103_o;
  wire [31:0] n104_o;
  wire [31:0] n106_o;
  wire [7:0] n107_o;
  wire [7:0] n108_o;
  wire [7:0] n109_o;
  wire [2:0] n112_o;
  wire [7:0] n113_o;
  wire [2:0] n115_o;
  wire n116_o;
  wire [7:0] n117_o;
  wire n119_o;
  wire [6:0] n120_o;
  reg [7:0] n122_o;
  reg [2:0] n129_o;
  reg [7:0] n131_o;
  reg [7:0] n133_o;
  reg [7:0] n135_o;
  reg [7:0] n137_o;
  reg [7:0] n139_o;
  reg [2:0] n162_q;
  reg [7:0] n163_q;
  reg [7:0] n164_q;
  reg [7:0] n165_q;
  reg [7:0] n166_q;
  reg [7:0] n167_q;
  reg [7:0] n168_q;
  wire [7:0] n170_data; // mem_rd
  wire [7:0] n172_data; // mem_rd
  assign punti_retta = n168_q;
  /* b07.vhd:28:16  */
  always @*
    n1_stato = n162_q; // (isignal)
  initial
    n1_stato = 3'b110;
  /* b07.vhd:29:16  */
  always @*
    n1_cont = n163_q; // (isignal)
  initial
    n1_cont = 8'b11111111;
  /* b07.vhd:29:21  */
  always @*
    n1_mar = n164_q; // (isignal)
  initial
    n1_mar = 8'b11111111;
  /* b07.vhd:29:25  */
  always @*
    n1_x = n165_q; // (isignal)
  initial
    n1_x = 8'b11111111;
  /* b07.vhd:29:27  */
  always @*
    n1_y = n166_q; // (isignal)
  initial
    n1_y = 8'b11111111;
  /* b07.vhd:29:29  */
  always @*
    n1_t = n167_q; // (isignal)
  initial
    n1_t = 8'b11111111;
  /* b07.vhd:41:7  */
  assign n11_o = n1_stato == 3'b000;
  /* b07.vhd:44:9  */
  assign n13_o = start ? n168_q : 8'b00000000;
  /* b07.vhd:44:9  */
  assign n16_o = start ? 3'b010 : 3'b001;
  /* b07.vhd:44:9  */
  assign n18_o = start ? 8'b00000000 : n1_cont;
  /* b07.vhd:44:9  */
  assign n20_o = start ? 8'b00000000 : n1_mar;
  /* b07.vhd:43:7  */
  assign n22_o = n1_stato == 3'b001;
  /* b07.vhd:53:18  */
  assign n23_o = n1_mar[3:0];  // trunc
  /* b07.vhd:53:18  */
  assign n25_o = 4'b1111 - n23_o;
  /* b07.vhd:52:7  */
  assign n30_o = n1_stato == 3'b010;
  /* b07.vhd:56:21  */
  assign n31_o = {24'b0, n1_mar};  //  uext
  /* b07.vhd:56:21  */
  assign n33_o = n31_o + 32'b00000000000000000000000000000001;
  assign n34_o = n33_o[3:0];
  /* b07.vhd:56:9  */
  assign n36_o = {4'b0, n34_o};  //  uext
  /* b07.vhd:57:17  */
  assign n37_o = {24'b0, n1_x};  //  uext
  assign n38_o = n37_o[6:0];
  /* b07.vhd:57:17  */
  assign n39_o = {25'b0, n38_o};  //  uext
  /* b07.vhd:57:30  */
  assign n40_o = {24'b0, n1_x};  //  uext
  assign n41_o = n40_o[6:0];
  /* b07.vhd:57:30  */
  assign n42_o = {25'b0, n41_o};  //  uext
  /* b07.vhd:57:25  */
  assign n43_o = n39_o + n42_o;
  /* b07.vhd:57:9  */
  assign n44_o = n43_o[7:0];  // trunc
  /* b07.vhd:55:7  */
  assign n46_o = n1_stato == 3'b011;
  /* b07.vhd:60:18  */
  assign n47_o = n1_mar[3:0];  // trunc
  /* b07.vhd:60:18  */
  assign n49_o = 4'b1111 - n47_o;
  /* b07.vhd:61:17  */
  assign n53_o = {24'b0, n1_x};  //  uext
  assign n54_o = n53_o[6:0];
  /* b07.vhd:61:17  */
  assign n55_o = {25'b0, n54_o};  //  uext
  /* b07.vhd:61:29  */
  assign n56_o = {24'b0, n1_t};  //  uext
  assign n57_o = n56_o[6:0];
  /* b07.vhd:61:29  */
  assign n58_o = {25'b0, n57_o};  //  uext
  /* b07.vhd:61:25  */
  assign n59_o = n55_o + n58_o;
  /* b07.vhd:61:9  */
  assign n60_o = n59_o[7:0];  // trunc
  /* b07.vhd:59:7  */
  assign n62_o = n1_stato == 3'b100;
  /* b07.vhd:64:17  */
  assign n63_o = {24'b0, n1_x};  //  uext
  assign n64_o = n63_o[6:0];
  /* b07.vhd:64:17  */
  assign n65_o = {25'b0, n64_o};  //  uext
  /* b07.vhd:64:29  */
  assign n66_o = {24'b0, n1_y};  //  uext
  assign n67_o = n66_o[6:0];
  /* b07.vhd:64:29  */
  assign n68_o = {25'b0, n67_o};  //  uext
  /* b07.vhd:64:25  */
  assign n69_o = n65_o + n68_o;
  /* b07.vhd:64:9  */
  assign n70_o = n69_o[7:0];  // trunc
  /* b07.vhd:63:7  */
  assign n72_o = n1_stato == 3'b101;
  /* b07.vhd:67:15  */
  assign n73_o = {24'b0, n1_mar};  //  uext
  /* b07.vhd:67:15  */
  assign n75_o = n73_o != 32'b00000000000000000000000000001111;
  /* b07.vhd:68:16  */
  assign n76_o = {24'b0, n1_x};  //  uext
  /* b07.vhd:68:16  */
  assign n78_o = n76_o == 32'b00000000000000000000000000000010;
  /* b07.vhd:69:27  */
  assign n79_o = {24'b0, n1_cont};  //  uext
  /* b07.vhd:69:27  */
  assign n81_o = n79_o + 32'b00000000000000000000000000000001;
  assign n82_o = n81_o[7:0];
  /* b07.vhd:70:25  */
  assign n84_o = {24'b0, n1_mar};  //  uext
  /* b07.vhd:70:25  */
  assign n86_o = n84_o + 32'b00000000000000000000000000000001;
  assign n87_o = n86_o[3:0];
  /* b07.vhd:70:13  */
  assign n89_o = {4'b0, n87_o};  //  uext
  /* b07.vhd:73:25  */
  assign n90_o = {24'b0, n1_mar};  //  uext
  /* b07.vhd:73:25  */
  assign n92_o = n90_o + 32'b00000000000000000000000000000001;
  assign n93_o = n92_o[3:0];
  /* b07.vhd:73:13  */
  assign n95_o = {4'b0, n93_o};  //  uext
  /* b07.vhd:67:9  */
  assign n96_o = n116_o ? n82_o : n1_cont;
  /* b07.vhd:68:11  */
  assign n97_o = n78_o ? n89_o : n95_o;
  /* b07.vhd:77:19  */
  assign n98_o = ~start;
  /* b07.vhd:78:18  */
  assign n99_o = {24'b0, n1_x};  //  uext
  /* b07.vhd:78:18  */
  assign n101_o = n99_o == 32'b00000000000000000000000000000010;
  /* b07.vhd:79:36  */
  assign n102_o = {24'b0, n1_cont};  //  uext
  assign n103_o = n102_o[7:0];
  /* b07.vhd:79:36  */
  assign n104_o = {24'b0, n103_o};  //  uext
  /* b07.vhd:79:45  */
  assign n106_o = n104_o + 32'b00000000000000000000000000000001;
  /* b07.vhd:79:30  */
  assign n107_o = n106_o[7:0];  // trunc
  /* b07.vhd:78:13  */
  assign n108_o = n101_o ? n107_o : n1_cont;
  /* b07.vhd:77:11  */
  assign n109_o = n98_o ? n108_o : n168_q;
  /* b07.vhd:77:11  */
  assign n112_o = n98_o ? 3'b001 : 3'b110;
  /* b07.vhd:67:9  */
  assign n113_o = n75_o ? n168_q : n109_o;
  /* b07.vhd:67:9  */
  assign n115_o = n75_o ? 3'b010 : n112_o;
  /* b07.vhd:67:9  */
  assign n116_o = n78_o & n75_o;
  /* b07.vhd:67:9  */
  assign n117_o = n75_o ? n97_o : n1_mar;
  /* b07.vhd:66:7  */
  assign n119_o = n1_stato == 3'b110;
  assign n120_o = {n119_o, n72_o, n62_o, n46_o, n30_o, n22_o, n11_o};
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n122_o = n113_o;
      7'b0100000: n122_o = n168_q;
      7'b0010000: n122_o = n168_q;
      7'b0001000: n122_o = n168_q;
      7'b0000100: n122_o = n168_q;
      7'b0000010: n122_o = n13_o;
      7'b0000001: n122_o = n168_q;
      default: n122_o = 8'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n129_o = n115_o;
      7'b0100000: n129_o = 3'b110;
      7'b0010000: n129_o = 3'b101;
      7'b0001000: n129_o = 3'b100;
      7'b0000100: n129_o = 3'b011;
      7'b0000010: n129_o = n16_o;
      7'b0000001: n129_o = 3'b001;
      default: n129_o = 3'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n131_o = n96_o;
      7'b0100000: n131_o = n1_cont;
      7'b0010000: n131_o = n1_cont;
      7'b0001000: n131_o = n1_cont;
      7'b0000100: n131_o = n1_cont;
      7'b0000010: n131_o = n18_o;
      7'b0000001: n131_o = n1_cont;
      default: n131_o = 8'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n133_o = n117_o;
      7'b0100000: n133_o = n1_mar;
      7'b0010000: n133_o = n1_mar;
      7'b0001000: n133_o = n36_o;
      7'b0000100: n133_o = n1_mar;
      7'b0000010: n133_o = n20_o;
      7'b0000001: n133_o = n1_mar;
      default: n133_o = 8'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n135_o = n1_x;
      7'b0100000: n135_o = n70_o;
      7'b0010000: n135_o = n60_o;
      7'b0001000: n135_o = n1_x;
      7'b0000100: n135_o = n170_data;
      7'b0000010: n135_o = n1_x;
      7'b0000001: n135_o = n1_x;
      default: n135_o = 8'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n137_o = n1_y;
      7'b0100000: n137_o = n1_y;
      7'b0010000: n137_o = n172_data;
      7'b0001000: n137_o = n1_y;
      7'b0000100: n137_o = n1_y;
      7'b0000010: n137_o = n1_y;
      7'b0000001: n137_o = n1_y;
      default: n137_o = 8'bX;
    endcase
  /* b07.vhd:40:5  */
  always @*
    case (n120_o)
      7'b1000000: n139_o = n1_t;
      7'b0100000: n139_o = n1_t;
      7'b0010000: n139_o = n1_t;
      7'b0001000: n139_o = n44_o;
      7'b0000100: n139_o = n1_t;
      7'b0000010: n139_o = n1_t;
      7'b0000001: n139_o = n1_t;
      default: n139_o = 8'bX;
    endcase
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n162_q <= 3'b000;
    else
      n162_q <= n129_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n163_q <= 8'b00000000;
    else
      n163_q <= n131_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n164_q <= 8'b00000000;
    else
      n164_q <= n133_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n165_q <= 8'b00000000;
    else
      n165_q <= n135_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n166_q <= 8'b00000000;
    else
      n166_q <= n137_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n167_q <= 8'b00000000;
    else
      n167_q <= n139_o;
  /* b07.vhd:39:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n168_q <= 8'b00000000;
    else
      n168_q <= n122_o;
  /* b07.vhd:3:7  */
  reg [7:0] n169[15:0] ; // memory
  initial begin
    n169[15] = 8'b00000001;
    n169[14] = 8'b11111111;
    n169[13] = 8'b00000000;
    n169[12] = 8'b00000000;
    n169[11] = 8'b00000000;
    n169[10] = 8'b00000010;
    n169[9] = 8'b00000000;
    n169[8] = 8'b00000000;
    n169[7] = 8'b00000000;
    n169[6] = 8'b00000010;
    n169[5] = 8'b11111111;
    n169[4] = 8'b00000101;
    n169[3] = 8'b00000000;
    n169[2] = 8'b00000010;
    n169[1] = 8'b00000000;
    n169[0] = 8'b00000010;
    end
  assign n170_data = n169[n25_o];
  /* b07.vhd:53:18  */
  /* b07.vhd:53:17  */
  reg [7:0] n171[15:0] ; // memory
  initial begin
    n171[15] = 8'b00000001;
    n171[14] = 8'b11111111;
    n171[13] = 8'b00000000;
    n171[12] = 8'b00000000;
    n171[11] = 8'b00000000;
    n171[10] = 8'b00000010;
    n171[9] = 8'b00000000;
    n171[8] = 8'b00000000;
    n171[7] = 8'b00000000;
    n171[6] = 8'b00000010;
    n171[5] = 8'b11111111;
    n171[4] = 8'b00000101;
    n171[3] = 8'b00000000;
    n171[2] = 8'b00000010;
    n171[1] = 8'b00000000;
    n171[0] = 8'b00000010;
    end
  assign n172_data = n171[n49_o];
  /* b07.vhd:60:18  */
endmodule

