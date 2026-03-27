

module b14
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n4_reg0;
  reg [31:0] n4_reg1;
  reg [31:0] n4_reg2;
  reg [31:0] n4_reg3;
  reg n4_b;
  reg [31:0] n4_ir;
  reg n4_state;
  reg [31:0] n4_t;
  reg [31:0] n4_d;
  wire [19:0] n27_o;
  wire n30_o;
  wire n32_o;
  wire [31:0] n33_o;
  wire [31:0] n34_o;
  wire [31:0] n36_o;
  wire [1:0] n37_o;
  wire [31:0] n40_o;
  wire [2:0] n41_o;
  wire [31:0] n44_o;
  wire [3:0] n45_o;
  wire [31:0] n48_o;
  wire n49_o;
  wire [19:0] n51_o;
  wire [28:0] n53_o;
  wire [31:0] n54_o;
  wire [31:0] n56_o;
  wire [31:0] n58_o;
  wire [1:0] n59_o;
  wire n62_o;
  wire n64_o;
  wire n66_o;
  wire n68_o;
  wire [3:0] n69_o;
  reg [31:0] n71_o;
  wire [31:0] n72_o;
  wire n74_o;
  wire n76_o;
  wire [31:0] n77_o;
  wire [31:0] n78_o;
  wire [19:0] n79_o;
  wire n82_o;
  wire [31:0] n83_o;
  wire [31:0] n84_o;
  wire [19:0] n85_o;
  wire n88_o;
  wire [3:0] n89_o;
  reg [19:0] n91_o;
  reg n97_o;
  reg [31:0] n99_o;
  wire n100_o;
  wire n103_o;
  wire n105_o;
  wire n106_o;
  wire n107_o;
  wire n110_o;
  wire n112_o;
  wire n113_o;
  wire n116_o;
  wire n118_o;
  wire n119_o;
  wire n120_o;
  wire n123_o;
  wire n125_o;
  wire n126_o;
  wire n127_o;
  wire n130_o;
  wire n132_o;
  wire n133_o;
  wire n136_o;
  wire n138_o;
  wire n140_o;
  wire [31:0] n142_o;
  wire [31:0] n143_o;
  wire n144_o;
  wire n147_o;
  wire n149_o;
  wire n151_o;
  wire [31:0] n153_o;
  wire [31:0] n154_o;
  wire n155_o;
  wire n156_o;
  wire n159_o;
  wire n161_o;
  wire n162_o;
  wire n163_o;
  wire n166_o;
  wire n168_o;
  wire n169_o;
  wire n170_o;
  wire n171_o;
  wire n174_o;
  wire n176_o;
  wire n177_o;
  wire n178_o;
  wire n181_o;
  wire n183_o;
  wire n184_o;
  wire n185_o;
  wire n186_o;
  wire n189_o;
  wire n191_o;
  wire n192_o;
  wire n193_o;
  wire n194_o;
  wire n197_o;
  wire n199_o;
  wire n200_o;
  wire n201_o;
  wire n204_o;
  wire n206_o;
  wire n208_o;
  wire [31:0] n210_o;
  wire [31:0] n211_o;
  wire n212_o;
  wire n213_o;
  wire n216_o;
  wire n218_o;
  wire n220_o;
  wire [31:0] n222_o;
  wire [31:0] n223_o;
  wire n224_o;
  wire n225_o;
  wire n226_o;
  wire n229_o;
  wire n231_o;
  wire [15:0] n232_o;
  reg n234_o;
  wire n238_o;
  wire [31:0] n239_o;
  wire n241_o;
  wire n242_o;
  wire [31:0] n243_o;
  wire n245_o;
  wire n246_o;
  wire [31:0] n248_o;
  wire [31:0] n249_o;
  wire n251_o;
  wire [31:0] n253_o;
  wire [31:0] n254_o;
  wire n256_o;
  wire [31:0] n257_o;
  wire n259_o;
  wire [31:0] n260_o;
  wire n262_o;
  wire [31:0] n263_o;
  wire n265_o;
  wire [31:0] n267_o;
  wire [31:0] n269_o;
  wire [31:0] n271_o;
  wire [31:0] n273_o;
  wire [31:0] n274_o;
  wire [31:0] n275_o;
  wire [31:0] n276_o;
  wire n278_o;
  wire n280_o;
  wire [31:0] n281_o;
  wire [31:0] n282_o;
  wire [19:0] n283_o;
  wire n286_o;
  wire [31:0] n287_o;
  wire [31:0] n288_o;
  wire [19:0] n289_o;
  wire n292_o;
  wire [3:0] n293_o;
  reg [19:0] n295_o;
  reg n301_o;
  reg [31:0] n303_o;
  wire [31:0] n305_o;
  wire n307_o;
  wire [31:0] n309_o;
  wire n311_o;
  wire [31:0] n313_o;
  wire n315_o;
  wire [31:0] n317_o;
  wire n319_o;
  wire [3:0] n320_o;
  reg [31:0] n321_o;
  reg [31:0] n322_o;
  reg [31:0] n323_o;
  reg [31:0] n324_o;
  wire n326_o;
  wire [31:0] n327_o;
  wire n329_o;
  wire n331_o;
  wire [31:0] n332_o;
  wire [31:0] n333_o;
  wire [19:0] n334_o;
  wire n337_o;
  wire [31:0] n338_o;
  wire [31:0] n339_o;
  wire [19:0] n340_o;
  wire n343_o;
  wire [3:0] n344_o;
  reg [19:0] n346_o;
  reg n352_o;
  reg [31:0] n354_o;
  wire n356_o;
  wire [31:0] n357_o;
  wire n359_o;
  wire n361_o;
  wire [31:0] n362_o;
  wire [31:0] n363_o;
  wire [19:0] n364_o;
  wire n367_o;
  wire [31:0] n368_o;
  wire [31:0] n369_o;
  wire [19:0] n370_o;
  wire n373_o;
  wire [3:0] n374_o;
  reg [19:0] n376_o;
  reg n382_o;
  reg [31:0] n384_o;
  wire n386_o;
  wire n388_o;
  wire n390_o;
  wire n392_o;
  wire [3:0] n393_o;
  reg [31:0] n394_o;
  reg [31:0] n395_o;
  reg [31:0] n396_o;
  reg [31:0] n397_o;
  wire n399_o;
  wire [31:0] n400_o;
  wire n402_o;
  wire n404_o;
  wire [31:0] n405_o;
  wire [31:0] n406_o;
  wire [19:0] n407_o;
  wire n410_o;
  wire [31:0] n411_o;
  wire [31:0] n412_o;
  wire [19:0] n413_o;
  wire n416_o;
  wire [3:0] n417_o;
  reg [19:0] n419_o;
  reg n425_o;
  reg [31:0] n427_o;
  wire n429_o;
  wire n431_o;
  wire n433_o;
  wire n435_o;
  wire [3:0] n436_o;
  reg [31:0] n437_o;
  reg [31:0] n438_o;
  reg [31:0] n439_o;
  reg [31:0] n440_o;
  wire n442_o;
  wire [31:0] n443_o;
  wire n445_o;
  wire n447_o;
  wire [31:0] n448_o;
  wire [31:0] n449_o;
  wire [19:0] n450_o;
  wire n453_o;
  wire [31:0] n454_o;
  wire [31:0] n455_o;
  wire [19:0] n456_o;
  wire n459_o;
  wire [3:0] n460_o;
  reg [19:0] n462_o;
  reg n468_o;
  reg [31:0] n470_o;
  wire [31:0] n471_o;
  wire [29:0] n472_o;
  wire [31:0] n473_o;
  wire n475_o;
  wire [31:0] n476_o;
  wire [29:0] n477_o;
  wire [31:0] n478_o;
  wire n480_o;
  wire [31:0] n481_o;
  wire [29:0] n482_o;
  wire [31:0] n483_o;
  wire n485_o;
  wire [31:0] n486_o;
  wire [29:0] n487_o;
  wire [31:0] n488_o;
  wire n490_o;
  wire [3:0] n491_o;
  reg [31:0] n492_o;
  reg [31:0] n493_o;
  reg [31:0] n494_o;
  reg [31:0] n495_o;
  wire n497_o;
  wire [31:0] n498_o;
  wire n500_o;
  wire n502_o;
  wire [31:0] n503_o;
  wire [31:0] n504_o;
  wire [19:0] n505_o;
  wire n508_o;
  wire [31:0] n509_o;
  wire [31:0] n510_o;
  wire [19:0] n511_o;
  wire n514_o;
  wire [3:0] n515_o;
  reg [19:0] n517_o;
  reg n523_o;
  reg [31:0] n525_o;
  wire [31:0] n526_o;
  wire [29:0] n527_o;
  wire [31:0] n528_o;
  wire n530_o;
  wire [31:0] n531_o;
  wire [29:0] n532_o;
  wire [31:0] n533_o;
  wire n535_o;
  wire [31:0] n536_o;
  wire [29:0] n537_o;
  wire [31:0] n538_o;
  wire n540_o;
  wire [31:0] n541_o;
  wire [29:0] n542_o;
  wire [31:0] n543_o;
  wire n545_o;
  wire [3:0] n546_o;
  reg [31:0] n547_o;
  reg [31:0] n548_o;
  reg [31:0] n549_o;
  reg [31:0] n550_o;
  wire n552_o;
  wire [31:0] n553_o;
  wire n555_o;
  wire n557_o;
  wire [31:0] n558_o;
  wire [31:0] n559_o;
  wire [19:0] n560_o;
  wire n563_o;
  wire [31:0] n564_o;
  wire [31:0] n565_o;
  wire [19:0] n566_o;
  wire n569_o;
  wire [3:0] n570_o;
  reg [19:0] n572_o;
  reg n578_o;
  reg [31:0] n580_o;
  wire [31:0] n581_o;
  wire [29:0] n582_o;
  wire [31:0] n583_o;
  wire n585_o;
  wire [31:0] n586_o;
  wire [29:0] n587_o;
  wire [31:0] n588_o;
  wire n590_o;
  wire [31:0] n591_o;
  wire [29:0] n592_o;
  wire [31:0] n593_o;
  wire n595_o;
  wire [31:0] n596_o;
  wire [29:0] n597_o;
  wire [31:0] n598_o;
  wire n600_o;
  wire [3:0] n601_o;
  reg [31:0] n602_o;
  reg [31:0] n603_o;
  reg [31:0] n604_o;
  reg [31:0] n605_o;
  wire n607_o;
  wire [31:0] n608_o;
  wire n610_o;
  wire n612_o;
  wire [31:0] n613_o;
  wire [31:0] n614_o;
  wire [19:0] n615_o;
  wire n618_o;
  wire [31:0] n619_o;
  wire [31:0] n620_o;
  wire [19:0] n621_o;
  wire n624_o;
  wire [3:0] n625_o;
  reg [19:0] n627_o;
  reg n633_o;
  reg [31:0] n635_o;
  wire [31:0] n636_o;
  wire [29:0] n637_o;
  wire [31:0] n638_o;
  wire n640_o;
  wire [31:0] n641_o;
  wire [29:0] n642_o;
  wire [31:0] n643_o;
  wire n645_o;
  wire [31:0] n646_o;
  wire [29:0] n647_o;
  wire [31:0] n648_o;
  wire n650_o;
  wire [31:0] n651_o;
  wire [29:0] n652_o;
  wire [31:0] n653_o;
  wire n655_o;
  wire [3:0] n656_o;
  reg [31:0] n657_o;
  reg [31:0] n658_o;
  reg [31:0] n659_o;
  reg [31:0] n660_o;
  wire n662_o;
  wire [31:0] n663_o;
  wire n665_o;
  wire n667_o;
  wire [31:0] n668_o;
  wire [31:0] n669_o;
  wire [19:0] n670_o;
  wire n673_o;
  wire [31:0] n674_o;
  wire [31:0] n675_o;
  wire [19:0] n676_o;
  wire n679_o;
  wire [3:0] n680_o;
  reg [19:0] n682_o;
  reg n688_o;
  reg [31:0] n690_o;
  wire [31:0] n691_o;
  wire [29:0] n692_o;
  wire [31:0] n693_o;
  wire n695_o;
  wire [31:0] n696_o;
  wire [29:0] n697_o;
  wire [31:0] n698_o;
  wire n700_o;
  wire [31:0] n701_o;
  wire [29:0] n702_o;
  wire [31:0] n703_o;
  wire n705_o;
  wire [31:0] n706_o;
  wire [29:0] n707_o;
  wire [31:0] n708_o;
  wire n710_o;
  wire [3:0] n711_o;
  reg [31:0] n712_o;
  reg [31:0] n713_o;
  reg [31:0] n714_o;
  reg [31:0] n715_o;
  wire n717_o;
  wire [31:0] n718_o;
  wire n720_o;
  wire n722_o;
  wire [31:0] n723_o;
  wire [31:0] n724_o;
  wire [19:0] n725_o;
  wire n728_o;
  wire [31:0] n729_o;
  wire [31:0] n730_o;
  wire [19:0] n731_o;
  wire n734_o;
  wire [3:0] n735_o;
  reg [19:0] n737_o;
  reg n743_o;
  reg [31:0] n745_o;
  wire [31:0] n746_o;
  wire [29:0] n747_o;
  wire [31:0] n748_o;
  wire n750_o;
  wire [31:0] n751_o;
  wire [29:0] n752_o;
  wire [31:0] n753_o;
  wire n755_o;
  wire [31:0] n756_o;
  wire [29:0] n757_o;
  wire [31:0] n758_o;
  wire n760_o;
  wire [31:0] n761_o;
  wire [29:0] n762_o;
  wire [31:0] n763_o;
  wire n765_o;
  wire [3:0] n766_o;
  reg [31:0] n767_o;
  reg [31:0] n768_o;
  reg [31:0] n769_o;
  reg [31:0] n770_o;
  wire n772_o;
  wire [31:0] n773_o;
  wire n775_o;
  wire n777_o;
  wire [31:0] n778_o;
  wire [31:0] n779_o;
  wire [19:0] n780_o;
  wire n783_o;
  wire [31:0] n784_o;
  wire [31:0] n785_o;
  wire [19:0] n786_o;
  wire n789_o;
  wire [3:0] n790_o;
  reg [19:0] n792_o;
  reg n798_o;
  reg [31:0] n800_o;
  wire [31:0] n801_o;
  wire [29:0] n802_o;
  wire [31:0] n803_o;
  wire n805_o;
  wire [31:0] n806_o;
  wire [29:0] n807_o;
  wire [31:0] n808_o;
  wire n810_o;
  wire [31:0] n811_o;
  wire [29:0] n812_o;
  wire [31:0] n813_o;
  wire n815_o;
  wire [31:0] n816_o;
  wire [29:0] n817_o;
  wire [31:0] n818_o;
  wire n820_o;
  wire [3:0] n821_o;
  reg [31:0] n822_o;
  reg [31:0] n823_o;
  reg [31:0] n824_o;
  reg [31:0] n825_o;
  wire n827_o;
  wire [31:0] n828_o;
  wire n830_o;
  wire n832_o;
  wire [31:0] n833_o;
  wire [31:0] n834_o;
  wire [19:0] n835_o;
  wire n838_o;
  wire [31:0] n839_o;
  wire [31:0] n840_o;
  wire [19:0] n841_o;
  wire n844_o;
  wire [3:0] n845_o;
  reg [19:0] n847_o;
  reg n853_o;
  reg [31:0] n855_o;
  wire [31:0] n856_o;
  wire [29:0] n857_o;
  wire [31:0] n858_o;
  wire n860_o;
  wire [31:0] n861_o;
  wire [29:0] n862_o;
  wire [31:0] n863_o;
  wire n865_o;
  wire [31:0] n866_o;
  wire [29:0] n867_o;
  wire [31:0] n868_o;
  wire n870_o;
  wire [31:0] n871_o;
  wire [29:0] n872_o;
  wire [31:0] n873_o;
  wire n875_o;
  wire [3:0] n876_o;
  reg [31:0] n877_o;
  reg [31:0] n878_o;
  reg [31:0] n879_o;
  reg [31:0] n880_o;
  wire n882_o;
  wire [31:0] n884_o;
  wire n886_o;
  wire [31:0] n888_o;
  wire [28:0] n889_o;
  wire [31:0] n890_o;
  wire [31:0] n891_o;
  wire n893_o;
  wire [28:0] n894_o;
  wire [31:0] n895_o;
  wire [31:0] n897_o;
  wire n899_o;
  wire [28:0] n900_o;
  wire [31:0] n901_o;
  wire [31:0] n903_o;
  wire n905_o;
  wire n908_o;
  wire n910_o;
  wire [3:0] n911_o;
  reg n912_o;
  reg [31:0] n913_o;
  wire n915_o;
  wire n917_o;
  wire n919_o;
  wire n921_o;
  wire [3:0] n922_o;
  reg [31:0] n923_o;
  reg [31:0] n924_o;
  reg [31:0] n925_o;
  reg [31:0] n926_o;
  wire n928_o;
  wire n930_o;
  wire n932_o;
  wire n933_o;
  wire n935_o;
  wire n936_o;
  wire [13:0] n937_o;
  reg [19:0] n939_o;
  reg n942_o;
  reg [31:0] n944_o;
  reg [31:0] n946_o;
  reg [31:0] n948_o;
  reg [31:0] n950_o;
  reg n952_o;
  reg [31:0] n957_o;
  wire [31:0] n958_o;
  wire n960_o;
  wire [31:0] n961_o;
  wire n963_o;
  wire [31:0] n964_o;
  wire n966_o;
  wire [19:0] n967_o;
  wire [31:0] n968_o;
  wire [31:0] n969_o;
  wire [19:0] n970_o;
  wire [31:0] n971_o;
  wire [31:0] n972_o;
  wire n974_o;
  wire [19:0] n975_o;
  wire [31:0] n976_o;
  wire [31:0] n977_o;
  wire [19:0] n978_o;
  wire [31:0] n979_o;
  wire [31:0] n980_o;
  wire n982_o;
  wire [3:0] n983_o;
  reg [31:0] n985_o;
  wire n986_o;
  wire [31:0] n987_o;
  wire [31:0] n989_o;
  wire [19:0] n990_o;
  wire [19:0] n991_o;
  wire [31:0] n992_o;
  wire n995_o;
  wire [19:0] n997_o;
  wire [31:0] n998_o;
  wire n1000_o;
  wire n1002_o;
  wire [31:0] n1003_o;
  wire [31:0] n1004_o;
  wire [31:0] n1005_o;
  wire [31:0] n1006_o;
  wire n1007_o;
  wire [31:0] n1009_o;
  wire [31:0] n1010_o;
  wire n1012_o;
  wire [1:0] n1013_o;
  reg [19:0] n1015_o;
  reg [31:0] n1017_o;
  reg n1019_o;
  reg n1022_o;
  reg [31:0] n1024_o;
  reg [31:0] n1026_o;
  reg [31:0] n1028_o;
  reg [31:0] n1030_o;
  reg n1032_o;
  reg [31:0] n1038_o;
  reg [31:0] n1040_o;
  wire n1042_o;
  wire [1:0] n1043_o;
  reg [19:0] n1045_o;
  reg [31:0] n1047_o;
  reg n1050_o;
  reg n1054_o;
  reg [31:0] n1057_o;
  reg [31:0] n1059_o;
  reg [31:0] n1061_o;
  reg [31:0] n1063_o;
  reg n1065_o;
  reg [31:0] n1081_o;
  reg n1085_o;
  reg [31:0] n1091_o;
  reg [31:0] n1093_o;
  reg [31:0] n1167_q;
  reg [31:0] n1168_q;
  reg [31:0] n1169_q;
  reg [31:0] n1170_q;
  reg n1171_q;
  reg [31:0] n1179_q;
  reg n1180_q;
  wire n1183_o;
  wire [31:0] n1184_o;
  reg [31:0] n1185_q;
  reg [31:0] n1186_q;
  reg [19:0] n1188_q;
  reg [31:0] n1189_q;
  reg n1190_q;
  reg n1191_q;
  assign addr = n1188_q;
  assign datao = n1189_q;
  assign rd = n1190_q;
  assign wr = n1191_q;
  /* b14.vhd:17:10  */
  always @*
    n4_reg0 = n1167_q; // (isignal)
  initial
    n4_reg0 = 32'b10000000000000000000000000000000;
  /* b14.vhd:18:10  */
  always @*
    n4_reg1 = n1168_q; // (isignal)
  initial
    n4_reg1 = 32'b10000000000000000000000000000000;
  /* b14.vhd:19:10  */
  always @*
    n4_reg2 = n1169_q; // (isignal)
  initial
    n4_reg2 = 32'b10000000000000000000000000000000;
  /* b14.vhd:20:10  */
  always @*
    n4_reg3 = n1170_q; // (isignal)
  initial
    n4_reg3 = 32'b10000000000000000000000000000000;
  /* b14.vhd:22:10  */
  always @*
    n4_b = n1171_q; // (isignal)
  initial
    n4_b = 1'b0;
  /* b14.vhd:33:10  */
  always @*
    n4_ir = n1179_q; // (isignal)
  initial
    n4_ir = 32'b10000000000000000000000000000000;
  /* b14.vhd:35:10  */
  always @*
    n4_state = n1180_q; // (isignal)
  initial
    n4_state = 1'b1;
  /* b14.vhd:37:14  */
  always @*
    n4_t = n1185_q; // (isignal)
  initial
    n4_t = 32'b10000000000000000000000000000000;
  /* b14.vhd:38:10  */
  always @*
    n4_d = n1186_q; // (isignal)
  initial
    n4_d = 32'b10000000000000000000000000000000;
  assign n27_o = n4_reg3[19:0];
  /* b14.vhd:75:7  */
  assign n30_o = n4_state == 1'b0;
  /* b14.vhd:83:14  */
  assign n32_o = $signed(n4_ir) < $signed(32'b00000000000000000000000000000000);
  /* b14.vhd:84:17  */
  assign n33_o = -n4_ir;
  /* b14.vhd:83:9  */
  assign n34_o = n32_o ? n33_o : n4_ir;
  /* b14.vhd:86:19  */
  assign n36_o = n34_o / 32'b00001000000000000000000000000000; // sdiv
  assign n37_o = n36_o[1:0];
  /* b14.vhd:88:19  */
  assign n40_o = n34_o / 32'b00000001000000000000000000000000; // sdiv
  assign n41_o = n40_o[2:0];
  /* b14.vhd:90:19  */
  assign n44_o = n34_o / 32'b00000000000010000000000000000000; // sdiv
  assign n45_o = n44_o[3:0];
  /* b14.vhd:92:19  */
  assign n48_o = n34_o / 32'b00000000100000000000000000000000; // sdiv
  assign n49_o = n48_o[0];
  assign n51_o = n34_o[19:0];
  assign n53_o = n4_reg3[28:0];
  /* b14.vhd:95:24  */
  assign n54_o = {3'b0, n53_o};  //  uext
  /* b14.vhd:95:34  */
  assign n56_o = n54_o + 32'b00000000000000000000000000001000;
  /* b14.vhd:96:17  */
  assign n58_o = n34_o / 32'b00100000000000000000000000000000; // sdiv
  assign n59_o = n58_o[1:0];
  /* b14.vhd:98:9  */
  assign n62_o = n59_o == 2'b00;
  /* b14.vhd:99:9  */
  assign n64_o = n59_o == 2'b01;
  /* b14.vhd:100:9  */
  assign n66_o = n59_o == 2'b10;
  /* b14.vhd:101:9  */
  assign n68_o = n59_o == 2'b11;
  assign n69_o = {n68_o, n66_o, n64_o, n62_o};
  /* b14.vhd:97:9  */
  always @*
    case (n69_o)
      4'b1000: n71_o = n56_o;
      4'b0100: n71_o = n4_reg2;
      4'b0010: n71_o = n4_reg1;
      4'b0001: n71_o = n4_reg0;
      default: n71_o = 32'bX;
    endcase
  /* b14.vhd:106:21  */
  assign n72_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:106:11  */
  assign n74_o = n37_o == 2'b00;
  /* b14.vhd:107:11  */
  assign n76_o = n37_o == 2'b01;
  /* b14.vhd:110:35  */
  assign n77_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:110:35  */
  assign n78_o = n77_o + n4_reg1;
  assign n79_o = n78_o[19:0];
  /* b14.vhd:110:11  */
  assign n82_o = n37_o == 2'b10;
  /* b14.vhd:113:35  */
  assign n83_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:113:35  */
  assign n84_o = n83_o + n4_reg2;
  assign n85_o = n84_o[19:0];
  /* b14.vhd:113:11  */
  assign n88_o = n37_o == 2'b11;
  assign n89_o = {n88_o, n82_o, n76_o, n74_o};
  /* b14.vhd:105:11  */
  always @*
    case (n89_o)
      4'b1000: n91_o = n85_o;
      4'b0100: n91_o = n79_o;
      4'b0010: n91_o = n51_o;
      4'b0001: n91_o = n1188_q;
      default: n91_o = 20'bX;
    endcase
  /* b14.vhd:105:11  */
  always @*
    case (n89_o)
      4'b1000: n97_o = 1'b1;
      4'b0100: n97_o = 1'b1;
      4'b0010: n97_o = 1'b1;
      4'b0001: n97_o = 1'b0;
      default: n97_o = 1'bX;
    endcase
  /* b14.vhd:105:11  */
  always @*
    case (n89_o)
      4'b1000: n99_o = datai;
      4'b0100: n99_o = datai;
      4'b0010: n99_o = datai;
      4'b0001: n99_o = n72_o;
      default: n99_o = 32'bX;
    endcase
  /* b14.vhd:118:26  */
  assign n100_o = $signed(n71_o) < $signed(n99_o);
  /* b14.vhd:118:21  */
  assign n103_o = n100_o ? 1'b1 : 1'b0;
  /* b14.vhd:118:11  */
  assign n105_o = n45_o == 4'b0000;
  /* b14.vhd:123:30  */
  assign n106_o = $signed(n71_o) < $signed(n99_o);
  /* b14.vhd:123:24  */
  assign n107_o = ~n106_o;
  /* b14.vhd:123:21  */
  assign n110_o = n107_o ? 1'b1 : 1'b0;
  /* b14.vhd:123:11  */
  assign n112_o = n45_o == 4'b0001;
  /* b14.vhd:128:26  */
  assign n113_o = n71_o == n99_o;
  /* b14.vhd:128:21  */
  assign n116_o = n113_o ? 1'b1 : 1'b0;
  /* b14.vhd:128:11  */
  assign n118_o = n45_o == 4'b0010;
  /* b14.vhd:133:30  */
  assign n119_o = n71_o == n99_o;
  /* b14.vhd:133:24  */
  assign n120_o = ~n119_o;
  /* b14.vhd:133:21  */
  assign n123_o = n120_o ? 1'b1 : 1'b0;
  /* b14.vhd:133:11  */
  assign n125_o = n45_o == 4'b0011;
  /* b14.vhd:138:30  */
  assign n126_o = $signed(n71_o) > $signed(n99_o);
  /* b14.vhd:138:24  */
  assign n127_o = ~n126_o;
  /* b14.vhd:138:21  */
  assign n130_o = n127_o ? 1'b1 : 1'b0;
  /* b14.vhd:138:11  */
  assign n132_o = n45_o == 4'b0100;
  /* b14.vhd:143:26  */
  assign n133_o = $signed(n71_o) > $signed(n99_o);
  /* b14.vhd:143:21  */
  assign n136_o = n133_o ? 1'b1 : 1'b0;
  /* b14.vhd:143:11  */
  assign n138_o = n45_o == 4'b0101;
  /* b14.vhd:148:26  */
  assign n140_o = $signed(n71_o) > $signed(32'b00111111111111111111111111111111);
  /* b14.vhd:149:27  */
  assign n142_o = n71_o - 32'b01000000000000000000000000000000;
  /* b14.vhd:148:21  */
  assign n143_o = n140_o ? n142_o : n71_o;
  /* b14.vhd:151:24  */
  assign n144_o = $signed(n143_o) < $signed(n99_o);
  /* b14.vhd:151:19  */
  assign n147_o = n144_o ? 1'b1 : 1'b0;
  /* b14.vhd:148:11  */
  assign n149_o = n45_o == 4'b0110;
  /* b14.vhd:156:26  */
  assign n151_o = $signed(n71_o) > $signed(32'b00111111111111111111111111111111);
  /* b14.vhd:157:27  */
  assign n153_o = n71_o - 32'b01000000000000000000000000000000;
  /* b14.vhd:156:21  */
  assign n154_o = n151_o ? n153_o : n71_o;
  /* b14.vhd:159:28  */
  assign n155_o = $signed(n154_o) < $signed(n99_o);
  /* b14.vhd:159:22  */
  assign n156_o = ~n155_o;
  /* b14.vhd:159:19  */
  assign n159_o = n156_o ? 1'b1 : 1'b0;
  /* b14.vhd:156:11  */
  assign n161_o = n45_o == 4'b0111;
  /* b14.vhd:164:27  */
  assign n162_o = $signed(n71_o) < $signed(n99_o);
  /* b14.vhd:164:32  */
  assign n163_o = n162_o | n4_b;
  /* b14.vhd:164:21  */
  assign n166_o = n163_o ? 1'b1 : 1'b0;
  /* b14.vhd:164:11  */
  assign n168_o = n45_o == 4'b1000;
  /* b14.vhd:169:30  */
  assign n169_o = $signed(n71_o) < $signed(n99_o);
  /* b14.vhd:169:24  */
  assign n170_o = ~n169_o;
  /* b14.vhd:169:35  */
  assign n171_o = n170_o | n4_b;
  /* b14.vhd:169:21  */
  assign n174_o = n171_o ? 1'b1 : 1'b0;
  /* b14.vhd:169:11  */
  assign n176_o = n45_o == 4'b1001;
  /* b14.vhd:174:28  */
  assign n177_o = n71_o == n99_o;
  /* b14.vhd:174:33  */
  assign n178_o = n177_o | n4_b;
  /* b14.vhd:174:22  */
  assign n181_o = n178_o ? 1'b1 : 1'b0;
  /* b14.vhd:174:11  */
  assign n183_o = n45_o == 4'b1010;
  /* b14.vhd:179:31  */
  assign n184_o = n71_o == n99_o;
  /* b14.vhd:179:25  */
  assign n185_o = ~n184_o;
  /* b14.vhd:179:36  */
  assign n186_o = n185_o | n4_b;
  /* b14.vhd:179:22  */
  assign n189_o = n186_o ? 1'b1 : 1'b0;
  /* b14.vhd:179:11  */
  assign n191_o = n45_o == 4'b1011;
  /* b14.vhd:184:31  */
  assign n192_o = $signed(n71_o) > $signed(n99_o);
  /* b14.vhd:184:25  */
  assign n193_o = ~n192_o;
  /* b14.vhd:184:36  */
  assign n194_o = n193_o | n4_b;
  /* b14.vhd:184:22  */
  assign n197_o = n194_o ? 1'b1 : 1'b0;
  /* b14.vhd:184:11  */
  assign n199_o = n45_o == 4'b1100;
  /* b14.vhd:189:28  */
  assign n200_o = $signed(n71_o) > $signed(n99_o);
  /* b14.vhd:189:33  */
  assign n201_o = n200_o | n4_b;
  /* b14.vhd:189:22  */
  assign n204_o = n201_o ? 1'b1 : 1'b0;
  /* b14.vhd:189:11  */
  assign n206_o = n45_o == 4'b1101;
  /* b14.vhd:194:27  */
  assign n208_o = $signed(n71_o) > $signed(32'b00111111111111111111111111111111);
  /* b14.vhd:195:27  */
  assign n210_o = n71_o - 32'b01000000000000000000000000000000;
  /* b14.vhd:194:22  */
  assign n211_o = n208_o ? n210_o : n71_o;
  /* b14.vhd:197:26  */
  assign n212_o = $signed(n211_o) < $signed(n99_o);
  /* b14.vhd:197:31  */
  assign n213_o = n212_o | n4_b;
  /* b14.vhd:197:20  */
  assign n216_o = n213_o ? 1'b1 : 1'b0;
  /* b14.vhd:194:11  */
  assign n218_o = n45_o == 4'b1110;
  /* b14.vhd:202:27  */
  assign n220_o = $signed(n71_o) > $signed(32'b00111111111111111111111111111111);
  /* b14.vhd:203:27  */
  assign n222_o = n71_o - 32'b01000000000000000000000000000000;
  /* b14.vhd:202:22  */
  assign n223_o = n220_o ? n222_o : n71_o;
  /* b14.vhd:205:29  */
  assign n224_o = $signed(n223_o) < $signed(n99_o);
  /* b14.vhd:205:23  */
  assign n225_o = ~n224_o;
  /* b14.vhd:205:34  */
  assign n226_o = n225_o | n4_b;
  /* b14.vhd:205:20  */
  assign n229_o = n226_o ? 1'b1 : 1'b0;
  /* b14.vhd:202:11  */
  assign n231_o = n45_o == 4'b1111;
  assign n232_o = {n231_o, n218_o, n206_o, n199_o, n191_o, n183_o, n176_o, n168_o, n161_o, n149_o, n138_o, n132_o, n125_o, n118_o, n112_o, n105_o};
  /* b14.vhd:117:11  */
  always @*
    case (n232_o)
      16'b1000000000000000: n234_o = n229_o;
      16'b0100000000000000: n234_o = n216_o;
      16'b0010000000000000: n234_o = n204_o;
      16'b0001000000000000: n234_o = n197_o;
      16'b0000100000000000: n234_o = n189_o;
      16'b0000010000000000: n234_o = n181_o;
      16'b0000001000000000: n234_o = n174_o;
      16'b0000000100000000: n234_o = n166_o;
      16'b0000000010000000: n234_o = n159_o;
      16'b0000000001000000: n234_o = n147_o;
      16'b0000000000100000: n234_o = n136_o;
      16'b0000000000010000: n234_o = n130_o;
      16'b0000000000001000: n234_o = n123_o;
      16'b0000000000000100: n234_o = n116_o;
      16'b0000000000000010: n234_o = n110_o;
      16'b0000000000000001: n234_o = n103_o;
      default: n234_o = 1'bX;
    endcase
  /* b14.vhd:104:9  */
  assign n238_o = n49_o == 1'b1;
  /* b14.vhd:212:23  */
  assign n239_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:212:23  */
  assign n241_o = n239_o == 32'b00000000000000000000000000000111;
  /* b14.vhd:212:16  */
  assign n242_o = ~n241_o;
  /* b14.vhd:213:23  */
  assign n243_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:213:23  */
  assign n245_o = n243_o == 32'b00000000000000000000000000000101;
  /* b14.vhd:214:22  */
  assign n246_o = ~n4_b;
  /* b14.vhd:214:19  */
  assign n248_o = n246_o ? 32'b00000000000000000000000000000011 : n4_d;
  /* b14.vhd:217:26  */
  assign n249_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:217:26  */
  assign n251_o = n249_o == 32'b00000000000000000000000000000100;
  /* b14.vhd:218:19  */
  assign n253_o = n4_b ? 32'b00000000000000000000000000000011 : n4_d;
  /* b14.vhd:221:26  */
  assign n254_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:221:26  */
  assign n256_o = n254_o == 32'b00000000000000000000000000000011;
  /* b14.vhd:223:26  */
  assign n257_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:223:26  */
  assign n259_o = n257_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:224:26  */
  assign n260_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:224:26  */
  assign n262_o = n260_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:225:26  */
  assign n263_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:225:26  */
  assign n265_o = n263_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:225:17  */
  assign n267_o = n265_o ? 32'b00000000000000000000000000000000 : n4_d;
  /* b14.vhd:224:17  */
  assign n269_o = n262_o ? 32'b00000000000000000000000000000001 : n267_o;
  /* b14.vhd:223:17  */
  assign n271_o = n259_o ? 32'b00000000000000000000000000000010 : n269_o;
  /* b14.vhd:221:17  */
  assign n273_o = n256_o ? 32'b00000000000000000000000000000011 : n271_o;
  /* b14.vhd:217:17  */
  assign n274_o = n251_o ? n253_o : n273_o;
  /* b14.vhd:213:17  */
  assign n275_o = n245_o ? n248_o : n274_o;
  /* b14.vhd:230:25  */
  assign n276_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:230:15  */
  assign n278_o = n37_o == 2'b00;
  /* b14.vhd:231:15  */
  assign n280_o = n37_o == 2'b01;
  /* b14.vhd:234:39  */
  assign n281_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:234:39  */
  assign n282_o = n281_o + n4_reg1;
  assign n283_o = n282_o[19:0];
  /* b14.vhd:234:15  */
  assign n286_o = n37_o == 2'b10;
  /* b14.vhd:237:39  */
  assign n287_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:237:39  */
  assign n288_o = n287_o + n4_reg2;
  assign n289_o = n288_o[19:0];
  /* b14.vhd:237:15  */
  assign n292_o = n37_o == 2'b11;
  assign n293_o = {n292_o, n286_o, n280_o, n278_o};
  /* b14.vhd:229:15  */
  always @*
    case (n293_o)
      4'b1000: n295_o = n289_o;
      4'b0100: n295_o = n283_o;
      4'b0010: n295_o = n51_o;
      4'b0001: n295_o = n1188_q;
      default: n295_o = 20'bX;
    endcase
  /* b14.vhd:229:15  */
  always @*
    case (n293_o)
      4'b1000: n301_o = 1'b1;
      4'b0100: n301_o = 1'b1;
      4'b0010: n301_o = 1'b1;
      4'b0001: n301_o = 1'b0;
      default: n301_o = 1'bX;
    endcase
  /* b14.vhd:229:15  */
  always @*
    case (n293_o)
      4'b1000: n303_o = datai;
      4'b0100: n303_o = datai;
      4'b0010: n303_o = datai;
      4'b0001: n303_o = n276_o;
      default: n303_o = 32'bX;
    endcase
  /* b14.vhd:243:35  */
  assign n305_o = 32'b00000000000000000000000000000000 - n303_o;
  /* b14.vhd:243:15  */
  assign n307_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:244:35  */
  assign n309_o = 32'b00000000000000000000000000000000 - n303_o;
  /* b14.vhd:244:15  */
  assign n311_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:245:35  */
  assign n313_o = 32'b00000000000000000000000000000000 - n303_o;
  /* b14.vhd:245:15  */
  assign n315_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:246:35  */
  assign n317_o = 32'b00000000000000000000000000000000 - n303_o;
  /* b14.vhd:246:15  */
  assign n319_o = n275_o == 32'b00000000000000000000000000000011;
  assign n320_o = {n319_o, n315_o, n311_o, n307_o};
  /* b14.vhd:242:15  */
  always @*
    case (n320_o)
      4'b1000: n321_o = n4_reg0;
      4'b0100: n321_o = n4_reg0;
      4'b0010: n321_o = n4_reg0;
      4'b0001: n321_o = n305_o;
      default: n321_o = n4_reg0;
    endcase
  /* b14.vhd:242:15  */
  always @*
    case (n320_o)
      4'b1000: n322_o = n4_reg1;
      4'b0100: n322_o = n4_reg1;
      4'b0010: n322_o = n309_o;
      4'b0001: n322_o = n4_reg1;
      default: n322_o = n4_reg1;
    endcase
  /* b14.vhd:242:15  */
  always @*
    case (n320_o)
      4'b1000: n323_o = n4_reg2;
      4'b0100: n323_o = n313_o;
      4'b0010: n323_o = n4_reg2;
      4'b0001: n323_o = n4_reg2;
      default: n323_o = n4_reg2;
    endcase
  /* b14.vhd:242:15  */
  always @*
    case (n320_o)
      4'b1000: n324_o = n317_o;
      4'b0100: n324_o = n56_o;
      4'b0010: n324_o = n56_o;
      4'b0001: n324_o = n56_o;
      default: n324_o = n56_o;
    endcase
  /* b14.vhd:228:13  */
  assign n326_o = n45_o == 4'b0000;
  /* b14.vhd:251:25  */
  assign n327_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:251:15  */
  assign n329_o = n37_o == 2'b00;
  /* b14.vhd:252:15  */
  assign n331_o = n37_o == 2'b01;
  /* b14.vhd:255:39  */
  assign n332_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:255:39  */
  assign n333_o = n332_o + n4_reg1;
  assign n334_o = n333_o[19:0];
  /* b14.vhd:255:15  */
  assign n337_o = n37_o == 2'b10;
  /* b14.vhd:258:39  */
  assign n338_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:258:39  */
  assign n339_o = n338_o + n4_reg2;
  assign n340_o = n339_o[19:0];
  /* b14.vhd:258:15  */
  assign n343_o = n37_o == 2'b11;
  assign n344_o = {n343_o, n337_o, n331_o, n329_o};
  /* b14.vhd:250:15  */
  always @*
    case (n344_o)
      4'b1000: n346_o = n340_o;
      4'b0100: n346_o = n334_o;
      4'b0010: n346_o = n51_o;
      4'b0001: n346_o = n1188_q;
      default: n346_o = 20'bX;
    endcase
  /* b14.vhd:250:15  */
  always @*
    case (n344_o)
      4'b1000: n352_o = 1'b1;
      4'b0100: n352_o = 1'b1;
      4'b0010: n352_o = 1'b1;
      4'b0001: n352_o = 1'b0;
      default: n352_o = 1'bX;
    endcase
  /* b14.vhd:250:15  */
  always @*
    case (n344_o)
      4'b1000: n354_o = datai;
      4'b0100: n354_o = datai;
      4'b0010: n354_o = datai;
      4'b0001: n354_o = n327_o;
      default: n354_o = 32'bX;
    endcase
  /* b14.vhd:249:13  */
  assign n356_o = n45_o == 4'b0001;
  /* b14.vhd:266:25  */
  assign n357_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:266:15  */
  assign n359_o = n37_o == 2'b00;
  /* b14.vhd:267:15  */
  assign n361_o = n37_o == 2'b01;
  /* b14.vhd:270:39  */
  assign n362_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:270:39  */
  assign n363_o = n362_o + n4_reg1;
  assign n364_o = n363_o[19:0];
  /* b14.vhd:270:15  */
  assign n367_o = n37_o == 2'b10;
  /* b14.vhd:273:39  */
  assign n368_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:273:39  */
  assign n369_o = n368_o + n4_reg2;
  assign n370_o = n369_o[19:0];
  /* b14.vhd:273:15  */
  assign n373_o = n37_o == 2'b11;
  assign n374_o = {n373_o, n367_o, n361_o, n359_o};
  /* b14.vhd:265:15  */
  always @*
    case (n374_o)
      4'b1000: n376_o = n370_o;
      4'b0100: n376_o = n364_o;
      4'b0010: n376_o = n51_o;
      4'b0001: n376_o = n1188_q;
      default: n376_o = 20'bX;
    endcase
  /* b14.vhd:265:15  */
  always @*
    case (n374_o)
      4'b1000: n382_o = 1'b1;
      4'b0100: n382_o = 1'b1;
      4'b0010: n382_o = 1'b1;
      4'b0001: n382_o = 1'b0;
      default: n382_o = 1'bX;
    endcase
  /* b14.vhd:265:15  */
  always @*
    case (n374_o)
      4'b1000: n384_o = datai;
      4'b0100: n384_o = datai;
      4'b0010: n384_o = datai;
      4'b0001: n384_o = n357_o;
      default: n384_o = 32'bX;
    endcase
  /* b14.vhd:278:15  */
  assign n386_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:279:15  */
  assign n388_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:280:15  */
  assign n390_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:281:15  */
  assign n392_o = n275_o == 32'b00000000000000000000000000000011;
  assign n393_o = {n392_o, n390_o, n388_o, n386_o};
  /* b14.vhd:277:15  */
  always @*
    case (n393_o)
      4'b1000: n394_o = n4_reg0;
      4'b0100: n394_o = n4_reg0;
      4'b0010: n394_o = n4_reg0;
      4'b0001: n394_o = n384_o;
      default: n394_o = n4_reg0;
    endcase
  /* b14.vhd:277:15  */
  always @*
    case (n393_o)
      4'b1000: n395_o = n4_reg1;
      4'b0100: n395_o = n4_reg1;
      4'b0010: n395_o = n384_o;
      4'b0001: n395_o = n4_reg1;
      default: n395_o = n4_reg1;
    endcase
  /* b14.vhd:277:15  */
  always @*
    case (n393_o)
      4'b1000: n396_o = n4_reg2;
      4'b0100: n396_o = n384_o;
      4'b0010: n396_o = n4_reg2;
      4'b0001: n396_o = n4_reg2;
      default: n396_o = n4_reg2;
    endcase
  /* b14.vhd:277:15  */
  always @*
    case (n393_o)
      4'b1000: n397_o = n384_o;
      4'b0100: n397_o = n56_o;
      4'b0010: n397_o = n56_o;
      4'b0001: n397_o = n56_o;
      default: n397_o = n56_o;
    endcase
  /* b14.vhd:264:13  */
  assign n399_o = n45_o == 4'b0010;
  /* b14.vhd:286:25  */
  assign n400_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:286:15  */
  assign n402_o = n37_o == 2'b00;
  /* b14.vhd:287:15  */
  assign n404_o = n37_o == 2'b01;
  /* b14.vhd:290:39  */
  assign n405_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:290:39  */
  assign n406_o = n405_o + n4_reg1;
  assign n407_o = n406_o[19:0];
  /* b14.vhd:290:15  */
  assign n410_o = n37_o == 2'b10;
  /* b14.vhd:293:39  */
  assign n411_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:293:39  */
  assign n412_o = n411_o + n4_reg2;
  assign n413_o = n412_o[19:0];
  /* b14.vhd:293:15  */
  assign n416_o = n37_o == 2'b11;
  assign n417_o = {n416_o, n410_o, n404_o, n402_o};
  /* b14.vhd:285:15  */
  always @*
    case (n417_o)
      4'b1000: n419_o = n413_o;
      4'b0100: n419_o = n407_o;
      4'b0010: n419_o = n51_o;
      4'b0001: n419_o = n1188_q;
      default: n419_o = 20'bX;
    endcase
  /* b14.vhd:285:15  */
  always @*
    case (n417_o)
      4'b1000: n425_o = 1'b1;
      4'b0100: n425_o = 1'b1;
      4'b0010: n425_o = 1'b1;
      4'b0001: n425_o = 1'b0;
      default: n425_o = 1'bX;
    endcase
  /* b14.vhd:285:15  */
  always @*
    case (n417_o)
      4'b1000: n427_o = datai;
      4'b0100: n427_o = datai;
      4'b0010: n427_o = datai;
      4'b0001: n427_o = n400_o;
      default: n427_o = 32'bX;
    endcase
  /* b14.vhd:298:15  */
  assign n429_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:299:15  */
  assign n431_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:300:15  */
  assign n433_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:301:15  */
  assign n435_o = n275_o == 32'b00000000000000000000000000000011;
  assign n436_o = {n435_o, n433_o, n431_o, n429_o};
  /* b14.vhd:297:15  */
  always @*
    case (n436_o)
      4'b1000: n437_o = n4_reg0;
      4'b0100: n437_o = n4_reg0;
      4'b0010: n437_o = n4_reg0;
      4'b0001: n437_o = n427_o;
      default: n437_o = n4_reg0;
    endcase
  /* b14.vhd:297:15  */
  always @*
    case (n436_o)
      4'b1000: n438_o = n4_reg1;
      4'b0100: n438_o = n4_reg1;
      4'b0010: n438_o = n427_o;
      4'b0001: n438_o = n4_reg1;
      default: n438_o = n4_reg1;
    endcase
  /* b14.vhd:297:15  */
  always @*
    case (n436_o)
      4'b1000: n439_o = n4_reg2;
      4'b0100: n439_o = n427_o;
      4'b0010: n439_o = n4_reg2;
      4'b0001: n439_o = n4_reg2;
      default: n439_o = n4_reg2;
    endcase
  /* b14.vhd:297:15  */
  always @*
    case (n436_o)
      4'b1000: n440_o = n427_o;
      4'b0100: n440_o = n56_o;
      4'b0010: n440_o = n56_o;
      4'b0001: n440_o = n56_o;
      default: n440_o = n56_o;
    endcase
  /* b14.vhd:284:13  */
  assign n442_o = n45_o == 4'b0011;
  /* b14.vhd:306:25  */
  assign n443_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:306:15  */
  assign n445_o = n37_o == 2'b00;
  /* b14.vhd:307:15  */
  assign n447_o = n37_o == 2'b01;
  /* b14.vhd:310:39  */
  assign n448_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:310:39  */
  assign n449_o = n448_o + n4_reg1;
  assign n450_o = n449_o[19:0];
  /* b14.vhd:310:15  */
  assign n453_o = n37_o == 2'b10;
  /* b14.vhd:313:39  */
  assign n454_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:313:39  */
  assign n455_o = n454_o + n4_reg2;
  assign n456_o = n455_o[19:0];
  /* b14.vhd:313:15  */
  assign n459_o = n37_o == 2'b11;
  assign n460_o = {n459_o, n453_o, n447_o, n445_o};
  /* b14.vhd:305:15  */
  always @*
    case (n460_o)
      4'b1000: n462_o = n456_o;
      4'b0100: n462_o = n450_o;
      4'b0010: n462_o = n51_o;
      4'b0001: n462_o = n1188_q;
      default: n462_o = 20'bX;
    endcase
  /* b14.vhd:305:15  */
  always @*
    case (n460_o)
      4'b1000: n468_o = 1'b1;
      4'b0100: n468_o = 1'b1;
      4'b0010: n468_o = 1'b1;
      4'b0001: n468_o = 1'b0;
      default: n468_o = 1'bX;
    endcase
  /* b14.vhd:305:15  */
  always @*
    case (n460_o)
      4'b1000: n470_o = datai;
      4'b0100: n470_o = datai;
      4'b0010: n470_o = datai;
      4'b0001: n470_o = n443_o;
      default: n470_o = 32'bX;
    endcase
  /* b14.vhd:318:36  */
  assign n471_o = n71_o + n470_o;
  assign n472_o = n471_o[29:0];
  /* b14.vhd:318:41  */
  assign n473_o = {2'b0, n472_o};  //  uext
  /* b14.vhd:318:15  */
  assign n475_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:319:36  */
  assign n476_o = n71_o + n470_o;
  assign n477_o = n476_o[29:0];
  /* b14.vhd:319:41  */
  assign n478_o = {2'b0, n477_o};  //  uext
  /* b14.vhd:319:15  */
  assign n480_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:320:36  */
  assign n481_o = n71_o + n470_o;
  assign n482_o = n481_o[29:0];
  /* b14.vhd:320:41  */
  assign n483_o = {2'b0, n482_o};  //  uext
  /* b14.vhd:320:15  */
  assign n485_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:321:36  */
  assign n486_o = n71_o + n470_o;
  assign n487_o = n486_o[29:0];
  /* b14.vhd:321:41  */
  assign n488_o = {2'b0, n487_o};  //  uext
  /* b14.vhd:321:15  */
  assign n490_o = n275_o == 32'b00000000000000000000000000000011;
  assign n491_o = {n490_o, n485_o, n480_o, n475_o};
  /* b14.vhd:317:15  */
  always @*
    case (n491_o)
      4'b1000: n492_o = n4_reg0;
      4'b0100: n492_o = n4_reg0;
      4'b0010: n492_o = n4_reg0;
      4'b0001: n492_o = n473_o;
      default: n492_o = n4_reg0;
    endcase
  /* b14.vhd:317:15  */
  always @*
    case (n491_o)
      4'b1000: n493_o = n4_reg1;
      4'b0100: n493_o = n4_reg1;
      4'b0010: n493_o = n478_o;
      4'b0001: n493_o = n4_reg1;
      default: n493_o = n4_reg1;
    endcase
  /* b14.vhd:317:15  */
  always @*
    case (n491_o)
      4'b1000: n494_o = n4_reg2;
      4'b0100: n494_o = n483_o;
      4'b0010: n494_o = n4_reg2;
      4'b0001: n494_o = n4_reg2;
      default: n494_o = n4_reg2;
    endcase
  /* b14.vhd:317:15  */
  always @*
    case (n491_o)
      4'b1000: n495_o = n488_o;
      4'b0100: n495_o = n56_o;
      4'b0010: n495_o = n56_o;
      4'b0001: n495_o = n56_o;
      default: n495_o = n56_o;
    endcase
  /* b14.vhd:304:13  */
  assign n497_o = n45_o == 4'b0100;
  /* b14.vhd:326:25  */
  assign n498_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:326:15  */
  assign n500_o = n37_o == 2'b00;
  /* b14.vhd:327:15  */
  assign n502_o = n37_o == 2'b01;
  /* b14.vhd:330:39  */
  assign n503_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:330:39  */
  assign n504_o = n503_o + n4_reg1;
  assign n505_o = n504_o[19:0];
  /* b14.vhd:330:15  */
  assign n508_o = n37_o == 2'b10;
  /* b14.vhd:333:39  */
  assign n509_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:333:39  */
  assign n510_o = n509_o + n4_reg2;
  assign n511_o = n510_o[19:0];
  /* b14.vhd:333:15  */
  assign n514_o = n37_o == 2'b11;
  assign n515_o = {n514_o, n508_o, n502_o, n500_o};
  /* b14.vhd:325:15  */
  always @*
    case (n515_o)
      4'b1000: n517_o = n511_o;
      4'b0100: n517_o = n505_o;
      4'b0010: n517_o = n51_o;
      4'b0001: n517_o = n1188_q;
      default: n517_o = 20'bX;
    endcase
  /* b14.vhd:325:15  */
  always @*
    case (n515_o)
      4'b1000: n523_o = 1'b1;
      4'b0100: n523_o = 1'b1;
      4'b0010: n523_o = 1'b1;
      4'b0001: n523_o = 1'b0;
      default: n523_o = 1'bX;
    endcase
  /* b14.vhd:325:15  */
  always @*
    case (n515_o)
      4'b1000: n525_o = datai;
      4'b0100: n525_o = datai;
      4'b0010: n525_o = datai;
      4'b0001: n525_o = n498_o;
      default: n525_o = 32'bX;
    endcase
  /* b14.vhd:338:36  */
  assign n526_o = n71_o + n525_o;
  assign n527_o = n526_o[29:0];
  /* b14.vhd:338:41  */
  assign n528_o = {2'b0, n527_o};  //  uext
  /* b14.vhd:338:15  */
  assign n530_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:339:36  */
  assign n531_o = n71_o + n525_o;
  assign n532_o = n531_o[29:0];
  /* b14.vhd:339:41  */
  assign n533_o = {2'b0, n532_o};  //  uext
  /* b14.vhd:339:15  */
  assign n535_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:340:36  */
  assign n536_o = n71_o + n525_o;
  assign n537_o = n536_o[29:0];
  /* b14.vhd:340:41  */
  assign n538_o = {2'b0, n537_o};  //  uext
  /* b14.vhd:340:15  */
  assign n540_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:341:36  */
  assign n541_o = n71_o + n525_o;
  assign n542_o = n541_o[29:0];
  /* b14.vhd:341:41  */
  assign n543_o = {2'b0, n542_o};  //  uext
  /* b14.vhd:341:15  */
  assign n545_o = n275_o == 32'b00000000000000000000000000000011;
  assign n546_o = {n545_o, n540_o, n535_o, n530_o};
  /* b14.vhd:337:15  */
  always @*
    case (n546_o)
      4'b1000: n547_o = n4_reg0;
      4'b0100: n547_o = n4_reg0;
      4'b0010: n547_o = n4_reg0;
      4'b0001: n547_o = n528_o;
      default: n547_o = n4_reg0;
    endcase
  /* b14.vhd:337:15  */
  always @*
    case (n546_o)
      4'b1000: n548_o = n4_reg1;
      4'b0100: n548_o = n4_reg1;
      4'b0010: n548_o = n533_o;
      4'b0001: n548_o = n4_reg1;
      default: n548_o = n4_reg1;
    endcase
  /* b14.vhd:337:15  */
  always @*
    case (n546_o)
      4'b1000: n549_o = n4_reg2;
      4'b0100: n549_o = n538_o;
      4'b0010: n549_o = n4_reg2;
      4'b0001: n549_o = n4_reg2;
      default: n549_o = n4_reg2;
    endcase
  /* b14.vhd:337:15  */
  always @*
    case (n546_o)
      4'b1000: n550_o = n543_o;
      4'b0100: n550_o = n56_o;
      4'b0010: n550_o = n56_o;
      4'b0001: n550_o = n56_o;
      default: n550_o = n56_o;
    endcase
  /* b14.vhd:324:13  */
  assign n552_o = n45_o == 4'b0101;
  /* b14.vhd:346:25  */
  assign n553_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:346:15  */
  assign n555_o = n37_o == 2'b00;
  /* b14.vhd:347:15  */
  assign n557_o = n37_o == 2'b01;
  /* b14.vhd:350:39  */
  assign n558_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:350:39  */
  assign n559_o = n558_o + n4_reg1;
  assign n560_o = n559_o[19:0];
  /* b14.vhd:350:15  */
  assign n563_o = n37_o == 2'b10;
  /* b14.vhd:353:39  */
  assign n564_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:353:39  */
  assign n565_o = n564_o + n4_reg2;
  assign n566_o = n565_o[19:0];
  /* b14.vhd:353:15  */
  assign n569_o = n37_o == 2'b11;
  assign n570_o = {n569_o, n563_o, n557_o, n555_o};
  /* b14.vhd:345:15  */
  always @*
    case (n570_o)
      4'b1000: n572_o = n566_o;
      4'b0100: n572_o = n560_o;
      4'b0010: n572_o = n51_o;
      4'b0001: n572_o = n1188_q;
      default: n572_o = 20'bX;
    endcase
  /* b14.vhd:345:15  */
  always @*
    case (n570_o)
      4'b1000: n578_o = 1'b1;
      4'b0100: n578_o = 1'b1;
      4'b0010: n578_o = 1'b1;
      4'b0001: n578_o = 1'b0;
      default: n578_o = 1'bX;
    endcase
  /* b14.vhd:345:15  */
  always @*
    case (n570_o)
      4'b1000: n580_o = datai;
      4'b0100: n580_o = datai;
      4'b0010: n580_o = datai;
      4'b0001: n580_o = n553_o;
      default: n580_o = 32'bX;
    endcase
  /* b14.vhd:358:36  */
  assign n581_o = n71_o - n580_o;
  assign n582_o = n581_o[29:0];
  /* b14.vhd:358:41  */
  assign n583_o = {2'b0, n582_o};  //  uext
  /* b14.vhd:358:15  */
  assign n585_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:359:36  */
  assign n586_o = n71_o - n580_o;
  assign n587_o = n586_o[29:0];
  /* b14.vhd:359:41  */
  assign n588_o = {2'b0, n587_o};  //  uext
  /* b14.vhd:359:15  */
  assign n590_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:360:36  */
  assign n591_o = n71_o - n580_o;
  assign n592_o = n591_o[29:0];
  /* b14.vhd:360:41  */
  assign n593_o = {2'b0, n592_o};  //  uext
  /* b14.vhd:360:15  */
  assign n595_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:361:36  */
  assign n596_o = n71_o - n580_o;
  assign n597_o = n596_o[29:0];
  /* b14.vhd:361:41  */
  assign n598_o = {2'b0, n597_o};  //  uext
  /* b14.vhd:361:15  */
  assign n600_o = n275_o == 32'b00000000000000000000000000000011;
  assign n601_o = {n600_o, n595_o, n590_o, n585_o};
  /* b14.vhd:357:15  */
  always @*
    case (n601_o)
      4'b1000: n602_o = n4_reg0;
      4'b0100: n602_o = n4_reg0;
      4'b0010: n602_o = n4_reg0;
      4'b0001: n602_o = n583_o;
      default: n602_o = n4_reg0;
    endcase
  /* b14.vhd:357:15  */
  always @*
    case (n601_o)
      4'b1000: n603_o = n4_reg1;
      4'b0100: n603_o = n4_reg1;
      4'b0010: n603_o = n588_o;
      4'b0001: n603_o = n4_reg1;
      default: n603_o = n4_reg1;
    endcase
  /* b14.vhd:357:15  */
  always @*
    case (n601_o)
      4'b1000: n604_o = n4_reg2;
      4'b0100: n604_o = n593_o;
      4'b0010: n604_o = n4_reg2;
      4'b0001: n604_o = n4_reg2;
      default: n604_o = n4_reg2;
    endcase
  /* b14.vhd:357:15  */
  always @*
    case (n601_o)
      4'b1000: n605_o = n598_o;
      4'b0100: n605_o = n56_o;
      4'b0010: n605_o = n56_o;
      4'b0001: n605_o = n56_o;
      default: n605_o = n56_o;
    endcase
  /* b14.vhd:344:13  */
  assign n607_o = n45_o == 4'b0110;
  /* b14.vhd:366:25  */
  assign n608_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:366:15  */
  assign n610_o = n37_o == 2'b00;
  /* b14.vhd:367:15  */
  assign n612_o = n37_o == 2'b01;
  /* b14.vhd:370:39  */
  assign n613_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:370:39  */
  assign n614_o = n613_o + n4_reg1;
  assign n615_o = n614_o[19:0];
  /* b14.vhd:370:15  */
  assign n618_o = n37_o == 2'b10;
  /* b14.vhd:373:39  */
  assign n619_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:373:39  */
  assign n620_o = n619_o + n4_reg2;
  assign n621_o = n620_o[19:0];
  /* b14.vhd:373:15  */
  assign n624_o = n37_o == 2'b11;
  assign n625_o = {n624_o, n618_o, n612_o, n610_o};
  /* b14.vhd:365:15  */
  always @*
    case (n625_o)
      4'b1000: n627_o = n621_o;
      4'b0100: n627_o = n615_o;
      4'b0010: n627_o = n51_o;
      4'b0001: n627_o = n1188_q;
      default: n627_o = 20'bX;
    endcase
  /* b14.vhd:365:15  */
  always @*
    case (n625_o)
      4'b1000: n633_o = 1'b1;
      4'b0100: n633_o = 1'b1;
      4'b0010: n633_o = 1'b1;
      4'b0001: n633_o = 1'b0;
      default: n633_o = 1'bX;
    endcase
  /* b14.vhd:365:15  */
  always @*
    case (n625_o)
      4'b1000: n635_o = datai;
      4'b0100: n635_o = datai;
      4'b0010: n635_o = datai;
      4'b0001: n635_o = n608_o;
      default: n635_o = 32'bX;
    endcase
  /* b14.vhd:378:36  */
  assign n636_o = n71_o - n635_o;
  assign n637_o = n636_o[29:0];
  /* b14.vhd:378:41  */
  assign n638_o = {2'b0, n637_o};  //  uext
  /* b14.vhd:378:15  */
  assign n640_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:379:36  */
  assign n641_o = n71_o - n635_o;
  assign n642_o = n641_o[29:0];
  /* b14.vhd:379:41  */
  assign n643_o = {2'b0, n642_o};  //  uext
  /* b14.vhd:379:15  */
  assign n645_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:380:36  */
  assign n646_o = n71_o - n635_o;
  assign n647_o = n646_o[29:0];
  /* b14.vhd:380:41  */
  assign n648_o = {2'b0, n647_o};  //  uext
  /* b14.vhd:380:15  */
  assign n650_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:381:36  */
  assign n651_o = n71_o - n635_o;
  assign n652_o = n651_o[29:0];
  /* b14.vhd:381:41  */
  assign n653_o = {2'b0, n652_o};  //  uext
  /* b14.vhd:381:15  */
  assign n655_o = n275_o == 32'b00000000000000000000000000000011;
  assign n656_o = {n655_o, n650_o, n645_o, n640_o};
  /* b14.vhd:377:15  */
  always @*
    case (n656_o)
      4'b1000: n657_o = n4_reg0;
      4'b0100: n657_o = n4_reg0;
      4'b0010: n657_o = n4_reg0;
      4'b0001: n657_o = n638_o;
      default: n657_o = n4_reg0;
    endcase
  /* b14.vhd:377:15  */
  always @*
    case (n656_o)
      4'b1000: n658_o = n4_reg1;
      4'b0100: n658_o = n4_reg1;
      4'b0010: n658_o = n643_o;
      4'b0001: n658_o = n4_reg1;
      default: n658_o = n4_reg1;
    endcase
  /* b14.vhd:377:15  */
  always @*
    case (n656_o)
      4'b1000: n659_o = n4_reg2;
      4'b0100: n659_o = n648_o;
      4'b0010: n659_o = n4_reg2;
      4'b0001: n659_o = n4_reg2;
      default: n659_o = n4_reg2;
    endcase
  /* b14.vhd:377:15  */
  always @*
    case (n656_o)
      4'b1000: n660_o = n653_o;
      4'b0100: n660_o = n56_o;
      4'b0010: n660_o = n56_o;
      4'b0001: n660_o = n56_o;
      default: n660_o = n56_o;
    endcase
  /* b14.vhd:364:13  */
  assign n662_o = n45_o == 4'b0111;
  /* b14.vhd:386:25  */
  assign n663_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:386:15  */
  assign n665_o = n37_o == 2'b00;
  /* b14.vhd:387:15  */
  assign n667_o = n37_o == 2'b01;
  /* b14.vhd:390:39  */
  assign n668_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:390:39  */
  assign n669_o = n668_o + n4_reg1;
  assign n670_o = n669_o[19:0];
  /* b14.vhd:390:15  */
  assign n673_o = n37_o == 2'b10;
  /* b14.vhd:393:39  */
  assign n674_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:393:39  */
  assign n675_o = n674_o + n4_reg2;
  assign n676_o = n675_o[19:0];
  /* b14.vhd:393:15  */
  assign n679_o = n37_o == 2'b11;
  assign n680_o = {n679_o, n673_o, n667_o, n665_o};
  /* b14.vhd:385:15  */
  always @*
    case (n680_o)
      4'b1000: n682_o = n676_o;
      4'b0100: n682_o = n670_o;
      4'b0010: n682_o = n51_o;
      4'b0001: n682_o = n1188_q;
      default: n682_o = 20'bX;
    endcase
  /* b14.vhd:385:15  */
  always @*
    case (n680_o)
      4'b1000: n688_o = 1'b1;
      4'b0100: n688_o = 1'b1;
      4'b0010: n688_o = 1'b1;
      4'b0001: n688_o = 1'b0;
      default: n688_o = 1'bX;
    endcase
  /* b14.vhd:385:15  */
  always @*
    case (n680_o)
      4'b1000: n690_o = datai;
      4'b0100: n690_o = datai;
      4'b0010: n690_o = datai;
      4'b0001: n690_o = n663_o;
      default: n690_o = 32'bX;
    endcase
  /* b14.vhd:398:36  */
  assign n691_o = n71_o + n690_o;
  assign n692_o = n691_o[29:0];
  /* b14.vhd:398:41  */
  assign n693_o = {2'b0, n692_o};  //  uext
  /* b14.vhd:398:15  */
  assign n695_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:399:36  */
  assign n696_o = n71_o + n690_o;
  assign n697_o = n696_o[29:0];
  /* b14.vhd:399:41  */
  assign n698_o = {2'b0, n697_o};  //  uext
  /* b14.vhd:399:15  */
  assign n700_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:400:36  */
  assign n701_o = n71_o + n690_o;
  assign n702_o = n701_o[29:0];
  /* b14.vhd:400:41  */
  assign n703_o = {2'b0, n702_o};  //  uext
  /* b14.vhd:400:15  */
  assign n705_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:401:36  */
  assign n706_o = n71_o + n690_o;
  assign n707_o = n706_o[29:0];
  /* b14.vhd:401:41  */
  assign n708_o = {2'b0, n707_o};  //  uext
  /* b14.vhd:401:15  */
  assign n710_o = n275_o == 32'b00000000000000000000000000000011;
  assign n711_o = {n710_o, n705_o, n700_o, n695_o};
  /* b14.vhd:397:15  */
  always @*
    case (n711_o)
      4'b1000: n712_o = n4_reg0;
      4'b0100: n712_o = n4_reg0;
      4'b0010: n712_o = n4_reg0;
      4'b0001: n712_o = n693_o;
      default: n712_o = n4_reg0;
    endcase
  /* b14.vhd:397:15  */
  always @*
    case (n711_o)
      4'b1000: n713_o = n4_reg1;
      4'b0100: n713_o = n4_reg1;
      4'b0010: n713_o = n698_o;
      4'b0001: n713_o = n4_reg1;
      default: n713_o = n4_reg1;
    endcase
  /* b14.vhd:397:15  */
  always @*
    case (n711_o)
      4'b1000: n714_o = n4_reg2;
      4'b0100: n714_o = n703_o;
      4'b0010: n714_o = n4_reg2;
      4'b0001: n714_o = n4_reg2;
      default: n714_o = n4_reg2;
    endcase
  /* b14.vhd:397:15  */
  always @*
    case (n711_o)
      4'b1000: n715_o = n708_o;
      4'b0100: n715_o = n56_o;
      4'b0010: n715_o = n56_o;
      4'b0001: n715_o = n56_o;
      default: n715_o = n56_o;
    endcase
  /* b14.vhd:384:13  */
  assign n717_o = n45_o == 4'b1000;
  /* b14.vhd:406:25  */
  assign n718_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:406:15  */
  assign n720_o = n37_o == 2'b00;
  /* b14.vhd:407:15  */
  assign n722_o = n37_o == 2'b01;
  /* b14.vhd:410:39  */
  assign n723_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:410:39  */
  assign n724_o = n723_o + n4_reg1;
  assign n725_o = n724_o[19:0];
  /* b14.vhd:410:15  */
  assign n728_o = n37_o == 2'b10;
  /* b14.vhd:413:39  */
  assign n729_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:413:39  */
  assign n730_o = n729_o + n4_reg2;
  assign n731_o = n730_o[19:0];
  /* b14.vhd:413:15  */
  assign n734_o = n37_o == 2'b11;
  assign n735_o = {n734_o, n728_o, n722_o, n720_o};
  /* b14.vhd:405:15  */
  always @*
    case (n735_o)
      4'b1000: n737_o = n731_o;
      4'b0100: n737_o = n725_o;
      4'b0010: n737_o = n51_o;
      4'b0001: n737_o = n1188_q;
      default: n737_o = 20'bX;
    endcase
  /* b14.vhd:405:15  */
  always @*
    case (n735_o)
      4'b1000: n743_o = 1'b1;
      4'b0100: n743_o = 1'b1;
      4'b0010: n743_o = 1'b1;
      4'b0001: n743_o = 1'b0;
      default: n743_o = 1'bX;
    endcase
  /* b14.vhd:405:15  */
  always @*
    case (n735_o)
      4'b1000: n745_o = datai;
      4'b0100: n745_o = datai;
      4'b0010: n745_o = datai;
      4'b0001: n745_o = n718_o;
      default: n745_o = 32'bX;
    endcase
  /* b14.vhd:418:36  */
  assign n746_o = n71_o - n745_o;
  assign n747_o = n746_o[29:0];
  /* b14.vhd:418:41  */
  assign n748_o = {2'b0, n747_o};  //  uext
  /* b14.vhd:418:15  */
  assign n750_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:419:36  */
  assign n751_o = n71_o - n745_o;
  assign n752_o = n751_o[29:0];
  /* b14.vhd:419:41  */
  assign n753_o = {2'b0, n752_o};  //  uext
  /* b14.vhd:419:15  */
  assign n755_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:420:36  */
  assign n756_o = n71_o - n745_o;
  assign n757_o = n756_o[29:0];
  /* b14.vhd:420:41  */
  assign n758_o = {2'b0, n757_o};  //  uext
  /* b14.vhd:420:15  */
  assign n760_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:421:36  */
  assign n761_o = n71_o - n745_o;
  assign n762_o = n761_o[29:0];
  /* b14.vhd:421:41  */
  assign n763_o = {2'b0, n762_o};  //  uext
  /* b14.vhd:421:15  */
  assign n765_o = n275_o == 32'b00000000000000000000000000000011;
  assign n766_o = {n765_o, n760_o, n755_o, n750_o};
  /* b14.vhd:417:15  */
  always @*
    case (n766_o)
      4'b1000: n767_o = n4_reg0;
      4'b0100: n767_o = n4_reg0;
      4'b0010: n767_o = n4_reg0;
      4'b0001: n767_o = n748_o;
      default: n767_o = n4_reg0;
    endcase
  /* b14.vhd:417:15  */
  always @*
    case (n766_o)
      4'b1000: n768_o = n4_reg1;
      4'b0100: n768_o = n4_reg1;
      4'b0010: n768_o = n753_o;
      4'b0001: n768_o = n4_reg1;
      default: n768_o = n4_reg1;
    endcase
  /* b14.vhd:417:15  */
  always @*
    case (n766_o)
      4'b1000: n769_o = n4_reg2;
      4'b0100: n769_o = n758_o;
      4'b0010: n769_o = n4_reg2;
      4'b0001: n769_o = n4_reg2;
      default: n769_o = n4_reg2;
    endcase
  /* b14.vhd:417:15  */
  always @*
    case (n766_o)
      4'b1000: n770_o = n763_o;
      4'b0100: n770_o = n56_o;
      4'b0010: n770_o = n56_o;
      4'b0001: n770_o = n56_o;
      default: n770_o = n56_o;
    endcase
  /* b14.vhd:404:13  */
  assign n772_o = n45_o == 4'b1001;
  /* b14.vhd:426:25  */
  assign n773_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:426:15  */
  assign n775_o = n37_o == 2'b00;
  /* b14.vhd:427:15  */
  assign n777_o = n37_o == 2'b01;
  /* b14.vhd:430:39  */
  assign n778_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:430:39  */
  assign n779_o = n778_o + n4_reg1;
  assign n780_o = n779_o[19:0];
  /* b14.vhd:430:15  */
  assign n783_o = n37_o == 2'b10;
  /* b14.vhd:433:39  */
  assign n784_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:433:39  */
  assign n785_o = n784_o + n4_reg2;
  assign n786_o = n785_o[19:0];
  /* b14.vhd:433:15  */
  assign n789_o = n37_o == 2'b11;
  assign n790_o = {n789_o, n783_o, n777_o, n775_o};
  /* b14.vhd:425:15  */
  always @*
    case (n790_o)
      4'b1000: n792_o = n786_o;
      4'b0100: n792_o = n780_o;
      4'b0010: n792_o = n51_o;
      4'b0001: n792_o = n1188_q;
      default: n792_o = 20'bX;
    endcase
  /* b14.vhd:425:15  */
  always @*
    case (n790_o)
      4'b1000: n798_o = 1'b1;
      4'b0100: n798_o = 1'b1;
      4'b0010: n798_o = 1'b1;
      4'b0001: n798_o = 1'b0;
      default: n798_o = 1'bX;
    endcase
  /* b14.vhd:425:15  */
  always @*
    case (n790_o)
      4'b1000: n800_o = datai;
      4'b0100: n800_o = datai;
      4'b0010: n800_o = datai;
      4'b0001: n800_o = n773_o;
      default: n800_o = 32'bX;
    endcase
  /* b14.vhd:438:36  */
  assign n801_o = n71_o + n800_o;
  assign n802_o = n801_o[29:0];
  /* b14.vhd:438:41  */
  assign n803_o = {2'b0, n802_o};  //  uext
  /* b14.vhd:438:15  */
  assign n805_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:439:36  */
  assign n806_o = n71_o + n800_o;
  assign n807_o = n806_o[29:0];
  /* b14.vhd:439:41  */
  assign n808_o = {2'b0, n807_o};  //  uext
  /* b14.vhd:439:15  */
  assign n810_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:440:36  */
  assign n811_o = n71_o + n800_o;
  assign n812_o = n811_o[29:0];
  /* b14.vhd:440:41  */
  assign n813_o = {2'b0, n812_o};  //  uext
  /* b14.vhd:440:15  */
  assign n815_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:441:36  */
  assign n816_o = n71_o + n800_o;
  assign n817_o = n816_o[29:0];
  /* b14.vhd:441:41  */
  assign n818_o = {2'b0, n817_o};  //  uext
  /* b14.vhd:441:15  */
  assign n820_o = n275_o == 32'b00000000000000000000000000000011;
  assign n821_o = {n820_o, n815_o, n810_o, n805_o};
  /* b14.vhd:437:15  */
  always @*
    case (n821_o)
      4'b1000: n822_o = n4_reg0;
      4'b0100: n822_o = n4_reg0;
      4'b0010: n822_o = n4_reg0;
      4'b0001: n822_o = n803_o;
      default: n822_o = n4_reg0;
    endcase
  /* b14.vhd:437:15  */
  always @*
    case (n821_o)
      4'b1000: n823_o = n4_reg1;
      4'b0100: n823_o = n4_reg1;
      4'b0010: n823_o = n808_o;
      4'b0001: n823_o = n4_reg1;
      default: n823_o = n4_reg1;
    endcase
  /* b14.vhd:437:15  */
  always @*
    case (n821_o)
      4'b1000: n824_o = n4_reg2;
      4'b0100: n824_o = n813_o;
      4'b0010: n824_o = n4_reg2;
      4'b0001: n824_o = n4_reg2;
      default: n824_o = n4_reg2;
    endcase
  /* b14.vhd:437:15  */
  always @*
    case (n821_o)
      4'b1000: n825_o = n818_o;
      4'b0100: n825_o = n56_o;
      4'b0010: n825_o = n56_o;
      4'b0001: n825_o = n56_o;
      default: n825_o = n56_o;
    endcase
  /* b14.vhd:424:13  */
  assign n827_o = n45_o == 4'b1010;
  /* b14.vhd:446:25  */
  assign n828_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:446:15  */
  assign n830_o = n37_o == 2'b00;
  /* b14.vhd:447:15  */
  assign n832_o = n37_o == 2'b01;
  /* b14.vhd:450:39  */
  assign n833_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:450:39  */
  assign n834_o = n833_o + n4_reg1;
  assign n835_o = n834_o[19:0];
  /* b14.vhd:450:15  */
  assign n838_o = n37_o == 2'b10;
  /* b14.vhd:453:39  */
  assign n839_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:453:39  */
  assign n840_o = n839_o + n4_reg2;
  assign n841_o = n840_o[19:0];
  /* b14.vhd:453:15  */
  assign n844_o = n37_o == 2'b11;
  assign n845_o = {n844_o, n838_o, n832_o, n830_o};
  /* b14.vhd:445:15  */
  always @*
    case (n845_o)
      4'b1000: n847_o = n841_o;
      4'b0100: n847_o = n835_o;
      4'b0010: n847_o = n51_o;
      4'b0001: n847_o = n1188_q;
      default: n847_o = 20'bX;
    endcase
  /* b14.vhd:445:15  */
  always @*
    case (n845_o)
      4'b1000: n853_o = 1'b1;
      4'b0100: n853_o = 1'b1;
      4'b0010: n853_o = 1'b1;
      4'b0001: n853_o = 1'b0;
      default: n853_o = 1'bX;
    endcase
  /* b14.vhd:445:15  */
  always @*
    case (n845_o)
      4'b1000: n855_o = datai;
      4'b0100: n855_o = datai;
      4'b0010: n855_o = datai;
      4'b0001: n855_o = n828_o;
      default: n855_o = 32'bX;
    endcase
  /* b14.vhd:458:36  */
  assign n856_o = n71_o - n855_o;
  assign n857_o = n856_o[29:0];
  /* b14.vhd:458:41  */
  assign n858_o = {2'b0, n857_o};  //  uext
  /* b14.vhd:458:15  */
  assign n860_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:459:36  */
  assign n861_o = n71_o - n855_o;
  assign n862_o = n861_o[29:0];
  /* b14.vhd:459:41  */
  assign n863_o = {2'b0, n862_o};  //  uext
  /* b14.vhd:459:15  */
  assign n865_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:460:36  */
  assign n866_o = n71_o - n855_o;
  assign n867_o = n866_o[29:0];
  /* b14.vhd:460:41  */
  assign n868_o = {2'b0, n867_o};  //  uext
  /* b14.vhd:460:15  */
  assign n870_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:461:36  */
  assign n871_o = n71_o - n855_o;
  assign n872_o = n871_o[29:0];
  /* b14.vhd:461:41  */
  assign n873_o = {2'b0, n872_o};  //  uext
  /* b14.vhd:461:15  */
  assign n875_o = n275_o == 32'b00000000000000000000000000000011;
  assign n876_o = {n875_o, n870_o, n865_o, n860_o};
  /* b14.vhd:457:15  */
  always @*
    case (n876_o)
      4'b1000: n877_o = n4_reg0;
      4'b0100: n877_o = n4_reg0;
      4'b0010: n877_o = n4_reg0;
      4'b0001: n877_o = n858_o;
      default: n877_o = n4_reg0;
    endcase
  /* b14.vhd:457:15  */
  always @*
    case (n876_o)
      4'b1000: n878_o = n4_reg1;
      4'b0100: n878_o = n4_reg1;
      4'b0010: n878_o = n863_o;
      4'b0001: n878_o = n4_reg1;
      default: n878_o = n4_reg1;
    endcase
  /* b14.vhd:457:15  */
  always @*
    case (n876_o)
      4'b1000: n879_o = n4_reg2;
      4'b0100: n879_o = n868_o;
      4'b0010: n879_o = n4_reg2;
      4'b0001: n879_o = n4_reg2;
      default: n879_o = n4_reg2;
    endcase
  /* b14.vhd:457:15  */
  always @*
    case (n876_o)
      4'b1000: n880_o = n873_o;
      4'b0100: n880_o = n56_o;
      4'b0010: n880_o = n56_o;
      4'b0001: n880_o = n56_o;
      default: n880_o = n56_o;
    endcase
  /* b14.vhd:444:13  */
  assign n882_o = n45_o == 4'b1011;
  /* b14.vhd:466:32  */
  assign n884_o = n71_o / 32'b00000000000000000000000000000010; // sdiv
  /* b14.vhd:466:15  */
  assign n886_o = n37_o == 2'b00;
  /* b14.vhd:467:32  */
  assign n888_o = n71_o / 32'b00000000000000000000000000000010; // sdiv
  assign n889_o = n888_o[28:0];
  /* b14.vhd:469:26  */
  assign n890_o = {3'b0, n889_o};  //  uext
  /* b14.vhd:468:17  */
  assign n891_o = n4_b ? n890_o : n888_o;
  /* b14.vhd:467:15  */
  assign n893_o = n37_o == 2'b01;
  assign n894_o = n71_o[28:0];
  /* b14.vhd:471:33  */
  assign n895_o = {3'b0, n894_o};  //  uext
  /* b14.vhd:471:44  */
  assign n897_o = n895_o * 32'b00000000000000000000000000000010; // smul
  /* b14.vhd:471:15  */
  assign n899_o = n37_o == 2'b10;
  assign n900_o = n71_o[28:0];
  /* b14.vhd:472:33  */
  assign n901_o = {3'b0, n900_o};  //  uext
  /* b14.vhd:472:44  */
  assign n903_o = n901_o * 32'b00000000000000000000000000000010; // smul
  /* b14.vhd:473:22  */
  assign n905_o = $signed(n903_o) > $signed(32'b00111111111111111111111111111111);
  /* b14.vhd:473:17  */
  assign n908_o = n905_o ? 1'b1 : 1'b0;
  /* b14.vhd:472:15  */
  assign n910_o = n37_o == 2'b11;
  assign n911_o = {n910_o, n899_o, n893_o, n886_o};
  /* b14.vhd:465:15  */
  always @*
    case (n911_o)
      4'b1000: n912_o = n908_o;
      4'b0100: n912_o = n4_b;
      4'b0010: n912_o = n4_b;
      4'b0001: n912_o = n4_b;
      default: n912_o = n4_b;
    endcase
  /* b14.vhd:465:15  */
  always @*
    case (n911_o)
      4'b1000: n913_o = n903_o;
      4'b0100: n913_o = n897_o;
      4'b0010: n913_o = n891_o;
      4'b0001: n913_o = n884_o;
      default: n913_o = n4_t;
    endcase
  /* b14.vhd:481:15  */
  assign n915_o = n275_o == 32'b00000000000000000000000000000000;
  /* b14.vhd:482:15  */
  assign n917_o = n275_o == 32'b00000000000000000000000000000001;
  /* b14.vhd:483:15  */
  assign n919_o = n275_o == 32'b00000000000000000000000000000010;
  /* b14.vhd:484:15  */
  assign n921_o = n275_o == 32'b00000000000000000000000000000011;
  assign n922_o = {n921_o, n919_o, n917_o, n915_o};
  /* b14.vhd:480:15  */
  always @*
    case (n922_o)
      4'b1000: n923_o = n4_reg0;
      4'b0100: n923_o = n4_reg0;
      4'b0010: n923_o = n4_reg0;
      4'b0001: n923_o = n913_o;
      default: n923_o = n4_reg0;
    endcase
  /* b14.vhd:480:15  */
  always @*
    case (n922_o)
      4'b1000: n924_o = n4_reg1;
      4'b0100: n924_o = n4_reg1;
      4'b0010: n924_o = n913_o;
      4'b0001: n924_o = n4_reg1;
      default: n924_o = n4_reg1;
    endcase
  /* b14.vhd:480:15  */
  always @*
    case (n922_o)
      4'b1000: n925_o = n4_reg2;
      4'b0100: n925_o = n913_o;
      4'b0010: n925_o = n4_reg2;
      4'b0001: n925_o = n4_reg2;
      default: n925_o = n4_reg2;
    endcase
  /* b14.vhd:480:15  */
  always @*
    case (n922_o)
      4'b1000: n926_o = n913_o;
      4'b0100: n926_o = n56_o;
      4'b0010: n926_o = n56_o;
      4'b0001: n926_o = n56_o;
      default: n926_o = n56_o;
    endcase
  /* b14.vhd:464:13  */
  assign n928_o = n45_o == 4'b1100;
  /* b14.vhd:487:13  */
  assign n930_o = n45_o == 4'b1101;
  /* b14.vhd:487:21  */
  assign n932_o = n45_o == 4'b1110;
  /* b14.vhd:487:21  */
  assign n933_o = n930_o | n932_o;
  /* b14.vhd:487:26  */
  assign n935_o = n45_o == 4'b1111;
  /* b14.vhd:487:26  */
  assign n936_o = n933_o | n935_o;
  assign n937_o = {n936_o, n928_o, n882_o, n827_o, n772_o, n717_o, n662_o, n607_o, n552_o, n497_o, n442_o, n399_o, n356_o, n326_o};
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n939_o = n1188_q;
      14'b01000000000000: n939_o = n1188_q;
      14'b00100000000000: n939_o = n847_o;
      14'b00010000000000: n939_o = n792_o;
      14'b00001000000000: n939_o = n737_o;
      14'b00000100000000: n939_o = n682_o;
      14'b00000010000000: n939_o = n627_o;
      14'b00000001000000: n939_o = n572_o;
      14'b00000000100000: n939_o = n517_o;
      14'b00000000010000: n939_o = n462_o;
      14'b00000000001000: n939_o = n419_o;
      14'b00000000000100: n939_o = n376_o;
      14'b00000000000010: n939_o = n346_o;
      14'b00000000000001: n939_o = n295_o;
      default: n939_o = 20'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n942_o = 1'b0;
      14'b01000000000000: n942_o = 1'b0;
      14'b00100000000000: n942_o = n853_o;
      14'b00010000000000: n942_o = n798_o;
      14'b00001000000000: n942_o = n743_o;
      14'b00000100000000: n942_o = n688_o;
      14'b00000010000000: n942_o = n633_o;
      14'b00000001000000: n942_o = n578_o;
      14'b00000000100000: n942_o = n523_o;
      14'b00000000010000: n942_o = n468_o;
      14'b00000000001000: n942_o = n425_o;
      14'b00000000000100: n942_o = n382_o;
      14'b00000000000010: n942_o = n352_o;
      14'b00000000000001: n942_o = n301_o;
      default: n942_o = 1'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n944_o = n4_reg0;
      14'b01000000000000: n944_o = n923_o;
      14'b00100000000000: n944_o = n877_o;
      14'b00010000000000: n944_o = n822_o;
      14'b00001000000000: n944_o = n767_o;
      14'b00000100000000: n944_o = n712_o;
      14'b00000010000000: n944_o = n657_o;
      14'b00000001000000: n944_o = n602_o;
      14'b00000000100000: n944_o = n547_o;
      14'b00000000010000: n944_o = n492_o;
      14'b00000000001000: n944_o = n437_o;
      14'b00000000000100: n944_o = n394_o;
      14'b00000000000010: n944_o = n4_reg0;
      14'b00000000000001: n944_o = n321_o;
      default: n944_o = 32'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n946_o = n4_reg1;
      14'b01000000000000: n946_o = n924_o;
      14'b00100000000000: n946_o = n878_o;
      14'b00010000000000: n946_o = n823_o;
      14'b00001000000000: n946_o = n768_o;
      14'b00000100000000: n946_o = n713_o;
      14'b00000010000000: n946_o = n658_o;
      14'b00000001000000: n946_o = n603_o;
      14'b00000000100000: n946_o = n548_o;
      14'b00000000010000: n946_o = n493_o;
      14'b00000000001000: n946_o = n438_o;
      14'b00000000000100: n946_o = n395_o;
      14'b00000000000010: n946_o = n4_reg1;
      14'b00000000000001: n946_o = n322_o;
      default: n946_o = 32'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n948_o = n4_reg2;
      14'b01000000000000: n948_o = n925_o;
      14'b00100000000000: n948_o = n879_o;
      14'b00010000000000: n948_o = n824_o;
      14'b00001000000000: n948_o = n769_o;
      14'b00000100000000: n948_o = n714_o;
      14'b00000010000000: n948_o = n659_o;
      14'b00000001000000: n948_o = n604_o;
      14'b00000000100000: n948_o = n549_o;
      14'b00000000010000: n948_o = n494_o;
      14'b00000000001000: n948_o = n439_o;
      14'b00000000000100: n948_o = n396_o;
      14'b00000000000010: n948_o = n56_o;
      14'b00000000000001: n948_o = n323_o;
      default: n948_o = 32'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n950_o = n56_o;
      14'b01000000000000: n950_o = n926_o;
      14'b00100000000000: n950_o = n880_o;
      14'b00010000000000: n950_o = n825_o;
      14'b00001000000000: n950_o = n770_o;
      14'b00000100000000: n950_o = n715_o;
      14'b00000010000000: n950_o = n660_o;
      14'b00000001000000: n950_o = n605_o;
      14'b00000000100000: n950_o = n550_o;
      14'b00000000010000: n950_o = n495_o;
      14'b00000000001000: n950_o = n440_o;
      14'b00000000000100: n950_o = n397_o;
      14'b00000000000010: n950_o = n354_o;
      14'b00000000000001: n950_o = n324_o;
      default: n950_o = 32'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n952_o = n4_b;
      14'b01000000000000: n952_o = n912_o;
      14'b00100000000000: n952_o = n4_b;
      14'b00010000000000: n952_o = n4_b;
      14'b00001000000000: n952_o = n4_b;
      14'b00000100000000: n952_o = n4_b;
      14'b00000010000000: n952_o = n4_b;
      14'b00000001000000: n952_o = n4_b;
      14'b00000000100000: n952_o = n4_b;
      14'b00000000010000: n952_o = n4_b;
      14'b00000000001000: n952_o = n4_b;
      14'b00000000000100: n952_o = n4_b;
      14'b00000000000010: n952_o = n4_b;
      14'b00000000000001: n952_o = n4_b;
      default: n952_o = 1'bX;
    endcase
  /* b14.vhd:227:13  */
  always @*
    case (n937_o)
      14'b10000000000000: n957_o = n4_t;
      14'b01000000000000: n957_o = n913_o;
      14'b00100000000000: n957_o = n4_t;
      14'b00010000000000: n957_o = n4_t;
      14'b00001000000000: n957_o = n4_t;
      14'b00000100000000: n957_o = n4_t;
      14'b00000010000000: n957_o = n4_t;
      14'b00000001000000: n957_o = n4_t;
      14'b00000000100000: n957_o = n4_t;
      14'b00000000010000: n957_o = n4_t;
      14'b00000000001000: n957_o = n4_t;
      14'b00000000000100: n957_o = n4_t;
      14'b00000000000010: n957_o = n4_t;
      14'b00000000000001: n957_o = 32'b00000000000000000000000000000000;
      default: n957_o = 32'bX;
    endcase
  /* b14.vhd:489:20  */
  assign n958_o = {29'b0, n41_o};  //  uext
  /* b14.vhd:489:20  */
  assign n960_o = n958_o == 32'b00000000000000000000000000000111;
  /* b14.vhd:491:23  */
  assign n961_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:491:13  */
  assign n963_o = n37_o == 2'b00;
  /* b14.vhd:492:23  */
  assign n964_o = {12'b0, n51_o};  //  uext
  /* b14.vhd:492:13  */
  assign n966_o = n37_o == 2'b01;
  assign n967_o = n4_reg1[19:0];
  /* b14.vhd:493:34  */
  assign n968_o = {12'b0, n967_o};  //  uext
  /* b14.vhd:493:53  */
  assign n969_o = {12'b0, n51_o};  //  uext
  assign n970_o = n969_o[19:0];
  /* b14.vhd:493:53  */
  assign n971_o = {12'b0, n970_o};  //  uext
  /* b14.vhd:493:45  */
  assign n972_o = n968_o + n971_o;
  /* b14.vhd:493:13  */
  assign n974_o = n37_o == 2'b10;
  assign n975_o = n4_reg2[19:0];
  /* b14.vhd:494:34  */
  assign n976_o = {12'b0, n975_o};  //  uext
  /* b14.vhd:494:53  */
  assign n977_o = {12'b0, n51_o};  //  uext
  assign n978_o = n977_o[19:0];
  /* b14.vhd:494:53  */
  assign n979_o = {12'b0, n978_o};  //  uext
  /* b14.vhd:494:45  */
  assign n980_o = n976_o + n979_o;
  /* b14.vhd:494:13  */
  assign n982_o = n37_o == 2'b11;
  assign n983_o = {n982_o, n974_o, n966_o, n963_o};
  /* b14.vhd:490:13  */
  always @*
    case (n983_o)
      4'b1000: n985_o = n980_o;
      4'b0100: n985_o = n972_o;
      4'b0010: n985_o = n964_o;
      4'b0001: n985_o = n961_o;
      default: n985_o = 32'bX;
    endcase
  assign n986_o = n985_o[0];
  /* b14.vhd:497:23  */
  assign n987_o = {31'b0, n986_o};  //  uext
  /* b14.vhd:497:28  */
  assign n989_o = n987_o * 32'b00000000000000000000000000010100; // smul
  /* b14.vhd:497:21  */
  assign n990_o = n989_o[19:0];  // trunc
  /* b14.vhd:489:11  */
  assign n991_o = n960_o ? n990_o : n1188_q;
  /* b14.vhd:489:11  */
  assign n992_o = n960_o ? n71_o : n1189_q;
  /* b14.vhd:489:11  */
  assign n995_o = n960_o ? 1'b1 : 1'b0;
  /* b14.vhd:212:13  */
  assign n997_o = n242_o ? n939_o : n991_o;
  /* b14.vhd:212:13  */
  assign n998_o = n242_o ? n1189_q : n992_o;
  /* b14.vhd:212:13  */
  assign n1000_o = n242_o ? n942_o : 1'b0;
  /* b14.vhd:212:13  */
  assign n1002_o = n242_o ? 1'b0 : n995_o;
  /* b14.vhd:212:13  */
  assign n1003_o = n242_o ? n944_o : n4_reg0;
  /* b14.vhd:212:13  */
  assign n1004_o = n242_o ? n946_o : n4_reg1;
  /* b14.vhd:212:13  */
  assign n1005_o = n242_o ? n948_o : n4_reg2;
  /* b14.vhd:212:13  */
  assign n1006_o = n242_o ? n950_o : n56_o;
  /* b14.vhd:212:13  */
  assign n1007_o = n242_o ? n952_o : n4_b;
  /* b14.vhd:212:13  */
  assign n1009_o = n242_o ? n957_o : n4_t;
  /* b14.vhd:212:13  */
  assign n1010_o = n242_o ? n275_o : n4_d;
  /* b14.vhd:211:9  */
  assign n1012_o = n49_o == 1'b0;
  assign n1013_o = {n1012_o, n238_o};
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1015_o = n997_o;
      2'b01: n1015_o = n91_o;
      default: n1015_o = 20'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1017_o = n998_o;
      2'b01: n1017_o = n1189_q;
      default: n1017_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1019_o = n1000_o;
      2'b01: n1019_o = n97_o;
      default: n1019_o = 1'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1022_o = n1002_o;
      2'b01: n1022_o = 1'b0;
      default: n1022_o = 1'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1024_o = n1003_o;
      2'b01: n1024_o = n4_reg0;
      default: n1024_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1026_o = n1004_o;
      2'b01: n1026_o = n4_reg1;
      default: n1026_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1028_o = n1005_o;
      2'b01: n1028_o = n4_reg2;
      default: n1028_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1030_o = n1006_o;
      2'b01: n1030_o = n56_o;
      default: n1030_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1032_o = n1007_o;
      2'b01: n1032_o = n234_o;
      default: n1032_o = 1'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1038_o = n1009_o;
      2'b01: n1038_o = n4_t;
      default: n1038_o = 32'bX;
    endcase
  /* b14.vhd:103:9  */
  always @*
    case (n1013_o)
      2'b10: n1040_o = n1010_o;
      2'b01: n1040_o = n4_d;
      default: n1040_o = 32'bX;
    endcase
  /* b14.vhd:82:7  */
  assign n1042_o = n4_state == 1'b1;
  assign n1043_o = {n1042_o, n30_o};
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1045_o = n1015_o;
      2'b01: n1045_o = n27_o;
      default: n1045_o = 20'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1047_o = n1017_o;
      2'b01: n1047_o = n1189_q;
      default: n1047_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1050_o = n1019_o;
      2'b01: n1050_o = 1'b1;
      default: n1050_o = 1'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1054_o = n1022_o;
      2'b01: n1054_o = 1'b0;
      default: n1054_o = 1'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1057_o = n1024_o;
      2'b01: n1057_o = n4_reg0;
      default: n1057_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1059_o = n1026_o;
      2'b01: n1059_o = n4_reg1;
      default: n1059_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1061_o = n1028_o;
      2'b01: n1061_o = n4_reg2;
      default: n1061_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1063_o = n1030_o;
      2'b01: n1063_o = n4_reg3;
      default: n1063_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1065_o = n1032_o;
      2'b01: n1065_o = n4_b;
      default: n1065_o = 1'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1081_o = n34_o;
      2'b01: n1081_o = datai;
      default: n1081_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1085_o = 1'b0;
      2'b01: n1085_o = 1'b1;
      default: n1085_o = 1'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1091_o = n1038_o;
      2'b01: n1091_o = n4_t;
      default: n1091_o = 32'bX;
    endcase
  /* b14.vhd:74:7  */
  always @*
    case (n1043_o)
      2'b10: n1093_o = n1040_o;
      2'b01: n1093_o = n4_d;
      default: n1093_o = 32'bX;
    endcase
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1167_q <= 32'b00000000000000000000000000000000;
    else
      n1167_q <= n1057_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1168_q <= 32'b00000000000000000000000000000000;
    else
      n1168_q <= n1059_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1169_q <= 32'b00000000000000000000000000000000;
    else
      n1169_q <= n1061_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1170_q <= 32'b00000000000000000000000000000000;
    else
      n1170_q <= n1063_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1171_q <= 1'b0;
    else
      n1171_q <= n1065_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1179_q <= 32'b00000000000000000000000000000000;
    else
      n1179_q <= n1081_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1180_q <= 1'b0;
    else
      n1180_q <= n1085_o;
  /* b14.vhd:15:1  */
  assign n1183_o = ~reset;
  /* b14.vhd:71:2  */
  assign n1184_o = n1183_o ? n1091_o : n4_t;
  /* b14.vhd:71:2  */
  always @(posedge clock)
    n1185_q <= n1184_o;
  initial
    n1185_q = 32'b10000000000000000000000000000000;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1186_q <= 32'b00000000000000000000000000000000;
    else
      n1186_q <= n1093_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1188_q <= 20'b00000000000000000000;
    else
      n1188_q <= n1045_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1189_q <= 32'b00000000000000000000000000000000;
    else
      n1189_q <= n1047_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1190_q <= 1'b0;
    else
      n1190_q <= n1050_o;
  /* b14.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1191_q <= 1'b0;
    else
      n1191_q <= n1054_o;
endmodule

