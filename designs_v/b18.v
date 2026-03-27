

module b15
  (input  [31:0] datai,
   input  clock,
   input  na_n,
   input  bs16_n,
   input  ready_n,
   input  hold,
   input  reset,
   output [3:0] be_n,
   output [29:0] address,
   output w_r_n,
   output d_c_n,
   output m_io_n,
   output ads_n,
   output [31:0] datao);
  wire statebs16;
  wire requestpending;
  wire readrequest;
  wire memoryfetch;
  wire codefetch;
  wire [3:0] byteenable;
  wire [31:0] datawidth;
  wire [2:0] state;
  wire [31:0] eax;
  wire [31:0] ebx;
  wire [31:0] reip;
  wire n1525_o;
  wire [2:0] n1528_o;
  wire [2:0] n1530_o;
  wire n1532_o;
  wire [31:0] n1534_o;
  wire [29:0] n1535_o;
  wire n1539_o;
  wire n1542_o;
  wire n1544_o;
  wire n1545_o;
  wire n1546_o;
  wire n1547_o;
  wire n1548_o;
  wire n1549_o;
  wire n1550_o;
  wire n1551_o;
  wire n1552_o;
  wire n1553_o;
  wire n1554_o;
  wire n1555_o;
  wire n1556_o;
  wire n1557_o;
  wire n1558_o;
  wire n1559_o;
  wire n1560_o;
  wire n1561_o;
  wire n1562_o;
  wire n1563_o;
  wire n1564_o;
  wire [2:0] n1567_o;
  wire [2:0] n1569_o;
  wire [2:0] n1571_o;
  wire [2:0] n1573_o;
  wire [2:0] n1574_o;
  wire [2:0] n1576_o;
  wire n1577_o;
  wire [31:0] n1580_o;
  wire n1582_o;
  wire n1583_o;
  wire n1584_o;
  wire n1585_o;
  wire n1586_o;
  wire n1587_o;
  wire n1588_o;
  wire n1589_o;
  wire n1590_o;
  wire [2:0] n1593_o;
  wire [2:0] n1595_o;
  wire [2:0] n1597_o;
  wire n1598_o;
  wire [31:0] n1601_o;
  wire n1603_o;
  wire n1604_o;
  wire n1605_o;
  wire n1606_o;
  wire n1607_o;
  wire n1608_o;
  wire [2:0] n1611_o;
  wire [2:0] n1613_o;
  wire n1615_o;
  wire [31:0] n1617_o;
  wire [29:0] n1618_o;
  wire n1622_o;
  wire n1625_o;
  wire n1626_o;
  wire [2:0] n1629_o;
  wire n1631_o;
  wire n1632_o;
  wire n1633_o;
  wire n1634_o;
  wire n1635_o;
  wire n1636_o;
  wire n1637_o;
  wire n1638_o;
  wire n1639_o;
  wire n1640_o;
  wire n1641_o;
  wire n1642_o;
  wire n1643_o;
  wire n1644_o;
  wire n1645_o;
  wire [2:0] n1648_o;
  wire [2:0] n1650_o;
  wire [2:0] n1652_o;
  wire [2:0] n1654_o;
  wire n1656_o;
  wire [7:0] n1657_o;
  reg [3:0] n1659_o;
  reg [29:0] n1661_o;
  reg n1663_o;
  reg n1666_o;
  reg n1668_o;
  reg n1675_o;
  reg n1681_o;
  reg [31:0] n1684_o;
  reg [2:0] n1688_o;
  reg [127:0] p1_instqueue;
  reg [4:0] p1_instqueuerd_addr;
  reg [4:0] p1_instqueuewr_addr;
  reg [31:0] p1_instaddrpointer;
  reg [31:0] p1_phyaddrpointer;
  reg p1_more;
  reg p1_flush;
  reg [15:0] p1_lword;
  reg [14:0] p1_uword;
  reg [3:0] p1_state2;
  wire n1735_o;
  wire n1736_o;
  wire [3:0] n1739_o;
  wire n1741_o;
  wire [3:0] n1742_o;
  wire [7:0] n1744_o;
  wire [31:0] n1747_o;
  wire [31:0] n1749_o;
  wire [3:0] n1750_o;
  wire [4:0] n1752_o;
  wire [7:0] n1754_o;
  wire [31:0] n1757_o;
  wire [31:0] n1759_o;
  wire [3:0] n1760_o;
  wire [4:0] n1762_o;
  wire [31:0] n1765_o;
  wire [7:0] n1766_o;
  wire [31:0] n1769_o;
  wire [31:0] n1771_o;
  wire [3:0] n1772_o;
  wire [4:0] n1774_o;
  wire [31:0] n1777_o;
  wire [7:0] n1778_o;
  wire [31:0] n1781_o;
  wire [31:0] n1783_o;
  wire [3:0] n1784_o;
  wire [4:0] n1786_o;
  wire [31:0] n1788_o;
  wire [31:0] n1790_o;
  wire n1792_o;
  wire [31:0] n1793_o;
  wire [31:0] n1794_o;
  wire [31:0] n1795_o;
  wire [127:0] n1796_o;
  wire [4:0] n1797_o;
  wire [31:0] n1798_o;
  wire [3:0] n1801_o;
  wire n1803_o;
  wire n1804_o;
  wire [3:0] n1807_o;
  wire n1809_o;
  wire [3:0] n1810_o;
  wire [7:0] n1812_o;
  wire [31:0] n1815_o;
  wire [31:0] n1817_o;
  wire [3:0] n1818_o;
  wire [4:0] n1820_o;
  wire [7:0] n1822_o;
  wire [31:0] n1825_o;
  wire [31:0] n1827_o;
  wire [3:0] n1828_o;
  wire [4:0] n1830_o;
  wire [31:0] n1832_o;
  wire n1834_o;
  wire [3:0] n1835_o;
  wire [31:0] n1839_o;
  wire [31:0] n1840_o;
  wire [31:0] n1842_o;
  wire [3:0] n1843_o;
  wire [4:0] n1845_o;
  wire n1847_o;
  wire [31:0] n1849_o;
  wire [31:0] n1850_o;
  wire [31:0] n1852_o;
  wire [3:0] n1853_o;
  wire [4:0] n1855_o;
  wire n1857_o;
  wire [31:0] n1858_o;
  wire [31:0] n1859_o;
  wire [31:0] n1860_o;
  wire n1862_o;
  wire [31:0] n1863_o;
  wire [31:0] n1865_o;
  wire [3:0] n1866_o;
  wire [31:0] n1870_o;
  wire n1872_o;
  wire [31:0] n1874_o;
  wire [31:0] n1875_o;
  wire [31:0] n1877_o;
  wire [3:0] n1878_o;
  wire [31:0] n1882_o;
  wire [31:0] n1884_o;
  wire [31:0] n1885_o;
  wire [31:0] n1887_o;
  wire [31:0] n1888_o;
  wire [31:0] n1890_o;
  wire [3:0] n1891_o;
  wire [31:0] n1895_o;
  wire [31:0] n1896_o;
  wire [31:0] n1897_o;
  wire [31:0] n1898_o;
  wire [31:0] n1899_o;
  wire [31:0] n1900_o;
  wire n1903_o;
  wire n1906_o;
  wire n1908_o;
  wire [31:0] n1909_o;
  wire [31:0] n1910_o;
  wire [31:0] n1911_o;
  wire n1913_o;
  wire [31:0] n1915_o;
  wire [31:0] n1916_o;
  wire [31:0] n1918_o;
  wire [3:0] n1919_o;
  wire [31:0] n1923_o;
  wire [31:0] n1924_o;
  wire [31:0] n1925_o;
  wire [31:0] n1926_o;
  wire n1929_o;
  wire n1932_o;
  wire n1934_o;
  wire [31:0] n1936_o;
  wire [31:0] n1937_o;
  wire [31:0] n1939_o;
  wire [3:0] n1940_o;
  wire [4:0] n1942_o;
  wire n1944_o;
  wire [31:0] n1946_o;
  wire [31:0] n1947_o;
  wire [31:0] n1949_o;
  wire [3:0] n1950_o;
  wire [4:0] n1952_o;
  wire n1954_o;
  wire [31:0] n1955_o;
  wire [31:0] n1956_o;
  wire [31:0] n1957_o;
  wire n1959_o;
  wire [31:0] n1960_o;
  wire [31:0] n1962_o;
  wire [3:0] n1963_o;
  wire [31:0] n1967_o;
  wire [31:0] n1969_o;
  wire [31:0] n1970_o;
  wire [31:0] n1972_o;
  wire [3:0] n1973_o;
  wire [31:0] n1977_o;
  wire [31:0] n1979_o;
  wire [31:0] n1980_o;
  wire [31:0] n1981_o;
  wire [31:0] n1983_o;
  wire [3:0] n1984_o;
  wire [31:0] n1988_o;
  wire [31:0] n1990_o;
  wire [31:0] n1991_o;
  wire [31:0] n1992_o;
  wire [31:0] n1994_o;
  wire [3:0] n1995_o;
  wire [31:0] n1999_o;
  wire [31:0] n2000_o;
  wire [31:0] n2002_o;
  wire [31:0] n2003_o;
  wire [31:0] n2005_o;
  wire [3:0] n2006_o;
  wire [4:0] n2008_o;
  wire [31:0] n2009_o;
  wire [4:0] n2010_o;
  wire [31:0] n2011_o;
  wire n2014_o;
  wire n2016_o;
  wire [31:0] n2017_o;
  wire [31:0] n2018_o;
  wire [31:0] n2019_o;
  wire n2021_o;
  wire [31:0] n2022_o;
  wire [31:0] n2024_o;
  wire [3:0] n2025_o;
  wire [31:0] n2029_o;
  wire [31:0] n2031_o;
  wire [31:0] n2032_o;
  wire [31:0] n2034_o;
  wire [3:0] n2035_o;
  wire [31:0] n2039_o;
  wire [31:0] n2041_o;
  wire [31:0] n2042_o;
  wire [31:0] n2043_o;
  wire [31:0] n2045_o;
  wire [3:0] n2046_o;
  wire [31:0] n2050_o;
  wire [31:0] n2052_o;
  wire [31:0] n2053_o;
  localparam [31:0] n2058_o = 32'b00000000000000000000000000000000;
  wire [3:0] n2059_o;
  wire [31:0] n2062_o;
  wire [31:0] n2063_o;
  wire [31:0] n2065_o;
  wire [31:0] n2066_o;
  wire [31:0] n2068_o;
  wire [3:0] n2069_o;
  wire [4:0] n2071_o;
  wire [31:0] n2072_o;
  wire [4:0] n2073_o;
  wire [31:0] n2074_o;
  wire n2077_o;
  wire n2079_o;
  wire [31:0] n2080_o;
  wire [31:0] n2081_o;
  wire [31:0] n2082_o;
  wire n2084_o;
  wire n2086_o;
  wire [31:0] n2087_o;
  wire [31:0] n2088_o;
  wire n2089_o;
  wire [14:0] n2090_o;
  wire [15:0] n2092_o;
  wire [31:0] n2095_o;
  wire n2096_o;
  wire [15:0] n2097_o;
  wire n2101_o;
  wire [15:0] n2103_o;
  wire n2105_o;
  wire [31:0] n2107_o;
  wire [15:0] n2108_o;
  wire n2109_o;
  wire [31:0] n2110_o;
  wire [31:0] n2112_o;
  wire [31:0] n2113_o;
  wire [31:0] n2114_o;
  wire [31:0] n2116_o;
  wire [31:0] n2117_o;
  wire [31:0] n2119_o;
  wire [3:0] n2120_o;
  wire [4:0] n2122_o;
  wire [31:0] n2123_o;
  wire [4:0] n2124_o;
  wire [31:0] n2125_o;
  wire n2127_o;
  wire n2129_o;
  wire n2131_o;
  wire n2133_o;
  wire [31:0] n2134_o;
  wire n2135_o;
  wire n2136_o;
  wire n2137_o;
  wire n2138_o;
  wire [15:0] n2139_o;
  wire [14:0] n2140_o;
  wire n2141_o;
  wire n2143_o;
  wire n2145_o;
  wire n2147_o;
  wire n2148_o;
  wire [31:0] n2149_o;
  wire n2150_o;
  wire n2151_o;
  wire n2153_o;
  wire n2155_o;
  wire n2156_o;
  wire n2157_o;
  wire n2159_o;
  wire [31:0] n2160_o;
  wire [31:0] n2161_o;
  wire [31:0] n2162_o;
  wire n2164_o;
  wire [15:0] n2167_o;
  wire [31:0] n2170_o;
  wire [14:0] n2171_o;
  wire [31:0] n2173_o;
  wire n2175_o;
  wire [31:0] n2176_o;
  wire n2178_o;
  wire n2179_o;
  wire [31:0] n2180_o;
  wire [31:0] n2182_o;
  wire [31:0] n2183_o;
  wire [31:0] n2184_o;
  wire n2185_o;
  wire n2186_o;
  wire [31:0] n2188_o;
  wire n2191_o;
  wire [31:0] n2193_o;
  wire [3:0] n2195_o;
  wire [31:0] n2197_o;
  wire [31:0] n2198_o;
  wire [31:0] n2200_o;
  wire [3:0] n2201_o;
  wire [4:0] n2203_o;
  wire n2205_o;
  wire n2206_o;
  wire [4:0] n2207_o;
  wire [31:0] n2208_o;
  wire n2210_o;
  wire n2212_o;
  wire n2213_o;
  wire [31:0] n2214_o;
  wire n2216_o;
  wire n2218_o;
  wire n2219_o;
  wire n2220_o;
  wire n2221_o;
  wire n2222_o;
  wire n2223_o;
  wire n2224_o;
  wire n2225_o;
  wire n2227_o;
  wire n2229_o;
  wire n2231_o;
  wire [31:0] n2232_o;
  wire n2233_o;
  wire n2234_o;
  wire n2236_o;
  wire n2238_o;
  wire [15:0] n2239_o;
  wire [14:0] n2240_o;
  wire n2241_o;
  wire n2243_o;
  wire [31:0] n2244_o;
  wire [31:0] n2245_o;
  wire [31:0] n2246_o;
  wire n2248_o;
  wire [31:0] n2249_o;
  wire [31:0] n2251_o;
  wire n2252_o;
  wire [31:0] n2254_o;
  wire [31:0] n2255_o;
  wire [31:0] n2257_o;
  wire [4:0] n2258_o;
  wire n2261_o;
  wire [31:0] n2263_o;
  wire [4:0] n2264_o;
  wire [31:0] n2265_o;
  wire n2267_o;
  wire n2269_o;
  wire n2270_o;
  wire n2272_o;
  wire n2274_o;
  wire n2276_o;
  wire n2277_o;
  wire [31:0] n2278_o;
  wire n2279_o;
  wire n2280_o;
  wire n2282_o;
  wire n2284_o;
  wire n2286_o;
  wire [31:0] n2287_o;
  wire [31:0] n2288_o;
  wire [31:0] n2289_o;
  wire n2291_o;
  wire [31:0] n2292_o;
  wire [31:0] n2294_o;
  wire [31:0] n2295_o;
  wire n2297_o;
  wire [31:0] n2298_o;
  wire n2300_o;
  wire n2301_o;
  wire [15:0] n2302_o;
  wire [31:0] n2303_o;
  wire n2304_o;
  wire [31:0] n2306_o;
  wire [31:0] n2307_o;
  wire [31:0] n2309_o;
  wire [3:0] n2310_o;
  wire [4:0] n2312_o;
  wire n2315_o;
  wire [4:0] n2316_o;
  wire [31:0] n2317_o;
  wire n2319_o;
  wire n2321_o;
  wire [31:0] n2322_o;
  wire n2324_o;
  wire n2326_o;
  wire n2327_o;
  wire n2328_o;
  wire n2329_o;
  wire n2331_o;
  wire n2332_o;
  wire n2334_o;
  wire n2336_o;
  wire n2338_o;
  wire [31:0] n2339_o;
  wire n2340_o;
  wire n2341_o;
  wire n2343_o;
  wire n2345_o;
  wire n2348_o;
  wire [31:0] n2350_o;
  wire [31:0] n2351_o;
  wire [31:0] n2353_o;
  wire [3:0] n2354_o;
  wire [4:0] n2356_o;
  wire n2358_o;
  wire [31:0] n2360_o;
  wire [31:0] n2361_o;
  wire [31:0] n2363_o;
  wire [3:0] n2364_o;
  wire [4:0] n2366_o;
  wire n2368_o;
  wire [31:0] n2370_o;
  wire [31:0] n2371_o;
  wire [31:0] n2373_o;
  wire [3:0] n2374_o;
  wire [4:0] n2376_o;
  wire n2378_o;
  wire [31:0] n2380_o;
  wire [31:0] n2381_o;
  wire [31:0] n2383_o;
  wire [3:0] n2384_o;
  wire [4:0] n2386_o;
  wire n2388_o;
  wire [31:0] n2390_o;
  wire [31:0] n2392_o;
  wire [31:0] n2393_o;
  wire [31:0] n2395_o;
  wire [3:0] n2396_o;
  wire [4:0] n2398_o;
  wire n2400_o;
  wire [31:0] n2402_o;
  wire [31:0] n2404_o;
  wire [31:0] n2405_o;
  wire [31:0] n2407_o;
  wire [3:0] n2408_o;
  wire [4:0] n2410_o;
  wire n2412_o;
  wire [31:0] n2414_o;
  wire [31:0] n2415_o;
  wire [31:0] n2417_o;
  wire [3:0] n2418_o;
  wire [4:0] n2420_o;
  wire [17:0] n2421_o;
  reg [31:0] n2422_o;
  reg n2423_o;
  reg n2424_o;
  reg n2425_o;
  reg n2426_o;
  reg [31:0] n2427_o;
  reg [31:0] n2428_o;
  reg [31:0] n2429_o;
  reg [4:0] n2430_o;
  reg [31:0] n2431_o;
  reg [31:0] n2432_o;
  reg n2446_o;
  reg n2460_o;
  reg [15:0] n2461_o;
  reg [14:0] n2462_o;
  reg [3:0] n2464_o;
  wire [31:0] n2465_o;
  wire [31:0] n2466_o;
  wire n2467_o;
  wire n2468_o;
  wire [31:0] n2469_o;
  wire [31:0] n2471_o;
  wire n2473_o;
  wire n2474_o;
  wire n2475_o;
  wire n2476_o;
  wire [3:0] n2478_o;
  wire n2480_o;
  wire [31:0] n2481_o;
  wire [31:0] n2483_o;
  wire [31:0] n2484_o;
  wire [31:0] n2485_o;
  wire n2486_o;
  wire n2488_o;
  wire [3:0] n2490_o;
  wire n2492_o;
  wire n2494_o;
  wire [31:0] n2495_o;
  wire [31:0] n2496_o;
  wire n2497_o;
  wire [31:0] n2498_o;
  wire n2500_o;
  wire [1:0] n2501_o;
  wire [31:0] n2502_o;
  wire [31:0] n2504_o;
  wire [3:0] n2505_o;
  wire [4:0] n2507_o;
  wire [4:0] n2509_o;
  wire [4:0] n2511_o;
  wire [4:0] n2513_o;
  wire [31:0] n2515_o;
  wire [31:0] n2517_o;
  wire n2519_o;
  wire [4:0] n2521_o;
  wire [3:0] n2524_o;
  wire n2526_o;
  wire [31:0] n2527_o;
  wire n2529_o;
  wire [3:0] n2530_o;
  wire [3:0] n2532_o;
  wire [31:0] n2536_o;
  wire [31:0] n2538_o;
  wire [3:0] n2539_o;
  wire [4:0] n2541_o;
  wire [31:0] n2542_o;
  wire [31:0] n2544_o;
  wire [3:0] n2545_o;
  wire [4:0] n2547_o;
  wire [127:0] n2548_o;
  wire [4:0] n2550_o;
  wire [4:0] n2551_o;
  wire [3:0] n2554_o;
  wire n2556_o;
  wire n2558_o;
  wire [9:0] n2559_o;
  reg [31:0] n2561_o;
  reg n2568_o;
  reg n2572_o;
  reg n2576_o;
  reg n2579_o;
  reg [31:0] n2581_o;
  reg [31:0] n2583_o;
  reg [31:0] n2586_o;
  reg [127:0] n2588_o;
  reg [4:0] n2590_o;
  reg [4:0] n2592_o;
  reg [31:0] n2594_o;
  reg [31:0] n2596_o;
  reg n2600_o;
  reg n2602_o;
  reg [15:0] n2604_o;
  reg [14:0] n2606_o;
  reg [3:0] n2613_o;
  reg [127:0] n2675_q;
  reg [4:0] n2676_q;
  reg [4:0] n2677_q;
  reg [31:0] n2678_q;
  reg [31:0] n2679_q;
  reg n2681_q;
  reg n2682_q;
  reg [15:0] n2683_q;
  reg [14:0] n2684_q;
  reg [3:0] n2686_q;
  wire [1:0] n2689_o;
  wire [31:0] n2690_o;
  wire n2692_o;
  wire n2694_o;
  wire n2696_o;
  wire n2698_o;
  wire [3:0] n2699_o;
  reg [3:0] n2704_o;
  wire n2706_o;
  wire [1:0] n2707_o;
  wire [31:0] n2708_o;
  wire n2710_o;
  wire n2712_o;
  wire n2714_o;
  wire n2716_o;
  wire [3:0] n2717_o;
  reg [3:0] n2727_o;
  wire n2729_o;
  wire [1:0] n2730_o;
  wire [31:0] n2731_o;
  wire n2733_o;
  wire n2735_o;
  wire n2737_o;
  wire n2739_o;
  wire [3:0] n2740_o;
  reg [3:0] n2750_o;
  wire n2752_o;
  wire [2:0] n2753_o;
  reg [3:0] n2755_o;
  reg n2764_q;
  reg n2765_q;
  reg n2767_q;
  reg n2768_q;
  reg n2769_q;
  reg [3:0] n2770_q;
  reg [31:0] n2771_q;
  reg [2:0] n2772_q;
  reg [31:0] n2773_q;
  reg [31:0] n2774_q;
  reg [31:0] n2775_q;
  reg [3:0] n2776_q;
  reg [29:0] n2777_q;
  reg n2778_q;
  reg n2779_q;
  reg n2780_q;
  reg n2781_q;
  reg [31:0] n2782_q;
  wire n2783_o;
  wire n2784_o;
  wire n2785_o;
  wire n2786_o;
  wire n2787_o;
  wire n2788_o;
  wire n2789_o;
  wire n2790_o;
  wire n2791_o;
  wire n2792_o;
  wire n2793_o;
  wire n2794_o;
  wire n2795_o;
  wire n2796_o;
  wire n2797_o;
  wire n2798_o;
  wire n2799_o;
  wire n2800_o;
  wire n2801_o;
  wire n2802_o;
  wire n2803_o;
  wire n2804_o;
  wire n2805_o;
  wire n2806_o;
  wire n2807_o;
  wire n2808_o;
  wire n2809_o;
  wire n2810_o;
  wire n2811_o;
  wire n2812_o;
  wire n2813_o;
  wire n2814_o;
  wire n2815_o;
  wire n2816_o;
  wire n2817_o;
  wire n2818_o;
  wire [7:0] n2819_o;
  wire [7:0] n2820_o;
  wire [7:0] n2821_o;
  wire [7:0] n2822_o;
  wire [7:0] n2823_o;
  wire [7:0] n2824_o;
  wire [7:0] n2825_o;
  wire [7:0] n2826_o;
  wire [7:0] n2827_o;
  wire [7:0] n2828_o;
  wire [7:0] n2829_o;
  wire [7:0] n2830_o;
  wire [7:0] n2831_o;
  wire [7:0] n2832_o;
  wire [7:0] n2833_o;
  wire [7:0] n2834_o;
  wire [7:0] n2835_o;
  wire [7:0] n2836_o;
  wire [7:0] n2837_o;
  wire [7:0] n2838_o;
  wire [7:0] n2839_o;
  wire [7:0] n2840_o;
  wire [7:0] n2841_o;
  wire [7:0] n2842_o;
  wire [7:0] n2843_o;
  wire [7:0] n2844_o;
  wire [7:0] n2845_o;
  wire [7:0] n2846_o;
  wire [7:0] n2847_o;
  wire [7:0] n2848_o;
  wire [7:0] n2849_o;
  wire [7:0] n2850_o;
  wire [127:0] n2851_o;
  wire n2852_o;
  wire n2853_o;
  wire n2854_o;
  wire n2855_o;
  wire n2856_o;
  wire n2857_o;
  wire n2858_o;
  wire n2859_o;
  wire n2860_o;
  wire n2861_o;
  wire n2862_o;
  wire n2863_o;
  wire n2864_o;
  wire n2865_o;
  wire n2866_o;
  wire n2867_o;
  wire n2868_o;
  wire n2869_o;
  wire n2870_o;
  wire n2871_o;
  wire n2872_o;
  wire n2873_o;
  wire n2874_o;
  wire n2875_o;
  wire n2876_o;
  wire n2877_o;
  wire n2878_o;
  wire n2879_o;
  wire n2880_o;
  wire n2881_o;
  wire n2882_o;
  wire n2883_o;
  wire n2884_o;
  wire n2885_o;
  wire n2886_o;
  wire n2887_o;
  wire [7:0] n2888_o;
  wire [7:0] n2889_o;
  wire [7:0] n2890_o;
  wire [7:0] n2891_o;
  wire [7:0] n2892_o;
  wire [7:0] n2893_o;
  wire [7:0] n2894_o;
  wire [7:0] n2895_o;
  wire [7:0] n2896_o;
  wire [7:0] n2897_o;
  wire [7:0] n2898_o;
  wire [7:0] n2899_o;
  wire [7:0] n2900_o;
  wire [7:0] n2901_o;
  wire [7:0] n2902_o;
  wire [7:0] n2903_o;
  wire [7:0] n2904_o;
  wire [7:0] n2905_o;
  wire [7:0] n2906_o;
  wire [7:0] n2907_o;
  wire [7:0] n2908_o;
  wire [7:0] n2909_o;
  wire [7:0] n2910_o;
  wire [7:0] n2911_o;
  wire [7:0] n2912_o;
  wire [7:0] n2913_o;
  wire [7:0] n2914_o;
  wire [7:0] n2915_o;
  wire [7:0] n2916_o;
  wire [7:0] n2917_o;
  wire [7:0] n2918_o;
  wire [7:0] n2919_o;
  wire [127:0] n2920_o;
  wire n2921_o;
  wire n2922_o;
  wire n2923_o;
  wire n2924_o;
  wire n2925_o;
  wire n2926_o;
  wire n2927_o;
  wire n2928_o;
  wire n2929_o;
  wire n2930_o;
  wire n2931_o;
  wire n2932_o;
  wire n2933_o;
  wire n2934_o;
  wire n2935_o;
  wire n2936_o;
  wire n2937_o;
  wire n2938_o;
  wire n2939_o;
  wire n2940_o;
  wire n2941_o;
  wire n2942_o;
  wire n2943_o;
  wire n2944_o;
  wire n2945_o;
  wire n2946_o;
  wire n2947_o;
  wire n2948_o;
  wire n2949_o;
  wire n2950_o;
  wire n2951_o;
  wire n2952_o;
  wire n2953_o;
  wire n2954_o;
  wire n2955_o;
  wire n2956_o;
  wire [7:0] n2957_o;
  wire [7:0] n2958_o;
  wire [7:0] n2959_o;
  wire [7:0] n2960_o;
  wire [7:0] n2961_o;
  wire [7:0] n2962_o;
  wire [7:0] n2963_o;
  wire [7:0] n2964_o;
  wire [7:0] n2965_o;
  wire [7:0] n2966_o;
  wire [7:0] n2967_o;
  wire [7:0] n2968_o;
  wire [7:0] n2969_o;
  wire [7:0] n2970_o;
  wire [7:0] n2971_o;
  wire [7:0] n2972_o;
  wire [7:0] n2973_o;
  wire [7:0] n2974_o;
  wire [7:0] n2975_o;
  wire [7:0] n2976_o;
  wire [7:0] n2977_o;
  wire [7:0] n2978_o;
  wire [7:0] n2979_o;
  wire [7:0] n2980_o;
  wire [7:0] n2981_o;
  wire [7:0] n2982_o;
  wire [7:0] n2983_o;
  wire [7:0] n2984_o;
  wire [7:0] n2985_o;
  wire [7:0] n2986_o;
  wire [7:0] n2987_o;
  wire [7:0] n2988_o;
  wire [127:0] n2989_o;
  wire n2990_o;
  wire n2991_o;
  wire n2992_o;
  wire n2993_o;
  wire n2994_o;
  wire n2995_o;
  wire n2996_o;
  wire n2997_o;
  wire n2998_o;
  wire n2999_o;
  wire n3000_o;
  wire n3001_o;
  wire n3002_o;
  wire n3003_o;
  wire n3004_o;
  wire n3005_o;
  wire n3006_o;
  wire n3007_o;
  wire n3008_o;
  wire n3009_o;
  wire n3010_o;
  wire n3011_o;
  wire n3012_o;
  wire n3013_o;
  wire n3014_o;
  wire n3015_o;
  wire n3016_o;
  wire n3017_o;
  wire n3018_o;
  wire n3019_o;
  wire n3020_o;
  wire n3021_o;
  wire n3022_o;
  wire n3023_o;
  wire n3024_o;
  wire n3025_o;
  wire [7:0] n3026_o;
  wire [7:0] n3027_o;
  wire [7:0] n3028_o;
  wire [7:0] n3029_o;
  wire [7:0] n3030_o;
  wire [7:0] n3031_o;
  wire [7:0] n3032_o;
  wire [7:0] n3033_o;
  wire [7:0] n3034_o;
  wire [7:0] n3035_o;
  wire [7:0] n3036_o;
  wire [7:0] n3037_o;
  wire [7:0] n3038_o;
  wire [7:0] n3039_o;
  wire [7:0] n3040_o;
  wire [7:0] n3041_o;
  wire [7:0] n3042_o;
  wire [7:0] n3043_o;
  wire [7:0] n3044_o;
  wire [7:0] n3045_o;
  wire [7:0] n3046_o;
  wire [7:0] n3047_o;
  wire [7:0] n3048_o;
  wire [7:0] n3049_o;
  wire [7:0] n3050_o;
  wire [7:0] n3051_o;
  wire [7:0] n3052_o;
  wire [7:0] n3053_o;
  wire [7:0] n3054_o;
  wire [7:0] n3055_o;
  wire [7:0] n3056_o;
  wire [7:0] n3057_o;
  wire [127:0] n3058_o;
  wire n3059_o;
  wire n3060_o;
  wire n3061_o;
  wire n3062_o;
  wire n3063_o;
  wire n3064_o;
  wire n3065_o;
  wire n3066_o;
  wire n3067_o;
  wire n3068_o;
  wire n3069_o;
  wire n3070_o;
  wire n3071_o;
  wire n3072_o;
  wire n3073_o;
  wire n3074_o;
  wire n3075_o;
  wire n3076_o;
  wire n3077_o;
  wire n3078_o;
  wire n3079_o;
  wire n3080_o;
  wire n3081_o;
  wire n3082_o;
  wire n3083_o;
  wire n3084_o;
  wire n3085_o;
  wire n3086_o;
  wire n3087_o;
  wire n3088_o;
  wire n3089_o;
  wire n3090_o;
  wire n3091_o;
  wire n3092_o;
  wire n3093_o;
  wire n3094_o;
  wire [7:0] n3095_o;
  wire [7:0] n3096_o;
  wire [7:0] n3097_o;
  wire [7:0] n3098_o;
  wire [7:0] n3099_o;
  wire [7:0] n3100_o;
  wire [7:0] n3101_o;
  wire [7:0] n3102_o;
  wire [7:0] n3103_o;
  wire [7:0] n3104_o;
  wire [7:0] n3105_o;
  wire [7:0] n3106_o;
  wire [7:0] n3107_o;
  wire [7:0] n3108_o;
  wire [7:0] n3109_o;
  wire [7:0] n3110_o;
  wire [7:0] n3111_o;
  wire [7:0] n3112_o;
  wire [7:0] n3113_o;
  wire [7:0] n3114_o;
  wire [7:0] n3115_o;
  wire [7:0] n3116_o;
  wire [7:0] n3117_o;
  wire [7:0] n3118_o;
  wire [7:0] n3119_o;
  wire [7:0] n3120_o;
  wire [7:0] n3121_o;
  wire [7:0] n3122_o;
  wire [7:0] n3123_o;
  wire [7:0] n3124_o;
  wire [7:0] n3125_o;
  wire [7:0] n3126_o;
  wire [127:0] n3127_o;
  wire n3128_o;
  wire n3129_o;
  wire n3130_o;
  wire n3131_o;
  wire n3132_o;
  wire n3133_o;
  wire n3134_o;
  wire n3135_o;
  wire n3136_o;
  wire n3137_o;
  wire n3138_o;
  wire n3139_o;
  wire n3140_o;
  wire n3141_o;
  wire n3142_o;
  wire n3143_o;
  wire n3144_o;
  wire n3145_o;
  wire n3146_o;
  wire n3147_o;
  wire n3148_o;
  wire n3149_o;
  wire n3150_o;
  wire n3151_o;
  wire n3152_o;
  wire n3153_o;
  wire n3154_o;
  wire n3155_o;
  wire n3156_o;
  wire n3157_o;
  wire n3158_o;
  wire n3159_o;
  wire n3160_o;
  wire n3161_o;
  wire n3162_o;
  wire n3163_o;
  wire [7:0] n3164_o;
  wire [7:0] n3165_o;
  wire [7:0] n3166_o;
  wire [7:0] n3167_o;
  wire [7:0] n3168_o;
  wire [7:0] n3169_o;
  wire [7:0] n3170_o;
  wire [7:0] n3171_o;
  wire [7:0] n3172_o;
  wire [7:0] n3173_o;
  wire [7:0] n3174_o;
  wire [7:0] n3175_o;
  wire [7:0] n3176_o;
  wire [7:0] n3177_o;
  wire [7:0] n3178_o;
  wire [7:0] n3179_o;
  wire [7:0] n3180_o;
  wire [7:0] n3181_o;
  wire [7:0] n3182_o;
  wire [7:0] n3183_o;
  wire [7:0] n3184_o;
  wire [7:0] n3185_o;
  wire [7:0] n3186_o;
  wire [7:0] n3187_o;
  wire [7:0] n3188_o;
  wire [7:0] n3189_o;
  wire [7:0] n3190_o;
  wire [7:0] n3191_o;
  wire [7:0] n3192_o;
  wire [7:0] n3193_o;
  wire [7:0] n3194_o;
  wire [7:0] n3195_o;
  wire [127:0] n3196_o;
  wire [7:0] n3197_o;
  wire [7:0] n3198_o;
  wire [7:0] n3199_o;
  wire [7:0] n3200_o;
  wire [7:0] n3201_o;
  wire [7:0] n3202_o;
  wire [7:0] n3203_o;
  wire [7:0] n3204_o;
  wire [7:0] n3205_o;
  wire [7:0] n3206_o;
  wire [7:0] n3207_o;
  wire [7:0] n3208_o;
  wire [7:0] n3209_o;
  wire [7:0] n3210_o;
  wire [7:0] n3211_o;
  wire [7:0] n3212_o;
  wire [1:0] n3213_o;
  reg [7:0] n3214_o;
  wire [1:0] n3215_o;
  reg [7:0] n3216_o;
  wire [1:0] n3217_o;
  reg [7:0] n3218_o;
  wire [1:0] n3219_o;
  reg [7:0] n3220_o;
  wire [1:0] n3221_o;
  reg [7:0] n3222_o;
  wire [7:0] n3223_o;
  wire [7:0] n3224_o;
  wire [7:0] n3225_o;
  wire [7:0] n3226_o;
  wire [7:0] n3227_o;
  wire [7:0] n3228_o;
  wire [7:0] n3229_o;
  wire [7:0] n3230_o;
  wire [7:0] n3231_o;
  wire [7:0] n3232_o;
  wire [7:0] n3233_o;
  wire [7:0] n3234_o;
  wire [7:0] n3235_o;
  wire [7:0] n3236_o;
  wire [7:0] n3237_o;
  wire [7:0] n3238_o;
  wire [1:0] n3239_o;
  reg [7:0] n3240_o;
  wire [1:0] n3241_o;
  reg [7:0] n3242_o;
  wire [1:0] n3243_o;
  reg [7:0] n3244_o;
  wire [1:0] n3245_o;
  reg [7:0] n3246_o;
  wire [1:0] n3247_o;
  reg [7:0] n3248_o;
  wire [7:0] n3249_o;
  wire [7:0] n3250_o;
  wire [7:0] n3251_o;
  wire [7:0] n3252_o;
  wire [7:0] n3253_o;
  wire [7:0] n3254_o;
  wire [7:0] n3255_o;
  wire [7:0] n3256_o;
  wire [7:0] n3257_o;
  wire [7:0] n3258_o;
  wire [7:0] n3259_o;
  wire [7:0] n3260_o;
  wire [7:0] n3261_o;
  wire [7:0] n3262_o;
  wire [7:0] n3263_o;
  wire [7:0] n3264_o;
  wire [1:0] n3265_o;
  reg [7:0] n3266_o;
  wire [1:0] n3267_o;
  reg [7:0] n3268_o;
  wire [1:0] n3269_o;
  reg [7:0] n3270_o;
  wire [1:0] n3271_o;
  reg [7:0] n3272_o;
  wire [1:0] n3273_o;
  reg [7:0] n3274_o;
  wire [7:0] n3275_o;
  wire [7:0] n3276_o;
  wire [7:0] n3277_o;
  wire [7:0] n3278_o;
  wire [7:0] n3279_o;
  wire [7:0] n3280_o;
  wire [7:0] n3281_o;
  wire [7:0] n3282_o;
  wire [7:0] n3283_o;
  wire [7:0] n3284_o;
  wire [7:0] n3285_o;
  wire [7:0] n3286_o;
  wire [7:0] n3287_o;
  wire [7:0] n3288_o;
  wire [7:0] n3289_o;
  wire [7:0] n3290_o;
  wire [1:0] n3291_o;
  reg [7:0] n3292_o;
  wire [1:0] n3293_o;
  reg [7:0] n3294_o;
  wire [1:0] n3295_o;
  reg [7:0] n3296_o;
  wire [1:0] n3297_o;
  reg [7:0] n3298_o;
  wire [1:0] n3299_o;
  reg [7:0] n3300_o;
  wire [7:0] n3301_o;
  wire [7:0] n3302_o;
  wire [7:0] n3303_o;
  wire [7:0] n3304_o;
  wire [7:0] n3305_o;
  wire [7:0] n3306_o;
  wire [7:0] n3307_o;
  wire [7:0] n3308_o;
  wire [7:0] n3309_o;
  wire [7:0] n3310_o;
  wire [7:0] n3311_o;
  wire [7:0] n3312_o;
  wire [7:0] n3313_o;
  wire [7:0] n3314_o;
  wire [7:0] n3315_o;
  wire [7:0] n3316_o;
  wire [1:0] n3317_o;
  reg [7:0] n3318_o;
  wire [1:0] n3319_o;
  reg [7:0] n3320_o;
  wire [1:0] n3321_o;
  reg [7:0] n3322_o;
  wire [1:0] n3323_o;
  reg [7:0] n3324_o;
  wire [1:0] n3325_o;
  reg [7:0] n3326_o;
  wire [7:0] n3327_o;
  wire [7:0] n3328_o;
  wire [7:0] n3329_o;
  wire [7:0] n3330_o;
  wire [7:0] n3331_o;
  wire [7:0] n3332_o;
  wire [7:0] n3333_o;
  wire [7:0] n3334_o;
  wire [7:0] n3335_o;
  wire [7:0] n3336_o;
  wire [7:0] n3337_o;
  wire [7:0] n3338_o;
  wire [7:0] n3339_o;
  wire [7:0] n3340_o;
  wire [7:0] n3341_o;
  wire [7:0] n3342_o;
  wire [1:0] n3343_o;
  reg [7:0] n3344_o;
  wire [1:0] n3345_o;
  reg [7:0] n3346_o;
  wire [1:0] n3347_o;
  reg [7:0] n3348_o;
  wire [1:0] n3349_o;
  reg [7:0] n3350_o;
  wire [1:0] n3351_o;
  reg [7:0] n3352_o;
  wire [7:0] n3353_o;
  wire [7:0] n3354_o;
  wire [7:0] n3355_o;
  wire [7:0] n3356_o;
  wire [7:0] n3357_o;
  wire [7:0] n3358_o;
  wire [7:0] n3359_o;
  wire [7:0] n3360_o;
  wire [7:0] n3361_o;
  wire [7:0] n3362_o;
  wire [7:0] n3363_o;
  wire [7:0] n3364_o;
  wire [7:0] n3365_o;
  wire [7:0] n3366_o;
  wire [7:0] n3367_o;
  wire [7:0] n3368_o;
  wire [1:0] n3369_o;
  reg [7:0] n3370_o;
  wire [1:0] n3371_o;
  reg [7:0] n3372_o;
  wire [1:0] n3373_o;
  reg [7:0] n3374_o;
  wire [1:0] n3375_o;
  reg [7:0] n3376_o;
  wire [1:0] n3377_o;
  reg [7:0] n3378_o;
  wire [7:0] n3379_o;
  wire [7:0] n3380_o;
  wire [7:0] n3381_o;
  wire [7:0] n3382_o;
  wire [7:0] n3383_o;
  wire [7:0] n3384_o;
  wire [7:0] n3385_o;
  wire [7:0] n3386_o;
  wire [7:0] n3387_o;
  wire [7:0] n3388_o;
  wire [7:0] n3389_o;
  wire [7:0] n3390_o;
  wire [7:0] n3391_o;
  wire [7:0] n3392_o;
  wire [7:0] n3393_o;
  wire [7:0] n3394_o;
  wire [1:0] n3395_o;
  reg [7:0] n3396_o;
  wire [1:0] n3397_o;
  reg [7:0] n3398_o;
  wire [1:0] n3399_o;
  reg [7:0] n3400_o;
  wire [1:0] n3401_o;
  reg [7:0] n3402_o;
  wire [1:0] n3403_o;
  reg [7:0] n3404_o;
  wire [7:0] n3405_o;
  wire [7:0] n3406_o;
  wire [7:0] n3407_o;
  wire [7:0] n3408_o;
  wire [7:0] n3409_o;
  wire [7:0] n3410_o;
  wire [7:0] n3411_o;
  wire [7:0] n3412_o;
  wire [7:0] n3413_o;
  wire [7:0] n3414_o;
  wire [7:0] n3415_o;
  wire [7:0] n3416_o;
  wire [7:0] n3417_o;
  wire [7:0] n3418_o;
  wire [7:0] n3419_o;
  wire [7:0] n3420_o;
  wire [1:0] n3421_o;
  reg [7:0] n3422_o;
  wire [1:0] n3423_o;
  reg [7:0] n3424_o;
  wire [1:0] n3425_o;
  reg [7:0] n3426_o;
  wire [1:0] n3427_o;
  reg [7:0] n3428_o;
  wire [1:0] n3429_o;
  reg [7:0] n3430_o;
  wire [7:0] n3431_o;
  wire [7:0] n3432_o;
  wire [7:0] n3433_o;
  wire [7:0] n3434_o;
  wire [7:0] n3435_o;
  wire [7:0] n3436_o;
  wire [7:0] n3437_o;
  wire [7:0] n3438_o;
  wire [7:0] n3439_o;
  wire [7:0] n3440_o;
  wire [7:0] n3441_o;
  wire [7:0] n3442_o;
  wire [7:0] n3443_o;
  wire [7:0] n3444_o;
  wire [7:0] n3445_o;
  wire [7:0] n3446_o;
  wire [1:0] n3447_o;
  reg [7:0] n3448_o;
  wire [1:0] n3449_o;
  reg [7:0] n3450_o;
  wire [1:0] n3451_o;
  reg [7:0] n3452_o;
  wire [1:0] n3453_o;
  reg [7:0] n3454_o;
  wire [1:0] n3455_o;
  reg [7:0] n3456_o;
  wire [7:0] n3457_o;
  wire [7:0] n3458_o;
  wire [7:0] n3459_o;
  wire [7:0] n3460_o;
  wire [7:0] n3461_o;
  wire [7:0] n3462_o;
  wire [7:0] n3463_o;
  wire [7:0] n3464_o;
  wire [7:0] n3465_o;
  wire [7:0] n3466_o;
  wire [7:0] n3467_o;
  wire [7:0] n3468_o;
  wire [7:0] n3469_o;
  wire [7:0] n3470_o;
  wire [7:0] n3471_o;
  wire [7:0] n3472_o;
  wire [1:0] n3473_o;
  reg [7:0] n3474_o;
  wire [1:0] n3475_o;
  reg [7:0] n3476_o;
  wire [1:0] n3477_o;
  reg [7:0] n3478_o;
  wire [1:0] n3479_o;
  reg [7:0] n3480_o;
  wire [1:0] n3481_o;
  reg [7:0] n3482_o;
  wire [7:0] n3483_o;
  wire [7:0] n3484_o;
  wire [7:0] n3485_o;
  wire [7:0] n3486_o;
  wire [7:0] n3487_o;
  wire [7:0] n3488_o;
  wire [7:0] n3489_o;
  wire [7:0] n3490_o;
  wire [7:0] n3491_o;
  wire [7:0] n3492_o;
  wire [7:0] n3493_o;
  wire [7:0] n3494_o;
  wire [7:0] n3495_o;
  wire [7:0] n3496_o;
  wire [7:0] n3497_o;
  wire [7:0] n3498_o;
  wire [1:0] n3499_o;
  reg [7:0] n3500_o;
  wire [1:0] n3501_o;
  reg [7:0] n3502_o;
  wire [1:0] n3503_o;
  reg [7:0] n3504_o;
  wire [1:0] n3505_o;
  reg [7:0] n3506_o;
  wire [1:0] n3507_o;
  reg [7:0] n3508_o;
  wire [7:0] n3509_o;
  wire [7:0] n3510_o;
  wire [7:0] n3511_o;
  wire [7:0] n3512_o;
  wire [7:0] n3513_o;
  wire [7:0] n3514_o;
  wire [7:0] n3515_o;
  wire [7:0] n3516_o;
  wire [7:0] n3517_o;
  wire [7:0] n3518_o;
  wire [7:0] n3519_o;
  wire [7:0] n3520_o;
  wire [7:0] n3521_o;
  wire [7:0] n3522_o;
  wire [7:0] n3523_o;
  wire [7:0] n3524_o;
  wire [1:0] n3525_o;
  reg [7:0] n3526_o;
  wire [1:0] n3527_o;
  reg [7:0] n3528_o;
  wire [1:0] n3529_o;
  reg [7:0] n3530_o;
  wire [1:0] n3531_o;
  reg [7:0] n3532_o;
  wire [1:0] n3533_o;
  reg [7:0] n3534_o;
  wire [7:0] n3535_o;
  wire [7:0] n3536_o;
  wire [7:0] n3537_o;
  wire [7:0] n3538_o;
  wire [7:0] n3539_o;
  wire [7:0] n3540_o;
  wire [7:0] n3541_o;
  wire [7:0] n3542_o;
  wire [7:0] n3543_o;
  wire [7:0] n3544_o;
  wire [7:0] n3545_o;
  wire [7:0] n3546_o;
  wire [7:0] n3547_o;
  wire [7:0] n3548_o;
  wire [7:0] n3549_o;
  wire [7:0] n3550_o;
  wire [1:0] n3551_o;
  reg [7:0] n3552_o;
  wire [1:0] n3553_o;
  reg [7:0] n3554_o;
  wire [1:0] n3555_o;
  reg [7:0] n3556_o;
  wire [1:0] n3557_o;
  reg [7:0] n3558_o;
  wire [1:0] n3559_o;
  reg [7:0] n3560_o;
  wire n3561_o;
  wire n3562_o;
  wire n3563_o;
  wire n3564_o;
  wire n3565_o;
  wire n3566_o;
  wire n3567_o;
  wire n3568_o;
  wire n3569_o;
  wire n3570_o;
  wire n3571_o;
  wire n3572_o;
  wire n3573_o;
  wire n3574_o;
  wire n3575_o;
  wire n3576_o;
  wire n3577_o;
  wire n3578_o;
  wire n3579_o;
  wire n3580_o;
  wire n3581_o;
  wire n3582_o;
  wire n3583_o;
  wire n3584_o;
  wire n3585_o;
  wire n3586_o;
  wire n3587_o;
  wire n3588_o;
  wire n3589_o;
  wire n3590_o;
  wire n3591_o;
  wire n3592_o;
  wire n3593_o;
  wire n3594_o;
  wire n3595_o;
  wire n3596_o;
  wire [7:0] n3597_o;
  wire [7:0] n3598_o;
  wire [7:0] n3599_o;
  wire [7:0] n3600_o;
  wire [7:0] n3601_o;
  wire [7:0] n3602_o;
  wire [7:0] n3603_o;
  wire [7:0] n3604_o;
  wire [7:0] n3605_o;
  wire [7:0] n3606_o;
  wire [7:0] n3607_o;
  wire [7:0] n3608_o;
  wire [7:0] n3609_o;
  wire [7:0] n3610_o;
  wire [7:0] n3611_o;
  wire [7:0] n3612_o;
  wire [7:0] n3613_o;
  wire [7:0] n3614_o;
  wire [7:0] n3615_o;
  wire [7:0] n3616_o;
  wire [7:0] n3617_o;
  wire [7:0] n3618_o;
  wire [7:0] n3619_o;
  wire [7:0] n3620_o;
  wire [7:0] n3621_o;
  wire [7:0] n3622_o;
  wire [7:0] n3623_o;
  wire [7:0] n3624_o;
  wire [7:0] n3625_o;
  wire [7:0] n3626_o;
  wire [7:0] n3627_o;
  wire [7:0] n3628_o;
  wire [127:0] n3629_o;
  assign be_n = n2776_q;
  assign address = n2777_q;
  assign w_r_n = n2778_q;
  assign d_c_n = n2779_q;
  assign m_io_n = n2780_q;
  assign ads_n = n2781_q;
  assign datao = n2782_q;
  /* b18.vhd:530:12  */
  assign statebs16 = n2764_q; // (signal)
  /* b18.vhd:531:12  */
  assign requestpending = n2765_q; // (signal)
  /* b18.vhd:535:12  */
  assign readrequest = n2767_q; // (signal)
  /* b18.vhd:536:12  */
  assign memoryfetch = n2768_q; // (signal)
  /* b18.vhd:537:12  */
  assign codefetch = n2769_q; // (signal)
  /* b18.vhd:538:12  */
  assign byteenable = n2770_q; // (signal)
  /* b18.vhd:539:12  */
  assign datawidth = n2771_q; // (signal)
  /* b18.vhd:544:12  */
  assign state = n2772_q; // (signal)
  /* b18.vhd:555:12  */
  assign eax = n2773_q; // (signal)
  /* b18.vhd:961:25  */
  assign ebx = n2774_q; // (signal)
  /* b18.vhd:558:12  */
  assign reip = n2775_q; // (signal)
  /* b18.vhd:614:13  */
  assign n1525_o = state == 3'b000;
  /* b18.vhd:626:17  */
  assign n1528_o = hold ? 3'b101 : 3'b001;
  /* b18.vhd:624:17  */
  assign n1530_o = requestpending ? 3'b010 : n1528_o;
  /* b18.vhd:623:13  */
  assign n1532_o = state == 3'b001;
  /* b18.vhd:635:30  */
  assign n1534_o = reip / 32'b00000000000000000000000000000100; // sdiv
  assign n1535_o = n1534_o[29:0];
  /* b18.vhd:638:15  */
  assign n1539_o = readrequest ? 1'b0 : 1'b1;
  /* b18.vhd:643:15  */
  assign n1542_o = codefetch ? 1'b0 : 1'b1;
  /* b18.vhd:632:13  */
  assign n1544_o = state == 3'b010;
  /* b18.vhd:652:28  */
  assign n1545_o = ~ready_n;
  /* b18.vhd:652:43  */
  assign n1546_o = ~hold;
  /* b18.vhd:652:34  */
  assign n1547_o = n1546_o & n1545_o;
  /* b18.vhd:652:48  */
  assign n1548_o = requestpending & n1547_o;
  /* b18.vhd:654:37  */
  assign n1549_o = na_n & ready_n;
  /* b18.vhd:656:49  */
  assign n1550_o = requestpending | hold;
  /* b18.vhd:656:92  */
  assign n1551_o = ~na_n;
  /* b18.vhd:656:83  */
  assign n1552_o = n1551_o & ready_n;
  /* b18.vhd:656:64  */
  assign n1553_o = n1552_o & n1550_o;
  /* b18.vhd:658:57  */
  assign n1554_o = ~hold;
  /* b18.vhd:658:48  */
  assign n1555_o = n1554_o & requestpending;
  /* b18.vhd:658:63  */
  assign n1556_o = ready_n & n1555_o;
  /* b18.vhd:658:90  */
  assign n1557_o = ~na_n;
  /* b18.vhd:658:81  */
  assign n1558_o = n1557_o & n1556_o;
  /* b18.vhd:660:38  */
  assign n1559_o = ~requestpending;
  /* b18.vhd:660:60  */
  assign n1560_o = ~hold;
  /* b18.vhd:660:51  */
  assign n1561_o = n1560_o & n1559_o;
  /* b18.vhd:660:78  */
  assign n1562_o = ~ready_n;
  /* b18.vhd:660:66  */
  assign n1563_o = n1562_o & n1561_o;
  /* b18.vhd:662:34  */
  assign n1564_o = ready_n & hold;
  /* b18.vhd:662:17  */
  assign n1567_o = n1564_o ? 3'b101 : 3'b011;
  /* b18.vhd:660:17  */
  assign n1569_o = n1563_o ? 3'b001 : n1567_o;
  /* b18.vhd:658:17  */
  assign n1571_o = n1558_o ? 3'b110 : n1569_o;
  /* b18.vhd:656:17  */
  assign n1573_o = n1553_o ? 3'b111 : n1571_o;
  /* b18.vhd:654:17  */
  assign n1574_o = n1549_o ? state : n1573_o;
  /* b18.vhd:652:17  */
  assign n1576_o = n1548_o ? 3'b010 : n1574_o;
  /* b18.vhd:668:27  */
  assign n1577_o = ~bs16_n;
  /* b18.vhd:668:17  */
  assign n1580_o = n1577_o ? 32'b00000000000000000000000000000001 : 32'b00000000000000000000000000000010;
  /* b18.vhd:651:13  */
  assign n1582_o = state == 3'b011;
  /* b18.vhd:677:25  */
  assign n1583_o = ~na_n;
  /* b18.vhd:677:40  */
  assign n1584_o = ~hold;
  /* b18.vhd:677:31  */
  assign n1585_o = n1584_o & n1583_o;
  /* b18.vhd:677:46  */
  assign n1586_o = requestpending & n1585_o;
  /* b18.vhd:679:28  */
  assign n1587_o = ~na_n;
  /* b18.vhd:679:68  */
  assign n1588_o = ~requestpending;
  /* b18.vhd:679:50  */
  assign n1589_o = hold | n1588_o;
  /* b18.vhd:679:34  */
  assign n1590_o = n1589_o & n1587_o;
  /* b18.vhd:681:17  */
  assign n1593_o = na_n ? 3'b011 : 3'b100;
  /* b18.vhd:679:17  */
  assign n1595_o = n1590_o ? 3'b111 : n1593_o;
  /* b18.vhd:677:17  */
  assign n1597_o = n1586_o ? 3'b110 : n1595_o;
  /* b18.vhd:687:27  */
  assign n1598_o = ~bs16_n;
  /* b18.vhd:687:17  */
  assign n1601_o = n1598_o ? 32'b00000000000000000000000000000001 : 32'b00000000000000000000000000000010;
  /* b18.vhd:676:13  */
  assign n1603_o = state == 3'b100;
  /* b18.vhd:696:25  */
  assign n1604_o = ~hold;
  /* b18.vhd:696:31  */
  assign n1605_o = requestpending & n1604_o;
  /* b18.vhd:698:28  */
  assign n1606_o = ~hold;
  /* b18.vhd:698:53  */
  assign n1607_o = ~requestpending;
  /* b18.vhd:698:34  */
  assign n1608_o = n1607_o & n1606_o;
  /* b18.vhd:698:17  */
  assign n1611_o = n1608_o ? 3'b001 : 3'b101;
  /* b18.vhd:696:17  */
  assign n1613_o = n1605_o ? 3'b010 : n1611_o;
  /* b18.vhd:695:13  */
  assign n1615_o = state == 3'b101;
  /* b18.vhd:707:32  */
  assign n1617_o = reip / 32'b00000000000000000000000000000010; // sdiv
  /* b18.vhd:47:3  */
  assign n1618_o = n1617_o[29:0];
  /* b18.vhd:710:17  */
  assign n1622_o = readrequest ? 1'b0 : 1'b1;
  /* b18.vhd:715:17  */
  assign n1625_o = codefetch ? 1'b0 : 1'b1;
  /* b18.vhd:721:28  */
  assign n1626_o = ~ready_n;
  /* b18.vhd:721:17  */
  assign n1629_o = n1626_o ? 3'b100 : 3'b110;
  /* b18.vhd:704:13  */
  assign n1631_o = state == 3'b110;
  /* b18.vhd:728:34  */
  assign n1632_o = requestpending & ready_n;
  /* b18.vhd:728:72  */
  assign n1633_o = ~hold;
  /* b18.vhd:728:63  */
  assign n1634_o = n1633_o & n1632_o;
  /* b18.vhd:730:31  */
  assign n1635_o = ~ready_n;
  /* b18.vhd:730:37  */
  assign n1636_o = hold & n1635_o;
  /* b18.vhd:732:31  */
  assign n1637_o = ~ready_n;
  /* b18.vhd:732:46  */
  assign n1638_o = ~hold;
  /* b18.vhd:732:37  */
  assign n1639_o = n1638_o & n1637_o;
  /* b18.vhd:732:52  */
  assign n1640_o = requestpending & n1639_o;
  /* b18.vhd:734:31  */
  assign n1641_o = ~ready_n;
  /* b18.vhd:734:46  */
  assign n1642_o = ~hold;
  /* b18.vhd:734:37  */
  assign n1643_o = n1642_o & n1641_o;
  /* b18.vhd:734:71  */
  assign n1644_o = ~requestpending;
  /* b18.vhd:734:52  */
  assign n1645_o = n1644_o & n1643_o;
  /* b18.vhd:734:17  */
  assign n1648_o = n1645_o ? 3'b001 : 3'b111;
  /* b18.vhd:732:17  */
  assign n1650_o = n1640_o ? 3'b010 : n1648_o;
  /* b18.vhd:730:17  */
  assign n1652_o = n1636_o ? 3'b101 : n1650_o;
  /* b18.vhd:728:17  */
  assign n1654_o = n1634_o ? 3'b110 : n1652_o;
  /* b18.vhd:727:13  */
  assign n1656_o = state == 3'b111;
  assign n1657_o = {n1656_o, n1631_o, n1615_o, n1603_o, n1582_o, n1544_o, n1532_o, n1525_o};
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1659_o = n2776_q;
      8'b01000000: n1659_o = byteenable;
      8'b00100000: n1659_o = n2776_q;
      8'b00010000: n1659_o = n2776_q;
      8'b00001000: n1659_o = n2776_q;
      8'b00000100: n1659_o = byteenable;
      8'b00000010: n1659_o = n2776_q;
      8'b00000001: n1659_o = n2776_q;
      default: n1659_o = 4'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1661_o = n2777_q;
      8'b01000000: n1661_o = n1618_o;
      8'b00100000: n1661_o = n2777_q;
      8'b00010000: n1661_o = n2777_q;
      8'b00001000: n1661_o = n2777_q;
      8'b00000100: n1661_o = n1535_o;
      8'b00000010: n1661_o = n2777_q;
      8'b00000001: n1661_o = n2777_q;
      default: n1661_o = 30'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1663_o = n2778_q;
      8'b01000000: n1663_o = n1622_o;
      8'b00100000: n1663_o = n2778_q;
      8'b00010000: n1663_o = n2778_q;
      8'b00001000: n1663_o = n2778_q;
      8'b00000100: n1663_o = n1539_o;
      8'b00000010: n1663_o = n2778_q;
      8'b00000001: n1663_o = n2778_q;
      default: n1663_o = 1'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1666_o = n2779_q;
      8'b01000000: n1666_o = n1625_o;
      8'b00100000: n1666_o = n2779_q;
      8'b00010000: n1666_o = n2779_q;
      8'b00001000: n1666_o = n2779_q;
      8'b00000100: n1666_o = n1542_o;
      8'b00000010: n1666_o = n2779_q;
      8'b00000001: n1666_o = 1'b1;
      default: n1666_o = 1'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1668_o = n2780_q;
      8'b01000000: n1668_o = memoryfetch;
      8'b00100000: n1668_o = n2780_q;
      8'b00010000: n1668_o = n2780_q;
      8'b00001000: n1668_o = n2780_q;
      8'b00000100: n1668_o = memoryfetch;
      8'b00000010: n1668_o = n2780_q;
      8'b00000001: n1668_o = n2780_q;
      default: n1668_o = 1'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1675_o = n2781_q;
      8'b01000000: n1675_o = 1'b0;
      8'b00100000: n1675_o = n2781_q;
      8'b00010000: n1675_o = 1'b1;
      8'b00001000: n1675_o = 1'b1;
      8'b00000100: n1675_o = 1'b0;
      8'b00000010: n1675_o = n2781_q;
      8'b00000001: n1675_o = 1'b1;
      default: n1675_o = 1'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1681_o = statebs16;
      8'b01000000: n1681_o = statebs16;
      8'b00100000: n1681_o = statebs16;
      8'b00010000: n1681_o = bs16_n;
      8'b00001000: n1681_o = bs16_n;
      8'b00000100: n1681_o = statebs16;
      8'b00000010: n1681_o = statebs16;
      8'b00000001: n1681_o = 1'b1;
      default: n1681_o = 1'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1684_o = datawidth;
      8'b01000000: n1684_o = datawidth;
      8'b00100000: n1684_o = datawidth;
      8'b00010000: n1684_o = n1601_o;
      8'b00001000: n1684_o = n1580_o;
      8'b00000100: n1684_o = datawidth;
      8'b00000010: n1684_o = datawidth;
      8'b00000001: n1684_o = 32'b00000000000000000000000000000010;
      default: n1684_o = 32'bX;
    endcase
  /* b18.vhd:613:9  */
  always @*
    case (n1657_o)
      8'b10000000: n1688_o = n1654_o;
      8'b01000000: n1688_o = n1629_o;
      8'b00100000: n1688_o = n1613_o;
      8'b00010000: n1688_o = n1597_o;
      8'b00001000: n1688_o = n1576_o;
      8'b00000100: n1688_o = 3'b011;
      8'b00000010: n1688_o = n1530_o;
      8'b00000001: n1688_o = 3'b001;
      default: n1688_o = 3'bX;
    endcase
  /* b18.vhd:746:14  */
  always @*
    p1_instqueue = n2675_q; // (isignal)
  initial
    p1_instqueue = 128'b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111;
  /* b18.vhd:747:14  */
  always @*
    p1_instqueuerd_addr = n2676_q; // (isignal)
  initial
    p1_instqueuerd_addr = 5'b11111;
  /* b18.vhd:748:14  */
  always @*
    p1_instqueuewr_addr = n2677_q; // (isignal)
  initial
    p1_instqueuewr_addr = 5'b11111;
  /* b18.vhd:750:14  */
  always @*
    p1_instaddrpointer = n2678_q; // (isignal)
  initial
    p1_instaddrpointer = 32'b10000000000000000000000000000000;
  /* b18.vhd:751:14  */
  always @*
    p1_phyaddrpointer = n2679_q; // (isignal)
  initial
    p1_phyaddrpointer = 32'b10000000000000000000000000000000;
  /* b18.vhd:753:14  */
  always @*
    p1_more = n2681_q; // (isignal)
  initial
    p1_more = 1'b0;
  /* b18.vhd:754:14  */
  always @*
    p1_flush = n2682_q; // (isignal)
  initial
    p1_flush = 1'b0;
  /* b18.vhd:755:14  */
  always @*
    p1_lword = n2683_q; // (isignal)
  initial
    p1_lword = 16'b1111111111111111;
  /* b18.vhd:756:14  */
  always @*
    p1_uword = n2684_q; // (isignal)
  initial
    p1_uword = 15'b111111111111111;
  /* b18.vhd:758:14  */
  always @*
    p1_state2 = n2686_q; // (isignal)
  initial
    p1_state2 = 4'b1001;
  /* b18.vhd:795:9  */
  assign n1735_o = p1_state2 == 4'b0000;
  /* b18.vhd:808:24  */
  assign n1736_o = ~ready_n;
  /* b18.vhd:808:13  */
  assign n1739_o = n1736_o ? 4'b0010 : 4'b0001;
  /* b18.vhd:803:9  */
  assign n1741_o = p1_state2 == 4'b0001;
  /* b18.vhd:815:23  */
  assign n1742_o = p1_instqueuewr_addr[3:0];  // trunc
  assign n1744_o = datai[7:0];
  /* b18.vhd:816:50  */
  assign n1747_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:816:50  */
  assign n1749_o = n1747_o + 32'b00000000000000000000000000000001;
  assign n1750_o = n1749_o[3:0];
  /* b18.vhd:816:13  */
  assign n1752_o = {1'b0, n1750_o};  //  uext
  assign n1754_o = datai[7:0];
  /* b18.vhd:819:51  */
  assign n1757_o = {27'b0, n1752_o};  //  uext
  /* b18.vhd:819:51  */
  assign n1759_o = n1757_o + 32'b00000000000000000000000000000001;
  assign n1760_o = n1759_o[3:0];
  /* b18.vhd:819:13  */
  assign n1762_o = {1'b0, n1760_o};  //  uext
  /* b18.vhd:821:55  */
  assign n1765_o = datai / 32'b00000000000000010000000000000000; // sdiv
  assign n1766_o = n1765_o[7:0];
  /* b18.vhd:822:54  */
  assign n1769_o = {27'b0, n1762_o};  //  uext
  /* b18.vhd:822:54  */
  assign n1771_o = n1769_o + 32'b00000000000000000000000000000001;
  assign n1772_o = n1771_o[3:0];
  /* b18.vhd:822:17  */
  assign n1774_o = {1'b0, n1772_o};  //  uext
  /* b18.vhd:823:55  */
  assign n1777_o = datai / 32'b00000001000000000000000000000000; // sdiv
  assign n1778_o = n1777_o[7:0];
  /* b18.vhd:824:55  */
  assign n1781_o = {27'b0, n1774_o};  //  uext
  /* b18.vhd:824:55  */
  assign n1783_o = n1781_o + 32'b00000000000000000000000000000001;
  assign n1784_o = n1783_o[3:0];
  /* b18.vhd:824:17  */
  assign n1786_o = {1'b0, n1784_o};  //  uext
  /* b18.vhd:825:50  */
  assign n1788_o = p1_phyaddrpointer + 32'b00000000000000000000000000000100;
  /* b18.vhd:828:50  */
  assign n1790_o = p1_phyaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:829:36  */
  assign n1792_o = $signed(n1790_o) < $signed(32'b00000000000000000000000000000000);
  /* b18.vhd:830:33  */
  assign n1793_o = -n1790_o;
  /* b18.vhd:829:17  */
  assign n1794_o = n1792_o ? n1793_o : n1790_o;
  /* b18.vhd:820:13  */
  assign n1795_o = statebs16 ? reip : n1794_o;
  /* b18.vhd:820:13  */
  assign n1796_o = statebs16 ? n3058_o : n2920_o;
  /* b18.vhd:820:13  */
  assign n1797_o = statebs16 ? n1786_o : n1762_o;
  /* b18.vhd:820:13  */
  assign n1798_o = statebs16 ? n1788_o : n1790_o;
  /* b18.vhd:820:13  */
  assign n1801_o = statebs16 ? 4'b0101 : 4'b0011;
  /* b18.vhd:813:9  */
  assign n1803_o = p1_state2 == 4'b0010;
  /* b18.vhd:838:24  */
  assign n1804_o = ~ready_n;
  /* b18.vhd:838:13  */
  assign n1807_o = n1804_o ? 4'b0100 : 4'b0011;
  /* b18.vhd:836:9  */
  assign n1809_o = p1_state2 == 4'b0011;
  /* b18.vhd:845:23  */
  assign n1810_o = p1_instqueuewr_addr[3:0];  // trunc
  assign n1812_o = datai[7:0];
  /* b18.vhd:846:51  */
  assign n1815_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:846:51  */
  assign n1817_o = n1815_o + 32'b00000000000000000000000000000001;
  assign n1818_o = n1817_o[3:0];
  /* b18.vhd:846:13  */
  assign n1820_o = {1'b0, n1818_o};  //  uext
  assign n1822_o = datai[7:0];
  /* b18.vhd:848:51  */
  assign n1825_o = {27'b0, n1820_o};  //  uext
  /* b18.vhd:848:51  */
  assign n1827_o = n1825_o + 32'b00000000000000000000000000000001;
  assign n1828_o = n1827_o[3:0];
  /* b18.vhd:848:13  */
  assign n1830_o = {1'b0, n1828_o};  //  uext
  /* b18.vhd:849:46  */
  assign n1832_o = p1_phyaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:843:9  */
  assign n1834_o = p1_state2 == 4'b0100;
  /* b18.vhd:852:28  */
  assign n1835_o = p1_instqueuerd_addr[3:0];  // trunc
  /* b18.vhd:854:56  */
  assign n1839_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:855:59  */
  assign n1840_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:855:59  */
  assign n1842_o = n1840_o + 32'b00000000000000000000000000000001;
  assign n1843_o = n1842_o[3:0];
  /* b18.vhd:855:21  */
  assign n1845_o = {1'b0, n1843_o};  //  uext
  /* b18.vhd:853:17  */
  assign n1847_o = n3222_o == 8'b10010000;
  /* b18.vhd:859:56  */
  assign n1849_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:860:59  */
  assign n1850_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:860:59  */
  assign n1852_o = n1850_o + 32'b00000000000000000000000000000001;
  assign n1853_o = n1852_o[3:0];
  /* b18.vhd:860:21  */
  assign n1855_o = {1'b0, n1853_o};  //  uext
  /* b18.vhd:858:17  */
  assign n1857_o = n3222_o == 8'b01100110;
  /* b18.vhd:865:42  */
  assign n1858_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:865:42  */
  assign n1859_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:865:42  */
  assign n1860_o = n1858_o - n1859_o;
  /* b18.vhd:865:62  */
  assign n1862_o = $signed(n1860_o) >= $signed(32'b00000000000000000000000000000011);
  /* b18.vhd:866:56  */
  assign n1863_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:866:56  */
  assign n1865_o = n1863_o + 32'b00000000000000000000000000000001;
  assign n1866_o = n1865_o[3:0];
  /* b18.vhd:866:68  */
  assign n1870_o = {24'b0, n3248_o};  //  uext
  /* b18.vhd:866:68  */
  assign n1872_o = $signed(n1870_o) > $signed(32'b00000000000000000000000001111111);
  /* b18.vhd:867:63  */
  assign n1874_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:867:107  */
  assign n1875_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:867:107  */
  assign n1877_o = n1875_o + 32'b00000000000000000000000000000001;
  assign n1878_o = n1877_o[3:0];
  /* b18.vhd:867:77  */
  assign n1882_o = {24'b0, n3274_o};  //  uext
  /* b18.vhd:867:77  */
  assign n1884_o = 32'b00000000000000000000000011111111 - n1882_o;
  /* b18.vhd:867:67  */
  assign n1885_o = n1874_o - n1884_o;
  /* b18.vhd:870:63  */
  assign n1887_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:870:97  */
  assign n1888_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:870:97  */
  assign n1890_o = n1888_o + 32'b00000000000000000000000000000001;
  assign n1891_o = n1890_o[3:0];
  /* b18.vhd:870:67  */
  assign n1895_o = {24'b0, n3300_o};  //  uext
  /* b18.vhd:870:67  */
  assign n1896_o = n1887_o + n1895_o;
  /* b18.vhd:866:25  */
  assign n1897_o = n1872_o ? n1885_o : n1896_o;
  /* b18.vhd:866:25  */
  assign n1898_o = n1872_o ? n1885_o : n1896_o;
  /* b18.vhd:865:21  */
  assign n1899_o = n1862_o ? n1897_o : p1_instaddrpointer;
  /* b18.vhd:865:21  */
  assign n1900_o = n1862_o ? n1898_o : p1_phyaddrpointer;
  /* b18.vhd:865:21  */
  assign n1903_o = n1862_o ? 1'b0 : 1'b1;
  /* b18.vhd:865:21  */
  assign n1906_o = n1862_o ? 1'b1 : 1'b0;
  /* b18.vhd:864:17  */
  assign n1908_o = n3222_o == 8'b11101011;
  /* b18.vhd:880:42  */
  assign n1909_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:880:42  */
  assign n1910_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:880:42  */
  assign n1911_o = n1909_o - n1910_o;
  /* b18.vhd:880:62  */
  assign n1913_o = $signed(n1911_o) >= $signed(32'b00000000000000000000000000000101);
  /* b18.vhd:881:59  */
  assign n1915_o = p1_instaddrpointer + 32'b00000000000000000000000000000101;
  /* b18.vhd:881:93  */
  assign n1916_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:881:93  */
  assign n1918_o = n1916_o + 32'b00000000000000000000000000000001;
  assign n1919_o = n1918_o[3:0];
  /* b18.vhd:881:63  */
  assign n1923_o = {24'b0, n3326_o};  //  uext
  /* b18.vhd:881:63  */
  assign n1924_o = n1915_o + n1923_o;
  /* b18.vhd:880:21  */
  assign n1925_o = n1913_o ? n1924_o : p1_instaddrpointer;
  /* b18.vhd:880:21  */
  assign n1926_o = n1913_o ? n1924_o : p1_phyaddrpointer;
  /* b18.vhd:880:21  */
  assign n1929_o = n1913_o ? 1'b0 : 1'b1;
  /* b18.vhd:880:21  */
  assign n1932_o = n1913_o ? 1'b1 : 1'b0;
  /* b18.vhd:879:17  */
  assign n1934_o = n3222_o == 8'b11101001;
  /* b18.vhd:890:56  */
  assign n1936_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:891:59  */
  assign n1937_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:891:59  */
  assign n1939_o = n1937_o + 32'b00000000000000000000000000000001;
  assign n1940_o = n1939_o[3:0];
  /* b18.vhd:891:21  */
  assign n1942_o = {1'b0, n1940_o};  //  uext
  /* b18.vhd:889:17  */
  assign n1944_o = n3222_o == 8'b11101010;
  /* b18.vhd:895:56  */
  assign n1946_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:896:58  */
  assign n1947_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:896:58  */
  assign n1949_o = n1947_o + 32'b00000000000000000000000000000001;
  assign n1950_o = n1949_o[3:0];
  /* b18.vhd:896:21  */
  assign n1952_o = {1'b0, n1950_o};  //  uext
  /* b18.vhd:894:17  */
  assign n1954_o = n3222_o == 8'b10110000;
  /* b18.vhd:900:42  */
  assign n1955_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:900:42  */
  assign n1956_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:900:42  */
  assign n1957_o = n1955_o - n1956_o;
  /* b18.vhd:900:62  */
  assign n1959_o = $signed(n1957_o) >= $signed(32'b00000000000000000000000000000101);
  /* b18.vhd:901:60  */
  assign n1960_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:901:60  */
  assign n1962_o = n1960_o + 32'b00000000000000000000000000000100;
  assign n1963_o = n1962_o[3:0];
  /* b18.vhd:901:70  */
  assign n1967_o = {24'b0, n3352_o};  //  uext
  /* b18.vhd:901:70  */
  assign n1969_o = n1967_o * 32'b00000000100000000000000000000000; // smul
  /* b18.vhd:901:109  */
  assign n1970_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:901:109  */
  assign n1972_o = n1970_o + 32'b00000000000000000000000000000011;
  assign n1973_o = n1972_o[3:0];
  /* b18.vhd:901:120  */
  assign n1977_o = {24'b0, n3378_o};  //  uext
  /* b18.vhd:901:120  */
  assign n1979_o = n1977_o * 32'b00000000000000010000000000000000; // smul
  /* b18.vhd:901:79  */
  assign n1980_o = n1969_o + n1979_o;
  /* b18.vhd:901:159  */
  assign n1981_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:901:159  */
  assign n1983_o = n1981_o + 32'b00000000000000000000000000000010;
  assign n1984_o = n1983_o[3:0];
  /* b18.vhd:901:170  */
  assign n1988_o = {24'b0, n3404_o};  //  uext
  /* b18.vhd:901:170  */
  assign n1990_o = n1988_o * 32'b00000000000000000000000100000000; // smul
  /* b18.vhd:901:129  */
  assign n1991_o = n1980_o + n1990_o;
  /* b18.vhd:901:207  */
  assign n1992_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:901:207  */
  assign n1994_o = n1992_o + 32'b00000000000000000000000000000001;
  assign n1995_o = n1994_o[3:0];
  /* b18.vhd:901:178  */
  assign n1999_o = {24'b0, n3430_o};  //  uext
  /* b18.vhd:901:178  */
  assign n2000_o = n1991_o + n1999_o;
  /* b18.vhd:904:60  */
  assign n2002_o = p1_instaddrpointer + 32'b00000000000000000000000000000101;
  /* b18.vhd:905:63  */
  assign n2003_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:905:63  */
  assign n2005_o = n2003_o + 32'b00000000000000000000000000000101;
  assign n2006_o = n2005_o[3:0];
  /* b18.vhd:905:25  */
  assign n2008_o = {1'b0, n2006_o};  //  uext
  /* b18.vhd:900:21  */
  assign n2009_o = n1959_o ? n2000_o : eax;
  /* b18.vhd:900:21  */
  assign n2010_o = n1959_o ? n2008_o : p1_instqueuerd_addr;
  /* b18.vhd:900:21  */
  assign n2011_o = n1959_o ? n2002_o : p1_instaddrpointer;
  /* b18.vhd:900:21  */
  assign n2014_o = n1959_o ? 1'b0 : 1'b1;
  /* b18.vhd:899:17  */
  assign n2016_o = n3222_o == 8'b10111000;
  /* b18.vhd:911:42  */
  assign n2017_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:911:42  */
  assign n2018_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:911:42  */
  assign n2019_o = n2017_o - n2018_o;
  /* b18.vhd:911:62  */
  assign n2021_o = $signed(n2019_o) >= $signed(32'b00000000000000000000000000000101);
  /* b18.vhd:912:59  */
  assign n2022_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:912:59  */
  assign n2024_o = n2022_o + 32'b00000000000000000000000000000100;
  assign n2025_o = n2024_o[3:0];
  /* b18.vhd:912:70  */
  assign n2029_o = {24'b0, n3456_o};  //  uext
  /* b18.vhd:912:70  */
  assign n2031_o = n2029_o * 32'b00000000100000000000000000000000; // smul
  /* b18.vhd:912:109  */
  assign n2032_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:912:109  */
  assign n2034_o = n2032_o + 32'b00000000000000000000000000000011;
  assign n2035_o = n2034_o[3:0];
  /* b18.vhd:912:120  */
  assign n2039_o = {24'b0, n3482_o};  //  uext
  /* b18.vhd:912:120  */
  assign n2041_o = n2039_o * 32'b00000000000000010000000000000000; // smul
  /* b18.vhd:912:79  */
  assign n2042_o = n2031_o + n2041_o;
  /* b18.vhd:912:159  */
  assign n2043_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:912:159  */
  assign n2045_o = n2043_o + 32'b00000000000000000000000000000010;
  assign n2046_o = n2045_o[3:0];
  /* b18.vhd:912:170  */
  assign n2050_o = {24'b0, n3508_o};  //  uext
  /* b18.vhd:912:170  */
  assign n2052_o = n2050_o * 32'b00000000000000000000000100000000; // smul
  /* b18.vhd:912:129  */
  assign n2053_o = n2042_o + n2052_o;
  /* b18.vhd:912:212  */
  assign n2059_o = n2058_o[3:0];  // trunc
  /* b18.vhd:912:178  */
  assign n2062_o = {24'b0, n3534_o};  //  uext
  /* b18.vhd:912:178  */
  assign n2063_o = n2053_o + n2062_o;
  /* b18.vhd:915:60  */
  assign n2065_o = p1_instaddrpointer + 32'b00000000000000000000000000000101;
  /* b18.vhd:916:63  */
  assign n2066_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:916:63  */
  assign n2068_o = n2066_o + 32'b00000000000000000000000000000101;
  assign n2069_o = n2068_o[3:0];
  /* b18.vhd:916:25  */
  assign n2071_o = {1'b0, n2069_o};  //  uext
  /* b18.vhd:911:21  */
  assign n2072_o = n2021_o ? n2063_o : ebx;
  /* b18.vhd:911:21  */
  assign n2073_o = n2021_o ? n2071_o : p1_instqueuerd_addr;
  /* b18.vhd:911:21  */
  assign n2074_o = n2021_o ? n2065_o : p1_instaddrpointer;
  /* b18.vhd:911:21  */
  assign n2077_o = n2021_o ? 1'b0 : 1'b1;
  /* b18.vhd:910:17  */
  assign n2079_o = n3222_o == 8'b10111011;
  /* b18.vhd:922:42  */
  assign n2080_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:922:42  */
  assign n2081_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:922:42  */
  assign n2082_o = n2080_o - n2081_o;
  /* b18.vhd:922:62  */
  assign n2084_o = $signed(n2082_o) >= $signed(32'b00000000000000000000000000000010);
  /* b18.vhd:923:33  */
  assign n2086_o = $signed(ebx) < $signed(32'b00000000000000000000000000000000);
  /* b18.vhd:924:41  */
  assign n2087_o = -ebx;
  /* b18.vhd:923:25  */
  assign n2088_o = n2086_o ? n2087_o : ebx;
  /* b18.vhd:932:36  */
  assign n2089_o = ~ready_n;
  assign n2090_o = datai[14:0];
  assign n2092_o = datai[15:0];
  /* b18.vhd:940:42  */
  assign n2095_o = reip + 32'b00000000000000000000000000000010;
  /* b18.vhd:942:40  */
  assign n2096_o = ~ready_n;
  assign n2097_o = datai[15:0];
  /* b18.vhd:942:29  */
  assign n2101_o = n2096_o ? 1'b0 : 1'b1;
  /* b18.vhd:942:29  */
  assign n2103_o = n2096_o ? n2097_o : p1_lword;
  /* b18.vhd:935:25  */
  assign n2105_o = statebs16 ? 1'b0 : n2101_o;
  /* b18.vhd:935:25  */
  assign n2107_o = statebs16 ? n2088_o : n2095_o;
  /* b18.vhd:935:25  */
  assign n2108_o = statebs16 ? n2092_o : n2103_o;
  /* b18.vhd:947:36  */
  assign n2109_o = ~ready_n;
  /* b18.vhd:948:41  */
  assign n2110_o = {17'b0, n2090_o};  //  uext
  /* b18.vhd:948:41  */
  assign n2112_o = n2110_o * 32'b00000000000000010000000000000000; // smul
  /* b18.vhd:948:50  */
  assign n2113_o = {16'b0, n2108_o};  //  uext
  /* b18.vhd:948:50  */
  assign n2114_o = n2112_o + n2113_o;
  /* b18.vhd:951:64  */
  assign n2116_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:952:67  */
  assign n2117_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:952:67  */
  assign n2119_o = n2117_o + 32'b00000000000000000000000000000010;
  assign n2120_o = n2119_o[3:0];
  /* b18.vhd:952:29  */
  assign n2122_o = {1'b0, n2120_o};  //  uext
  /* b18.vhd:922:21  */
  assign n2123_o = n2148_o ? n2114_o : eax;
  /* b18.vhd:922:21  */
  assign n2124_o = n2150_o ? n2122_o : p1_instqueuerd_addr;
  /* b18.vhd:922:21  */
  assign n2125_o = n2151_o ? n2116_o : p1_instaddrpointer;
  /* b18.vhd:932:25  */
  assign n2127_o = n2137_o ? 1'b0 : p1_more;
  /* b18.vhd:932:25  */
  assign n2129_o = n2138_o ? 1'b0 : p1_flush;
  /* b18.vhd:932:25  */
  assign n2131_o = n2089_o ? n2105_o : 1'b1;
  /* b18.vhd:932:25  */
  assign n2133_o = n2109_o & n2089_o;
  /* b18.vhd:932:25  */
  assign n2134_o = n2089_o ? n2107_o : n2088_o;
  /* b18.vhd:932:25  */
  assign n2135_o = n2109_o & n2089_o;
  /* b18.vhd:932:25  */
  assign n2136_o = n2109_o & n2089_o;
  /* b18.vhd:932:25  */
  assign n2137_o = n2109_o & n2089_o;
  /* b18.vhd:932:25  */
  assign n2138_o = n2109_o & n2089_o;
  /* b18.vhd:922:21  */
  assign n2139_o = n2156_o ? n2108_o : p1_lword;
  /* b18.vhd:922:21  */
  assign n2140_o = n2157_o ? n2090_o : p1_uword;
  /* b18.vhd:922:21  */
  assign n2141_o = n2084_o ? n2131_o : requestpending;
  /* b18.vhd:922:21  */
  assign n2143_o = n2084_o ? 1'b1 : readrequest;
  /* b18.vhd:922:21  */
  assign n2145_o = n2084_o ? 1'b1 : memoryfetch;
  /* b18.vhd:922:21  */
  assign n2147_o = n2084_o ? 1'b0 : codefetch;
  /* b18.vhd:922:21  */
  assign n2148_o = n2133_o & n2084_o;
  /* b18.vhd:922:21  */
  assign n2149_o = n2084_o ? n2134_o : reip;
  /* b18.vhd:922:21  */
  assign n2150_o = n2135_o & n2084_o;
  /* b18.vhd:922:21  */
  assign n2151_o = n2136_o & n2084_o;
  /* b18.vhd:922:21  */
  assign n2153_o = n2084_o ? n2127_o : 1'b1;
  /* b18.vhd:922:21  */
  assign n2155_o = n2084_o ? n2129_o : 1'b0;
  /* b18.vhd:922:21  */
  assign n2156_o = n2089_o & n2084_o;
  /* b18.vhd:922:21  */
  assign n2157_o = n2089_o & n2084_o;
  /* b18.vhd:921:17  */
  assign n2159_o = n3222_o == 8'b10001011;
  /* b18.vhd:960:42  */
  assign n2160_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:960:42  */
  assign n2161_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:960:42  */
  assign n2162_o = n2160_o - n2161_o;
  /* b18.vhd:960:62  */
  assign n2164_o = $signed(n2162_o) >= $signed(32'b00000000000000000000000000000010);
  assign n2167_o = eax[15:0];
  /* b18.vhd:967:38  */
  assign n2170_o = eax / 32'b00000000000000010000000000000000; // sdiv
  assign n2171_o = n2170_o[14:0];
  /* b18.vhd:972:34  */
  assign n2173_o = {29'b0, state};  //  uext
  /* b18.vhd:972:34  */
  assign n2175_o = n2173_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:972:53  */
  assign n2176_o = {29'b0, state};  //  uext
  /* b18.vhd:972:53  */
  assign n2178_o = n2176_o == 32'b00000000000000000000000000000100;
  /* b18.vhd:972:44  */
  assign n2179_o = n2175_o | n2178_o;
  /* b18.vhd:973:40  */
  assign n2180_o = {17'b0, n2171_o};  //  uext
  /* b18.vhd:973:40  */
  assign n2182_o = n2180_o * 32'b00000000000000010000000000000000; // smul
  /* b18.vhd:973:49  */
  assign n2183_o = {16'b0, n2167_o};  //  uext
  /* b18.vhd:973:49  */
  assign n2184_o = n2182_o + n2183_o;
  /* b18.vhd:974:36  */
  assign n2185_o = ~ready_n;
  /* b18.vhd:976:38  */
  assign n2186_o = ~statebs16;
  /* b18.vhd:977:42  */
  assign n2188_o = reip + 32'b00000000000000000000000000000010;
  /* b18.vhd:976:25  */
  assign n2191_o = n2186_o ? 1'b1 : 1'b0;
  /* b18.vhd:972:25  */
  assign n2193_o = n2218_o ? n2188_o : ebx;
  /* b18.vhd:960:21  */
  assign n2195_o = n2241_o ? 4'b0110 : p1_state2;
  /* b18.vhd:986:60  */
  assign n2197_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:987:63  */
  assign n2198_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:987:63  */
  assign n2200_o = n2198_o + 32'b00000000000000000000000000000010;
  assign n2201_o = n2200_o[3:0];
  /* b18.vhd:987:25  */
  assign n2203_o = {1'b0, n2201_o};  //  uext
  /* b18.vhd:974:25  */
  assign n2205_o = n2185_o ? n2191_o : 1'b1;
  /* b18.vhd:974:25  */
  assign n2206_o = n2186_o & n2185_o;
  /* b18.vhd:960:21  */
  assign n2207_o = n2233_o ? n2203_o : p1_instqueuerd_addr;
  /* b18.vhd:960:21  */
  assign n2208_o = n2234_o ? n2197_o : p1_instaddrpointer;
  /* b18.vhd:972:25  */
  assign n2210_o = n2221_o ? 1'b0 : p1_more;
  /* b18.vhd:972:25  */
  assign n2212_o = n2222_o ? 1'b0 : p1_flush;
  /* b18.vhd:974:25  */
  assign n2213_o = n2186_o & n2185_o;
  /* b18.vhd:960:21  */
  assign n2214_o = n2224_o ? n2184_o : n2782_q;
  /* b18.vhd:972:25  */
  assign n2216_o = n2179_o ? n2205_o : 1'b1;
  /* b18.vhd:972:25  */
  assign n2218_o = n2206_o & n2179_o;
  /* b18.vhd:972:25  */
  assign n2219_o = n2185_o & n2179_o;
  /* b18.vhd:972:25  */
  assign n2220_o = n2185_o & n2179_o;
  /* b18.vhd:972:25  */
  assign n2221_o = n2185_o & n2179_o;
  /* b18.vhd:972:25  */
  assign n2222_o = n2185_o & n2179_o;
  /* b18.vhd:972:25  */
  assign n2223_o = n2213_o & n2179_o;
  /* b18.vhd:960:21  */
  assign n2224_o = n2179_o & n2164_o;
  /* b18.vhd:960:21  */
  assign n2225_o = n2164_o ? n2216_o : requestpending;
  /* b18.vhd:960:21  */
  assign n2227_o = n2164_o ? 1'b0 : readrequest;
  /* b18.vhd:960:21  */
  assign n2229_o = n2164_o ? 1'b1 : memoryfetch;
  /* b18.vhd:960:21  */
  assign n2231_o = n2164_o ? 1'b0 : codefetch;
  /* b18.vhd:960:21  */
  assign n2232_o = n2164_o ? n2193_o : reip;
  /* b18.vhd:960:21  */
  assign n2233_o = n2219_o & n2164_o;
  /* b18.vhd:960:21  */
  assign n2234_o = n2220_o & n2164_o;
  /* b18.vhd:960:21  */
  assign n2236_o = n2164_o ? n2210_o : 1'b1;
  /* b18.vhd:960:21  */
  assign n2238_o = n2164_o ? n2212_o : 1'b0;
  /* b18.vhd:960:21  */
  assign n2239_o = n2164_o ? n2167_o : p1_lword;
  /* b18.vhd:960:21  */
  assign n2240_o = n2164_o ? n2171_o : p1_uword;
  /* b18.vhd:960:21  */
  assign n2241_o = n2223_o & n2164_o;
  /* b18.vhd:959:17  */
  assign n2243_o = n3222_o == 8'b10001001;
  /* b18.vhd:995:42  */
  assign n2244_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:995:42  */
  assign n2245_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:995:42  */
  assign n2246_o = n2244_o - n2245_o;
  /* b18.vhd:995:62  */
  assign n2248_o = $signed(n2246_o) >= $signed(32'b00000000000000000000000000000010);
  /* b18.vhd:996:49  */
  assign n2249_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:996:49  */
  assign n2251_o = n2249_o + 32'b00000000000000000000000000000001;
  /* b18.vhd:1001:36  */
  assign n2252_o = ~ready_n;
  /* b18.vhd:1004:60  */
  assign n2254_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:1005:63  */
  assign n2255_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1005:63  */
  assign n2257_o = n2255_o + 32'b00000000000000000000000000000010;
  /* b18.vhd:1005:25  */
  assign n2258_o = n2257_o[4:0];  // trunc
  /* b18.vhd:1001:25  */
  assign n2261_o = n2252_o ? 1'b0 : 1'b1;
  /* b18.vhd:995:21  */
  assign n2263_o = n2277_o ? datai : eax;
  /* b18.vhd:995:21  */
  assign n2264_o = n2279_o ? n2258_o : p1_instqueuerd_addr;
  /* b18.vhd:995:21  */
  assign n2265_o = n2280_o ? n2254_o : p1_instaddrpointer;
  /* b18.vhd:1001:25  */
  assign n2267_o = n2252_o ? 1'b0 : p1_more;
  /* b18.vhd:1001:25  */
  assign n2269_o = n2252_o ? 1'b0 : p1_flush;
  /* b18.vhd:995:21  */
  assign n2270_o = n2248_o ? n2261_o : requestpending;
  /* b18.vhd:995:21  */
  assign n2272_o = n2248_o ? 1'b1 : readrequest;
  /* b18.vhd:995:21  */
  assign n2274_o = n2248_o ? 1'b0 : memoryfetch;
  /* b18.vhd:995:21  */
  assign n2276_o = n2248_o ? 1'b0 : codefetch;
  /* b18.vhd:995:21  */
  assign n2277_o = n2252_o & n2248_o;
  /* b18.vhd:995:21  */
  assign n2278_o = n2248_o ? n2251_o : reip;
  /* b18.vhd:995:21  */
  assign n2279_o = n2252_o & n2248_o;
  /* b18.vhd:995:21  */
  assign n2280_o = n2252_o & n2248_o;
  /* b18.vhd:995:21  */
  assign n2282_o = n2248_o ? n2267_o : 1'b1;
  /* b18.vhd:995:21  */
  assign n2284_o = n2248_o ? n2269_o : 1'b0;
  /* b18.vhd:994:17  */
  assign n2286_o = n3222_o == 8'b11100100;
  /* b18.vhd:1014:42  */
  assign n2287_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:1014:42  */
  assign n2288_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1014:42  */
  assign n2289_o = n2287_o - n2288_o;
  /* b18.vhd:1014:62  */
  assign n2291_o = $signed(n2289_o) >= $signed(32'b00000000000000000000000000000010);
  /* b18.vhd:1015:49  */
  assign n2292_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1015:49  */
  assign n2294_o = n2292_o + 32'b00000000000000000000000000000001;
  /* b18.vhd:1020:34  */
  assign n2295_o = {29'b0, state};  //  uext
  /* b18.vhd:1020:34  */
  assign n2297_o = n2295_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:1020:53  */
  assign n2298_o = {29'b0, state};  //  uext
  /* b18.vhd:1020:53  */
  assign n2300_o = n2298_o == 32'b00000000000000000000000000000100;
  /* b18.vhd:1020:44  */
  assign n2301_o = n2297_o | n2300_o;
  assign n2302_o = eax[15:0];
  /* b18.vhd:1021:42  */
  assign n2303_o = {16'b0, n2302_o};  //  uext
  /* b18.vhd:1023:40  */
  assign n2304_o = ~ready_n;
  /* b18.vhd:1025:68  */
  assign n2306_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:1026:71  */
  assign n2307_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1026:71  */
  assign n2309_o = n2307_o + 32'b00000000000000000000000000000010;
  assign n2310_o = n2309_o[3:0];
  /* b18.vhd:1026:33  */
  assign n2312_o = {1'b0, n2310_o};  //  uext
  /* b18.vhd:1023:29  */
  assign n2315_o = n2304_o ? 1'b0 : 1'b1;
  /* b18.vhd:1014:21  */
  assign n2316_o = n2340_o ? n2312_o : p1_instqueuerd_addr;
  /* b18.vhd:1014:21  */
  assign n2317_o = n2341_o ? n2306_o : p1_instaddrpointer;
  /* b18.vhd:1020:25  */
  assign n2319_o = n2328_o ? 1'b0 : p1_more;
  /* b18.vhd:1020:25  */
  assign n2321_o = n2329_o ? 1'b0 : p1_flush;
  /* b18.vhd:1014:21  */
  assign n2322_o = n2331_o ? n2303_o : n2782_q;
  /* b18.vhd:1020:25  */
  assign n2324_o = n2301_o ? n2315_o : 1'b1;
  /* b18.vhd:1020:25  */
  assign n2326_o = n2304_o & n2301_o;
  /* b18.vhd:1020:25  */
  assign n2327_o = n2304_o & n2301_o;
  /* b18.vhd:1020:25  */
  assign n2328_o = n2304_o & n2301_o;
  /* b18.vhd:1020:25  */
  assign n2329_o = n2304_o & n2301_o;
  /* b18.vhd:1014:21  */
  assign n2331_o = n2301_o & n2291_o;
  /* b18.vhd:1014:21  */
  assign n2332_o = n2291_o ? n2324_o : requestpending;
  /* b18.vhd:1014:21  */
  assign n2334_o = n2291_o ? 1'b0 : readrequest;
  /* b18.vhd:1014:21  */
  assign n2336_o = n2291_o ? 1'b0 : memoryfetch;
  /* b18.vhd:1014:21  */
  assign n2338_o = n2291_o ? 1'b0 : codefetch;
  /* b18.vhd:1014:21  */
  assign n2339_o = n2291_o ? n2294_o : reip;
  /* b18.vhd:1014:21  */
  assign n2340_o = n2326_o & n2291_o;
  /* b18.vhd:1014:21  */
  assign n2341_o = n2327_o & n2291_o;
  /* b18.vhd:1014:21  */
  assign n2343_o = n2291_o ? n2319_o : 1'b1;
  /* b18.vhd:1014:21  */
  assign n2345_o = n2291_o ? n2321_o : 1'b0;
  /* b18.vhd:1013:17  */
  assign n2348_o = n3222_o == 8'b11100110;
  /* b18.vhd:1036:56  */
  assign n2350_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:1037:59  */
  assign n2351_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1037:59  */
  assign n2353_o = n2351_o + 32'b00000000000000000000000000000001;
  assign n2354_o = n2353_o[3:0];
  /* b18.vhd:1037:21  */
  assign n2356_o = {1'b0, n2354_o};  //  uext
  /* b18.vhd:1035:17  */
  assign n2358_o = n3222_o == 8'b00000100;
  /* b18.vhd:1041:56  */
  assign n2360_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:1042:59  */
  assign n2361_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1042:59  */
  assign n2363_o = n2361_o + 32'b00000000000000000000000000000001;
  assign n2364_o = n2363_o[3:0];
  /* b18.vhd:1042:21  */
  assign n2366_o = {1'b0, n2364_o};  //  uext
  /* b18.vhd:1040:17  */
  assign n2368_o = n3222_o == 8'b00000101;
  /* b18.vhd:1046:56  */
  assign n2370_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:1047:59  */
  assign n2371_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1047:59  */
  assign n2373_o = n2371_o + 32'b00000000000000000000000000000010;
  assign n2374_o = n2373_o[3:0];
  /* b18.vhd:1047:21  */
  assign n2376_o = {1'b0, n2374_o};  //  uext
  /* b18.vhd:1045:17  */
  assign n2378_o = n3222_o == 8'b11010000;
  /* b18.vhd:1051:56  */
  assign n2380_o = p1_instaddrpointer + 32'b00000000000000000000000000000010;
  /* b18.vhd:1052:59  */
  assign n2381_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1052:59  */
  assign n2383_o = n2381_o + 32'b00000000000000000000000000000010;
  assign n2384_o = n2383_o[3:0];
  /* b18.vhd:1052:21  */
  assign n2386_o = {1'b0, n2384_o};  //  uext
  /* b18.vhd:1050:17  */
  assign n2388_o = n3222_o == 8'b11000000;
  /* b18.vhd:1056:32  */
  assign n2390_o = eax + 32'b00000000000000000000000000000001;
  /* b18.vhd:1057:56  */
  assign n2392_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:1058:59  */
  assign n2393_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1058:59  */
  assign n2395_o = n2393_o + 32'b00000000000000000000000000000001;
  assign n2396_o = n2395_o[3:0];
  /* b18.vhd:1058:21  */
  assign n2398_o = {1'b0, n2396_o};  //  uext
  /* b18.vhd:1055:17  */
  assign n2400_o = n3222_o == 8'b01000000;
  /* b18.vhd:1062:32  */
  assign n2402_o = ebx + 32'b00000000000000000000000000000001;
  /* b18.vhd:1063:56  */
  assign n2404_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:1064:59  */
  assign n2405_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1064:59  */
  assign n2407_o = n2405_o + 32'b00000000000000000000000000000001;
  assign n2408_o = n2407_o[3:0];
  /* b18.vhd:1064:21  */
  assign n2410_o = {1'b0, n2408_o};  //  uext
  /* b18.vhd:1061:17  */
  assign n2412_o = n3222_o == 8'b01000011;
  /* b18.vhd:1068:56  */
  assign n2414_o = p1_instaddrpointer + 32'b00000000000000000000000000000001;
  /* b18.vhd:1069:59  */
  assign n2415_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1069:59  */
  assign n2417_o = n2415_o + 32'b00000000000000000000000000000001;
  assign n2418_o = n2417_o[3:0];
  /* b18.vhd:1069:21  */
  assign n2420_o = {1'b0, n2418_o};  //  uext
  assign n2421_o = {n2412_o, n2400_o, n2388_o, n2378_o, n2368_o, n2358_o, n2348_o, n2286_o, n2243_o, n2159_o, n2079_o, n2016_o, n1954_o, n1944_o, n1934_o, n1908_o, n1857_o, n1847_o};
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2422_o = n2782_q;
      18'b010000000000000000: n2422_o = n2782_q;
      18'b001000000000000000: n2422_o = n2782_q;
      18'b000100000000000000: n2422_o = n2782_q;
      18'b000010000000000000: n2422_o = n2782_q;
      18'b000001000000000000: n2422_o = n2782_q;
      18'b000000100000000000: n2422_o = n2322_o;
      18'b000000010000000000: n2422_o = n2782_q;
      18'b000000001000000000: n2422_o = n2214_o;
      18'b000000000100000000: n2422_o = n2782_q;
      18'b000000000010000000: n2422_o = n2782_q;
      18'b000000000001000000: n2422_o = n2782_q;
      18'b000000000000100000: n2422_o = n2782_q;
      18'b000000000000010000: n2422_o = n2782_q;
      18'b000000000000001000: n2422_o = n2782_q;
      18'b000000000000000100: n2422_o = n2782_q;
      18'b000000000000000010: n2422_o = n2782_q;
      18'b000000000000000001: n2422_o = n2782_q;
      default: n2422_o = n2782_q;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2423_o = requestpending;
      18'b010000000000000000: n2423_o = requestpending;
      18'b001000000000000000: n2423_o = requestpending;
      18'b000100000000000000: n2423_o = requestpending;
      18'b000010000000000000: n2423_o = requestpending;
      18'b000001000000000000: n2423_o = requestpending;
      18'b000000100000000000: n2423_o = n2332_o;
      18'b000000010000000000: n2423_o = n2270_o;
      18'b000000001000000000: n2423_o = n2225_o;
      18'b000000000100000000: n2423_o = n2141_o;
      18'b000000000010000000: n2423_o = requestpending;
      18'b000000000001000000: n2423_o = requestpending;
      18'b000000000000100000: n2423_o = requestpending;
      18'b000000000000010000: n2423_o = requestpending;
      18'b000000000000001000: n2423_o = requestpending;
      18'b000000000000000100: n2423_o = requestpending;
      18'b000000000000000010: n2423_o = requestpending;
      18'b000000000000000001: n2423_o = requestpending;
      default: n2423_o = requestpending;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2424_o = readrequest;
      18'b010000000000000000: n2424_o = readrequest;
      18'b001000000000000000: n2424_o = readrequest;
      18'b000100000000000000: n2424_o = readrequest;
      18'b000010000000000000: n2424_o = readrequest;
      18'b000001000000000000: n2424_o = readrequest;
      18'b000000100000000000: n2424_o = n2334_o;
      18'b000000010000000000: n2424_o = n2272_o;
      18'b000000001000000000: n2424_o = n2227_o;
      18'b000000000100000000: n2424_o = n2143_o;
      18'b000000000010000000: n2424_o = readrequest;
      18'b000000000001000000: n2424_o = readrequest;
      18'b000000000000100000: n2424_o = readrequest;
      18'b000000000000010000: n2424_o = readrequest;
      18'b000000000000001000: n2424_o = readrequest;
      18'b000000000000000100: n2424_o = readrequest;
      18'b000000000000000010: n2424_o = readrequest;
      18'b000000000000000001: n2424_o = readrequest;
      default: n2424_o = readrequest;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2425_o = memoryfetch;
      18'b010000000000000000: n2425_o = memoryfetch;
      18'b001000000000000000: n2425_o = memoryfetch;
      18'b000100000000000000: n2425_o = memoryfetch;
      18'b000010000000000000: n2425_o = memoryfetch;
      18'b000001000000000000: n2425_o = memoryfetch;
      18'b000000100000000000: n2425_o = n2336_o;
      18'b000000010000000000: n2425_o = n2274_o;
      18'b000000001000000000: n2425_o = n2229_o;
      18'b000000000100000000: n2425_o = n2145_o;
      18'b000000000010000000: n2425_o = memoryfetch;
      18'b000000000001000000: n2425_o = memoryfetch;
      18'b000000000000100000: n2425_o = memoryfetch;
      18'b000000000000010000: n2425_o = memoryfetch;
      18'b000000000000001000: n2425_o = memoryfetch;
      18'b000000000000000100: n2425_o = memoryfetch;
      18'b000000000000000010: n2425_o = memoryfetch;
      18'b000000000000000001: n2425_o = memoryfetch;
      default: n2425_o = memoryfetch;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2426_o = codefetch;
      18'b010000000000000000: n2426_o = codefetch;
      18'b001000000000000000: n2426_o = codefetch;
      18'b000100000000000000: n2426_o = codefetch;
      18'b000010000000000000: n2426_o = codefetch;
      18'b000001000000000000: n2426_o = codefetch;
      18'b000000100000000000: n2426_o = n2338_o;
      18'b000000010000000000: n2426_o = n2276_o;
      18'b000000001000000000: n2426_o = n2231_o;
      18'b000000000100000000: n2426_o = n2147_o;
      18'b000000000010000000: n2426_o = codefetch;
      18'b000000000001000000: n2426_o = codefetch;
      18'b000000000000100000: n2426_o = codefetch;
      18'b000000000000010000: n2426_o = codefetch;
      18'b000000000000001000: n2426_o = codefetch;
      18'b000000000000000100: n2426_o = codefetch;
      18'b000000000000000010: n2426_o = codefetch;
      18'b000000000000000001: n2426_o = codefetch;
      default: n2426_o = codefetch;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2427_o = eax;
      18'b010000000000000000: n2427_o = n2390_o;
      18'b001000000000000000: n2427_o = eax;
      18'b000100000000000000: n2427_o = eax;
      18'b000010000000000000: n2427_o = eax;
      18'b000001000000000000: n2427_o = eax;
      18'b000000100000000000: n2427_o = eax;
      18'b000000010000000000: n2427_o = n2263_o;
      18'b000000001000000000: n2427_o = eax;
      18'b000000000100000000: n2427_o = n2123_o;
      18'b000000000010000000: n2427_o = eax;
      18'b000000000001000000: n2427_o = n2009_o;
      18'b000000000000100000: n2427_o = eax;
      18'b000000000000010000: n2427_o = eax;
      18'b000000000000001000: n2427_o = eax;
      18'b000000000000000100: n2427_o = eax;
      18'b000000000000000010: n2427_o = eax;
      18'b000000000000000001: n2427_o = eax;
      default: n2427_o = eax;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2428_o = n2402_o;
      18'b010000000000000000: n2428_o = ebx;
      18'b001000000000000000: n2428_o = ebx;
      18'b000100000000000000: n2428_o = ebx;
      18'b000010000000000000: n2428_o = ebx;
      18'b000001000000000000: n2428_o = ebx;
      18'b000000100000000000: n2428_o = ebx;
      18'b000000010000000000: n2428_o = ebx;
      18'b000000001000000000: n2428_o = ebx;
      18'b000000000100000000: n2428_o = ebx;
      18'b000000000010000000: n2428_o = n2072_o;
      18'b000000000001000000: n2428_o = ebx;
      18'b000000000000100000: n2428_o = ebx;
      18'b000000000000010000: n2428_o = ebx;
      18'b000000000000001000: n2428_o = ebx;
      18'b000000000000000100: n2428_o = ebx;
      18'b000000000000000010: n2428_o = ebx;
      18'b000000000000000001: n2428_o = ebx;
      default: n2428_o = ebx;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2429_o = reip;
      18'b010000000000000000: n2429_o = reip;
      18'b001000000000000000: n2429_o = reip;
      18'b000100000000000000: n2429_o = reip;
      18'b000010000000000000: n2429_o = reip;
      18'b000001000000000000: n2429_o = reip;
      18'b000000100000000000: n2429_o = n2339_o;
      18'b000000010000000000: n2429_o = n2278_o;
      18'b000000001000000000: n2429_o = n2232_o;
      18'b000000000100000000: n2429_o = n2149_o;
      18'b000000000010000000: n2429_o = reip;
      18'b000000000001000000: n2429_o = reip;
      18'b000000000000100000: n2429_o = reip;
      18'b000000000000010000: n2429_o = reip;
      18'b000000000000001000: n2429_o = reip;
      18'b000000000000000100: n2429_o = reip;
      18'b000000000000000010: n2429_o = reip;
      18'b000000000000000001: n2429_o = reip;
      default: n2429_o = reip;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2430_o = n2410_o;
      18'b010000000000000000: n2430_o = n2398_o;
      18'b001000000000000000: n2430_o = n2386_o;
      18'b000100000000000000: n2430_o = n2376_o;
      18'b000010000000000000: n2430_o = n2366_o;
      18'b000001000000000000: n2430_o = n2356_o;
      18'b000000100000000000: n2430_o = n2316_o;
      18'b000000010000000000: n2430_o = n2264_o;
      18'b000000001000000000: n2430_o = n2207_o;
      18'b000000000100000000: n2430_o = n2124_o;
      18'b000000000010000000: n2430_o = n2073_o;
      18'b000000000001000000: n2430_o = n2010_o;
      18'b000000000000100000: n2430_o = n1952_o;
      18'b000000000000010000: n2430_o = n1942_o;
      18'b000000000000001000: n2430_o = p1_instqueuerd_addr;
      18'b000000000000000100: n2430_o = p1_instqueuerd_addr;
      18'b000000000000000010: n2430_o = n1855_o;
      18'b000000000000000001: n2430_o = n1845_o;
      default: n2430_o = n2420_o;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2431_o = n2404_o;
      18'b010000000000000000: n2431_o = n2392_o;
      18'b001000000000000000: n2431_o = n2380_o;
      18'b000100000000000000: n2431_o = n2370_o;
      18'b000010000000000000: n2431_o = n2360_o;
      18'b000001000000000000: n2431_o = n2350_o;
      18'b000000100000000000: n2431_o = n2317_o;
      18'b000000010000000000: n2431_o = n2265_o;
      18'b000000001000000000: n2431_o = n2208_o;
      18'b000000000100000000: n2431_o = n2125_o;
      18'b000000000010000000: n2431_o = n2074_o;
      18'b000000000001000000: n2431_o = n2011_o;
      18'b000000000000100000: n2431_o = n1946_o;
      18'b000000000000010000: n2431_o = n1936_o;
      18'b000000000000001000: n2431_o = n1925_o;
      18'b000000000000000100: n2431_o = n1899_o;
      18'b000000000000000010: n2431_o = n1849_o;
      18'b000000000000000001: n2431_o = n1839_o;
      default: n2431_o = n2414_o;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2432_o = p1_phyaddrpointer;
      18'b010000000000000000: n2432_o = p1_phyaddrpointer;
      18'b001000000000000000: n2432_o = p1_phyaddrpointer;
      18'b000100000000000000: n2432_o = p1_phyaddrpointer;
      18'b000010000000000000: n2432_o = p1_phyaddrpointer;
      18'b000001000000000000: n2432_o = p1_phyaddrpointer;
      18'b000000100000000000: n2432_o = p1_phyaddrpointer;
      18'b000000010000000000: n2432_o = p1_phyaddrpointer;
      18'b000000001000000000: n2432_o = p1_phyaddrpointer;
      18'b000000000100000000: n2432_o = p1_phyaddrpointer;
      18'b000000000010000000: n2432_o = p1_phyaddrpointer;
      18'b000000000001000000: n2432_o = p1_phyaddrpointer;
      18'b000000000000100000: n2432_o = p1_phyaddrpointer;
      18'b000000000000010000: n2432_o = p1_phyaddrpointer;
      18'b000000000000001000: n2432_o = n1926_o;
      18'b000000000000000100: n2432_o = n1900_o;
      18'b000000000000000010: n2432_o = p1_phyaddrpointer;
      18'b000000000000000001: n2432_o = p1_phyaddrpointer;
      default: n2432_o = p1_phyaddrpointer;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2446_o = 1'b0;
      18'b010000000000000000: n2446_o = 1'b0;
      18'b001000000000000000: n2446_o = 1'b0;
      18'b000100000000000000: n2446_o = 1'b0;
      18'b000010000000000000: n2446_o = 1'b0;
      18'b000001000000000000: n2446_o = 1'b0;
      18'b000000100000000000: n2446_o = n2343_o;
      18'b000000010000000000: n2446_o = n2282_o;
      18'b000000001000000000: n2446_o = n2236_o;
      18'b000000000100000000: n2446_o = n2153_o;
      18'b000000000010000000: n2446_o = n2077_o;
      18'b000000000001000000: n2446_o = n2014_o;
      18'b000000000000100000: n2446_o = 1'b0;
      18'b000000000000010000: n2446_o = 1'b0;
      18'b000000000000001000: n2446_o = n1929_o;
      18'b000000000000000100: n2446_o = n1903_o;
      18'b000000000000000010: n2446_o = 1'b0;
      18'b000000000000000001: n2446_o = 1'b0;
      default: n2446_o = 1'b0;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2460_o = 1'b0;
      18'b010000000000000000: n2460_o = 1'b0;
      18'b001000000000000000: n2460_o = 1'b0;
      18'b000100000000000000: n2460_o = 1'b0;
      18'b000010000000000000: n2460_o = 1'b0;
      18'b000001000000000000: n2460_o = 1'b0;
      18'b000000100000000000: n2460_o = n2345_o;
      18'b000000010000000000: n2460_o = n2284_o;
      18'b000000001000000000: n2460_o = n2238_o;
      18'b000000000100000000: n2460_o = n2155_o;
      18'b000000000010000000: n2460_o = 1'b0;
      18'b000000000001000000: n2460_o = 1'b0;
      18'b000000000000100000: n2460_o = 1'b0;
      18'b000000000000010000: n2460_o = 1'b0;
      18'b000000000000001000: n2460_o = n1932_o;
      18'b000000000000000100: n2460_o = n1906_o;
      18'b000000000000000010: n2460_o = 1'b0;
      18'b000000000000000001: n2460_o = 1'b0;
      default: n2460_o = 1'b0;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2461_o = p1_lword;
      18'b010000000000000000: n2461_o = p1_lword;
      18'b001000000000000000: n2461_o = p1_lword;
      18'b000100000000000000: n2461_o = p1_lword;
      18'b000010000000000000: n2461_o = p1_lword;
      18'b000001000000000000: n2461_o = p1_lword;
      18'b000000100000000000: n2461_o = p1_lword;
      18'b000000010000000000: n2461_o = p1_lword;
      18'b000000001000000000: n2461_o = n2239_o;
      18'b000000000100000000: n2461_o = n2139_o;
      18'b000000000010000000: n2461_o = p1_lword;
      18'b000000000001000000: n2461_o = p1_lword;
      18'b000000000000100000: n2461_o = p1_lword;
      18'b000000000000010000: n2461_o = p1_lword;
      18'b000000000000001000: n2461_o = p1_lword;
      18'b000000000000000100: n2461_o = p1_lword;
      18'b000000000000000010: n2461_o = p1_lword;
      18'b000000000000000001: n2461_o = p1_lword;
      default: n2461_o = p1_lword;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2462_o = p1_uword;
      18'b010000000000000000: n2462_o = p1_uword;
      18'b001000000000000000: n2462_o = p1_uword;
      18'b000100000000000000: n2462_o = p1_uword;
      18'b000010000000000000: n2462_o = p1_uword;
      18'b000001000000000000: n2462_o = p1_uword;
      18'b000000100000000000: n2462_o = p1_uword;
      18'b000000010000000000: n2462_o = p1_uword;
      18'b000000001000000000: n2462_o = n2240_o;
      18'b000000000100000000: n2462_o = n2140_o;
      18'b000000000010000000: n2462_o = p1_uword;
      18'b000000000001000000: n2462_o = p1_uword;
      18'b000000000000100000: n2462_o = p1_uword;
      18'b000000000000010000: n2462_o = p1_uword;
      18'b000000000000001000: n2462_o = p1_uword;
      18'b000000000000000100: n2462_o = p1_uword;
      18'b000000000000000010: n2462_o = p1_uword;
      18'b000000000000000001: n2462_o = p1_uword;
      default: n2462_o = p1_uword;
    endcase
  /* b18.vhd:852:13  */
  always @*
    case (n2421_o)
      18'b100000000000000000: n2464_o = p1_state2;
      18'b010000000000000000: n2464_o = p1_state2;
      18'b001000000000000000: n2464_o = p1_state2;
      18'b000100000000000000: n2464_o = p1_state2;
      18'b000010000000000000: n2464_o = p1_state2;
      18'b000001000000000000: n2464_o = p1_state2;
      18'b000000100000000000: n2464_o = p1_state2;
      18'b000000010000000000: n2464_o = p1_state2;
      18'b000000001000000000: n2464_o = n2195_o;
      18'b000000000100000000: n2464_o = p1_state2;
      18'b000000000010000000: n2464_o = p1_state2;
      18'b000000000001000000: n2464_o = p1_state2;
      18'b000000000000100000: n2464_o = p1_state2;
      18'b000000000000010000: n2464_o = p1_state2;
      18'b000000000000001000: n2464_o = p1_state2;
      18'b000000000000000100: n2464_o = p1_state2;
      18'b000000000000000010: n2464_o = p1_state2;
      18'b000000000000000001: n2464_o = p1_state2;
      default: n2464_o = p1_state2;
    endcase
  /* b18.vhd:1073:38  */
  assign n2465_o = {27'b0, n2430_o};  //  uext
  /* b18.vhd:1073:38  */
  assign n2466_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:1073:38  */
  assign n2467_o = $signed(n2465_o) < $signed(n2466_o);
  /* b18.vhd:1073:16  */
  assign n2468_o = ~n2467_o;
  /* b18.vhd:1073:79  */
  assign n2469_o = {27'b0, n2430_o};  //  uext
  /* b18.vhd:1073:79  */
  assign n2471_o = 32'b00000000000000000000000000001111 - n2469_o;
  /* b18.vhd:1073:99  */
  assign n2473_o = $signed(n2471_o) < $signed(32'b00000000000000000000000000000100);
  /* b18.vhd:1073:104  */
  assign n2474_o = n2473_o | n2460_o;
  /* b18.vhd:1073:113  */
  assign n2475_o = n2474_o | n2446_o;
  /* b18.vhd:1073:58  */
  assign n2476_o = n2468_o | n2475_o;
  /* b18.vhd:1073:13  */
  assign n2478_o = n2476_o ? 4'b0111 : n2464_o;
  /* b18.vhd:851:9  */
  assign n2480_o = p1_state2 == 4'b0101;
  /* b18.vhd:1078:32  */
  assign n2481_o = {17'b0, p1_uword};  //  uext
  /* b18.vhd:1078:32  */
  assign n2483_o = n2481_o * 32'b00000000000000010000000000000000; // smul
  /* b18.vhd:1078:41  */
  assign n2484_o = {16'b0, p1_lword};  //  uext
  /* b18.vhd:1078:41  */
  assign n2485_o = n2483_o + n2484_o;
  /* b18.vhd:1079:28  */
  assign n2486_o = ~ready_n;
  /* b18.vhd:1079:17  */
  assign n2488_o = n2486_o ? 1'b0 : requestpending;
  /* b18.vhd:1079:17  */
  assign n2490_o = n2486_o ? 4'b0101 : p1_state2;
  /* b18.vhd:1077:9  */
  assign n2492_o = p1_state2 == 4'b0110;
  /* b18.vhd:1089:33  */
  assign n2494_o = $signed(p1_instaddrpointer) < $signed(32'b00000000000000000000000000000000);
  /* b18.vhd:1090:26  */
  assign n2495_o = -p1_instaddrpointer;
  /* b18.vhd:1089:13  */
  assign n2496_o = n2494_o ? n2495_o : p1_instaddrpointer;
  assign n2497_o = n2496_o[0];
  /* b18.vhd:1095:22  */
  assign n2498_o = {31'b0, n2497_o};  //  uext
  /* b18.vhd:1095:28  */
  assign n2500_o = n2498_o == 32'b00000000000000000000000000000001;
  assign n2501_o = n2496_o[1:0];
  /* b18.vhd:1096:63  */
  assign n2502_o = {30'b0, n2501_o};  //  uext
  /* b18.vhd:1096:55  */
  assign n2504_o = 32'b00000000000000000000000000000001 + n2502_o;
  assign n2505_o = n2504_o[3:0];
  /* b18.vhd:1096:17  */
  assign n2507_o = {1'b0, n2505_o};  //  uext
  /* b18.vhd:1095:13  */
  assign n2509_o = n2500_o ? n2507_o : 5'b00001;
  /* b18.vhd:1085:9  */
  assign n2511_o = p1_flush ? n2509_o : p1_instqueuerd_addr;
  /* b18.vhd:1085:9  */
  assign n2513_o = p1_flush ? 5'b00001 : p1_instqueuewr_addr;
  /* b18.vhd:1099:28  */
  assign n2515_o = {27'b0, n2511_o};  //  uext
  /* b18.vhd:1099:28  */
  assign n2517_o = 32'b00000000000000000000000000001111 - n2515_o;
  /* b18.vhd:1099:48  */
  assign n2519_o = $signed(n2517_o) < $signed(32'b00000000000000000000000000000011);
  /* b18.vhd:1099:9  */
  assign n2521_o = n2519_o ? 5'b00000 : n2513_o;
  /* b18.vhd:1099:9  */
  assign n2524_o = n2519_o ? 4'b1000 : 4'b1001;
  /* b18.vhd:1084:9  */
  assign n2526_o = p1_state2 == 4'b0111;
  /* b18.vhd:1107:33  */
  assign n2527_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1107:33  */
  assign n2529_o = $signed(n2527_o) <= $signed(32'b00000000000000000000000000001111);
  /* b18.vhd:1108:27  */
  assign n2530_o = p1_instqueuewr_addr[3:0];  // trunc
  /* b18.vhd:1108:58  */
  assign n2532_o = p1_instqueuerd_addr[3:0];  // trunc
  /* b18.vhd:1109:55  */
  assign n2536_o = {27'b0, p1_instqueuerd_addr};  //  uext
  /* b18.vhd:1109:55  */
  assign n2538_o = n2536_o + 32'b00000000000000000000000000000001;
  assign n2539_o = n2538_o[3:0];
  /* b18.vhd:1109:17  */
  assign n2541_o = {1'b0, n2539_o};  //  uext
  /* b18.vhd:1110:55  */
  assign n2542_o = {27'b0, p1_instqueuewr_addr};  //  uext
  /* b18.vhd:1110:55  */
  assign n2544_o = n2542_o + 32'b00000000000000000000000000000001;
  assign n2545_o = n2544_o[3:0];
  /* b18.vhd:1110:17  */
  assign n2547_o = {1'b0, n2545_o};  //  uext
  /* b18.vhd:1107:13  */
  assign n2548_o = n2529_o ? n3629_o : p1_instqueue;
  /* b18.vhd:1107:13  */
  assign n2550_o = n2529_o ? n2541_o : 5'b00000;
  /* b18.vhd:1107:13  */
  assign n2551_o = n2529_o ? n2547_o : p1_instqueuewr_addr;
  /* b18.vhd:1107:13  */
  assign n2554_o = n2529_o ? 4'b1000 : 4'b1001;
  /* b18.vhd:1106:9  */
  assign n2556_o = p1_state2 == 4'b1000;
  /* b18.vhd:1117:9  */
  assign n2558_o = p1_state2 == 4'b1001;
  assign n2559_o = {n2558_o, n2556_o, n2526_o, n2492_o, n2480_o, n1834_o, n1809_o, n1803_o, n1741_o, n1735_o};
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2561_o = n2782_q;
      10'b0100000000: n2561_o = n2782_q;
      10'b0010000000: n2561_o = n2782_q;
      10'b0001000000: n2561_o = n2485_o;
      10'b0000100000: n2561_o = n2422_o;
      10'b0000010000: n2561_o = n2782_q;
      10'b0000001000: n2561_o = n2782_q;
      10'b0000000100: n2561_o = n2782_q;
      10'b0000000010: n2561_o = n2782_q;
      10'b0000000001: n2561_o = n2782_q;
      default: n2561_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2568_o = requestpending;
      10'b0100000000: n2568_o = requestpending;
      10'b0010000000: n2568_o = requestpending;
      10'b0001000000: n2568_o = n2488_o;
      10'b0000100000: n2568_o = n2423_o;
      10'b0000010000: n2568_o = 1'b0;
      10'b0000001000: n2568_o = 1'b1;
      10'b0000000100: n2568_o = 1'b0;
      10'b0000000010: n2568_o = 1'b1;
      10'b0000000001: n2568_o = 1'b1;
      default: n2568_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2572_o = readrequest;
      10'b0100000000: n2572_o = readrequest;
      10'b0010000000: n2572_o = readrequest;
      10'b0001000000: n2572_o = readrequest;
      10'b0000100000: n2572_o = n2424_o;
      10'b0000010000: n2572_o = readrequest;
      10'b0000001000: n2572_o = readrequest;
      10'b0000000100: n2572_o = readrequest;
      10'b0000000010: n2572_o = 1'b1;
      10'b0000000001: n2572_o = 1'b1;
      default: n2572_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2576_o = memoryfetch;
      10'b0100000000: n2576_o = memoryfetch;
      10'b0010000000: n2576_o = memoryfetch;
      10'b0001000000: n2576_o = memoryfetch;
      10'b0000100000: n2576_o = n2425_o;
      10'b0000010000: n2576_o = memoryfetch;
      10'b0000001000: n2576_o = memoryfetch;
      10'b0000000100: n2576_o = memoryfetch;
      10'b0000000010: n2576_o = 1'b1;
      10'b0000000001: n2576_o = 1'b1;
      default: n2576_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2579_o = codefetch;
      10'b0100000000: n2579_o = codefetch;
      10'b0010000000: n2579_o = codefetch;
      10'b0001000000: n2579_o = codefetch;
      10'b0000100000: n2579_o = n2426_o;
      10'b0000010000: n2579_o = codefetch;
      10'b0000001000: n2579_o = codefetch;
      10'b0000000100: n2579_o = codefetch;
      10'b0000000010: n2579_o = 1'b1;
      10'b0000000001: n2579_o = codefetch;
      default: n2579_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2581_o = eax;
      10'b0100000000: n2581_o = eax;
      10'b0010000000: n2581_o = eax;
      10'b0001000000: n2581_o = eax;
      10'b0000100000: n2581_o = n2427_o;
      10'b0000010000: n2581_o = eax;
      10'b0000001000: n2581_o = eax;
      10'b0000000100: n2581_o = eax;
      10'b0000000010: n2581_o = eax;
      10'b0000000001: n2581_o = eax;
      default: n2581_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2583_o = ebx;
      10'b0100000000: n2583_o = ebx;
      10'b0010000000: n2583_o = ebx;
      10'b0001000000: n2583_o = ebx;
      10'b0000100000: n2583_o = n2428_o;
      10'b0000010000: n2583_o = ebx;
      10'b0000001000: n2583_o = ebx;
      10'b0000000100: n2583_o = ebx;
      10'b0000000010: n2583_o = ebx;
      10'b0000000001: n2583_o = ebx;
      default: n2583_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2586_o = p1_phyaddrpointer;
      10'b0100000000: n2586_o = reip;
      10'b0010000000: n2586_o = reip;
      10'b0001000000: n2586_o = reip;
      10'b0000100000: n2586_o = n2429_o;
      10'b0000010000: n2586_o = reip;
      10'b0000001000: n2586_o = reip;
      10'b0000000100: n2586_o = n1795_o;
      10'b0000000010: n2586_o = reip;
      10'b0000000001: n2586_o = 32'b00000000000011111111111111110000;
      default: n2586_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2588_o = p1_instqueue;
      10'b0100000000: n2588_o = n2548_o;
      10'b0010000000: n2588_o = p1_instqueue;
      10'b0001000000: n2588_o = p1_instqueue;
      10'b0000100000: n2588_o = p1_instqueue;
      10'b0000010000: n2588_o = n3196_o;
      10'b0000001000: n2588_o = p1_instqueue;
      10'b0000000100: n2588_o = n1796_o;
      10'b0000000010: n2588_o = p1_instqueue;
      10'b0000000001: n2588_o = p1_instqueue;
      default: n2588_o = 128'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2590_o = p1_instqueuerd_addr;
      10'b0100000000: n2590_o = n2550_o;
      10'b0010000000: n2590_o = n2511_o;
      10'b0001000000: n2590_o = p1_instqueuerd_addr;
      10'b0000100000: n2590_o = n2430_o;
      10'b0000010000: n2590_o = p1_instqueuerd_addr;
      10'b0000001000: n2590_o = p1_instqueuerd_addr;
      10'b0000000100: n2590_o = p1_instqueuerd_addr;
      10'b0000000010: n2590_o = p1_instqueuerd_addr;
      10'b0000000001: n2590_o = p1_instqueuerd_addr;
      default: n2590_o = 5'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2592_o = p1_instqueuewr_addr;
      10'b0100000000: n2592_o = n2551_o;
      10'b0010000000: n2592_o = n2521_o;
      10'b0001000000: n2592_o = p1_instqueuewr_addr;
      10'b0000100000: n2592_o = p1_instqueuewr_addr;
      10'b0000010000: n2592_o = n1830_o;
      10'b0000001000: n2592_o = p1_instqueuewr_addr;
      10'b0000000100: n2592_o = n1797_o;
      10'b0000000010: n2592_o = p1_instqueuewr_addr;
      10'b0000000001: n2592_o = p1_instqueuewr_addr;
      default: n2592_o = 5'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2594_o = p1_instaddrpointer;
      10'b0100000000: n2594_o = p1_instaddrpointer;
      10'b0010000000: n2594_o = p1_instaddrpointer;
      10'b0001000000: n2594_o = p1_instaddrpointer;
      10'b0000100000: n2594_o = n2431_o;
      10'b0000010000: n2594_o = p1_instaddrpointer;
      10'b0000001000: n2594_o = p1_instaddrpointer;
      10'b0000000100: n2594_o = p1_instaddrpointer;
      10'b0000000010: n2594_o = p1_instaddrpointer;
      10'b0000000001: n2594_o = reip;
      default: n2594_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2596_o = p1_phyaddrpointer;
      10'b0100000000: n2596_o = p1_phyaddrpointer;
      10'b0010000000: n2596_o = p1_phyaddrpointer;
      10'b0001000000: n2596_o = p1_phyaddrpointer;
      10'b0000100000: n2596_o = n2432_o;
      10'b0000010000: n2596_o = n1832_o;
      10'b0000001000: n2596_o = p1_phyaddrpointer;
      10'b0000000100: n2596_o = n1798_o;
      10'b0000000010: n2596_o = p1_phyaddrpointer;
      10'b0000000001: n2596_o = reip;
      default: n2596_o = 32'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2600_o = p1_more;
      10'b0100000000: n2600_o = p1_more;
      10'b0010000000: n2600_o = p1_more;
      10'b0001000000: n2600_o = p1_more;
      10'b0000100000: n2600_o = n2446_o;
      10'b0000010000: n2600_o = p1_more;
      10'b0000001000: n2600_o = p1_more;
      10'b0000000100: n2600_o = p1_more;
      10'b0000000010: n2600_o = p1_more;
      10'b0000000001: n2600_o = p1_more;
      default: n2600_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2602_o = p1_flush;
      10'b0100000000: n2602_o = p1_flush;
      10'b0010000000: n2602_o = p1_flush;
      10'b0001000000: n2602_o = p1_flush;
      10'b0000100000: n2602_o = n2460_o;
      10'b0000010000: n2602_o = p1_flush;
      10'b0000001000: n2602_o = p1_flush;
      10'b0000000100: n2602_o = p1_flush;
      10'b0000000010: n2602_o = p1_flush;
      10'b0000000001: n2602_o = p1_flush;
      default: n2602_o = 1'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2604_o = p1_lword;
      10'b0100000000: n2604_o = p1_lword;
      10'b0010000000: n2604_o = p1_lword;
      10'b0001000000: n2604_o = p1_lword;
      10'b0000100000: n2604_o = n2461_o;
      10'b0000010000: n2604_o = p1_lword;
      10'b0000001000: n2604_o = p1_lword;
      10'b0000000100: n2604_o = p1_lword;
      10'b0000000010: n2604_o = p1_lword;
      10'b0000000001: n2604_o = p1_lword;
      default: n2604_o = 16'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2606_o = p1_uword;
      10'b0100000000: n2606_o = p1_uword;
      10'b0010000000: n2606_o = p1_uword;
      10'b0001000000: n2606_o = p1_uword;
      10'b0000100000: n2606_o = n2462_o;
      10'b0000010000: n2606_o = p1_uword;
      10'b0000001000: n2606_o = p1_uword;
      10'b0000000100: n2606_o = p1_uword;
      10'b0000000010: n2606_o = p1_uword;
      10'b0000000001: n2606_o = p1_uword;
      default: n2606_o = 15'bX;
    endcase
  /* b18.vhd:794:9  */
  always @*
    case (n2559_o)
      10'b1000000000: n2613_o = 4'b0001;
      10'b0100000000: n2613_o = n2554_o;
      10'b0010000000: n2613_o = n2524_o;
      10'b0001000000: n2613_o = n2490_o;
      10'b0000100000: n2613_o = n2478_o;
      10'b0000010000: n2613_o = 4'b0101;
      10'b0000001000: n2613_o = n1807_o;
      10'b0000000100: n2613_o = n1801_o;
      10'b0000000010: n2613_o = n1739_o;
      10'b0000000001: n2613_o = 4'b0001;
      default: n2613_o = 4'bX;
    endcase
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2675_q <= 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    else
      n2675_q <= n2588_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2676_q <= 5'b00000;
    else
      n2676_q <= n2590_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2677_q <= 5'b00000;
    else
      n2677_q <= n2592_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2678_q <= 32'b00000000000000000000000000000000;
    else
      n2678_q <= n2594_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2679_q <= 32'b00000000000000000000000000000000;
    else
      n2679_q <= n2596_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2681_q <= 1'b0;
    else
      n2681_q <= n2600_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2682_q <= 1'b0;
    else
      n2682_q <= n2602_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2683_q <= 16'b0000000000000000;
    else
      n2683_q <= n2604_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2684_q <= 15'b000000000000000;
    else
      n2684_q <= n2606_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2686_q <= 4'b0000;
    else
      n2686_q <= n2613_o;
  /* b18.vhd:771:9  */
  assign n2689_o = reip[1:0];
  /* b18.vhd:1133:27  */
  assign n2690_o = {30'b0, n2689_o};  //  uext
  /* b18.vhd:1134:21  */
  assign n2692_o = n2690_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:1136:21  */
  assign n2694_o = n2690_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:1138:21  */
  assign n2696_o = n2690_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:1140:21  */
  assign n2698_o = n2690_o == 32'b00000000000000000000000000000011;
  assign n2699_o = {n2698_o, n2696_o, n2694_o, n2692_o};
  /* b18.vhd:1133:17  */
  always @*
    case (n2699_o)
      4'b1000: n2704_o = 4'b0111;
      4'b0100: n2704_o = 4'b1011;
      4'b0010: n2704_o = 4'b1101;
      4'b0001: n2704_o = 4'b1110;
      default: n2704_o = byteenable;
    endcase
  /* b18.vhd:1132:13  */
  assign n2706_o = datawidth == 32'b00000000000000000000000000000000;
  assign n2707_o = reip[1:0];
  /* b18.vhd:1145:27  */
  assign n2708_o = {30'b0, n2707_o};  //  uext
  /* b18.vhd:1146:21  */
  assign n2710_o = n2708_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:1149:21  */
  assign n2712_o = n2708_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:1152:21  */
  assign n2714_o = n2708_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:1155:21  */
  assign n2716_o = n2708_o == 32'b00000000000000000000000000000011;
  assign n2717_o = {n2716_o, n2714_o, n2712_o, n2710_o};
  /* b18.vhd:1145:17  */
  always @*
    case (n2717_o)
      4'b1000: n2727_o = 4'b0111;
      4'b0100: n2727_o = 4'b0011;
      4'b0010: n2727_o = 4'b1001;
      4'b0001: n2727_o = 4'b1100;
      default: n2727_o = byteenable;
    endcase
  /* b18.vhd:1144:13  */
  assign n2729_o = datawidth == 32'b00000000000000000000000000000001;
  assign n2730_o = reip[1:0];
  /* b18.vhd:1161:27  */
  assign n2731_o = {30'b0, n2730_o};  //  uext
  /* b18.vhd:1162:21  */
  assign n2733_o = n2731_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:1165:21  */
  assign n2735_o = n2731_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:1168:21  */
  assign n2737_o = n2731_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:1171:21  */
  assign n2739_o = n2731_o == 32'b00000000000000000000000000000011;
  assign n2740_o = {n2739_o, n2737_o, n2735_o, n2733_o};
  /* b18.vhd:1161:17  */
  always @*
    case (n2740_o)
      4'b1000: n2750_o = 4'b0111;
      4'b0100: n2750_o = 4'b0011;
      4'b0010: n2750_o = 4'b0001;
      4'b0001: n2750_o = 4'b0000;
      default: n2750_o = byteenable;
    endcase
  /* b18.vhd:1160:13  */
  assign n2752_o = datawidth == 32'b00000000000000000000000000000010;
  assign n2753_o = {n2752_o, n2729_o, n2706_o};
  /* b18.vhd:1131:9  */
  always @*
    case (n2753_o)
      3'b100: n2755_o = n2750_o;
      3'b010: n2755_o = n2727_o;
      3'b001: n2755_o = n2704_o;
      default: n2755_o = byteenable;
    endcase
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2764_q <= 1'b0;
    else
      n2764_q <= n1681_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2765_q <= 1'b0;
    else
      n2765_q <= n2568_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2767_q <= 1'b0;
    else
      n2767_q <= n2572_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2768_q <= 1'b0;
    else
      n2768_q <= n2576_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2769_q <= 1'b0;
    else
      n2769_q <= n2579_o;
  /* b18.vhd:1130:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2770_q <= 4'b0000;
    else
      n2770_q <= n2755_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2771_q <= 32'b00000000000000000000000000000000;
    else
      n2771_q <= n1684_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2772_q <= 3'b000;
    else
      n2772_q <= n1688_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2773_q <= 32'b00000000000000000000000000000000;
    else
      n2773_q <= n2581_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2774_q <= 32'b00000000000000000000000000000000;
    else
      n2774_q <= n2583_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2775_q <= 32'b00000000000000000000000000000000;
    else
      n2775_q <= n2586_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2776_q <= 4'b0000;
    else
      n2776_q <= n1659_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2777_q <= 30'b000000000000000000000000000000;
    else
      n2777_q <= n1661_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2778_q <= 1'b0;
    else
      n2778_q <= n1663_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2779_q <= 1'b0;
    else
      n2779_q <= n1666_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2780_q <= 1'b0;
    else
      n2780_q <= n1668_o;
  /* b18.vhd:612:7  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2781_q <= 1'b0;
    else
      n2781_q <= n1675_o;
  /* b18.vhd:793:9  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2782_q <= 32'b00000000000000000000000000000000;
    else
      n2782_q <= n2561_o;
  /* b18.vhd:815:13  */
  assign n2783_o = n1742_o[3];
  /* b18.vhd:815:13  */
  assign n2784_o = ~n2783_o;
  /* b18.vhd:815:13  */
  assign n2785_o = n1742_o[2];
  /* b18.vhd:815:13  */
  assign n2786_o = ~n2785_o;
  /* b18.vhd:815:13  */
  assign n2787_o = n2784_o & n2786_o;
  /* b18.vhd:815:13  */
  assign n2788_o = n2784_o & n2785_o;
  /* b18.vhd:815:13  */
  assign n2789_o = n2783_o & n2786_o;
  /* b18.vhd:815:13  */
  assign n2790_o = n2783_o & n2785_o;
  /* b18.vhd:815:13  */
  assign n2791_o = n1742_o[1];
  /* b18.vhd:815:13  */
  assign n2792_o = ~n2791_o;
  /* b18.vhd:815:13  */
  assign n2793_o = n2787_o & n2792_o;
  /* b18.vhd:815:13  */
  assign n2794_o = n2787_o & n2791_o;
  /* b18.vhd:815:13  */
  assign n2795_o = n2788_o & n2792_o;
  /* b18.vhd:815:13  */
  assign n2796_o = n2788_o & n2791_o;
  /* b18.vhd:815:13  */
  assign n2797_o = n2789_o & n2792_o;
  /* b18.vhd:815:13  */
  assign n2798_o = n2789_o & n2791_o;
  /* b18.vhd:815:13  */
  assign n2799_o = n2790_o & n2792_o;
  /* b18.vhd:815:13  */
  assign n2800_o = n2790_o & n2791_o;
  /* b18.vhd:815:13  */
  assign n2801_o = n1742_o[0];
  /* b18.vhd:815:13  */
  assign n2802_o = ~n2801_o;
  /* b18.vhd:815:13  */
  assign n2803_o = n2793_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2804_o = n2793_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2805_o = n2794_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2806_o = n2794_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2807_o = n2795_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2808_o = n2795_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2809_o = n2796_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2810_o = n2796_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2811_o = n2797_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2812_o = n2797_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2813_o = n2798_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2814_o = n2798_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2815_o = n2799_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2816_o = n2799_o & n2801_o;
  /* b18.vhd:815:13  */
  assign n2817_o = n2800_o & n2802_o;
  /* b18.vhd:815:13  */
  assign n2818_o = n2800_o & n2801_o;
  /* b18.vhd:1096:70  */
  assign n2819_o = p1_instqueue[7:0];
  /* b18.vhd:815:13  */
  assign n2820_o = n2803_o ? n1744_o : n2819_o;
  /* b18.vhd:852:13  */
  assign n2821_o = p1_instqueue[15:8];
  /* b18.vhd:815:13  */
  assign n2822_o = n2804_o ? n1744_o : n2821_o;
  /* b18.vhd:1069:64  */
  assign n2823_o = p1_instqueue[23:16];
  /* b18.vhd:815:13  */
  assign n2824_o = n2805_o ? n1744_o : n2823_o;
  /* b18.vhd:1058:64  */
  assign n2825_o = p1_instqueue[31:24];
  /* b18.vhd:815:13  */
  assign n2826_o = n2806_o ? n1744_o : n2825_o;
  /* b18.vhd:1047:64  */
  assign n2827_o = p1_instqueue[39:32];
  /* b18.vhd:815:13  */
  assign n2828_o = n2807_o ? n1744_o : n2827_o;
  /* b18.vhd:1037:64  */
  assign n2829_o = p1_instqueue[47:40];
  /* b18.vhd:815:13  */
  assign n2830_o = n2808_o ? n1744_o : n2829_o;
  /* b18.vhd:1014:21  */
  assign n2831_o = p1_instqueue[55:48];
  /* b18.vhd:815:13  */
  assign n2832_o = n2809_o ? n1744_o : n2831_o;
  /* b18.vhd:1026:76  */
  assign n2833_o = p1_instqueue[63:56];
  /* b18.vhd:815:13  */
  assign n2834_o = n2810_o ? n1744_o : n2833_o;
  assign n2835_o = p1_instqueue[71:64];
  /* b18.vhd:815:13  */
  assign n2836_o = n2811_o ? n1744_o : n2835_o;
  assign n2837_o = p1_instqueue[79:72];
  /* b18.vhd:815:13  */
  assign n2838_o = n2812_o ? n1744_o : n2837_o;
  /* b18.vhd:966:38  */
  assign n2839_o = p1_instqueue[87:80];
  /* b18.vhd:815:13  */
  assign n2840_o = n2813_o ? n1744_o : n2839_o;
  assign n2841_o = p1_instqueue[95:88];
  /* b18.vhd:815:13  */
  assign n2842_o = n2814_o ? n1744_o : n2841_o;
  /* b18.vhd:952:72  */
  assign n2843_o = p1_instqueue[103:96];
  /* b18.vhd:815:13  */
  assign n2844_o = n2815_o ? n1744_o : n2843_o;
  assign n2845_o = p1_instqueue[111:104];
  /* b18.vhd:815:13  */
  assign n2846_o = n2816_o ? n1744_o : n2845_o;
  /* b18.vhd:938:42  */
  assign n2847_o = p1_instqueue[119:112];
  /* b18.vhd:815:13  */
  assign n2848_o = n2817_o ? n1744_o : n2847_o;
  /* b18.vhd:916:68  */
  assign n2849_o = p1_instqueue[127:120];
  /* b18.vhd:815:13  */
  assign n2850_o = n2818_o ? n1744_o : n2849_o;
  /* b18.vhd:912:208  */
  assign n2851_o = {n2850_o, n2848_o, n2846_o, n2844_o, n2842_o, n2840_o, n2838_o, n2836_o, n2834_o, n2832_o, n2830_o, n2828_o, n2826_o, n2824_o, n2822_o, n2820_o};
  /* b18.vhd:818:13  */
  assign n2852_o = n1750_o[3];
  /* b18.vhd:818:13  */
  assign n2853_o = ~n2852_o;
  /* b18.vhd:818:13  */
  assign n2854_o = n1750_o[2];
  /* b18.vhd:818:13  */
  assign n2855_o = ~n2854_o;
  /* b18.vhd:818:13  */
  assign n2856_o = n2853_o & n2855_o;
  /* b18.vhd:818:13  */
  assign n2857_o = n2853_o & n2854_o;
  /* b18.vhd:818:13  */
  assign n2858_o = n2852_o & n2855_o;
  /* b18.vhd:818:13  */
  assign n2859_o = n2852_o & n2854_o;
  /* b18.vhd:818:13  */
  assign n2860_o = n1750_o[1];
  /* b18.vhd:818:13  */
  assign n2861_o = ~n2860_o;
  /* b18.vhd:818:13  */
  assign n2862_o = n2856_o & n2861_o;
  /* b18.vhd:818:13  */
  assign n2863_o = n2856_o & n2860_o;
  /* b18.vhd:818:13  */
  assign n2864_o = n2857_o & n2861_o;
  /* b18.vhd:818:13  */
  assign n2865_o = n2857_o & n2860_o;
  /* b18.vhd:818:13  */
  assign n2866_o = n2858_o & n2861_o;
  /* b18.vhd:818:13  */
  assign n2867_o = n2858_o & n2860_o;
  /* b18.vhd:818:13  */
  assign n2868_o = n2859_o & n2861_o;
  /* b18.vhd:818:13  */
  assign n2869_o = n2859_o & n2860_o;
  /* b18.vhd:818:13  */
  assign n2870_o = n1750_o[0];
  /* b18.vhd:818:13  */
  assign n2871_o = ~n2870_o;
  /* b18.vhd:818:13  */
  assign n2872_o = n2862_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2873_o = n2862_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2874_o = n2863_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2875_o = n2863_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2876_o = n2864_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2877_o = n2864_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2878_o = n2865_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2879_o = n2865_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2880_o = n2866_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2881_o = n2866_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2882_o = n2867_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2883_o = n2867_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2884_o = n2868_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2885_o = n2868_o & n2870_o;
  /* b18.vhd:818:13  */
  assign n2886_o = n2869_o & n2871_o;
  /* b18.vhd:818:13  */
  assign n2887_o = n2869_o & n2870_o;
  assign n2888_o = n2851_o[7:0];
  /* b18.vhd:818:13  */
  assign n2889_o = n2872_o ? n1754_o : n2888_o;
  assign n2890_o = n2851_o[15:8];
  /* b18.vhd:818:13  */
  assign n2891_o = n2873_o ? n1754_o : n2890_o;
  assign n2892_o = n2851_o[23:16];
  /* b18.vhd:818:13  */
  assign n2893_o = n2874_o ? n1754_o : n2892_o;
  /* b18.vhd:707:35  */
  assign n2894_o = n2851_o[31:24];
  /* b18.vhd:818:13  */
  assign n2895_o = n2875_o ? n1754_o : n2894_o;
  /* b18.vhd:596:1  */
  assign n2896_o = n2851_o[39:32];
  /* b18.vhd:818:13  */
  assign n2897_o = n2876_o ? n1754_o : n2896_o;
  /* b18.vhd:529:12  */
  assign n2898_o = n2851_o[47:40];
  /* b18.vhd:818:13  */
  assign n2899_o = n2877_o ? n1754_o : n2898_o;
  /* b18.vhd:598:7  */
  assign n2900_o = n2851_o[55:48];
  /* b18.vhd:818:13  */
  assign n2901_o = n2878_o ? n1754_o : n2900_o;
  /* b18.vhd:598:7  */
  assign n2902_o = n2851_o[63:56];
  /* b18.vhd:818:13  */
  assign n2903_o = n2879_o ? n1754_o : n2902_o;
  /* b18.vhd:598:7  */
  assign n2904_o = n2851_o[71:64];
  /* b18.vhd:818:13  */
  assign n2905_o = n2880_o ? n1754_o : n2904_o;
  /* b18.vhd:771:9  */
  assign n2906_o = n2851_o[79:72];
  /* b18.vhd:818:13  */
  assign n2907_o = n2881_o ? n1754_o : n2906_o;
  /* b18.vhd:771:9  */
  assign n2908_o = n2851_o[87:80];
  /* b18.vhd:818:13  */
  assign n2909_o = n2882_o ? n1754_o : n2908_o;
  /* b18.vhd:598:7  */
  assign n2910_o = n2851_o[95:88];
  /* b18.vhd:818:13  */
  assign n2911_o = n2883_o ? n1754_o : n2910_o;
  /* b18.vhd:771:9  */
  assign n2912_o = n2851_o[103:96];
  /* b18.vhd:818:13  */
  assign n2913_o = n2884_o ? n1754_o : n2912_o;
  /* b18.vhd:771:9  */
  assign n2914_o = n2851_o[111:104];
  /* b18.vhd:818:13  */
  assign n2915_o = n2885_o ? n1754_o : n2914_o;
  /* b18.vhd:771:9  */
  assign n2916_o = n2851_o[119:112];
  /* b18.vhd:818:13  */
  assign n2917_o = n2886_o ? n1754_o : n2916_o;
  /* b18.vhd:598:7  */
  assign n2918_o = n2851_o[127:120];
  /* b18.vhd:818:13  */
  assign n2919_o = n2887_o ? n1754_o : n2918_o;
  assign n2920_o = {n2919_o, n2917_o, n2915_o, n2913_o, n2911_o, n2909_o, n2907_o, n2905_o, n2903_o, n2901_o, n2899_o, n2897_o, n2895_o, n2893_o, n2891_o, n2889_o};
  /* b18.vhd:821:17  */
  assign n2921_o = n1760_o[3];
  /* b18.vhd:821:17  */
  assign n2922_o = ~n2921_o;
  /* b18.vhd:821:17  */
  assign n2923_o = n1760_o[2];
  /* b18.vhd:821:17  */
  assign n2924_o = ~n2923_o;
  /* b18.vhd:821:17  */
  assign n2925_o = n2922_o & n2924_o;
  /* b18.vhd:821:17  */
  assign n2926_o = n2922_o & n2923_o;
  /* b18.vhd:821:17  */
  assign n2927_o = n2921_o & n2924_o;
  /* b18.vhd:821:17  */
  assign n2928_o = n2921_o & n2923_o;
  /* b18.vhd:821:17  */
  assign n2929_o = n1760_o[1];
  /* b18.vhd:821:17  */
  assign n2930_o = ~n2929_o;
  /* b18.vhd:821:17  */
  assign n2931_o = n2925_o & n2930_o;
  /* b18.vhd:821:17  */
  assign n2932_o = n2925_o & n2929_o;
  /* b18.vhd:821:17  */
  assign n2933_o = n2926_o & n2930_o;
  /* b18.vhd:821:17  */
  assign n2934_o = n2926_o & n2929_o;
  /* b18.vhd:821:17  */
  assign n2935_o = n2927_o & n2930_o;
  /* b18.vhd:821:17  */
  assign n2936_o = n2927_o & n2929_o;
  /* b18.vhd:821:17  */
  assign n2937_o = n2928_o & n2930_o;
  /* b18.vhd:821:17  */
  assign n2938_o = n2928_o & n2929_o;
  /* b18.vhd:821:17  */
  assign n2939_o = n1760_o[0];
  /* b18.vhd:821:17  */
  assign n2940_o = ~n2939_o;
  /* b18.vhd:821:17  */
  assign n2941_o = n2931_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2942_o = n2931_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2943_o = n2932_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2944_o = n2932_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2945_o = n2933_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2946_o = n2933_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2947_o = n2934_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2948_o = n2934_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2949_o = n2935_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2950_o = n2935_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2951_o = n2936_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2952_o = n2936_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2953_o = n2937_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2954_o = n2937_o & n2939_o;
  /* b18.vhd:821:17  */
  assign n2955_o = n2938_o & n2940_o;
  /* b18.vhd:821:17  */
  assign n2956_o = n2938_o & n2939_o;
  assign n2957_o = n2920_o[7:0];
  /* b18.vhd:821:17  */
  assign n2958_o = n2941_o ? n1766_o : n2957_o;
  assign n2959_o = n2920_o[15:8];
  /* b18.vhd:821:17  */
  assign n2960_o = n2942_o ? n1766_o : n2959_o;
  assign n2961_o = n2920_o[23:16];
  /* b18.vhd:821:17  */
  assign n2962_o = n2943_o ? n1766_o : n2961_o;
  assign n2963_o = n2920_o[31:24];
  /* b18.vhd:821:17  */
  assign n2964_o = n2944_o ? n1766_o : n2963_o;
  assign n2965_o = n2920_o[39:32];
  /* b18.vhd:821:17  */
  assign n2966_o = n2945_o ? n1766_o : n2965_o;
  assign n2967_o = n2920_o[47:40];
  /* b18.vhd:821:17  */
  assign n2968_o = n2946_o ? n1766_o : n2967_o;
  assign n2969_o = n2920_o[55:48];
  /* b18.vhd:821:17  */
  assign n2970_o = n2947_o ? n1766_o : n2969_o;
  assign n2971_o = n2920_o[63:56];
  /* b18.vhd:821:17  */
  assign n2972_o = n2948_o ? n1766_o : n2971_o;
  assign n2973_o = n2920_o[71:64];
  /* b18.vhd:821:17  */
  assign n2974_o = n2949_o ? n1766_o : n2973_o;
  assign n2975_o = n2920_o[79:72];
  /* b18.vhd:821:17  */
  assign n2976_o = n2950_o ? n1766_o : n2975_o;
  assign n2977_o = n2920_o[87:80];
  /* b18.vhd:821:17  */
  assign n2978_o = n2951_o ? n1766_o : n2977_o;
  assign n2979_o = n2920_o[95:88];
  /* b18.vhd:821:17  */
  assign n2980_o = n2952_o ? n1766_o : n2979_o;
  assign n2981_o = n2920_o[103:96];
  /* b18.vhd:821:17  */
  assign n2982_o = n2953_o ? n1766_o : n2981_o;
  assign n2983_o = n2920_o[111:104];
  /* b18.vhd:821:17  */
  assign n2984_o = n2954_o ? n1766_o : n2983_o;
  assign n2985_o = n2920_o[119:112];
  /* b18.vhd:821:17  */
  assign n2986_o = n2955_o ? n1766_o : n2985_o;
  assign n2987_o = n2920_o[127:120];
  /* b18.vhd:821:17  */
  assign n2988_o = n2956_o ? n1766_o : n2987_o;
  assign n2989_o = {n2988_o, n2986_o, n2984_o, n2982_o, n2980_o, n2978_o, n2976_o, n2974_o, n2972_o, n2970_o, n2968_o, n2966_o, n2964_o, n2962_o, n2960_o, n2958_o};
  /* b18.vhd:823:17  */
  assign n2990_o = n1772_o[3];
  /* b18.vhd:823:17  */
  assign n2991_o = ~n2990_o;
  /* b18.vhd:823:17  */
  assign n2992_o = n1772_o[2];
  /* b18.vhd:823:17  */
  assign n2993_o = ~n2992_o;
  /* b18.vhd:823:17  */
  assign n2994_o = n2991_o & n2993_o;
  /* b18.vhd:823:17  */
  assign n2995_o = n2991_o & n2992_o;
  /* b18.vhd:823:17  */
  assign n2996_o = n2990_o & n2993_o;
  /* b18.vhd:823:17  */
  assign n2997_o = n2990_o & n2992_o;
  /* b18.vhd:823:17  */
  assign n2998_o = n1772_o[1];
  /* b18.vhd:823:17  */
  assign n2999_o = ~n2998_o;
  /* b18.vhd:823:17  */
  assign n3000_o = n2994_o & n2999_o;
  /* b18.vhd:823:17  */
  assign n3001_o = n2994_o & n2998_o;
  /* b18.vhd:823:17  */
  assign n3002_o = n2995_o & n2999_o;
  /* b18.vhd:823:17  */
  assign n3003_o = n2995_o & n2998_o;
  /* b18.vhd:823:17  */
  assign n3004_o = n2996_o & n2999_o;
  /* b18.vhd:823:17  */
  assign n3005_o = n2996_o & n2998_o;
  /* b18.vhd:823:17  */
  assign n3006_o = n2997_o & n2999_o;
  /* b18.vhd:823:17  */
  assign n3007_o = n2997_o & n2998_o;
  /* b18.vhd:823:17  */
  assign n3008_o = n1772_o[0];
  /* b18.vhd:823:17  */
  assign n3009_o = ~n3008_o;
  /* b18.vhd:823:17  */
  assign n3010_o = n3000_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3011_o = n3000_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3012_o = n3001_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3013_o = n3001_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3014_o = n3002_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3015_o = n3002_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3016_o = n3003_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3017_o = n3003_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3018_o = n3004_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3019_o = n3004_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3020_o = n3005_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3021_o = n3005_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3022_o = n3006_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3023_o = n3006_o & n3008_o;
  /* b18.vhd:823:17  */
  assign n3024_o = n3007_o & n3009_o;
  /* b18.vhd:823:17  */
  assign n3025_o = n3007_o & n3008_o;
  assign n3026_o = n2989_o[7:0];
  /* b18.vhd:823:17  */
  assign n3027_o = n3010_o ? n1778_o : n3026_o;
  assign n3028_o = n2989_o[15:8];
  /* b18.vhd:823:17  */
  assign n3029_o = n3011_o ? n1778_o : n3028_o;
  assign n3030_o = n2989_o[23:16];
  /* b18.vhd:823:17  */
  assign n3031_o = n3012_o ? n1778_o : n3030_o;
  assign n3032_o = n2989_o[31:24];
  /* b18.vhd:823:17  */
  assign n3033_o = n3013_o ? n1778_o : n3032_o;
  assign n3034_o = n2989_o[39:32];
  /* b18.vhd:823:17  */
  assign n3035_o = n3014_o ? n1778_o : n3034_o;
  assign n3036_o = n2989_o[47:40];
  /* b18.vhd:823:17  */
  assign n3037_o = n3015_o ? n1778_o : n3036_o;
  assign n3038_o = n2989_o[55:48];
  /* b18.vhd:823:17  */
  assign n3039_o = n3016_o ? n1778_o : n3038_o;
  assign n3040_o = n2989_o[63:56];
  /* b18.vhd:823:17  */
  assign n3041_o = n3017_o ? n1778_o : n3040_o;
  assign n3042_o = n2989_o[71:64];
  /* b18.vhd:823:17  */
  assign n3043_o = n3018_o ? n1778_o : n3042_o;
  assign n3044_o = n2989_o[79:72];
  /* b18.vhd:823:17  */
  assign n3045_o = n3019_o ? n1778_o : n3044_o;
  assign n3046_o = n2989_o[87:80];
  /* b18.vhd:823:17  */
  assign n3047_o = n3020_o ? n1778_o : n3046_o;
  assign n3048_o = n2989_o[95:88];
  /* b18.vhd:823:17  */
  assign n3049_o = n3021_o ? n1778_o : n3048_o;
  assign n3050_o = n2989_o[103:96];
  /* b18.vhd:823:17  */
  assign n3051_o = n3022_o ? n1778_o : n3050_o;
  assign n3052_o = n2989_o[111:104];
  /* b18.vhd:823:17  */
  assign n3053_o = n3023_o ? n1778_o : n3052_o;
  assign n3054_o = n2989_o[119:112];
  /* b18.vhd:823:17  */
  assign n3055_o = n3024_o ? n1778_o : n3054_o;
  assign n3056_o = n2989_o[127:120];
  /* b18.vhd:823:17  */
  assign n3057_o = n3025_o ? n1778_o : n3056_o;
  assign n3058_o = {n3057_o, n3055_o, n3053_o, n3051_o, n3049_o, n3047_o, n3045_o, n3043_o, n3041_o, n3039_o, n3037_o, n3035_o, n3033_o, n3031_o, n3029_o, n3027_o};
  /* b18.vhd:845:13  */
  assign n3059_o = n1810_o[3];
  /* b18.vhd:845:13  */
  assign n3060_o = ~n3059_o;
  /* b18.vhd:845:13  */
  assign n3061_o = n1810_o[2];
  /* b18.vhd:845:13  */
  assign n3062_o = ~n3061_o;
  /* b18.vhd:845:13  */
  assign n3063_o = n3060_o & n3062_o;
  /* b18.vhd:845:13  */
  assign n3064_o = n3060_o & n3061_o;
  /* b18.vhd:845:13  */
  assign n3065_o = n3059_o & n3062_o;
  /* b18.vhd:845:13  */
  assign n3066_o = n3059_o & n3061_o;
  /* b18.vhd:845:13  */
  assign n3067_o = n1810_o[1];
  /* b18.vhd:845:13  */
  assign n3068_o = ~n3067_o;
  /* b18.vhd:845:13  */
  assign n3069_o = n3063_o & n3068_o;
  /* b18.vhd:845:13  */
  assign n3070_o = n3063_o & n3067_o;
  /* b18.vhd:845:13  */
  assign n3071_o = n3064_o & n3068_o;
  /* b18.vhd:845:13  */
  assign n3072_o = n3064_o & n3067_o;
  /* b18.vhd:845:13  */
  assign n3073_o = n3065_o & n3068_o;
  /* b18.vhd:845:13  */
  assign n3074_o = n3065_o & n3067_o;
  /* b18.vhd:845:13  */
  assign n3075_o = n3066_o & n3068_o;
  /* b18.vhd:845:13  */
  assign n3076_o = n3066_o & n3067_o;
  /* b18.vhd:845:13  */
  assign n3077_o = n1810_o[0];
  /* b18.vhd:845:13  */
  assign n3078_o = ~n3077_o;
  /* b18.vhd:845:13  */
  assign n3079_o = n3069_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3080_o = n3069_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3081_o = n3070_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3082_o = n3070_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3083_o = n3071_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3084_o = n3071_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3085_o = n3072_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3086_o = n3072_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3087_o = n3073_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3088_o = n3073_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3089_o = n3074_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3090_o = n3074_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3091_o = n3075_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3092_o = n3075_o & n3077_o;
  /* b18.vhd:845:13  */
  assign n3093_o = n3076_o & n3078_o;
  /* b18.vhd:845:13  */
  assign n3094_o = n3076_o & n3077_o;
  assign n3095_o = p1_instqueue[7:0];
  /* b18.vhd:845:13  */
  assign n3096_o = n3079_o ? n1812_o : n3095_o;
  assign n3097_o = p1_instqueue[15:8];
  /* b18.vhd:845:13  */
  assign n3098_o = n3080_o ? n1812_o : n3097_o;
  assign n3099_o = p1_instqueue[23:16];
  /* b18.vhd:845:13  */
  assign n3100_o = n3081_o ? n1812_o : n3099_o;
  assign n3101_o = p1_instqueue[31:24];
  /* b18.vhd:845:13  */
  assign n3102_o = n3082_o ? n1812_o : n3101_o;
  assign n3103_o = p1_instqueue[39:32];
  /* b18.vhd:845:13  */
  assign n3104_o = n3083_o ? n1812_o : n3103_o;
  assign n3105_o = p1_instqueue[47:40];
  /* b18.vhd:845:13  */
  assign n3106_o = n3084_o ? n1812_o : n3105_o;
  assign n3107_o = p1_instqueue[55:48];
  /* b18.vhd:845:13  */
  assign n3108_o = n3085_o ? n1812_o : n3107_o;
  assign n3109_o = p1_instqueue[63:56];
  /* b18.vhd:845:13  */
  assign n3110_o = n3086_o ? n1812_o : n3109_o;
  assign n3111_o = p1_instqueue[71:64];
  /* b18.vhd:845:13  */
  assign n3112_o = n3087_o ? n1812_o : n3111_o;
  assign n3113_o = p1_instqueue[79:72];
  /* b18.vhd:845:13  */
  assign n3114_o = n3088_o ? n1812_o : n3113_o;
  assign n3115_o = p1_instqueue[87:80];
  /* b18.vhd:845:13  */
  assign n3116_o = n3089_o ? n1812_o : n3115_o;
  assign n3117_o = p1_instqueue[95:88];
  /* b18.vhd:845:13  */
  assign n3118_o = n3090_o ? n1812_o : n3117_o;
  assign n3119_o = p1_instqueue[103:96];
  /* b18.vhd:845:13  */
  assign n3120_o = n3091_o ? n1812_o : n3119_o;
  assign n3121_o = p1_instqueue[111:104];
  /* b18.vhd:845:13  */
  assign n3122_o = n3092_o ? n1812_o : n3121_o;
  assign n3123_o = p1_instqueue[119:112];
  /* b18.vhd:845:13  */
  assign n3124_o = n3093_o ? n1812_o : n3123_o;
  assign n3125_o = p1_instqueue[127:120];
  /* b18.vhd:845:13  */
  assign n3126_o = n3094_o ? n1812_o : n3125_o;
  assign n3127_o = {n3126_o, n3124_o, n3122_o, n3120_o, n3118_o, n3116_o, n3114_o, n3112_o, n3110_o, n3108_o, n3106_o, n3104_o, n3102_o, n3100_o, n3098_o, n3096_o};
  /* b18.vhd:847:13  */
  assign n3128_o = n1818_o[3];
  /* b18.vhd:847:13  */
  assign n3129_o = ~n3128_o;
  /* b18.vhd:847:13  */
  assign n3130_o = n1818_o[2];
  /* b18.vhd:847:13  */
  assign n3131_o = ~n3130_o;
  /* b18.vhd:847:13  */
  assign n3132_o = n3129_o & n3131_o;
  /* b18.vhd:847:13  */
  assign n3133_o = n3129_o & n3130_o;
  /* b18.vhd:847:13  */
  assign n3134_o = n3128_o & n3131_o;
  /* b18.vhd:847:13  */
  assign n3135_o = n3128_o & n3130_o;
  /* b18.vhd:847:13  */
  assign n3136_o = n1818_o[1];
  /* b18.vhd:847:13  */
  assign n3137_o = ~n3136_o;
  /* b18.vhd:847:13  */
  assign n3138_o = n3132_o & n3137_o;
  /* b18.vhd:847:13  */
  assign n3139_o = n3132_o & n3136_o;
  /* b18.vhd:847:13  */
  assign n3140_o = n3133_o & n3137_o;
  /* b18.vhd:847:13  */
  assign n3141_o = n3133_o & n3136_o;
  /* b18.vhd:847:13  */
  assign n3142_o = n3134_o & n3137_o;
  /* b18.vhd:847:13  */
  assign n3143_o = n3134_o & n3136_o;
  /* b18.vhd:847:13  */
  assign n3144_o = n3135_o & n3137_o;
  /* b18.vhd:847:13  */
  assign n3145_o = n3135_o & n3136_o;
  /* b18.vhd:847:13  */
  assign n3146_o = n1818_o[0];
  /* b18.vhd:847:13  */
  assign n3147_o = ~n3146_o;
  /* b18.vhd:847:13  */
  assign n3148_o = n3138_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3149_o = n3138_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3150_o = n3139_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3151_o = n3139_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3152_o = n3140_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3153_o = n3140_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3154_o = n3141_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3155_o = n3141_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3156_o = n3142_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3157_o = n3142_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3158_o = n3143_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3159_o = n3143_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3160_o = n3144_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3161_o = n3144_o & n3146_o;
  /* b18.vhd:847:13  */
  assign n3162_o = n3145_o & n3147_o;
  /* b18.vhd:847:13  */
  assign n3163_o = n3145_o & n3146_o;
  assign n3164_o = n3127_o[7:0];
  /* b18.vhd:847:13  */
  assign n3165_o = n3148_o ? n1822_o : n3164_o;
  assign n3166_o = n3127_o[15:8];
  /* b18.vhd:847:13  */
  assign n3167_o = n3149_o ? n1822_o : n3166_o;
  assign n3168_o = n3127_o[23:16];
  /* b18.vhd:847:13  */
  assign n3169_o = n3150_o ? n1822_o : n3168_o;
  assign n3170_o = n3127_o[31:24];
  /* b18.vhd:847:13  */
  assign n3171_o = n3151_o ? n1822_o : n3170_o;
  assign n3172_o = n3127_o[39:32];
  /* b18.vhd:847:13  */
  assign n3173_o = n3152_o ? n1822_o : n3172_o;
  assign n3174_o = n3127_o[47:40];
  /* b18.vhd:847:13  */
  assign n3175_o = n3153_o ? n1822_o : n3174_o;
  assign n3176_o = n3127_o[55:48];
  /* b18.vhd:847:13  */
  assign n3177_o = n3154_o ? n1822_o : n3176_o;
  assign n3178_o = n3127_o[63:56];
  /* b18.vhd:847:13  */
  assign n3179_o = n3155_o ? n1822_o : n3178_o;
  assign n3180_o = n3127_o[71:64];
  /* b18.vhd:847:13  */
  assign n3181_o = n3156_o ? n1822_o : n3180_o;
  assign n3182_o = n3127_o[79:72];
  /* b18.vhd:847:13  */
  assign n3183_o = n3157_o ? n1822_o : n3182_o;
  assign n3184_o = n3127_o[87:80];
  /* b18.vhd:847:13  */
  assign n3185_o = n3158_o ? n1822_o : n3184_o;
  assign n3186_o = n3127_o[95:88];
  /* b18.vhd:847:13  */
  assign n3187_o = n3159_o ? n1822_o : n3186_o;
  assign n3188_o = n3127_o[103:96];
  /* b18.vhd:847:13  */
  assign n3189_o = n3160_o ? n1822_o : n3188_o;
  assign n3190_o = n3127_o[111:104];
  /* b18.vhd:847:13  */
  assign n3191_o = n3161_o ? n1822_o : n3190_o;
  assign n3192_o = n3127_o[119:112];
  /* b18.vhd:847:13  */
  assign n3193_o = n3162_o ? n1822_o : n3192_o;
  assign n3194_o = n3127_o[127:120];
  /* b18.vhd:847:13  */
  assign n3195_o = n3163_o ? n1822_o : n3194_o;
  assign n3196_o = {n3195_o, n3193_o, n3191_o, n3189_o, n3187_o, n3185_o, n3183_o, n3181_o, n3179_o, n3177_o, n3175_o, n3173_o, n3171_o, n3169_o, n3167_o, n3165_o};
  /* b18.vhd:847:23  */
  assign n3197_o = p1_instqueue[7:0];
  /* b18.vhd:847:13  */
  assign n3198_o = p1_instqueue[15:8];
  assign n3199_o = p1_instqueue[23:16];
  assign n3200_o = p1_instqueue[31:24];
  assign n3201_o = p1_instqueue[39:32];
  assign n3202_o = p1_instqueue[47:40];
  assign n3203_o = p1_instqueue[55:48];
  assign n3204_o = p1_instqueue[63:56];
  assign n3205_o = p1_instqueue[71:64];
  assign n3206_o = p1_instqueue[79:72];
  assign n3207_o = p1_instqueue[87:80];
  assign n3208_o = p1_instqueue[95:88];
  assign n3209_o = p1_instqueue[103:96];
  assign n3210_o = p1_instqueue[111:104];
  assign n3211_o = p1_instqueue[119:112];
  assign n3212_o = p1_instqueue[127:120];
  /* b18.vhd:852:27  */
  assign n3213_o = n1835_o[1:0];
  /* b18.vhd:852:27  */
  always @*
    case (n3213_o)
      2'b00: n3214_o = n3197_o;
      2'b01: n3214_o = n3198_o;
      2'b10: n3214_o = n3199_o;
      2'b11: n3214_o = n3200_o;
    endcase
  /* b18.vhd:852:27  */
  assign n3215_o = n1835_o[1:0];
  /* b18.vhd:852:27  */
  always @*
    case (n3215_o)
      2'b00: n3216_o = n3201_o;
      2'b01: n3216_o = n3202_o;
      2'b10: n3216_o = n3203_o;
      2'b11: n3216_o = n3204_o;
    endcase
  /* b18.vhd:852:27  */
  assign n3217_o = n1835_o[1:0];
  /* b18.vhd:852:27  */
  always @*
    case (n3217_o)
      2'b00: n3218_o = n3205_o;
      2'b01: n3218_o = n3206_o;
      2'b10: n3218_o = n3207_o;
      2'b11: n3218_o = n3208_o;
    endcase
  /* b18.vhd:852:27  */
  assign n3219_o = n1835_o[1:0];
  /* b18.vhd:852:27  */
  always @*
    case (n3219_o)
      2'b00: n3220_o = n3209_o;
      2'b01: n3220_o = n3210_o;
      2'b10: n3220_o = n3211_o;
      2'b11: n3220_o = n3212_o;
    endcase
  /* b18.vhd:852:27  */
  assign n3221_o = n1835_o[3:2];
  /* b18.vhd:852:27  */
  always @*
    case (n3221_o)
      2'b00: n3222_o = n3214_o;
      2'b01: n3222_o = n3216_o;
      2'b10: n3222_o = n3218_o;
      2'b11: n3222_o = n3220_o;
    endcase
  /* b18.vhd:852:27  */
  assign n3223_o = p1_instqueue[7:0];
  /* b18.vhd:852:28  */
  assign n3224_o = p1_instqueue[15:8];
  assign n3225_o = p1_instqueue[23:16];
  assign n3226_o = p1_instqueue[31:24];
  assign n3227_o = p1_instqueue[39:32];
  assign n3228_o = p1_instqueue[47:40];
  assign n3229_o = p1_instqueue[55:48];
  assign n3230_o = p1_instqueue[63:56];
  assign n3231_o = p1_instqueue[71:64];
  assign n3232_o = p1_instqueue[79:72];
  assign n3233_o = p1_instqueue[87:80];
  assign n3234_o = p1_instqueue[95:88];
  assign n3235_o = p1_instqueue[103:96];
  assign n3236_o = p1_instqueue[111:104];
  assign n3237_o = p1_instqueue[119:112];
  assign n3238_o = p1_instqueue[127:120];
  /* b18.vhd:866:37  */
  assign n3239_o = n1866_o[1:0];
  /* b18.vhd:866:37  */
  always @*
    case (n3239_o)
      2'b00: n3240_o = n3223_o;
      2'b01: n3240_o = n3224_o;
      2'b10: n3240_o = n3225_o;
      2'b11: n3240_o = n3226_o;
    endcase
  /* b18.vhd:866:37  */
  assign n3241_o = n1866_o[1:0];
  /* b18.vhd:866:37  */
  always @*
    case (n3241_o)
      2'b00: n3242_o = n3227_o;
      2'b01: n3242_o = n3228_o;
      2'b10: n3242_o = n3229_o;
      2'b11: n3242_o = n3230_o;
    endcase
  /* b18.vhd:866:37  */
  assign n3243_o = n1866_o[1:0];
  /* b18.vhd:866:37  */
  always @*
    case (n3243_o)
      2'b00: n3244_o = n3231_o;
      2'b01: n3244_o = n3232_o;
      2'b10: n3244_o = n3233_o;
      2'b11: n3244_o = n3234_o;
    endcase
  /* b18.vhd:866:37  */
  assign n3245_o = n1866_o[1:0];
  /* b18.vhd:866:37  */
  always @*
    case (n3245_o)
      2'b00: n3246_o = n3235_o;
      2'b01: n3246_o = n3236_o;
      2'b10: n3246_o = n3237_o;
      2'b11: n3246_o = n3238_o;
    endcase
  /* b18.vhd:866:37  */
  assign n3247_o = n1866_o[3:2];
  /* b18.vhd:866:37  */
  always @*
    case (n3247_o)
      2'b00: n3248_o = n3240_o;
      2'b01: n3248_o = n3242_o;
      2'b10: n3248_o = n3244_o;
      2'b11: n3248_o = n3246_o;
    endcase
  /* b18.vhd:866:37  */
  assign n3249_o = p1_instqueue[7:0];
  /* b18.vhd:866:60  */
  assign n3250_o = p1_instqueue[15:8];
  assign n3251_o = p1_instqueue[23:16];
  assign n3252_o = p1_instqueue[31:24];
  assign n3253_o = p1_instqueue[39:32];
  assign n3254_o = p1_instqueue[47:40];
  assign n3255_o = p1_instqueue[55:48];
  assign n3256_o = p1_instqueue[63:56];
  assign n3257_o = p1_instqueue[71:64];
  assign n3258_o = p1_instqueue[79:72];
  assign n3259_o = p1_instqueue[87:80];
  assign n3260_o = p1_instqueue[95:88];
  assign n3261_o = p1_instqueue[103:96];
  assign n3262_o = p1_instqueue[111:104];
  assign n3263_o = p1_instqueue[119:112];
  assign n3264_o = p1_instqueue[127:120];
  /* b18.vhd:867:88  */
  assign n3265_o = n1878_o[1:0];
  /* b18.vhd:867:88  */
  always @*
    case (n3265_o)
      2'b00: n3266_o = n3249_o;
      2'b01: n3266_o = n3250_o;
      2'b10: n3266_o = n3251_o;
      2'b11: n3266_o = n3252_o;
    endcase
  /* b18.vhd:867:88  */
  assign n3267_o = n1878_o[1:0];
  /* b18.vhd:867:88  */
  always @*
    case (n3267_o)
      2'b00: n3268_o = n3253_o;
      2'b01: n3268_o = n3254_o;
      2'b10: n3268_o = n3255_o;
      2'b11: n3268_o = n3256_o;
    endcase
  /* b18.vhd:867:88  */
  assign n3269_o = n1878_o[1:0];
  /* b18.vhd:867:88  */
  always @*
    case (n3269_o)
      2'b00: n3270_o = n3257_o;
      2'b01: n3270_o = n3258_o;
      2'b10: n3270_o = n3259_o;
      2'b11: n3270_o = n3260_o;
    endcase
  /* b18.vhd:867:88  */
  assign n3271_o = n1878_o[1:0];
  /* b18.vhd:867:88  */
  always @*
    case (n3271_o)
      2'b00: n3272_o = n3261_o;
      2'b01: n3272_o = n3262_o;
      2'b10: n3272_o = n3263_o;
      2'b11: n3272_o = n3264_o;
    endcase
  /* b18.vhd:867:88  */
  assign n3273_o = n1878_o[3:2];
  /* b18.vhd:867:88  */
  always @*
    case (n3273_o)
      2'b00: n3274_o = n3266_o;
      2'b01: n3274_o = n3268_o;
      2'b10: n3274_o = n3270_o;
      2'b11: n3274_o = n3272_o;
    endcase
  /* b18.vhd:867:88  */
  assign n3275_o = p1_instqueue[7:0];
  /* b18.vhd:867:111  */
  assign n3276_o = p1_instqueue[15:8];
  assign n3277_o = p1_instqueue[23:16];
  assign n3278_o = p1_instqueue[31:24];
  assign n3279_o = p1_instqueue[39:32];
  assign n3280_o = p1_instqueue[47:40];
  assign n3281_o = p1_instqueue[55:48];
  assign n3282_o = p1_instqueue[63:56];
  assign n3283_o = p1_instqueue[71:64];
  assign n3284_o = p1_instqueue[79:72];
  assign n3285_o = p1_instqueue[87:80];
  assign n3286_o = p1_instqueue[95:88];
  assign n3287_o = p1_instqueue[103:96];
  assign n3288_o = p1_instqueue[111:104];
  assign n3289_o = p1_instqueue[119:112];
  assign n3290_o = p1_instqueue[127:120];
  /* b18.vhd:870:78  */
  assign n3291_o = n1891_o[1:0];
  /* b18.vhd:870:78  */
  always @*
    case (n3291_o)
      2'b00: n3292_o = n3275_o;
      2'b01: n3292_o = n3276_o;
      2'b10: n3292_o = n3277_o;
      2'b11: n3292_o = n3278_o;
    endcase
  /* b18.vhd:870:78  */
  assign n3293_o = n1891_o[1:0];
  /* b18.vhd:870:78  */
  always @*
    case (n3293_o)
      2'b00: n3294_o = n3279_o;
      2'b01: n3294_o = n3280_o;
      2'b10: n3294_o = n3281_o;
      2'b11: n3294_o = n3282_o;
    endcase
  /* b18.vhd:870:78  */
  assign n3295_o = n1891_o[1:0];
  /* b18.vhd:870:78  */
  always @*
    case (n3295_o)
      2'b00: n3296_o = n3283_o;
      2'b01: n3296_o = n3284_o;
      2'b10: n3296_o = n3285_o;
      2'b11: n3296_o = n3286_o;
    endcase
  /* b18.vhd:870:78  */
  assign n3297_o = n1891_o[1:0];
  /* b18.vhd:870:78  */
  always @*
    case (n3297_o)
      2'b00: n3298_o = n3287_o;
      2'b01: n3298_o = n3288_o;
      2'b10: n3298_o = n3289_o;
      2'b11: n3298_o = n3290_o;
    endcase
  /* b18.vhd:870:78  */
  assign n3299_o = n1891_o[3:2];
  /* b18.vhd:870:78  */
  always @*
    case (n3299_o)
      2'b00: n3300_o = n3292_o;
      2'b01: n3300_o = n3294_o;
      2'b10: n3300_o = n3296_o;
      2'b11: n3300_o = n3298_o;
    endcase
  /* b18.vhd:870:78  */
  assign n3301_o = p1_instqueue[7:0];
  /* b18.vhd:870:100  */
  assign n3302_o = p1_instqueue[15:8];
  assign n3303_o = p1_instqueue[23:16];
  assign n3304_o = p1_instqueue[31:24];
  assign n3305_o = p1_instqueue[39:32];
  assign n3306_o = p1_instqueue[47:40];
  assign n3307_o = p1_instqueue[55:48];
  assign n3308_o = p1_instqueue[63:56];
  assign n3309_o = p1_instqueue[71:64];
  assign n3310_o = p1_instqueue[79:72];
  assign n3311_o = p1_instqueue[87:80];
  assign n3312_o = p1_instqueue[95:88];
  assign n3313_o = p1_instqueue[103:96];
  assign n3314_o = p1_instqueue[111:104];
  assign n3315_o = p1_instqueue[119:112];
  assign n3316_o = p1_instqueue[127:120];
  /* b18.vhd:881:74  */
  assign n3317_o = n1919_o[1:0];
  /* b18.vhd:881:74  */
  always @*
    case (n3317_o)
      2'b00: n3318_o = n3301_o;
      2'b01: n3318_o = n3302_o;
      2'b10: n3318_o = n3303_o;
      2'b11: n3318_o = n3304_o;
    endcase
  /* b18.vhd:881:74  */
  assign n3319_o = n1919_o[1:0];
  /* b18.vhd:881:74  */
  always @*
    case (n3319_o)
      2'b00: n3320_o = n3305_o;
      2'b01: n3320_o = n3306_o;
      2'b10: n3320_o = n3307_o;
      2'b11: n3320_o = n3308_o;
    endcase
  /* b18.vhd:881:74  */
  assign n3321_o = n1919_o[1:0];
  /* b18.vhd:881:74  */
  always @*
    case (n3321_o)
      2'b00: n3322_o = n3309_o;
      2'b01: n3322_o = n3310_o;
      2'b10: n3322_o = n3311_o;
      2'b11: n3322_o = n3312_o;
    endcase
  /* b18.vhd:881:74  */
  assign n3323_o = n1919_o[1:0];
  /* b18.vhd:881:74  */
  always @*
    case (n3323_o)
      2'b00: n3324_o = n3313_o;
      2'b01: n3324_o = n3314_o;
      2'b10: n3324_o = n3315_o;
      2'b11: n3324_o = n3316_o;
    endcase
  /* b18.vhd:881:74  */
  assign n3325_o = n1919_o[3:2];
  /* b18.vhd:881:74  */
  always @*
    case (n3325_o)
      2'b00: n3326_o = n3318_o;
      2'b01: n3326_o = n3320_o;
      2'b10: n3326_o = n3322_o;
      2'b11: n3326_o = n3324_o;
    endcase
  /* b18.vhd:881:74  */
  assign n3327_o = p1_instqueue[7:0];
  /* b18.vhd:881:96  */
  assign n3328_o = p1_instqueue[15:8];
  assign n3329_o = p1_instqueue[23:16];
  assign n3330_o = p1_instqueue[31:24];
  assign n3331_o = p1_instqueue[39:32];
  assign n3332_o = p1_instqueue[47:40];
  assign n3333_o = p1_instqueue[55:48];
  assign n3334_o = p1_instqueue[63:56];
  assign n3335_o = p1_instqueue[71:64];
  assign n3336_o = p1_instqueue[79:72];
  assign n3337_o = p1_instqueue[87:80];
  assign n3338_o = p1_instqueue[95:88];
  assign n3339_o = p1_instqueue[103:96];
  assign n3340_o = p1_instqueue[111:104];
  assign n3341_o = p1_instqueue[119:112];
  assign n3342_o = p1_instqueue[127:120];
  /* b18.vhd:901:41  */
  assign n3343_o = n1963_o[1:0];
  /* b18.vhd:901:41  */
  always @*
    case (n3343_o)
      2'b00: n3344_o = n3327_o;
      2'b01: n3344_o = n3328_o;
      2'b10: n3344_o = n3329_o;
      2'b11: n3344_o = n3330_o;
    endcase
  /* b18.vhd:901:41  */
  assign n3345_o = n1963_o[1:0];
  /* b18.vhd:901:41  */
  always @*
    case (n3345_o)
      2'b00: n3346_o = n3331_o;
      2'b01: n3346_o = n3332_o;
      2'b10: n3346_o = n3333_o;
      2'b11: n3346_o = n3334_o;
    endcase
  /* b18.vhd:901:41  */
  assign n3347_o = n1963_o[1:0];
  /* b18.vhd:901:41  */
  always @*
    case (n3347_o)
      2'b00: n3348_o = n3335_o;
      2'b01: n3348_o = n3336_o;
      2'b10: n3348_o = n3337_o;
      2'b11: n3348_o = n3338_o;
    endcase
  /* b18.vhd:901:41  */
  assign n3349_o = n1963_o[1:0];
  /* b18.vhd:901:41  */
  always @*
    case (n3349_o)
      2'b00: n3350_o = n3339_o;
      2'b01: n3350_o = n3340_o;
      2'b10: n3350_o = n3341_o;
      2'b11: n3350_o = n3342_o;
    endcase
  /* b18.vhd:901:41  */
  assign n3351_o = n1963_o[3:2];
  /* b18.vhd:901:41  */
  always @*
    case (n3351_o)
      2'b00: n3352_o = n3344_o;
      2'b01: n3352_o = n3346_o;
      2'b10: n3352_o = n3348_o;
      2'b11: n3352_o = n3350_o;
    endcase
  /* b18.vhd:901:41  */
  assign n3353_o = p1_instqueue[7:0];
  /* b18.vhd:901:63  */
  assign n3354_o = p1_instqueue[15:8];
  assign n3355_o = p1_instqueue[23:16];
  assign n3356_o = p1_instqueue[31:24];
  assign n3357_o = p1_instqueue[39:32];
  assign n3358_o = p1_instqueue[47:40];
  assign n3359_o = p1_instqueue[55:48];
  assign n3360_o = p1_instqueue[63:56];
  assign n3361_o = p1_instqueue[71:64];
  assign n3362_o = p1_instqueue[79:72];
  assign n3363_o = p1_instqueue[87:80];
  assign n3364_o = p1_instqueue[95:88];
  assign n3365_o = p1_instqueue[103:96];
  assign n3366_o = p1_instqueue[111:104];
  assign n3367_o = p1_instqueue[119:112];
  assign n3368_o = p1_instqueue[127:120];
  /* b18.vhd:901:90  */
  assign n3369_o = n1973_o[1:0];
  /* b18.vhd:901:90  */
  always @*
    case (n3369_o)
      2'b00: n3370_o = n3353_o;
      2'b01: n3370_o = n3354_o;
      2'b10: n3370_o = n3355_o;
      2'b11: n3370_o = n3356_o;
    endcase
  /* b18.vhd:901:90  */
  assign n3371_o = n1973_o[1:0];
  /* b18.vhd:901:90  */
  always @*
    case (n3371_o)
      2'b00: n3372_o = n3357_o;
      2'b01: n3372_o = n3358_o;
      2'b10: n3372_o = n3359_o;
      2'b11: n3372_o = n3360_o;
    endcase
  /* b18.vhd:901:90  */
  assign n3373_o = n1973_o[1:0];
  /* b18.vhd:901:90  */
  always @*
    case (n3373_o)
      2'b00: n3374_o = n3361_o;
      2'b01: n3374_o = n3362_o;
      2'b10: n3374_o = n3363_o;
      2'b11: n3374_o = n3364_o;
    endcase
  /* b18.vhd:901:90  */
  assign n3375_o = n1973_o[1:0];
  /* b18.vhd:901:90  */
  always @*
    case (n3375_o)
      2'b00: n3376_o = n3365_o;
      2'b01: n3376_o = n3366_o;
      2'b10: n3376_o = n3367_o;
      2'b11: n3376_o = n3368_o;
    endcase
  /* b18.vhd:901:90  */
  assign n3377_o = n1973_o[3:2];
  /* b18.vhd:901:90  */
  always @*
    case (n3377_o)
      2'b00: n3378_o = n3370_o;
      2'b01: n3378_o = n3372_o;
      2'b10: n3378_o = n3374_o;
      2'b11: n3378_o = n3376_o;
    endcase
  /* b18.vhd:901:90  */
  assign n3379_o = p1_instqueue[7:0];
  /* b18.vhd:901:113  */
  assign n3380_o = p1_instqueue[15:8];
  assign n3381_o = p1_instqueue[23:16];
  assign n3382_o = p1_instqueue[31:24];
  assign n3383_o = p1_instqueue[39:32];
  assign n3384_o = p1_instqueue[47:40];
  assign n3385_o = p1_instqueue[55:48];
  assign n3386_o = p1_instqueue[63:56];
  assign n3387_o = p1_instqueue[71:64];
  assign n3388_o = p1_instqueue[79:72];
  assign n3389_o = p1_instqueue[87:80];
  assign n3390_o = p1_instqueue[95:88];
  assign n3391_o = p1_instqueue[103:96];
  assign n3392_o = p1_instqueue[111:104];
  assign n3393_o = p1_instqueue[119:112];
  assign n3394_o = p1_instqueue[127:120];
  /* b18.vhd:901:140  */
  assign n3395_o = n1984_o[1:0];
  /* b18.vhd:901:140  */
  always @*
    case (n3395_o)
      2'b00: n3396_o = n3379_o;
      2'b01: n3396_o = n3380_o;
      2'b10: n3396_o = n3381_o;
      2'b11: n3396_o = n3382_o;
    endcase
  /* b18.vhd:901:140  */
  assign n3397_o = n1984_o[1:0];
  /* b18.vhd:901:140  */
  always @*
    case (n3397_o)
      2'b00: n3398_o = n3383_o;
      2'b01: n3398_o = n3384_o;
      2'b10: n3398_o = n3385_o;
      2'b11: n3398_o = n3386_o;
    endcase
  /* b18.vhd:901:140  */
  assign n3399_o = n1984_o[1:0];
  /* b18.vhd:901:140  */
  always @*
    case (n3399_o)
      2'b00: n3400_o = n3387_o;
      2'b01: n3400_o = n3388_o;
      2'b10: n3400_o = n3389_o;
      2'b11: n3400_o = n3390_o;
    endcase
  /* b18.vhd:901:140  */
  assign n3401_o = n1984_o[1:0];
  /* b18.vhd:901:140  */
  always @*
    case (n3401_o)
      2'b00: n3402_o = n3391_o;
      2'b01: n3402_o = n3392_o;
      2'b10: n3402_o = n3393_o;
      2'b11: n3402_o = n3394_o;
    endcase
  /* b18.vhd:901:140  */
  assign n3403_o = n1984_o[3:2];
  /* b18.vhd:901:140  */
  always @*
    case (n3403_o)
      2'b00: n3404_o = n3396_o;
      2'b01: n3404_o = n3398_o;
      2'b10: n3404_o = n3400_o;
      2'b11: n3404_o = n3402_o;
    endcase
  /* b18.vhd:901:140  */
  assign n3405_o = p1_instqueue[7:0];
  /* b18.vhd:901:163  */
  assign n3406_o = p1_instqueue[15:8];
  assign n3407_o = p1_instqueue[23:16];
  assign n3408_o = p1_instqueue[31:24];
  assign n3409_o = p1_instqueue[39:32];
  assign n3410_o = p1_instqueue[47:40];
  assign n3411_o = p1_instqueue[55:48];
  assign n3412_o = p1_instqueue[63:56];
  assign n3413_o = p1_instqueue[71:64];
  assign n3414_o = p1_instqueue[79:72];
  assign n3415_o = p1_instqueue[87:80];
  assign n3416_o = p1_instqueue[95:88];
  assign n3417_o = p1_instqueue[103:96];
  assign n3418_o = p1_instqueue[111:104];
  assign n3419_o = p1_instqueue[119:112];
  assign n3420_o = p1_instqueue[127:120];
  /* b18.vhd:901:189  */
  assign n3421_o = n1995_o[1:0];
  /* b18.vhd:901:189  */
  always @*
    case (n3421_o)
      2'b00: n3422_o = n3405_o;
      2'b01: n3422_o = n3406_o;
      2'b10: n3422_o = n3407_o;
      2'b11: n3422_o = n3408_o;
    endcase
  /* b18.vhd:901:189  */
  assign n3423_o = n1995_o[1:0];
  /* b18.vhd:901:189  */
  always @*
    case (n3423_o)
      2'b00: n3424_o = n3409_o;
      2'b01: n3424_o = n3410_o;
      2'b10: n3424_o = n3411_o;
      2'b11: n3424_o = n3412_o;
    endcase
  /* b18.vhd:901:189  */
  assign n3425_o = n1995_o[1:0];
  /* b18.vhd:901:189  */
  always @*
    case (n3425_o)
      2'b00: n3426_o = n3413_o;
      2'b01: n3426_o = n3414_o;
      2'b10: n3426_o = n3415_o;
      2'b11: n3426_o = n3416_o;
    endcase
  /* b18.vhd:901:189  */
  assign n3427_o = n1995_o[1:0];
  /* b18.vhd:901:189  */
  always @*
    case (n3427_o)
      2'b00: n3428_o = n3417_o;
      2'b01: n3428_o = n3418_o;
      2'b10: n3428_o = n3419_o;
      2'b11: n3428_o = n3420_o;
    endcase
  /* b18.vhd:901:189  */
  assign n3429_o = n1995_o[3:2];
  /* b18.vhd:901:189  */
  always @*
    case (n3429_o)
      2'b00: n3430_o = n3422_o;
      2'b01: n3430_o = n3424_o;
      2'b10: n3430_o = n3426_o;
      2'b11: n3430_o = n3428_o;
    endcase
  /* b18.vhd:901:189  */
  assign n3431_o = p1_instqueue[7:0];
  /* b18.vhd:901:210  */
  assign n3432_o = p1_instqueue[15:8];
  assign n3433_o = p1_instqueue[23:16];
  assign n3434_o = p1_instqueue[31:24];
  assign n3435_o = p1_instqueue[39:32];
  assign n3436_o = p1_instqueue[47:40];
  assign n3437_o = p1_instqueue[55:48];
  assign n3438_o = p1_instqueue[63:56];
  assign n3439_o = p1_instqueue[71:64];
  assign n3440_o = p1_instqueue[79:72];
  assign n3441_o = p1_instqueue[87:80];
  assign n3442_o = p1_instqueue[95:88];
  assign n3443_o = p1_instqueue[103:96];
  assign n3444_o = p1_instqueue[111:104];
  assign n3445_o = p1_instqueue[119:112];
  assign n3446_o = p1_instqueue[127:120];
  /* b18.vhd:912:41  */
  assign n3447_o = n2025_o[1:0];
  /* b18.vhd:912:41  */
  always @*
    case (n3447_o)
      2'b00: n3448_o = n3431_o;
      2'b01: n3448_o = n3432_o;
      2'b10: n3448_o = n3433_o;
      2'b11: n3448_o = n3434_o;
    endcase
  /* b18.vhd:912:41  */
  assign n3449_o = n2025_o[1:0];
  /* b18.vhd:912:41  */
  always @*
    case (n3449_o)
      2'b00: n3450_o = n3435_o;
      2'b01: n3450_o = n3436_o;
      2'b10: n3450_o = n3437_o;
      2'b11: n3450_o = n3438_o;
    endcase
  /* b18.vhd:912:41  */
  assign n3451_o = n2025_o[1:0];
  /* b18.vhd:912:41  */
  always @*
    case (n3451_o)
      2'b00: n3452_o = n3439_o;
      2'b01: n3452_o = n3440_o;
      2'b10: n3452_o = n3441_o;
      2'b11: n3452_o = n3442_o;
    endcase
  /* b18.vhd:912:41  */
  assign n3453_o = n2025_o[1:0];
  /* b18.vhd:912:41  */
  always @*
    case (n3453_o)
      2'b00: n3454_o = n3443_o;
      2'b01: n3454_o = n3444_o;
      2'b10: n3454_o = n3445_o;
      2'b11: n3454_o = n3446_o;
    endcase
  /* b18.vhd:912:41  */
  assign n3455_o = n2025_o[3:2];
  /* b18.vhd:912:41  */
  always @*
    case (n3455_o)
      2'b00: n3456_o = n3448_o;
      2'b01: n3456_o = n3450_o;
      2'b10: n3456_o = n3452_o;
      2'b11: n3456_o = n3454_o;
    endcase
  /* b18.vhd:912:41  */
  assign n3457_o = p1_instqueue[7:0];
  /* b18.vhd:912:63  */
  assign n3458_o = p1_instqueue[15:8];
  assign n3459_o = p1_instqueue[23:16];
  assign n3460_o = p1_instqueue[31:24];
  assign n3461_o = p1_instqueue[39:32];
  assign n3462_o = p1_instqueue[47:40];
  assign n3463_o = p1_instqueue[55:48];
  assign n3464_o = p1_instqueue[63:56];
  assign n3465_o = p1_instqueue[71:64];
  assign n3466_o = p1_instqueue[79:72];
  assign n3467_o = p1_instqueue[87:80];
  assign n3468_o = p1_instqueue[95:88];
  assign n3469_o = p1_instqueue[103:96];
  assign n3470_o = p1_instqueue[111:104];
  assign n3471_o = p1_instqueue[119:112];
  assign n3472_o = p1_instqueue[127:120];
  /* b18.vhd:912:90  */
  assign n3473_o = n2035_o[1:0];
  /* b18.vhd:912:90  */
  always @*
    case (n3473_o)
      2'b00: n3474_o = n3457_o;
      2'b01: n3474_o = n3458_o;
      2'b10: n3474_o = n3459_o;
      2'b11: n3474_o = n3460_o;
    endcase
  /* b18.vhd:912:90  */
  assign n3475_o = n2035_o[1:0];
  /* b18.vhd:912:90  */
  always @*
    case (n3475_o)
      2'b00: n3476_o = n3461_o;
      2'b01: n3476_o = n3462_o;
      2'b10: n3476_o = n3463_o;
      2'b11: n3476_o = n3464_o;
    endcase
  /* b18.vhd:912:90  */
  assign n3477_o = n2035_o[1:0];
  /* b18.vhd:912:90  */
  always @*
    case (n3477_o)
      2'b00: n3478_o = n3465_o;
      2'b01: n3478_o = n3466_o;
      2'b10: n3478_o = n3467_o;
      2'b11: n3478_o = n3468_o;
    endcase
  /* b18.vhd:912:90  */
  assign n3479_o = n2035_o[1:0];
  /* b18.vhd:912:90  */
  always @*
    case (n3479_o)
      2'b00: n3480_o = n3469_o;
      2'b01: n3480_o = n3470_o;
      2'b10: n3480_o = n3471_o;
      2'b11: n3480_o = n3472_o;
    endcase
  /* b18.vhd:912:90  */
  assign n3481_o = n2035_o[3:2];
  /* b18.vhd:912:90  */
  always @*
    case (n3481_o)
      2'b00: n3482_o = n3474_o;
      2'b01: n3482_o = n3476_o;
      2'b10: n3482_o = n3478_o;
      2'b11: n3482_o = n3480_o;
    endcase
  /* b18.vhd:912:90  */
  assign n3483_o = p1_instqueue[7:0];
  /* b18.vhd:912:113  */
  assign n3484_o = p1_instqueue[15:8];
  assign n3485_o = p1_instqueue[23:16];
  assign n3486_o = p1_instqueue[31:24];
  assign n3487_o = p1_instqueue[39:32];
  assign n3488_o = p1_instqueue[47:40];
  assign n3489_o = p1_instqueue[55:48];
  assign n3490_o = p1_instqueue[63:56];
  assign n3491_o = p1_instqueue[71:64];
  assign n3492_o = p1_instqueue[79:72];
  assign n3493_o = p1_instqueue[87:80];
  assign n3494_o = p1_instqueue[95:88];
  assign n3495_o = p1_instqueue[103:96];
  assign n3496_o = p1_instqueue[111:104];
  assign n3497_o = p1_instqueue[119:112];
  assign n3498_o = p1_instqueue[127:120];
  /* b18.vhd:912:140  */
  assign n3499_o = n2046_o[1:0];
  /* b18.vhd:912:140  */
  always @*
    case (n3499_o)
      2'b00: n3500_o = n3483_o;
      2'b01: n3500_o = n3484_o;
      2'b10: n3500_o = n3485_o;
      2'b11: n3500_o = n3486_o;
    endcase
  /* b18.vhd:912:140  */
  assign n3501_o = n2046_o[1:0];
  /* b18.vhd:912:140  */
  always @*
    case (n3501_o)
      2'b00: n3502_o = n3487_o;
      2'b01: n3502_o = n3488_o;
      2'b10: n3502_o = n3489_o;
      2'b11: n3502_o = n3490_o;
    endcase
  /* b18.vhd:912:140  */
  assign n3503_o = n2046_o[1:0];
  /* b18.vhd:912:140  */
  always @*
    case (n3503_o)
      2'b00: n3504_o = n3491_o;
      2'b01: n3504_o = n3492_o;
      2'b10: n3504_o = n3493_o;
      2'b11: n3504_o = n3494_o;
    endcase
  /* b18.vhd:912:140  */
  assign n3505_o = n2046_o[1:0];
  /* b18.vhd:912:140  */
  always @*
    case (n3505_o)
      2'b00: n3506_o = n3495_o;
      2'b01: n3506_o = n3496_o;
      2'b10: n3506_o = n3497_o;
      2'b11: n3506_o = n3498_o;
    endcase
  /* b18.vhd:912:140  */
  assign n3507_o = n2046_o[3:2];
  /* b18.vhd:912:140  */
  always @*
    case (n3507_o)
      2'b00: n3508_o = n3500_o;
      2'b01: n3508_o = n3502_o;
      2'b10: n3508_o = n3504_o;
      2'b11: n3508_o = n3506_o;
    endcase
  /* b18.vhd:912:140  */
  assign n3509_o = p1_instqueue[7:0];
  /* b18.vhd:912:163  */
  assign n3510_o = p1_instqueue[15:8];
  assign n3511_o = p1_instqueue[23:16];
  assign n3512_o = p1_instqueue[31:24];
  assign n3513_o = p1_instqueue[39:32];
  assign n3514_o = p1_instqueue[47:40];
  assign n3515_o = p1_instqueue[55:48];
  assign n3516_o = p1_instqueue[63:56];
  assign n3517_o = p1_instqueue[71:64];
  assign n3518_o = p1_instqueue[79:72];
  assign n3519_o = p1_instqueue[87:80];
  assign n3520_o = p1_instqueue[95:88];
  assign n3521_o = p1_instqueue[103:96];
  assign n3522_o = p1_instqueue[111:104];
  assign n3523_o = p1_instqueue[119:112];
  assign n3524_o = p1_instqueue[127:120];
  /* b18.vhd:912:189  */
  assign n3525_o = n2059_o[1:0];
  /* b18.vhd:912:189  */
  always @*
    case (n3525_o)
      2'b00: n3526_o = n3509_o;
      2'b01: n3526_o = n3510_o;
      2'b10: n3526_o = n3511_o;
      2'b11: n3526_o = n3512_o;
    endcase
  /* b18.vhd:912:189  */
  assign n3527_o = n2059_o[1:0];
  /* b18.vhd:912:189  */
  always @*
    case (n3527_o)
      2'b00: n3528_o = n3513_o;
      2'b01: n3528_o = n3514_o;
      2'b10: n3528_o = n3515_o;
      2'b11: n3528_o = n3516_o;
    endcase
  /* b18.vhd:912:189  */
  assign n3529_o = n2059_o[1:0];
  /* b18.vhd:912:189  */
  always @*
    case (n3529_o)
      2'b00: n3530_o = n3517_o;
      2'b01: n3530_o = n3518_o;
      2'b10: n3530_o = n3519_o;
      2'b11: n3530_o = n3520_o;
    endcase
  /* b18.vhd:912:189  */
  assign n3531_o = n2059_o[1:0];
  /* b18.vhd:912:189  */
  always @*
    case (n3531_o)
      2'b00: n3532_o = n3521_o;
      2'b01: n3532_o = n3522_o;
      2'b10: n3532_o = n3523_o;
      2'b11: n3532_o = n3524_o;
    endcase
  /* b18.vhd:912:189  */
  assign n3533_o = n2059_o[3:2];
  /* b18.vhd:912:189  */
  always @*
    case (n3533_o)
      2'b00: n3534_o = n3526_o;
      2'b01: n3534_o = n3528_o;
      2'b10: n3534_o = n3530_o;
      2'b11: n3534_o = n3532_o;
    endcase
  /* b18.vhd:912:189  */
  assign n3535_o = p1_instqueue[7:0];
  /* b18.vhd:912:212  */
  assign n3536_o = p1_instqueue[15:8];
  assign n3537_o = p1_instqueue[23:16];
  assign n3538_o = p1_instqueue[31:24];
  assign n3539_o = p1_instqueue[39:32];
  assign n3540_o = p1_instqueue[47:40];
  assign n3541_o = p1_instqueue[55:48];
  assign n3542_o = p1_instqueue[63:56];
  assign n3543_o = p1_instqueue[71:64];
  assign n3544_o = p1_instqueue[79:72];
  assign n3545_o = p1_instqueue[87:80];
  assign n3546_o = p1_instqueue[95:88];
  assign n3547_o = p1_instqueue[103:96];
  assign n3548_o = p1_instqueue[111:104];
  assign n3549_o = p1_instqueue[119:112];
  assign n3550_o = p1_instqueue[127:120];
  /* b18.vhd:1108:57  */
  assign n3551_o = n2532_o[1:0];
  /* b18.vhd:1108:57  */
  always @*
    case (n3551_o)
      2'b00: n3552_o = n3535_o;
      2'b01: n3552_o = n3536_o;
      2'b10: n3552_o = n3537_o;
      2'b11: n3552_o = n3538_o;
    endcase
  /* b18.vhd:1108:57  */
  assign n3553_o = n2532_o[1:0];
  /* b18.vhd:1108:57  */
  always @*
    case (n3553_o)
      2'b00: n3554_o = n3539_o;
      2'b01: n3554_o = n3540_o;
      2'b10: n3554_o = n3541_o;
      2'b11: n3554_o = n3542_o;
    endcase
  /* b18.vhd:1108:57  */
  assign n3555_o = n2532_o[1:0];
  /* b18.vhd:1108:57  */
  always @*
    case (n3555_o)
      2'b00: n3556_o = n3543_o;
      2'b01: n3556_o = n3544_o;
      2'b10: n3556_o = n3545_o;
      2'b11: n3556_o = n3546_o;
    endcase
  /* b18.vhd:1108:57  */
  assign n3557_o = n2532_o[1:0];
  /* b18.vhd:1108:57  */
  always @*
    case (n3557_o)
      2'b00: n3558_o = n3547_o;
      2'b01: n3558_o = n3548_o;
      2'b10: n3558_o = n3549_o;
      2'b11: n3558_o = n3550_o;
    endcase
  /* b18.vhd:1108:57  */
  assign n3559_o = n2532_o[3:2];
  /* b18.vhd:1108:57  */
  always @*
    case (n3559_o)
      2'b00: n3560_o = n3552_o;
      2'b01: n3560_o = n3554_o;
      2'b10: n3560_o = n3556_o;
      2'b11: n3560_o = n3558_o;
    endcase
  /* b18.vhd:1108:17  */
  assign n3561_o = n2530_o[3];
  /* b18.vhd:1108:17  */
  assign n3562_o = ~n3561_o;
  /* b18.vhd:1108:17  */
  assign n3563_o = n2530_o[2];
  /* b18.vhd:1108:17  */
  assign n3564_o = ~n3563_o;
  /* b18.vhd:1108:17  */
  assign n3565_o = n3562_o & n3564_o;
  /* b18.vhd:1108:17  */
  assign n3566_o = n3562_o & n3563_o;
  /* b18.vhd:1108:17  */
  assign n3567_o = n3561_o & n3564_o;
  /* b18.vhd:1108:17  */
  assign n3568_o = n3561_o & n3563_o;
  /* b18.vhd:1108:17  */
  assign n3569_o = n2530_o[1];
  /* b18.vhd:1108:17  */
  assign n3570_o = ~n3569_o;
  /* b18.vhd:1108:17  */
  assign n3571_o = n3565_o & n3570_o;
  /* b18.vhd:1108:17  */
  assign n3572_o = n3565_o & n3569_o;
  /* b18.vhd:1108:17  */
  assign n3573_o = n3566_o & n3570_o;
  /* b18.vhd:1108:17  */
  assign n3574_o = n3566_o & n3569_o;
  /* b18.vhd:1108:17  */
  assign n3575_o = n3567_o & n3570_o;
  /* b18.vhd:1108:17  */
  assign n3576_o = n3567_o & n3569_o;
  /* b18.vhd:1108:17  */
  assign n3577_o = n3568_o & n3570_o;
  /* b18.vhd:1108:17  */
  assign n3578_o = n3568_o & n3569_o;
  /* b18.vhd:1108:17  */
  assign n3579_o = n2530_o[0];
  /* b18.vhd:1108:17  */
  assign n3580_o = ~n3579_o;
  /* b18.vhd:1108:17  */
  assign n3581_o = n3571_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3582_o = n3571_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3583_o = n3572_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3584_o = n3572_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3585_o = n3573_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3586_o = n3573_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3587_o = n3574_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3588_o = n3574_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3589_o = n3575_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3590_o = n3575_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3591_o = n3576_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3592_o = n3576_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3593_o = n3577_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3594_o = n3577_o & n3579_o;
  /* b18.vhd:1108:17  */
  assign n3595_o = n3578_o & n3580_o;
  /* b18.vhd:1108:17  */
  assign n3596_o = n3578_o & n3579_o;
  assign n3597_o = p1_instqueue[7:0];
  /* b18.vhd:1108:17  */
  assign n3598_o = n3581_o ? n3560_o : n3597_o;
  assign n3599_o = p1_instqueue[15:8];
  /* b18.vhd:1108:17  */
  assign n3600_o = n3582_o ? n3560_o : n3599_o;
  assign n3601_o = p1_instqueue[23:16];
  /* b18.vhd:1108:17  */
  assign n3602_o = n3583_o ? n3560_o : n3601_o;
  assign n3603_o = p1_instqueue[31:24];
  /* b18.vhd:1108:17  */
  assign n3604_o = n3584_o ? n3560_o : n3603_o;
  assign n3605_o = p1_instqueue[39:32];
  /* b18.vhd:1108:17  */
  assign n3606_o = n3585_o ? n3560_o : n3605_o;
  assign n3607_o = p1_instqueue[47:40];
  /* b18.vhd:1108:17  */
  assign n3608_o = n3586_o ? n3560_o : n3607_o;
  assign n3609_o = p1_instqueue[55:48];
  /* b18.vhd:1108:17  */
  assign n3610_o = n3587_o ? n3560_o : n3609_o;
  assign n3611_o = p1_instqueue[63:56];
  /* b18.vhd:1108:17  */
  assign n3612_o = n3588_o ? n3560_o : n3611_o;
  assign n3613_o = p1_instqueue[71:64];
  /* b18.vhd:1108:17  */
  assign n3614_o = n3589_o ? n3560_o : n3613_o;
  assign n3615_o = p1_instqueue[79:72];
  /* b18.vhd:1108:17  */
  assign n3616_o = n3590_o ? n3560_o : n3615_o;
  assign n3617_o = p1_instqueue[87:80];
  /* b18.vhd:1108:17  */
  assign n3618_o = n3591_o ? n3560_o : n3617_o;
  assign n3619_o = p1_instqueue[95:88];
  /* b18.vhd:1108:17  */
  assign n3620_o = n3592_o ? n3560_o : n3619_o;
  assign n3621_o = p1_instqueue[103:96];
  /* b18.vhd:1108:17  */
  assign n3622_o = n3593_o ? n3560_o : n3621_o;
  assign n3623_o = p1_instqueue[111:104];
  /* b18.vhd:1108:17  */
  assign n3624_o = n3594_o ? n3560_o : n3623_o;
  assign n3625_o = p1_instqueue[119:112];
  /* b18.vhd:1108:17  */
  assign n3626_o = n3595_o ? n3560_o : n3625_o;
  assign n3627_o = p1_instqueue[127:120];
  /* b18.vhd:1108:17  */
  assign n3628_o = n3596_o ? n3560_o : n3627_o;
  assign n3629_o = {n3628_o, n3626_o, n3624_o, n3622_o, n3620_o, n3618_o, n3616_o, n3614_o, n3612_o, n3610_o, n3608_o, n3606_o, n3604_o, n3602_o, n3600_o, n3598_o};
endmodule

module b14
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n327_reg0;
  reg [31:0] n327_reg1;
  reg [31:0] n327_reg2;
  reg [31:0] n327_reg3;
  reg n327_b;
  reg [31:0] n327_ir;
  reg n327_state;
  reg [31:0] n327_t;
  reg [31:0] n327_d;
  wire [19:0] n350_o;
  wire n353_o;
  wire n355_o;
  wire [31:0] n356_o;
  wire [31:0] n357_o;
  wire [31:0] n359_o;
  wire [1:0] n360_o;
  wire [31:0] n363_o;
  wire [2:0] n364_o;
  wire [31:0] n367_o;
  wire [3:0] n368_o;
  wire [31:0] n371_o;
  wire n372_o;
  wire [19:0] n374_o;
  wire [28:0] n376_o;
  wire [31:0] n377_o;
  wire [31:0] n379_o;
  wire [31:0] n381_o;
  wire [1:0] n382_o;
  wire n385_o;
  wire n387_o;
  wire n389_o;
  wire n391_o;
  wire [3:0] n392_o;
  reg [31:0] n394_o;
  wire [31:0] n395_o;
  wire n397_o;
  wire n399_o;
  wire [31:0] n400_o;
  wire [31:0] n401_o;
  wire [19:0] n402_o;
  wire n405_o;
  wire [31:0] n406_o;
  wire [31:0] n407_o;
  wire [19:0] n408_o;
  wire n411_o;
  wire [3:0] n412_o;
  reg [19:0] n414_o;
  reg n420_o;
  reg [31:0] n422_o;
  wire n423_o;
  wire n426_o;
  wire n428_o;
  wire n429_o;
  wire n430_o;
  wire n433_o;
  wire n435_o;
  wire n436_o;
  wire n439_o;
  wire n441_o;
  wire n442_o;
  wire n443_o;
  wire n446_o;
  wire n448_o;
  wire n449_o;
  wire n450_o;
  wire n453_o;
  wire n455_o;
  wire n456_o;
  wire n459_o;
  wire n461_o;
  wire n463_o;
  wire [31:0] n465_o;
  wire [31:0] n466_o;
  wire n467_o;
  wire n470_o;
  wire n472_o;
  wire n474_o;
  wire [31:0] n476_o;
  wire [31:0] n477_o;
  wire n478_o;
  wire n479_o;
  wire n482_o;
  wire n484_o;
  wire n485_o;
  wire n486_o;
  wire n489_o;
  wire n491_o;
  wire n492_o;
  wire n493_o;
  wire n494_o;
  wire n497_o;
  wire n499_o;
  wire n500_o;
  wire n501_o;
  wire n504_o;
  wire n506_o;
  wire n507_o;
  wire n508_o;
  wire n509_o;
  wire n512_o;
  wire n514_o;
  wire n515_o;
  wire n516_o;
  wire n517_o;
  wire n520_o;
  wire n522_o;
  wire n523_o;
  wire n524_o;
  wire n527_o;
  wire n529_o;
  wire n531_o;
  wire [31:0] n533_o;
  wire [31:0] n534_o;
  wire n535_o;
  wire n536_o;
  wire n539_o;
  wire n541_o;
  wire n543_o;
  wire [31:0] n545_o;
  wire [31:0] n546_o;
  wire n547_o;
  wire n548_o;
  wire n549_o;
  wire n552_o;
  wire n554_o;
  wire [15:0] n555_o;
  reg n557_o;
  wire n561_o;
  wire [31:0] n562_o;
  wire n564_o;
  wire n565_o;
  wire [31:0] n566_o;
  wire n568_o;
  wire n569_o;
  wire [31:0] n571_o;
  wire [31:0] n572_o;
  wire n574_o;
  wire [31:0] n576_o;
  wire [31:0] n577_o;
  wire n579_o;
  wire [31:0] n580_o;
  wire n582_o;
  wire [31:0] n583_o;
  wire n585_o;
  wire [31:0] n586_o;
  wire n588_o;
  wire [31:0] n590_o;
  wire [31:0] n592_o;
  wire [31:0] n594_o;
  wire [31:0] n596_o;
  wire [31:0] n597_o;
  wire [31:0] n598_o;
  wire [31:0] n599_o;
  wire n601_o;
  wire n603_o;
  wire [31:0] n604_o;
  wire [31:0] n605_o;
  wire [19:0] n606_o;
  wire n609_o;
  wire [31:0] n610_o;
  wire [31:0] n611_o;
  wire [19:0] n612_o;
  wire n615_o;
  wire [3:0] n616_o;
  reg [19:0] n618_o;
  reg n624_o;
  reg [31:0] n626_o;
  wire [31:0] n628_o;
  wire n630_o;
  wire [31:0] n632_o;
  wire n634_o;
  wire [31:0] n636_o;
  wire n638_o;
  wire [31:0] n640_o;
  wire n642_o;
  wire [3:0] n643_o;
  reg [31:0] n644_o;
  reg [31:0] n645_o;
  reg [31:0] n646_o;
  reg [31:0] n647_o;
  wire n649_o;
  wire [31:0] n650_o;
  wire n652_o;
  wire n654_o;
  wire [31:0] n655_o;
  wire [31:0] n656_o;
  wire [19:0] n657_o;
  wire n660_o;
  wire [31:0] n661_o;
  wire [31:0] n662_o;
  wire [19:0] n663_o;
  wire n666_o;
  wire [3:0] n667_o;
  reg [19:0] n669_o;
  reg n675_o;
  reg [31:0] n677_o;
  wire n679_o;
  wire [31:0] n680_o;
  wire n682_o;
  wire n684_o;
  wire [31:0] n685_o;
  wire [31:0] n686_o;
  wire [19:0] n687_o;
  wire n690_o;
  wire [31:0] n691_o;
  wire [31:0] n692_o;
  wire [19:0] n693_o;
  wire n696_o;
  wire [3:0] n697_o;
  reg [19:0] n699_o;
  reg n705_o;
  reg [31:0] n707_o;
  wire n709_o;
  wire n711_o;
  wire n713_o;
  wire n715_o;
  wire [3:0] n716_o;
  reg [31:0] n717_o;
  reg [31:0] n718_o;
  reg [31:0] n719_o;
  reg [31:0] n720_o;
  wire n722_o;
  wire [31:0] n723_o;
  wire n725_o;
  wire n727_o;
  wire [31:0] n728_o;
  wire [31:0] n729_o;
  wire [19:0] n730_o;
  wire n733_o;
  wire [31:0] n734_o;
  wire [31:0] n735_o;
  wire [19:0] n736_o;
  wire n739_o;
  wire [3:0] n740_o;
  reg [19:0] n742_o;
  reg n748_o;
  reg [31:0] n750_o;
  wire n752_o;
  wire n754_o;
  wire n756_o;
  wire n758_o;
  wire [3:0] n759_o;
  reg [31:0] n760_o;
  reg [31:0] n761_o;
  reg [31:0] n762_o;
  reg [31:0] n763_o;
  wire n765_o;
  wire [31:0] n766_o;
  wire n768_o;
  wire n770_o;
  wire [31:0] n771_o;
  wire [31:0] n772_o;
  wire [19:0] n773_o;
  wire n776_o;
  wire [31:0] n777_o;
  wire [31:0] n778_o;
  wire [19:0] n779_o;
  wire n782_o;
  wire [3:0] n783_o;
  reg [19:0] n785_o;
  reg n791_o;
  reg [31:0] n793_o;
  wire [31:0] n794_o;
  wire [29:0] n795_o;
  wire [31:0] n796_o;
  wire n798_o;
  wire [31:0] n799_o;
  wire [29:0] n800_o;
  wire [31:0] n801_o;
  wire n803_o;
  wire [31:0] n804_o;
  wire [29:0] n805_o;
  wire [31:0] n806_o;
  wire n808_o;
  wire [31:0] n809_o;
  wire [29:0] n810_o;
  wire [31:0] n811_o;
  wire n813_o;
  wire [3:0] n814_o;
  reg [31:0] n815_o;
  reg [31:0] n816_o;
  reg [31:0] n817_o;
  reg [31:0] n818_o;
  wire n820_o;
  wire [31:0] n821_o;
  wire n823_o;
  wire n825_o;
  wire [31:0] n826_o;
  wire [31:0] n827_o;
  wire [19:0] n828_o;
  wire n831_o;
  wire [31:0] n832_o;
  wire [31:0] n833_o;
  wire [19:0] n834_o;
  wire n837_o;
  wire [3:0] n838_o;
  reg [19:0] n840_o;
  reg n846_o;
  reg [31:0] n848_o;
  wire [31:0] n849_o;
  wire [29:0] n850_o;
  wire [31:0] n851_o;
  wire n853_o;
  wire [31:0] n854_o;
  wire [29:0] n855_o;
  wire [31:0] n856_o;
  wire n858_o;
  wire [31:0] n859_o;
  wire [29:0] n860_o;
  wire [31:0] n861_o;
  wire n863_o;
  wire [31:0] n864_o;
  wire [29:0] n865_o;
  wire [31:0] n866_o;
  wire n868_o;
  wire [3:0] n869_o;
  reg [31:0] n870_o;
  reg [31:0] n871_o;
  reg [31:0] n872_o;
  reg [31:0] n873_o;
  wire n875_o;
  wire [31:0] n876_o;
  wire n878_o;
  wire n880_o;
  wire [31:0] n881_o;
  wire [31:0] n882_o;
  wire [19:0] n883_o;
  wire n886_o;
  wire [31:0] n887_o;
  wire [31:0] n888_o;
  wire [19:0] n889_o;
  wire n892_o;
  wire [3:0] n893_o;
  reg [19:0] n895_o;
  reg n901_o;
  reg [31:0] n903_o;
  wire [31:0] n904_o;
  wire [29:0] n905_o;
  wire [31:0] n906_o;
  wire n908_o;
  wire [31:0] n909_o;
  wire [29:0] n910_o;
  wire [31:0] n911_o;
  wire n913_o;
  wire [31:0] n914_o;
  wire [29:0] n915_o;
  wire [31:0] n916_o;
  wire n918_o;
  wire [31:0] n919_o;
  wire [29:0] n920_o;
  wire [31:0] n921_o;
  wire n923_o;
  wire [3:0] n924_o;
  reg [31:0] n925_o;
  reg [31:0] n926_o;
  reg [31:0] n927_o;
  reg [31:0] n928_o;
  wire n930_o;
  wire [31:0] n931_o;
  wire n933_o;
  wire n935_o;
  wire [31:0] n936_o;
  wire [31:0] n937_o;
  wire [19:0] n938_o;
  wire n941_o;
  wire [31:0] n942_o;
  wire [31:0] n943_o;
  wire [19:0] n944_o;
  wire n947_o;
  wire [3:0] n948_o;
  reg [19:0] n950_o;
  reg n956_o;
  reg [31:0] n958_o;
  wire [31:0] n959_o;
  wire [29:0] n960_o;
  wire [31:0] n961_o;
  wire n963_o;
  wire [31:0] n964_o;
  wire [29:0] n965_o;
  wire [31:0] n966_o;
  wire n968_o;
  wire [31:0] n969_o;
  wire [29:0] n970_o;
  wire [31:0] n971_o;
  wire n973_o;
  wire [31:0] n974_o;
  wire [29:0] n975_o;
  wire [31:0] n976_o;
  wire n978_o;
  wire [3:0] n979_o;
  reg [31:0] n980_o;
  reg [31:0] n981_o;
  reg [31:0] n982_o;
  reg [31:0] n983_o;
  wire n985_o;
  wire [31:0] n986_o;
  wire n988_o;
  wire n990_o;
  wire [31:0] n991_o;
  wire [31:0] n992_o;
  wire [19:0] n993_o;
  wire n996_o;
  wire [31:0] n997_o;
  wire [31:0] n998_o;
  wire [19:0] n999_o;
  wire n1002_o;
  wire [3:0] n1003_o;
  reg [19:0] n1005_o;
  reg n1011_o;
  reg [31:0] n1013_o;
  wire [31:0] n1014_o;
  wire [29:0] n1015_o;
  wire [31:0] n1016_o;
  wire n1018_o;
  wire [31:0] n1019_o;
  wire [29:0] n1020_o;
  wire [31:0] n1021_o;
  wire n1023_o;
  wire [31:0] n1024_o;
  wire [29:0] n1025_o;
  wire [31:0] n1026_o;
  wire n1028_o;
  wire [31:0] n1029_o;
  wire [29:0] n1030_o;
  wire [31:0] n1031_o;
  wire n1033_o;
  wire [3:0] n1034_o;
  reg [31:0] n1035_o;
  reg [31:0] n1036_o;
  reg [31:0] n1037_o;
  reg [31:0] n1038_o;
  wire n1040_o;
  wire [31:0] n1041_o;
  wire n1043_o;
  wire n1045_o;
  wire [31:0] n1046_o;
  wire [31:0] n1047_o;
  wire [19:0] n1048_o;
  wire n1051_o;
  wire [31:0] n1052_o;
  wire [31:0] n1053_o;
  wire [19:0] n1054_o;
  wire n1057_o;
  wire [3:0] n1058_o;
  reg [19:0] n1060_o;
  reg n1066_o;
  reg [31:0] n1068_o;
  wire [31:0] n1069_o;
  wire [29:0] n1070_o;
  wire [31:0] n1071_o;
  wire n1073_o;
  wire [31:0] n1074_o;
  wire [29:0] n1075_o;
  wire [31:0] n1076_o;
  wire n1078_o;
  wire [31:0] n1079_o;
  wire [29:0] n1080_o;
  wire [31:0] n1081_o;
  wire n1083_o;
  wire [31:0] n1084_o;
  wire [29:0] n1085_o;
  wire [31:0] n1086_o;
  wire n1088_o;
  wire [3:0] n1089_o;
  reg [31:0] n1090_o;
  reg [31:0] n1091_o;
  reg [31:0] n1092_o;
  reg [31:0] n1093_o;
  wire n1095_o;
  wire [31:0] n1096_o;
  wire n1098_o;
  wire n1100_o;
  wire [31:0] n1101_o;
  wire [31:0] n1102_o;
  wire [19:0] n1103_o;
  wire n1106_o;
  wire [31:0] n1107_o;
  wire [31:0] n1108_o;
  wire [19:0] n1109_o;
  wire n1112_o;
  wire [3:0] n1113_o;
  reg [19:0] n1115_o;
  reg n1121_o;
  reg [31:0] n1123_o;
  wire [31:0] n1124_o;
  wire [29:0] n1125_o;
  wire [31:0] n1126_o;
  wire n1128_o;
  wire [31:0] n1129_o;
  wire [29:0] n1130_o;
  wire [31:0] n1131_o;
  wire n1133_o;
  wire [31:0] n1134_o;
  wire [29:0] n1135_o;
  wire [31:0] n1136_o;
  wire n1138_o;
  wire [31:0] n1139_o;
  wire [29:0] n1140_o;
  wire [31:0] n1141_o;
  wire n1143_o;
  wire [3:0] n1144_o;
  reg [31:0] n1145_o;
  reg [31:0] n1146_o;
  reg [31:0] n1147_o;
  reg [31:0] n1148_o;
  wire n1150_o;
  wire [31:0] n1151_o;
  wire n1153_o;
  wire n1155_o;
  wire [31:0] n1156_o;
  wire [31:0] n1157_o;
  wire [19:0] n1158_o;
  wire n1161_o;
  wire [31:0] n1162_o;
  wire [31:0] n1163_o;
  wire [19:0] n1164_o;
  wire n1167_o;
  wire [3:0] n1168_o;
  reg [19:0] n1170_o;
  reg n1176_o;
  reg [31:0] n1178_o;
  wire [31:0] n1179_o;
  wire [29:0] n1180_o;
  wire [31:0] n1181_o;
  wire n1183_o;
  wire [31:0] n1184_o;
  wire [29:0] n1185_o;
  wire [31:0] n1186_o;
  wire n1188_o;
  wire [31:0] n1189_o;
  wire [29:0] n1190_o;
  wire [31:0] n1191_o;
  wire n1193_o;
  wire [31:0] n1194_o;
  wire [29:0] n1195_o;
  wire [31:0] n1196_o;
  wire n1198_o;
  wire [3:0] n1199_o;
  reg [31:0] n1200_o;
  reg [31:0] n1201_o;
  reg [31:0] n1202_o;
  reg [31:0] n1203_o;
  wire n1205_o;
  wire [31:0] n1207_o;
  wire n1209_o;
  wire [31:0] n1211_o;
  wire [28:0] n1212_o;
  wire [31:0] n1213_o;
  wire [31:0] n1214_o;
  wire n1216_o;
  wire [28:0] n1217_o;
  wire [31:0] n1218_o;
  wire [31:0] n1220_o;
  wire n1222_o;
  wire [28:0] n1223_o;
  wire [31:0] n1224_o;
  wire [31:0] n1226_o;
  wire n1228_o;
  wire n1231_o;
  wire n1233_o;
  wire [3:0] n1234_o;
  reg n1235_o;
  reg [31:0] n1236_o;
  wire n1238_o;
  wire n1240_o;
  wire n1242_o;
  wire n1244_o;
  wire [3:0] n1245_o;
  reg [31:0] n1246_o;
  reg [31:0] n1247_o;
  reg [31:0] n1248_o;
  reg [31:0] n1249_o;
  wire n1251_o;
  wire n1253_o;
  wire n1255_o;
  wire n1256_o;
  wire n1258_o;
  wire n1259_o;
  wire [13:0] n1260_o;
  reg [19:0] n1262_o;
  reg n1265_o;
  reg [31:0] n1267_o;
  reg [31:0] n1269_o;
  reg [31:0] n1271_o;
  reg [31:0] n1273_o;
  reg n1275_o;
  reg [31:0] n1280_o;
  wire [31:0] n1281_o;
  wire n1283_o;
  wire [31:0] n1284_o;
  wire n1286_o;
  wire [31:0] n1287_o;
  wire n1289_o;
  wire [19:0] n1290_o;
  wire [31:0] n1291_o;
  wire [31:0] n1292_o;
  wire [19:0] n1293_o;
  wire [31:0] n1294_o;
  wire [31:0] n1295_o;
  wire n1297_o;
  wire [19:0] n1298_o;
  wire [31:0] n1299_o;
  wire [31:0] n1300_o;
  wire [19:0] n1301_o;
  wire [31:0] n1302_o;
  wire [31:0] n1303_o;
  wire n1305_o;
  wire [3:0] n1306_o;
  reg [31:0] n1308_o;
  wire n1309_o;
  wire [31:0] n1310_o;
  wire [31:0] n1312_o;
  wire [19:0] n1313_o;
  wire [19:0] n1314_o;
  wire [31:0] n1315_o;
  wire n1318_o;
  wire [19:0] n1320_o;
  wire [31:0] n1321_o;
  wire n1323_o;
  wire n1325_o;
  wire [31:0] n1326_o;
  wire [31:0] n1327_o;
  wire [31:0] n1328_o;
  wire [31:0] n1329_o;
  wire n1330_o;
  wire [31:0] n1332_o;
  wire [31:0] n1333_o;
  wire n1335_o;
  wire [1:0] n1336_o;
  reg [19:0] n1338_o;
  reg [31:0] n1340_o;
  reg n1342_o;
  reg n1345_o;
  reg [31:0] n1347_o;
  reg [31:0] n1349_o;
  reg [31:0] n1351_o;
  reg [31:0] n1353_o;
  reg n1355_o;
  reg [31:0] n1361_o;
  reg [31:0] n1363_o;
  wire n1365_o;
  wire [1:0] n1366_o;
  reg [19:0] n1368_o;
  reg [31:0] n1370_o;
  reg n1373_o;
  reg n1377_o;
  reg [31:0] n1380_o;
  reg [31:0] n1382_o;
  reg [31:0] n1384_o;
  reg [31:0] n1386_o;
  reg n1388_o;
  reg [31:0] n1404_o;
  reg n1408_o;
  reg [31:0] n1414_o;
  reg [31:0] n1416_o;
  reg [31:0] n1490_q;
  reg [31:0] n1491_q;
  reg [31:0] n1492_q;
  reg [31:0] n1493_q;
  reg n1494_q;
  reg [31:0] n1502_q;
  reg n1503_q;
  wire n1506_o;
  wire [31:0] n1507_o;
  reg [31:0] n1508_q;
  reg [31:0] n1509_q;
  reg [19:0] n1511_q;
  reg [31:0] n1512_q;
  reg n1513_q;
  reg n1514_q;
  assign addr = n1511_q;
  assign datao = n1512_q;
  assign rd = n1513_q;
  assign wr = n1514_q;
  /* b18.vhd:17:10  */
  always @*
    n327_reg0 = n1490_q; // (isignal)
  initial
    n327_reg0 = 32'b10000000000000000000000000000000;
  /* b18.vhd:18:10  */
  always @*
    n327_reg1 = n1491_q; // (isignal)
  initial
    n327_reg1 = 32'b10000000000000000000000000000000;
  /* b18.vhd:19:10  */
  always @*
    n327_reg2 = n1492_q; // (isignal)
  initial
    n327_reg2 = 32'b10000000000000000000000000000000;
  /* b18.vhd:20:10  */
  always @*
    n327_reg3 = n1493_q; // (isignal)
  initial
    n327_reg3 = 32'b10000000000000000000000000000000;
  /* b18.vhd:22:10  */
  always @*
    n327_b = n1494_q; // (isignal)
  initial
    n327_b = 1'b0;
  /* b18.vhd:33:10  */
  always @*
    n327_ir = n1502_q; // (isignal)
  initial
    n327_ir = 32'b10000000000000000000000000000000;
  /* b18.vhd:35:10  */
  always @*
    n327_state = n1503_q; // (isignal)
  initial
    n327_state = 1'b1;
  /* b18.vhd:37:14  */
  always @*
    n327_t = n1508_q; // (isignal)
  initial
    n327_t = 32'b10000000000000000000000000000000;
  /* b18.vhd:38:10  */
  always @*
    n327_d = n1509_q; // (isignal)
  initial
    n327_d = 32'b10000000000000000000000000000000;
  /* b18.vhd:1189:22  */
  assign n350_o = n327_reg3[19:0];
  /* b18.vhd:75:7  */
  assign n353_o = n327_state == 1'b0;
  /* b18.vhd:83:14  */
  assign n355_o = $signed(n327_ir) < $signed(32'b00000000000000000000000000000000);
  /* b18.vhd:84:17  */
  assign n356_o = -n327_ir;
  /* b18.vhd:83:9  */
  assign n357_o = n355_o ? n356_o : n327_ir;
  /* b18.vhd:86:19  */
  assign n359_o = n357_o / 32'b00001000000000000000000000000000; // sdiv
  /* b18.vhd:1272:1  */
  assign n360_o = n359_o[1:0];
  /* b18.vhd:88:19  */
  assign n363_o = n357_o / 32'b00000001000000000000000000000000; // sdiv
  assign n364_o = n363_o[2:0];
  /* b18.vhd:90:19  */
  assign n367_o = n357_o / 32'b00000000000010000000000000000000; // sdiv
  /* b18.vhd:1231:5  */
  assign n368_o = n367_o[3:0];
  /* b18.vhd:92:19  */
  assign n371_o = n357_o / 32'b00000000100000000000000000000000; // sdiv
  assign n372_o = n371_o[0];
  assign n374_o = n357_o[19:0];
  assign n376_o = n327_reg3[28:0];
  /* b18.vhd:95:24  */
  assign n377_o = {3'b0, n376_o};  //  uext
  /* b18.vhd:95:34  */
  assign n379_o = n377_o + 32'b00000000000000000000000000001000;
  /* b18.vhd:96:17  */
  assign n381_o = n357_o / 32'b00100000000000000000000000000000; // sdiv
  assign n382_o = n381_o[1:0];
  /* b18.vhd:98:9  */
  assign n385_o = n382_o == 2'b00;
  /* b18.vhd:99:9  */
  assign n387_o = n382_o == 2'b01;
  /* b18.vhd:100:9  */
  assign n389_o = n382_o == 2'b10;
  /* b18.vhd:101:9  */
  assign n391_o = n382_o == 2'b11;
  assign n392_o = {n391_o, n389_o, n387_o, n385_o};
  /* b18.vhd:97:9  */
  always @*
    case (n392_o)
      4'b1000: n394_o = n379_o;
      4'b0100: n394_o = n327_reg2;
      4'b0010: n394_o = n327_reg1;
      4'b0001: n394_o = n327_reg0;
      default: n394_o = 32'bX;
    endcase
  /* b18.vhd:106:21  */
  assign n395_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:106:11  */
  assign n397_o = n360_o == 2'b00;
  /* b18.vhd:107:11  */
  assign n399_o = n360_o == 2'b01;
  /* b18.vhd:110:35  */
  assign n400_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:110:35  */
  assign n401_o = n400_o + n327_reg1;
  assign n402_o = n401_o[19:0];
  /* b18.vhd:110:11  */
  assign n405_o = n360_o == 2'b10;
  /* b18.vhd:113:35  */
  assign n406_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:113:35  */
  assign n407_o = n406_o + n327_reg2;
  assign n408_o = n407_o[19:0];
  /* b18.vhd:113:11  */
  assign n411_o = n360_o == 2'b11;
  assign n412_o = {n411_o, n405_o, n399_o, n397_o};
  /* b18.vhd:105:11  */
  always @*
    case (n412_o)
      4'b1000: n414_o = n408_o;
      4'b0100: n414_o = n402_o;
      4'b0010: n414_o = n374_o;
      4'b0001: n414_o = n1511_q;
      default: n414_o = 20'bX;
    endcase
  /* b18.vhd:105:11  */
  always @*
    case (n412_o)
      4'b1000: n420_o = 1'b1;
      4'b0100: n420_o = 1'b1;
      4'b0010: n420_o = 1'b1;
      4'b0001: n420_o = 1'b0;
      default: n420_o = 1'bX;
    endcase
  /* b18.vhd:105:11  */
  always @*
    case (n412_o)
      4'b1000: n422_o = datai;
      4'b0100: n422_o = datai;
      4'b0010: n422_o = datai;
      4'b0001: n422_o = n395_o;
      default: n422_o = 32'bX;
    endcase
  /* b18.vhd:118:26  */
  assign n423_o = $signed(n394_o) < $signed(n422_o);
  /* b18.vhd:118:21  */
  assign n426_o = n423_o ? 1'b1 : 1'b0;
  /* b18.vhd:118:11  */
  assign n428_o = n368_o == 4'b0000;
  /* b18.vhd:123:30  */
  assign n429_o = $signed(n394_o) < $signed(n422_o);
  /* b18.vhd:123:24  */
  assign n430_o = ~n429_o;
  /* b18.vhd:123:21  */
  assign n433_o = n430_o ? 1'b1 : 1'b0;
  /* b18.vhd:123:11  */
  assign n435_o = n368_o == 4'b0001;
  /* b18.vhd:128:26  */
  assign n436_o = n394_o == n422_o;
  /* b18.vhd:128:21  */
  assign n439_o = n436_o ? 1'b1 : 1'b0;
  /* b18.vhd:128:11  */
  assign n441_o = n368_o == 4'b0010;
  /* b18.vhd:133:30  */
  assign n442_o = n394_o == n422_o;
  /* b18.vhd:133:24  */
  assign n443_o = ~n442_o;
  /* b18.vhd:133:21  */
  assign n446_o = n443_o ? 1'b1 : 1'b0;
  /* b18.vhd:133:11  */
  assign n448_o = n368_o == 4'b0011;
  /* b18.vhd:138:30  */
  assign n449_o = $signed(n394_o) > $signed(n422_o);
  /* b18.vhd:138:24  */
  assign n450_o = ~n449_o;
  /* b18.vhd:138:21  */
  assign n453_o = n450_o ? 1'b1 : 1'b0;
  /* b18.vhd:138:11  */
  assign n455_o = n368_o == 4'b0100;
  /* b18.vhd:143:26  */
  assign n456_o = $signed(n394_o) > $signed(n422_o);
  /* b18.vhd:143:21  */
  assign n459_o = n456_o ? 1'b1 : 1'b0;
  /* b18.vhd:143:11  */
  assign n461_o = n368_o == 4'b0101;
  /* b18.vhd:148:26  */
  assign n463_o = $signed(n394_o) > $signed(32'b00111111111111111111111111111111);
  /* b18.vhd:149:27  */
  assign n465_o = n394_o - 32'b01000000000000000000000000000000;
  /* b18.vhd:148:21  */
  assign n466_o = n463_o ? n465_o : n394_o;
  /* b18.vhd:151:24  */
  assign n467_o = $signed(n466_o) < $signed(n422_o);
  /* b18.vhd:151:19  */
  assign n470_o = n467_o ? 1'b1 : 1'b0;
  /* b18.vhd:148:11  */
  assign n472_o = n368_o == 4'b0110;
  /* b18.vhd:156:26  */
  assign n474_o = $signed(n394_o) > $signed(32'b00111111111111111111111111111111);
  /* b18.vhd:157:27  */
  assign n476_o = n394_o - 32'b01000000000000000000000000000000;
  /* b18.vhd:156:21  */
  assign n477_o = n474_o ? n476_o : n394_o;
  /* b18.vhd:159:28  */
  assign n478_o = $signed(n477_o) < $signed(n422_o);
  /* b18.vhd:159:22  */
  assign n479_o = ~n478_o;
  /* b18.vhd:159:19  */
  assign n482_o = n479_o ? 1'b1 : 1'b0;
  /* b18.vhd:156:11  */
  assign n484_o = n368_o == 4'b0111;
  /* b18.vhd:164:27  */
  assign n485_o = $signed(n394_o) < $signed(n422_o);
  /* b18.vhd:164:32  */
  assign n486_o = n485_o | n327_b;
  /* b18.vhd:164:21  */
  assign n489_o = n486_o ? 1'b1 : 1'b0;
  /* b18.vhd:164:11  */
  assign n491_o = n368_o == 4'b1000;
  /* b18.vhd:169:30  */
  assign n492_o = $signed(n394_o) < $signed(n422_o);
  /* b18.vhd:169:24  */
  assign n493_o = ~n492_o;
  /* b18.vhd:169:35  */
  assign n494_o = n493_o | n327_b;
  /* b18.vhd:169:21  */
  assign n497_o = n494_o ? 1'b1 : 1'b0;
  /* b18.vhd:169:11  */
  assign n499_o = n368_o == 4'b1001;
  /* b18.vhd:174:28  */
  assign n500_o = n394_o == n422_o;
  /* b18.vhd:174:33  */
  assign n501_o = n500_o | n327_b;
  /* b18.vhd:174:22  */
  assign n504_o = n501_o ? 1'b1 : 1'b0;
  /* b18.vhd:174:11  */
  assign n506_o = n368_o == 4'b1010;
  /* b18.vhd:179:31  */
  assign n507_o = n394_o == n422_o;
  /* b18.vhd:179:25  */
  assign n508_o = ~n507_o;
  /* b18.vhd:179:36  */
  assign n509_o = n508_o | n327_b;
  /* b18.vhd:179:22  */
  assign n512_o = n509_o ? 1'b1 : 1'b0;
  /* b18.vhd:179:11  */
  assign n514_o = n368_o == 4'b1011;
  /* b18.vhd:184:31  */
  assign n515_o = $signed(n394_o) > $signed(n422_o);
  /* b18.vhd:184:25  */
  assign n516_o = ~n515_o;
  /* b18.vhd:184:36  */
  assign n517_o = n516_o | n327_b;
  /* b18.vhd:184:22  */
  assign n520_o = n517_o ? 1'b1 : 1'b0;
  /* b18.vhd:184:11  */
  assign n522_o = n368_o == 4'b1100;
  /* b18.vhd:189:28  */
  assign n523_o = $signed(n394_o) > $signed(n422_o);
  /* b18.vhd:189:33  */
  assign n524_o = n523_o | n327_b;
  /* b18.vhd:189:22  */
  assign n527_o = n524_o ? 1'b1 : 1'b0;
  /* b18.vhd:189:11  */
  assign n529_o = n368_o == 4'b1101;
  /* b18.vhd:194:27  */
  assign n531_o = $signed(n394_o) > $signed(32'b00111111111111111111111111111111);
  /* b18.vhd:195:27  */
  assign n533_o = n394_o - 32'b01000000000000000000000000000000;
  /* b18.vhd:194:22  */
  assign n534_o = n531_o ? n533_o : n394_o;
  /* b18.vhd:197:26  */
  assign n535_o = $signed(n534_o) < $signed(n422_o);
  /* b18.vhd:197:31  */
  assign n536_o = n535_o | n327_b;
  /* b18.vhd:197:20  */
  assign n539_o = n536_o ? 1'b1 : 1'b0;
  /* b18.vhd:194:11  */
  assign n541_o = n368_o == 4'b1110;
  /* b18.vhd:202:27  */
  assign n543_o = $signed(n394_o) > $signed(32'b00111111111111111111111111111111);
  /* b18.vhd:203:27  */
  assign n545_o = n394_o - 32'b01000000000000000000000000000000;
  /* b18.vhd:202:22  */
  assign n546_o = n543_o ? n545_o : n394_o;
  /* b18.vhd:205:29  */
  assign n547_o = $signed(n546_o) < $signed(n422_o);
  /* b18.vhd:205:23  */
  assign n548_o = ~n547_o;
  /* b18.vhd:205:34  */
  assign n549_o = n548_o | n327_b;
  /* b18.vhd:205:20  */
  assign n552_o = n549_o ? 1'b1 : 1'b0;
  /* b18.vhd:202:11  */
  assign n554_o = n368_o == 4'b1111;
  assign n555_o = {n554_o, n541_o, n529_o, n522_o, n514_o, n506_o, n499_o, n491_o, n484_o, n472_o, n461_o, n455_o, n448_o, n441_o, n435_o, n428_o};
  /* b18.vhd:117:11  */
  always @*
    case (n555_o)
      16'b1000000000000000: n557_o = n552_o;
      16'b0100000000000000: n557_o = n539_o;
      16'b0010000000000000: n557_o = n527_o;
      16'b0001000000000000: n557_o = n520_o;
      16'b0000100000000000: n557_o = n512_o;
      16'b0000010000000000: n557_o = n504_o;
      16'b0000001000000000: n557_o = n497_o;
      16'b0000000100000000: n557_o = n489_o;
      16'b0000000010000000: n557_o = n482_o;
      16'b0000000001000000: n557_o = n470_o;
      16'b0000000000100000: n557_o = n459_o;
      16'b0000000000010000: n557_o = n453_o;
      16'b0000000000001000: n557_o = n446_o;
      16'b0000000000000100: n557_o = n439_o;
      16'b0000000000000010: n557_o = n433_o;
      16'b0000000000000001: n557_o = n426_o;
      default: n557_o = 1'bX;
    endcase
  /* b18.vhd:104:9  */
  assign n561_o = n372_o == 1'b1;
  /* b18.vhd:212:23  */
  assign n562_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:212:23  */
  assign n564_o = n562_o == 32'b00000000000000000000000000000111;
  /* b18.vhd:212:16  */
  assign n565_o = ~n564_o;
  /* b18.vhd:213:23  */
  assign n566_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:213:23  */
  assign n568_o = n566_o == 32'b00000000000000000000000000000101;
  /* b18.vhd:214:22  */
  assign n569_o = ~n327_b;
  /* b18.vhd:214:19  */
  assign n571_o = n569_o ? 32'b00000000000000000000000000000011 : n327_d;
  /* b18.vhd:217:26  */
  assign n572_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:217:26  */
  assign n574_o = n572_o == 32'b00000000000000000000000000000100;
  /* b18.vhd:218:19  */
  assign n576_o = n327_b ? 32'b00000000000000000000000000000011 : n327_d;
  /* b18.vhd:221:26  */
  assign n577_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:221:26  */
  assign n579_o = n577_o == 32'b00000000000000000000000000000011;
  /* b18.vhd:223:26  */
  assign n580_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:223:26  */
  assign n582_o = n580_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:224:26  */
  assign n583_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:224:26  */
  assign n585_o = n583_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:225:26  */
  assign n586_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:225:26  */
  assign n588_o = n586_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:225:17  */
  assign n590_o = n588_o ? 32'b00000000000000000000000000000000 : n327_d;
  /* b18.vhd:224:17  */
  assign n592_o = n585_o ? 32'b00000000000000000000000000000001 : n590_o;
  /* b18.vhd:223:17  */
  assign n594_o = n582_o ? 32'b00000000000000000000000000000010 : n592_o;
  /* b18.vhd:221:17  */
  assign n596_o = n579_o ? 32'b00000000000000000000000000000011 : n594_o;
  /* b18.vhd:217:17  */
  assign n597_o = n574_o ? n576_o : n596_o;
  /* b18.vhd:213:17  */
  assign n598_o = n568_o ? n571_o : n597_o;
  /* b18.vhd:230:25  */
  assign n599_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:230:15  */
  assign n601_o = n360_o == 2'b00;
  /* b18.vhd:231:15  */
  assign n603_o = n360_o == 2'b01;
  /* b18.vhd:234:39  */
  assign n604_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:234:39  */
  assign n605_o = n604_o + n327_reg1;
  assign n606_o = n605_o[19:0];
  /* b18.vhd:234:15  */
  assign n609_o = n360_o == 2'b10;
  /* b18.vhd:237:39  */
  assign n610_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:237:39  */
  assign n611_o = n610_o + n327_reg2;
  assign n612_o = n611_o[19:0];
  /* b18.vhd:237:15  */
  assign n615_o = n360_o == 2'b11;
  assign n616_o = {n615_o, n609_o, n603_o, n601_o};
  /* b18.vhd:229:15  */
  always @*
    case (n616_o)
      4'b1000: n618_o = n612_o;
      4'b0100: n618_o = n606_o;
      4'b0010: n618_o = n374_o;
      4'b0001: n618_o = n1511_q;
      default: n618_o = 20'bX;
    endcase
  /* b18.vhd:229:15  */
  always @*
    case (n616_o)
      4'b1000: n624_o = 1'b1;
      4'b0100: n624_o = 1'b1;
      4'b0010: n624_o = 1'b1;
      4'b0001: n624_o = 1'b0;
      default: n624_o = 1'bX;
    endcase
  /* b18.vhd:229:15  */
  always @*
    case (n616_o)
      4'b1000: n626_o = datai;
      4'b0100: n626_o = datai;
      4'b0010: n626_o = datai;
      4'b0001: n626_o = n599_o;
      default: n626_o = 32'bX;
    endcase
  /* b18.vhd:243:35  */
  assign n628_o = 32'b00000000000000000000000000000000 - n626_o;
  /* b18.vhd:243:15  */
  assign n630_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:244:35  */
  assign n632_o = 32'b00000000000000000000000000000000 - n626_o;
  /* b18.vhd:244:15  */
  assign n634_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:245:35  */
  assign n636_o = 32'b00000000000000000000000000000000 - n626_o;
  /* b18.vhd:245:15  */
  assign n638_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:246:35  */
  assign n640_o = 32'b00000000000000000000000000000000 - n626_o;
  /* b18.vhd:246:15  */
  assign n642_o = n598_o == 32'b00000000000000000000000000000011;
  assign n643_o = {n642_o, n638_o, n634_o, n630_o};
  /* b18.vhd:242:15  */
  always @*
    case (n643_o)
      4'b1000: n644_o = n327_reg0;
      4'b0100: n644_o = n327_reg0;
      4'b0010: n644_o = n327_reg0;
      4'b0001: n644_o = n628_o;
      default: n644_o = n327_reg0;
    endcase
  /* b18.vhd:242:15  */
  always @*
    case (n643_o)
      4'b1000: n645_o = n327_reg1;
      4'b0100: n645_o = n327_reg1;
      4'b0010: n645_o = n632_o;
      4'b0001: n645_o = n327_reg1;
      default: n645_o = n327_reg1;
    endcase
  /* b18.vhd:242:15  */
  always @*
    case (n643_o)
      4'b1000: n646_o = n327_reg2;
      4'b0100: n646_o = n636_o;
      4'b0010: n646_o = n327_reg2;
      4'b0001: n646_o = n327_reg2;
      default: n646_o = n327_reg2;
    endcase
  /* b18.vhd:242:15  */
  always @*
    case (n643_o)
      4'b1000: n647_o = n640_o;
      4'b0100: n647_o = n379_o;
      4'b0010: n647_o = n379_o;
      4'b0001: n647_o = n379_o;
      default: n647_o = n379_o;
    endcase
  /* b18.vhd:228:13  */
  assign n649_o = n368_o == 4'b0000;
  /* b18.vhd:251:25  */
  assign n650_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:251:15  */
  assign n652_o = n360_o == 2'b00;
  /* b18.vhd:252:15  */
  assign n654_o = n360_o == 2'b01;
  /* b18.vhd:255:39  */
  assign n655_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:255:39  */
  assign n656_o = n655_o + n327_reg1;
  assign n657_o = n656_o[19:0];
  /* b18.vhd:255:15  */
  assign n660_o = n360_o == 2'b10;
  /* b18.vhd:258:39  */
  assign n661_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:258:39  */
  assign n662_o = n661_o + n327_reg2;
  assign n663_o = n662_o[19:0];
  /* b18.vhd:258:15  */
  assign n666_o = n360_o == 2'b11;
  assign n667_o = {n666_o, n660_o, n654_o, n652_o};
  /* b18.vhd:250:15  */
  always @*
    case (n667_o)
      4'b1000: n669_o = n663_o;
      4'b0100: n669_o = n657_o;
      4'b0010: n669_o = n374_o;
      4'b0001: n669_o = n1511_q;
      default: n669_o = 20'bX;
    endcase
  /* b18.vhd:250:15  */
  always @*
    case (n667_o)
      4'b1000: n675_o = 1'b1;
      4'b0100: n675_o = 1'b1;
      4'b0010: n675_o = 1'b1;
      4'b0001: n675_o = 1'b0;
      default: n675_o = 1'bX;
    endcase
  /* b18.vhd:250:15  */
  always @*
    case (n667_o)
      4'b1000: n677_o = datai;
      4'b0100: n677_o = datai;
      4'b0010: n677_o = datai;
      4'b0001: n677_o = n650_o;
      default: n677_o = 32'bX;
    endcase
  /* b18.vhd:249:13  */
  assign n679_o = n368_o == 4'b0001;
  /* b18.vhd:266:25  */
  assign n680_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:266:15  */
  assign n682_o = n360_o == 2'b00;
  /* b18.vhd:267:15  */
  assign n684_o = n360_o == 2'b01;
  /* b18.vhd:270:39  */
  assign n685_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:270:39  */
  assign n686_o = n685_o + n327_reg1;
  assign n687_o = n686_o[19:0];
  /* b18.vhd:270:15  */
  assign n690_o = n360_o == 2'b10;
  /* b18.vhd:273:39  */
  assign n691_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:273:39  */
  assign n692_o = n691_o + n327_reg2;
  assign n693_o = n692_o[19:0];
  /* b18.vhd:273:15  */
  assign n696_o = n360_o == 2'b11;
  assign n697_o = {n696_o, n690_o, n684_o, n682_o};
  /* b18.vhd:265:15  */
  always @*
    case (n697_o)
      4'b1000: n699_o = n693_o;
      4'b0100: n699_o = n687_o;
      4'b0010: n699_o = n374_o;
      4'b0001: n699_o = n1511_q;
      default: n699_o = 20'bX;
    endcase
  /* b18.vhd:265:15  */
  always @*
    case (n697_o)
      4'b1000: n705_o = 1'b1;
      4'b0100: n705_o = 1'b1;
      4'b0010: n705_o = 1'b1;
      4'b0001: n705_o = 1'b0;
      default: n705_o = 1'bX;
    endcase
  /* b18.vhd:265:15  */
  always @*
    case (n697_o)
      4'b1000: n707_o = datai;
      4'b0100: n707_o = datai;
      4'b0010: n707_o = datai;
      4'b0001: n707_o = n680_o;
      default: n707_o = 32'bX;
    endcase
  /* b18.vhd:278:15  */
  assign n709_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:279:15  */
  assign n711_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:280:15  */
  assign n713_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:281:15  */
  assign n715_o = n598_o == 32'b00000000000000000000000000000011;
  assign n716_o = {n715_o, n713_o, n711_o, n709_o};
  /* b18.vhd:277:15  */
  always @*
    case (n716_o)
      4'b1000: n717_o = n327_reg0;
      4'b0100: n717_o = n327_reg0;
      4'b0010: n717_o = n327_reg0;
      4'b0001: n717_o = n707_o;
      default: n717_o = n327_reg0;
    endcase
  /* b18.vhd:277:15  */
  always @*
    case (n716_o)
      4'b1000: n718_o = n327_reg1;
      4'b0100: n718_o = n327_reg1;
      4'b0010: n718_o = n707_o;
      4'b0001: n718_o = n327_reg1;
      default: n718_o = n327_reg1;
    endcase
  /* b18.vhd:277:15  */
  always @*
    case (n716_o)
      4'b1000: n719_o = n327_reg2;
      4'b0100: n719_o = n707_o;
      4'b0010: n719_o = n327_reg2;
      4'b0001: n719_o = n327_reg2;
      default: n719_o = n327_reg2;
    endcase
  /* b18.vhd:277:15  */
  always @*
    case (n716_o)
      4'b1000: n720_o = n707_o;
      4'b0100: n720_o = n379_o;
      4'b0010: n720_o = n379_o;
      4'b0001: n720_o = n379_o;
      default: n720_o = n379_o;
    endcase
  /* b18.vhd:264:13  */
  assign n722_o = n368_o == 4'b0010;
  /* b18.vhd:286:25  */
  assign n723_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:286:15  */
  assign n725_o = n360_o == 2'b00;
  /* b18.vhd:287:15  */
  assign n727_o = n360_o == 2'b01;
  /* b18.vhd:290:39  */
  assign n728_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:290:39  */
  assign n729_o = n728_o + n327_reg1;
  assign n730_o = n729_o[19:0];
  /* b18.vhd:290:15  */
  assign n733_o = n360_o == 2'b10;
  /* b18.vhd:293:39  */
  assign n734_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:293:39  */
  assign n735_o = n734_o + n327_reg2;
  assign n736_o = n735_o[19:0];
  /* b18.vhd:293:15  */
  assign n739_o = n360_o == 2'b11;
  assign n740_o = {n739_o, n733_o, n727_o, n725_o};
  /* b18.vhd:285:15  */
  always @*
    case (n740_o)
      4'b1000: n742_o = n736_o;
      4'b0100: n742_o = n730_o;
      4'b0010: n742_o = n374_o;
      4'b0001: n742_o = n1511_q;
      default: n742_o = 20'bX;
    endcase
  /* b18.vhd:285:15  */
  always @*
    case (n740_o)
      4'b1000: n748_o = 1'b1;
      4'b0100: n748_o = 1'b1;
      4'b0010: n748_o = 1'b1;
      4'b0001: n748_o = 1'b0;
      default: n748_o = 1'bX;
    endcase
  /* b18.vhd:285:15  */
  always @*
    case (n740_o)
      4'b1000: n750_o = datai;
      4'b0100: n750_o = datai;
      4'b0010: n750_o = datai;
      4'b0001: n750_o = n723_o;
      default: n750_o = 32'bX;
    endcase
  /* b18.vhd:298:15  */
  assign n752_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:299:15  */
  assign n754_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:300:15  */
  assign n756_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:301:15  */
  assign n758_o = n598_o == 32'b00000000000000000000000000000011;
  assign n759_o = {n758_o, n756_o, n754_o, n752_o};
  /* b18.vhd:297:15  */
  always @*
    case (n759_o)
      4'b1000: n760_o = n327_reg0;
      4'b0100: n760_o = n327_reg0;
      4'b0010: n760_o = n327_reg0;
      4'b0001: n760_o = n750_o;
      default: n760_o = n327_reg0;
    endcase
  /* b18.vhd:297:15  */
  always @*
    case (n759_o)
      4'b1000: n761_o = n327_reg1;
      4'b0100: n761_o = n327_reg1;
      4'b0010: n761_o = n750_o;
      4'b0001: n761_o = n327_reg1;
      default: n761_o = n327_reg1;
    endcase
  /* b18.vhd:297:15  */
  always @*
    case (n759_o)
      4'b1000: n762_o = n327_reg2;
      4'b0100: n762_o = n750_o;
      4'b0010: n762_o = n327_reg2;
      4'b0001: n762_o = n327_reg2;
      default: n762_o = n327_reg2;
    endcase
  /* b18.vhd:297:15  */
  always @*
    case (n759_o)
      4'b1000: n763_o = n750_o;
      4'b0100: n763_o = n379_o;
      4'b0010: n763_o = n379_o;
      4'b0001: n763_o = n379_o;
      default: n763_o = n379_o;
    endcase
  /* b18.vhd:284:13  */
  assign n765_o = n368_o == 4'b0011;
  /* b18.vhd:306:25  */
  assign n766_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:306:15  */
  assign n768_o = n360_o == 2'b00;
  /* b18.vhd:307:15  */
  assign n770_o = n360_o == 2'b01;
  /* b18.vhd:310:39  */
  assign n771_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:310:39  */
  assign n772_o = n771_o + n327_reg1;
  assign n773_o = n772_o[19:0];
  /* b18.vhd:310:15  */
  assign n776_o = n360_o == 2'b10;
  /* b18.vhd:313:39  */
  assign n777_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:313:39  */
  assign n778_o = n777_o + n327_reg2;
  assign n779_o = n778_o[19:0];
  /* b18.vhd:313:15  */
  assign n782_o = n360_o == 2'b11;
  assign n783_o = {n782_o, n776_o, n770_o, n768_o};
  /* b18.vhd:305:15  */
  always @*
    case (n783_o)
      4'b1000: n785_o = n779_o;
      4'b0100: n785_o = n773_o;
      4'b0010: n785_o = n374_o;
      4'b0001: n785_o = n1511_q;
      default: n785_o = 20'bX;
    endcase
  /* b18.vhd:305:15  */
  always @*
    case (n783_o)
      4'b1000: n791_o = 1'b1;
      4'b0100: n791_o = 1'b1;
      4'b0010: n791_o = 1'b1;
      4'b0001: n791_o = 1'b0;
      default: n791_o = 1'bX;
    endcase
  /* b18.vhd:305:15  */
  always @*
    case (n783_o)
      4'b1000: n793_o = datai;
      4'b0100: n793_o = datai;
      4'b0010: n793_o = datai;
      4'b0001: n793_o = n766_o;
      default: n793_o = 32'bX;
    endcase
  /* b18.vhd:318:36  */
  assign n794_o = n394_o + n793_o;
  assign n795_o = n794_o[29:0];
  /* b18.vhd:318:41  */
  assign n796_o = {2'b0, n795_o};  //  uext
  /* b18.vhd:318:15  */
  assign n798_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:319:36  */
  assign n799_o = n394_o + n793_o;
  assign n800_o = n799_o[29:0];
  /* b18.vhd:319:41  */
  assign n801_o = {2'b0, n800_o};  //  uext
  /* b18.vhd:319:15  */
  assign n803_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:320:36  */
  assign n804_o = n394_o + n793_o;
  assign n805_o = n804_o[29:0];
  /* b18.vhd:320:41  */
  assign n806_o = {2'b0, n805_o};  //  uext
  /* b18.vhd:320:15  */
  assign n808_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:321:36  */
  assign n809_o = n394_o + n793_o;
  assign n810_o = n809_o[29:0];
  /* b18.vhd:321:41  */
  assign n811_o = {2'b0, n810_o};  //  uext
  /* b18.vhd:321:15  */
  assign n813_o = n598_o == 32'b00000000000000000000000000000011;
  assign n814_o = {n813_o, n808_o, n803_o, n798_o};
  /* b18.vhd:317:15  */
  always @*
    case (n814_o)
      4'b1000: n815_o = n327_reg0;
      4'b0100: n815_o = n327_reg0;
      4'b0010: n815_o = n327_reg0;
      4'b0001: n815_o = n796_o;
      default: n815_o = n327_reg0;
    endcase
  /* b18.vhd:317:15  */
  always @*
    case (n814_o)
      4'b1000: n816_o = n327_reg1;
      4'b0100: n816_o = n327_reg1;
      4'b0010: n816_o = n801_o;
      4'b0001: n816_o = n327_reg1;
      default: n816_o = n327_reg1;
    endcase
  /* b18.vhd:317:15  */
  always @*
    case (n814_o)
      4'b1000: n817_o = n327_reg2;
      4'b0100: n817_o = n806_o;
      4'b0010: n817_o = n327_reg2;
      4'b0001: n817_o = n327_reg2;
      default: n817_o = n327_reg2;
    endcase
  /* b18.vhd:317:15  */
  always @*
    case (n814_o)
      4'b1000: n818_o = n811_o;
      4'b0100: n818_o = n379_o;
      4'b0010: n818_o = n379_o;
      4'b0001: n818_o = n379_o;
      default: n818_o = n379_o;
    endcase
  /* b18.vhd:304:13  */
  assign n820_o = n368_o == 4'b0100;
  /* b18.vhd:326:25  */
  assign n821_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:326:15  */
  assign n823_o = n360_o == 2'b00;
  /* b18.vhd:327:15  */
  assign n825_o = n360_o == 2'b01;
  /* b18.vhd:330:39  */
  assign n826_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:330:39  */
  assign n827_o = n826_o + n327_reg1;
  assign n828_o = n827_o[19:0];
  /* b18.vhd:330:15  */
  assign n831_o = n360_o == 2'b10;
  /* b18.vhd:333:39  */
  assign n832_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:333:39  */
  assign n833_o = n832_o + n327_reg2;
  assign n834_o = n833_o[19:0];
  /* b18.vhd:333:15  */
  assign n837_o = n360_o == 2'b11;
  assign n838_o = {n837_o, n831_o, n825_o, n823_o};
  /* b18.vhd:325:15  */
  always @*
    case (n838_o)
      4'b1000: n840_o = n834_o;
      4'b0100: n840_o = n828_o;
      4'b0010: n840_o = n374_o;
      4'b0001: n840_o = n1511_q;
      default: n840_o = 20'bX;
    endcase
  /* b18.vhd:325:15  */
  always @*
    case (n838_o)
      4'b1000: n846_o = 1'b1;
      4'b0100: n846_o = 1'b1;
      4'b0010: n846_o = 1'b1;
      4'b0001: n846_o = 1'b0;
      default: n846_o = 1'bX;
    endcase
  /* b18.vhd:325:15  */
  always @*
    case (n838_o)
      4'b1000: n848_o = datai;
      4'b0100: n848_o = datai;
      4'b0010: n848_o = datai;
      4'b0001: n848_o = n821_o;
      default: n848_o = 32'bX;
    endcase
  /* b18.vhd:338:36  */
  assign n849_o = n394_o + n848_o;
  assign n850_o = n849_o[29:0];
  /* b18.vhd:338:41  */
  assign n851_o = {2'b0, n850_o};  //  uext
  /* b18.vhd:338:15  */
  assign n853_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:339:36  */
  assign n854_o = n394_o + n848_o;
  assign n855_o = n854_o[29:0];
  /* b18.vhd:339:41  */
  assign n856_o = {2'b0, n855_o};  //  uext
  /* b18.vhd:339:15  */
  assign n858_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:340:36  */
  assign n859_o = n394_o + n848_o;
  assign n860_o = n859_o[29:0];
  /* b18.vhd:340:41  */
  assign n861_o = {2'b0, n860_o};  //  uext
  /* b18.vhd:340:15  */
  assign n863_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:341:36  */
  assign n864_o = n394_o + n848_o;
  assign n865_o = n864_o[29:0];
  /* b18.vhd:341:41  */
  assign n866_o = {2'b0, n865_o};  //  uext
  /* b18.vhd:341:15  */
  assign n868_o = n598_o == 32'b00000000000000000000000000000011;
  assign n869_o = {n868_o, n863_o, n858_o, n853_o};
  /* b18.vhd:337:15  */
  always @*
    case (n869_o)
      4'b1000: n870_o = n327_reg0;
      4'b0100: n870_o = n327_reg0;
      4'b0010: n870_o = n327_reg0;
      4'b0001: n870_o = n851_o;
      default: n870_o = n327_reg0;
    endcase
  /* b18.vhd:337:15  */
  always @*
    case (n869_o)
      4'b1000: n871_o = n327_reg1;
      4'b0100: n871_o = n327_reg1;
      4'b0010: n871_o = n856_o;
      4'b0001: n871_o = n327_reg1;
      default: n871_o = n327_reg1;
    endcase
  /* b18.vhd:337:15  */
  always @*
    case (n869_o)
      4'b1000: n872_o = n327_reg2;
      4'b0100: n872_o = n861_o;
      4'b0010: n872_o = n327_reg2;
      4'b0001: n872_o = n327_reg2;
      default: n872_o = n327_reg2;
    endcase
  /* b18.vhd:337:15  */
  always @*
    case (n869_o)
      4'b1000: n873_o = n866_o;
      4'b0100: n873_o = n379_o;
      4'b0010: n873_o = n379_o;
      4'b0001: n873_o = n379_o;
      default: n873_o = n379_o;
    endcase
  /* b18.vhd:324:13  */
  assign n875_o = n368_o == 4'b0101;
  /* b18.vhd:346:25  */
  assign n876_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:346:15  */
  assign n878_o = n360_o == 2'b00;
  /* b18.vhd:347:15  */
  assign n880_o = n360_o == 2'b01;
  /* b18.vhd:350:39  */
  assign n881_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:350:39  */
  assign n882_o = n881_o + n327_reg1;
  assign n883_o = n882_o[19:0];
  /* b18.vhd:350:15  */
  assign n886_o = n360_o == 2'b10;
  /* b18.vhd:353:39  */
  assign n887_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:353:39  */
  assign n888_o = n887_o + n327_reg2;
  assign n889_o = n888_o[19:0];
  /* b18.vhd:353:15  */
  assign n892_o = n360_o == 2'b11;
  assign n893_o = {n892_o, n886_o, n880_o, n878_o};
  /* b18.vhd:345:15  */
  always @*
    case (n893_o)
      4'b1000: n895_o = n889_o;
      4'b0100: n895_o = n883_o;
      4'b0010: n895_o = n374_o;
      4'b0001: n895_o = n1511_q;
      default: n895_o = 20'bX;
    endcase
  /* b18.vhd:345:15  */
  always @*
    case (n893_o)
      4'b1000: n901_o = 1'b1;
      4'b0100: n901_o = 1'b1;
      4'b0010: n901_o = 1'b1;
      4'b0001: n901_o = 1'b0;
      default: n901_o = 1'bX;
    endcase
  /* b18.vhd:345:15  */
  always @*
    case (n893_o)
      4'b1000: n903_o = datai;
      4'b0100: n903_o = datai;
      4'b0010: n903_o = datai;
      4'b0001: n903_o = n876_o;
      default: n903_o = 32'bX;
    endcase
  /* b18.vhd:358:36  */
  assign n904_o = n394_o - n903_o;
  assign n905_o = n904_o[29:0];
  /* b18.vhd:358:41  */
  assign n906_o = {2'b0, n905_o};  //  uext
  /* b18.vhd:358:15  */
  assign n908_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:359:36  */
  assign n909_o = n394_o - n903_o;
  assign n910_o = n909_o[29:0];
  /* b18.vhd:359:41  */
  assign n911_o = {2'b0, n910_o};  //  uext
  /* b18.vhd:359:15  */
  assign n913_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:360:36  */
  assign n914_o = n394_o - n903_o;
  assign n915_o = n914_o[29:0];
  /* b18.vhd:360:41  */
  assign n916_o = {2'b0, n915_o};  //  uext
  /* b18.vhd:360:15  */
  assign n918_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:361:36  */
  assign n919_o = n394_o - n903_o;
  assign n920_o = n919_o[29:0];
  /* b18.vhd:361:41  */
  assign n921_o = {2'b0, n920_o};  //  uext
  /* b18.vhd:361:15  */
  assign n923_o = n598_o == 32'b00000000000000000000000000000011;
  assign n924_o = {n923_o, n918_o, n913_o, n908_o};
  /* b18.vhd:357:15  */
  always @*
    case (n924_o)
      4'b1000: n925_o = n327_reg0;
      4'b0100: n925_o = n327_reg0;
      4'b0010: n925_o = n327_reg0;
      4'b0001: n925_o = n906_o;
      default: n925_o = n327_reg0;
    endcase
  /* b18.vhd:357:15  */
  always @*
    case (n924_o)
      4'b1000: n926_o = n327_reg1;
      4'b0100: n926_o = n327_reg1;
      4'b0010: n926_o = n911_o;
      4'b0001: n926_o = n327_reg1;
      default: n926_o = n327_reg1;
    endcase
  /* b18.vhd:357:15  */
  always @*
    case (n924_o)
      4'b1000: n927_o = n327_reg2;
      4'b0100: n927_o = n916_o;
      4'b0010: n927_o = n327_reg2;
      4'b0001: n927_o = n327_reg2;
      default: n927_o = n327_reg2;
    endcase
  /* b18.vhd:357:15  */
  always @*
    case (n924_o)
      4'b1000: n928_o = n921_o;
      4'b0100: n928_o = n379_o;
      4'b0010: n928_o = n379_o;
      4'b0001: n928_o = n379_o;
      default: n928_o = n379_o;
    endcase
  /* b18.vhd:344:13  */
  assign n930_o = n368_o == 4'b0110;
  /* b18.vhd:366:25  */
  assign n931_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:366:15  */
  assign n933_o = n360_o == 2'b00;
  /* b18.vhd:367:15  */
  assign n935_o = n360_o == 2'b01;
  /* b18.vhd:370:39  */
  assign n936_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:370:39  */
  assign n937_o = n936_o + n327_reg1;
  assign n938_o = n937_o[19:0];
  /* b18.vhd:370:15  */
  assign n941_o = n360_o == 2'b10;
  /* b18.vhd:373:39  */
  assign n942_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:373:39  */
  assign n943_o = n942_o + n327_reg2;
  assign n944_o = n943_o[19:0];
  /* b18.vhd:373:15  */
  assign n947_o = n360_o == 2'b11;
  assign n948_o = {n947_o, n941_o, n935_o, n933_o};
  /* b18.vhd:365:15  */
  always @*
    case (n948_o)
      4'b1000: n950_o = n944_o;
      4'b0100: n950_o = n938_o;
      4'b0010: n950_o = n374_o;
      4'b0001: n950_o = n1511_q;
      default: n950_o = 20'bX;
    endcase
  /* b18.vhd:365:15  */
  always @*
    case (n948_o)
      4'b1000: n956_o = 1'b1;
      4'b0100: n956_o = 1'b1;
      4'b0010: n956_o = 1'b1;
      4'b0001: n956_o = 1'b0;
      default: n956_o = 1'bX;
    endcase
  /* b18.vhd:365:15  */
  always @*
    case (n948_o)
      4'b1000: n958_o = datai;
      4'b0100: n958_o = datai;
      4'b0010: n958_o = datai;
      4'b0001: n958_o = n931_o;
      default: n958_o = 32'bX;
    endcase
  /* b18.vhd:378:36  */
  assign n959_o = n394_o - n958_o;
  assign n960_o = n959_o[29:0];
  /* b18.vhd:378:41  */
  assign n961_o = {2'b0, n960_o};  //  uext
  /* b18.vhd:378:15  */
  assign n963_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:379:36  */
  assign n964_o = n394_o - n958_o;
  assign n965_o = n964_o[29:0];
  /* b18.vhd:379:41  */
  assign n966_o = {2'b0, n965_o};  //  uext
  /* b18.vhd:379:15  */
  assign n968_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:380:36  */
  assign n969_o = n394_o - n958_o;
  assign n970_o = n969_o[29:0];
  /* b18.vhd:380:41  */
  assign n971_o = {2'b0, n970_o};  //  uext
  /* b18.vhd:380:15  */
  assign n973_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:381:36  */
  assign n974_o = n394_o - n958_o;
  assign n975_o = n974_o[29:0];
  /* b18.vhd:381:41  */
  assign n976_o = {2'b0, n975_o};  //  uext
  /* b18.vhd:381:15  */
  assign n978_o = n598_o == 32'b00000000000000000000000000000011;
  assign n979_o = {n978_o, n973_o, n968_o, n963_o};
  /* b18.vhd:377:15  */
  always @*
    case (n979_o)
      4'b1000: n980_o = n327_reg0;
      4'b0100: n980_o = n327_reg0;
      4'b0010: n980_o = n327_reg0;
      4'b0001: n980_o = n961_o;
      default: n980_o = n327_reg0;
    endcase
  /* b18.vhd:377:15  */
  always @*
    case (n979_o)
      4'b1000: n981_o = n327_reg1;
      4'b0100: n981_o = n327_reg1;
      4'b0010: n981_o = n966_o;
      4'b0001: n981_o = n327_reg1;
      default: n981_o = n327_reg1;
    endcase
  /* b18.vhd:377:15  */
  always @*
    case (n979_o)
      4'b1000: n982_o = n327_reg2;
      4'b0100: n982_o = n971_o;
      4'b0010: n982_o = n327_reg2;
      4'b0001: n982_o = n327_reg2;
      default: n982_o = n327_reg2;
    endcase
  /* b18.vhd:377:15  */
  always @*
    case (n979_o)
      4'b1000: n983_o = n976_o;
      4'b0100: n983_o = n379_o;
      4'b0010: n983_o = n379_o;
      4'b0001: n983_o = n379_o;
      default: n983_o = n379_o;
    endcase
  /* b18.vhd:364:13  */
  assign n985_o = n368_o == 4'b0111;
  /* b18.vhd:386:25  */
  assign n986_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:386:15  */
  assign n988_o = n360_o == 2'b00;
  /* b18.vhd:387:15  */
  assign n990_o = n360_o == 2'b01;
  /* b18.vhd:390:39  */
  assign n991_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:390:39  */
  assign n992_o = n991_o + n327_reg1;
  assign n993_o = n992_o[19:0];
  /* b18.vhd:390:15  */
  assign n996_o = n360_o == 2'b10;
  /* b18.vhd:393:39  */
  assign n997_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:393:39  */
  assign n998_o = n997_o + n327_reg2;
  assign n999_o = n998_o[19:0];
  /* b18.vhd:393:15  */
  assign n1002_o = n360_o == 2'b11;
  assign n1003_o = {n1002_o, n996_o, n990_o, n988_o};
  /* b18.vhd:385:15  */
  always @*
    case (n1003_o)
      4'b1000: n1005_o = n999_o;
      4'b0100: n1005_o = n993_o;
      4'b0010: n1005_o = n374_o;
      4'b0001: n1005_o = n1511_q;
      default: n1005_o = 20'bX;
    endcase
  /* b18.vhd:385:15  */
  always @*
    case (n1003_o)
      4'b1000: n1011_o = 1'b1;
      4'b0100: n1011_o = 1'b1;
      4'b0010: n1011_o = 1'b1;
      4'b0001: n1011_o = 1'b0;
      default: n1011_o = 1'bX;
    endcase
  /* b18.vhd:385:15  */
  always @*
    case (n1003_o)
      4'b1000: n1013_o = datai;
      4'b0100: n1013_o = datai;
      4'b0010: n1013_o = datai;
      4'b0001: n1013_o = n986_o;
      default: n1013_o = 32'bX;
    endcase
  /* b18.vhd:398:36  */
  assign n1014_o = n394_o + n1013_o;
  assign n1015_o = n1014_o[29:0];
  /* b18.vhd:398:41  */
  assign n1016_o = {2'b0, n1015_o};  //  uext
  /* b18.vhd:398:15  */
  assign n1018_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:399:36  */
  assign n1019_o = n394_o + n1013_o;
  assign n1020_o = n1019_o[29:0];
  /* b18.vhd:399:41  */
  assign n1021_o = {2'b0, n1020_o};  //  uext
  /* b18.vhd:399:15  */
  assign n1023_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:400:36  */
  assign n1024_o = n394_o + n1013_o;
  assign n1025_o = n1024_o[29:0];
  /* b18.vhd:400:41  */
  assign n1026_o = {2'b0, n1025_o};  //  uext
  /* b18.vhd:400:15  */
  assign n1028_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:401:36  */
  assign n1029_o = n394_o + n1013_o;
  assign n1030_o = n1029_o[29:0];
  /* b18.vhd:401:41  */
  assign n1031_o = {2'b0, n1030_o};  //  uext
  /* b18.vhd:401:15  */
  assign n1033_o = n598_o == 32'b00000000000000000000000000000011;
  assign n1034_o = {n1033_o, n1028_o, n1023_o, n1018_o};
  /* b18.vhd:397:15  */
  always @*
    case (n1034_o)
      4'b1000: n1035_o = n327_reg0;
      4'b0100: n1035_o = n327_reg0;
      4'b0010: n1035_o = n327_reg0;
      4'b0001: n1035_o = n1016_o;
      default: n1035_o = n327_reg0;
    endcase
  /* b18.vhd:397:15  */
  always @*
    case (n1034_o)
      4'b1000: n1036_o = n327_reg1;
      4'b0100: n1036_o = n327_reg1;
      4'b0010: n1036_o = n1021_o;
      4'b0001: n1036_o = n327_reg1;
      default: n1036_o = n327_reg1;
    endcase
  /* b18.vhd:397:15  */
  always @*
    case (n1034_o)
      4'b1000: n1037_o = n327_reg2;
      4'b0100: n1037_o = n1026_o;
      4'b0010: n1037_o = n327_reg2;
      4'b0001: n1037_o = n327_reg2;
      default: n1037_o = n327_reg2;
    endcase
  /* b18.vhd:397:15  */
  always @*
    case (n1034_o)
      4'b1000: n1038_o = n1031_o;
      4'b0100: n1038_o = n379_o;
      4'b0010: n1038_o = n379_o;
      4'b0001: n1038_o = n379_o;
      default: n1038_o = n379_o;
    endcase
  /* b18.vhd:384:13  */
  assign n1040_o = n368_o == 4'b1000;
  /* b18.vhd:406:25  */
  assign n1041_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:406:15  */
  assign n1043_o = n360_o == 2'b00;
  /* b18.vhd:407:15  */
  assign n1045_o = n360_o == 2'b01;
  /* b18.vhd:410:39  */
  assign n1046_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:410:39  */
  assign n1047_o = n1046_o + n327_reg1;
  assign n1048_o = n1047_o[19:0];
  /* b18.vhd:410:15  */
  assign n1051_o = n360_o == 2'b10;
  /* b18.vhd:413:39  */
  assign n1052_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:413:39  */
  assign n1053_o = n1052_o + n327_reg2;
  assign n1054_o = n1053_o[19:0];
  /* b18.vhd:413:15  */
  assign n1057_o = n360_o == 2'b11;
  assign n1058_o = {n1057_o, n1051_o, n1045_o, n1043_o};
  /* b18.vhd:405:15  */
  always @*
    case (n1058_o)
      4'b1000: n1060_o = n1054_o;
      4'b0100: n1060_o = n1048_o;
      4'b0010: n1060_o = n374_o;
      4'b0001: n1060_o = n1511_q;
      default: n1060_o = 20'bX;
    endcase
  /* b18.vhd:405:15  */
  always @*
    case (n1058_o)
      4'b1000: n1066_o = 1'b1;
      4'b0100: n1066_o = 1'b1;
      4'b0010: n1066_o = 1'b1;
      4'b0001: n1066_o = 1'b0;
      default: n1066_o = 1'bX;
    endcase
  /* b18.vhd:405:15  */
  always @*
    case (n1058_o)
      4'b1000: n1068_o = datai;
      4'b0100: n1068_o = datai;
      4'b0010: n1068_o = datai;
      4'b0001: n1068_o = n1041_o;
      default: n1068_o = 32'bX;
    endcase
  /* b18.vhd:418:36  */
  assign n1069_o = n394_o - n1068_o;
  assign n1070_o = n1069_o[29:0];
  /* b18.vhd:418:41  */
  assign n1071_o = {2'b0, n1070_o};  //  uext
  /* b18.vhd:418:15  */
  assign n1073_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:419:36  */
  assign n1074_o = n394_o - n1068_o;
  assign n1075_o = n1074_o[29:0];
  /* b18.vhd:419:41  */
  assign n1076_o = {2'b0, n1075_o};  //  uext
  /* b18.vhd:419:15  */
  assign n1078_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:420:36  */
  assign n1079_o = n394_o - n1068_o;
  assign n1080_o = n1079_o[29:0];
  /* b18.vhd:420:41  */
  assign n1081_o = {2'b0, n1080_o};  //  uext
  /* b18.vhd:420:15  */
  assign n1083_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:421:36  */
  assign n1084_o = n394_o - n1068_o;
  assign n1085_o = n1084_o[29:0];
  /* b18.vhd:421:41  */
  assign n1086_o = {2'b0, n1085_o};  //  uext
  /* b18.vhd:421:15  */
  assign n1088_o = n598_o == 32'b00000000000000000000000000000011;
  assign n1089_o = {n1088_o, n1083_o, n1078_o, n1073_o};
  /* b18.vhd:417:15  */
  always @*
    case (n1089_o)
      4'b1000: n1090_o = n327_reg0;
      4'b0100: n1090_o = n327_reg0;
      4'b0010: n1090_o = n327_reg0;
      4'b0001: n1090_o = n1071_o;
      default: n1090_o = n327_reg0;
    endcase
  /* b18.vhd:417:15  */
  always @*
    case (n1089_o)
      4'b1000: n1091_o = n327_reg1;
      4'b0100: n1091_o = n327_reg1;
      4'b0010: n1091_o = n1076_o;
      4'b0001: n1091_o = n327_reg1;
      default: n1091_o = n327_reg1;
    endcase
  /* b18.vhd:417:15  */
  always @*
    case (n1089_o)
      4'b1000: n1092_o = n327_reg2;
      4'b0100: n1092_o = n1081_o;
      4'b0010: n1092_o = n327_reg2;
      4'b0001: n1092_o = n327_reg2;
      default: n1092_o = n327_reg2;
    endcase
  /* b18.vhd:417:15  */
  always @*
    case (n1089_o)
      4'b1000: n1093_o = n1086_o;
      4'b0100: n1093_o = n379_o;
      4'b0010: n1093_o = n379_o;
      4'b0001: n1093_o = n379_o;
      default: n1093_o = n379_o;
    endcase
  /* b18.vhd:404:13  */
  assign n1095_o = n368_o == 4'b1001;
  /* b18.vhd:426:25  */
  assign n1096_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:426:15  */
  assign n1098_o = n360_o == 2'b00;
  /* b18.vhd:427:15  */
  assign n1100_o = n360_o == 2'b01;
  /* b18.vhd:430:39  */
  assign n1101_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:430:39  */
  assign n1102_o = n1101_o + n327_reg1;
  assign n1103_o = n1102_o[19:0];
  /* b18.vhd:430:15  */
  assign n1106_o = n360_o == 2'b10;
  /* b18.vhd:433:39  */
  assign n1107_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:433:39  */
  assign n1108_o = n1107_o + n327_reg2;
  assign n1109_o = n1108_o[19:0];
  /* b18.vhd:433:15  */
  assign n1112_o = n360_o == 2'b11;
  assign n1113_o = {n1112_o, n1106_o, n1100_o, n1098_o};
  /* b18.vhd:425:15  */
  always @*
    case (n1113_o)
      4'b1000: n1115_o = n1109_o;
      4'b0100: n1115_o = n1103_o;
      4'b0010: n1115_o = n374_o;
      4'b0001: n1115_o = n1511_q;
      default: n1115_o = 20'bX;
    endcase
  /* b18.vhd:425:15  */
  always @*
    case (n1113_o)
      4'b1000: n1121_o = 1'b1;
      4'b0100: n1121_o = 1'b1;
      4'b0010: n1121_o = 1'b1;
      4'b0001: n1121_o = 1'b0;
      default: n1121_o = 1'bX;
    endcase
  /* b18.vhd:425:15  */
  always @*
    case (n1113_o)
      4'b1000: n1123_o = datai;
      4'b0100: n1123_o = datai;
      4'b0010: n1123_o = datai;
      4'b0001: n1123_o = n1096_o;
      default: n1123_o = 32'bX;
    endcase
  /* b18.vhd:438:36  */
  assign n1124_o = n394_o + n1123_o;
  assign n1125_o = n1124_o[29:0];
  /* b18.vhd:438:41  */
  assign n1126_o = {2'b0, n1125_o};  //  uext
  /* b18.vhd:438:15  */
  assign n1128_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:439:36  */
  assign n1129_o = n394_o + n1123_o;
  assign n1130_o = n1129_o[29:0];
  /* b18.vhd:439:41  */
  assign n1131_o = {2'b0, n1130_o};  //  uext
  /* b18.vhd:439:15  */
  assign n1133_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:440:36  */
  assign n1134_o = n394_o + n1123_o;
  assign n1135_o = n1134_o[29:0];
  /* b18.vhd:440:41  */
  assign n1136_o = {2'b0, n1135_o};  //  uext
  /* b18.vhd:440:15  */
  assign n1138_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:441:36  */
  assign n1139_o = n394_o + n1123_o;
  assign n1140_o = n1139_o[29:0];
  /* b18.vhd:441:41  */
  assign n1141_o = {2'b0, n1140_o};  //  uext
  /* b18.vhd:441:15  */
  assign n1143_o = n598_o == 32'b00000000000000000000000000000011;
  assign n1144_o = {n1143_o, n1138_o, n1133_o, n1128_o};
  /* b18.vhd:437:15  */
  always @*
    case (n1144_o)
      4'b1000: n1145_o = n327_reg0;
      4'b0100: n1145_o = n327_reg0;
      4'b0010: n1145_o = n327_reg0;
      4'b0001: n1145_o = n1126_o;
      default: n1145_o = n327_reg0;
    endcase
  /* b18.vhd:437:15  */
  always @*
    case (n1144_o)
      4'b1000: n1146_o = n327_reg1;
      4'b0100: n1146_o = n327_reg1;
      4'b0010: n1146_o = n1131_o;
      4'b0001: n1146_o = n327_reg1;
      default: n1146_o = n327_reg1;
    endcase
  /* b18.vhd:437:15  */
  always @*
    case (n1144_o)
      4'b1000: n1147_o = n327_reg2;
      4'b0100: n1147_o = n1136_o;
      4'b0010: n1147_o = n327_reg2;
      4'b0001: n1147_o = n327_reg2;
      default: n1147_o = n327_reg2;
    endcase
  /* b18.vhd:437:15  */
  always @*
    case (n1144_o)
      4'b1000: n1148_o = n1141_o;
      4'b0100: n1148_o = n379_o;
      4'b0010: n1148_o = n379_o;
      4'b0001: n1148_o = n379_o;
      default: n1148_o = n379_o;
    endcase
  /* b18.vhd:424:13  */
  assign n1150_o = n368_o == 4'b1010;
  /* b18.vhd:446:25  */
  assign n1151_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:446:15  */
  assign n1153_o = n360_o == 2'b00;
  /* b18.vhd:447:15  */
  assign n1155_o = n360_o == 2'b01;
  /* b18.vhd:450:39  */
  assign n1156_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:450:39  */
  assign n1157_o = n1156_o + n327_reg1;
  assign n1158_o = n1157_o[19:0];
  /* b18.vhd:450:15  */
  assign n1161_o = n360_o == 2'b10;
  /* b18.vhd:453:39  */
  assign n1162_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:453:39  */
  assign n1163_o = n1162_o + n327_reg2;
  assign n1164_o = n1163_o[19:0];
  /* b18.vhd:453:15  */
  assign n1167_o = n360_o == 2'b11;
  assign n1168_o = {n1167_o, n1161_o, n1155_o, n1153_o};
  /* b18.vhd:445:15  */
  always @*
    case (n1168_o)
      4'b1000: n1170_o = n1164_o;
      4'b0100: n1170_o = n1158_o;
      4'b0010: n1170_o = n374_o;
      4'b0001: n1170_o = n1511_q;
      default: n1170_o = 20'bX;
    endcase
  /* b18.vhd:445:15  */
  always @*
    case (n1168_o)
      4'b1000: n1176_o = 1'b1;
      4'b0100: n1176_o = 1'b1;
      4'b0010: n1176_o = 1'b1;
      4'b0001: n1176_o = 1'b0;
      default: n1176_o = 1'bX;
    endcase
  /* b18.vhd:445:15  */
  always @*
    case (n1168_o)
      4'b1000: n1178_o = datai;
      4'b0100: n1178_o = datai;
      4'b0010: n1178_o = datai;
      4'b0001: n1178_o = n1151_o;
      default: n1178_o = 32'bX;
    endcase
  /* b18.vhd:458:36  */
  assign n1179_o = n394_o - n1178_o;
  assign n1180_o = n1179_o[29:0];
  /* b18.vhd:458:41  */
  assign n1181_o = {2'b0, n1180_o};  //  uext
  /* b18.vhd:458:15  */
  assign n1183_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:459:36  */
  assign n1184_o = n394_o - n1178_o;
  assign n1185_o = n1184_o[29:0];
  /* b18.vhd:459:41  */
  assign n1186_o = {2'b0, n1185_o};  //  uext
  /* b18.vhd:459:15  */
  assign n1188_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:460:36  */
  assign n1189_o = n394_o - n1178_o;
  assign n1190_o = n1189_o[29:0];
  /* b18.vhd:460:41  */
  assign n1191_o = {2'b0, n1190_o};  //  uext
  /* b18.vhd:460:15  */
  assign n1193_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:461:36  */
  assign n1194_o = n394_o - n1178_o;
  assign n1195_o = n1194_o[29:0];
  /* b18.vhd:461:41  */
  assign n1196_o = {2'b0, n1195_o};  //  uext
  /* b18.vhd:461:15  */
  assign n1198_o = n598_o == 32'b00000000000000000000000000000011;
  assign n1199_o = {n1198_o, n1193_o, n1188_o, n1183_o};
  /* b18.vhd:457:15  */
  always @*
    case (n1199_o)
      4'b1000: n1200_o = n327_reg0;
      4'b0100: n1200_o = n327_reg0;
      4'b0010: n1200_o = n327_reg0;
      4'b0001: n1200_o = n1181_o;
      default: n1200_o = n327_reg0;
    endcase
  /* b18.vhd:457:15  */
  always @*
    case (n1199_o)
      4'b1000: n1201_o = n327_reg1;
      4'b0100: n1201_o = n327_reg1;
      4'b0010: n1201_o = n1186_o;
      4'b0001: n1201_o = n327_reg1;
      default: n1201_o = n327_reg1;
    endcase
  /* b18.vhd:457:15  */
  always @*
    case (n1199_o)
      4'b1000: n1202_o = n327_reg2;
      4'b0100: n1202_o = n1191_o;
      4'b0010: n1202_o = n327_reg2;
      4'b0001: n1202_o = n327_reg2;
      default: n1202_o = n327_reg2;
    endcase
  /* b18.vhd:457:15  */
  always @*
    case (n1199_o)
      4'b1000: n1203_o = n1196_o;
      4'b0100: n1203_o = n379_o;
      4'b0010: n1203_o = n379_o;
      4'b0001: n1203_o = n379_o;
      default: n1203_o = n379_o;
    endcase
  /* b18.vhd:444:13  */
  assign n1205_o = n368_o == 4'b1011;
  /* b18.vhd:466:32  */
  assign n1207_o = n394_o / 32'b00000000000000000000000000000010; // sdiv
  /* b18.vhd:466:15  */
  assign n1209_o = n360_o == 2'b00;
  /* b18.vhd:467:32  */
  assign n1211_o = n394_o / 32'b00000000000000000000000000000010; // sdiv
  assign n1212_o = n1211_o[28:0];
  /* b18.vhd:469:26  */
  assign n1213_o = {3'b0, n1212_o};  //  uext
  /* b18.vhd:468:17  */
  assign n1214_o = n327_b ? n1213_o : n1211_o;
  /* b18.vhd:467:15  */
  assign n1216_o = n360_o == 2'b01;
  assign n1217_o = n394_o[28:0];
  /* b18.vhd:471:33  */
  assign n1218_o = {3'b0, n1217_o};  //  uext
  /* b18.vhd:471:44  */
  assign n1220_o = n1218_o * 32'b00000000000000000000000000000010; // smul
  /* b18.vhd:471:15  */
  assign n1222_o = n360_o == 2'b10;
  assign n1223_o = n394_o[28:0];
  /* b18.vhd:472:33  */
  assign n1224_o = {3'b0, n1223_o};  //  uext
  /* b18.vhd:472:44  */
  assign n1226_o = n1224_o * 32'b00000000000000000000000000000010; // smul
  /* b18.vhd:473:22  */
  assign n1228_o = $signed(n1226_o) > $signed(32'b00111111111111111111111111111111);
  /* b18.vhd:473:17  */
  assign n1231_o = n1228_o ? 1'b1 : 1'b0;
  /* b18.vhd:472:15  */
  assign n1233_o = n360_o == 2'b11;
  assign n1234_o = {n1233_o, n1222_o, n1216_o, n1209_o};
  /* b18.vhd:465:15  */
  always @*
    case (n1234_o)
      4'b1000: n1235_o = n1231_o;
      4'b0100: n1235_o = n327_b;
      4'b0010: n1235_o = n327_b;
      4'b0001: n1235_o = n327_b;
      default: n1235_o = n327_b;
    endcase
  /* b18.vhd:465:15  */
  always @*
    case (n1234_o)
      4'b1000: n1236_o = n1226_o;
      4'b0100: n1236_o = n1220_o;
      4'b0010: n1236_o = n1214_o;
      4'b0001: n1236_o = n1207_o;
      default: n1236_o = n327_t;
    endcase
  /* b18.vhd:481:15  */
  assign n1238_o = n598_o == 32'b00000000000000000000000000000000;
  /* b18.vhd:482:15  */
  assign n1240_o = n598_o == 32'b00000000000000000000000000000001;
  /* b18.vhd:483:15  */
  assign n1242_o = n598_o == 32'b00000000000000000000000000000010;
  /* b18.vhd:484:15  */
  assign n1244_o = n598_o == 32'b00000000000000000000000000000011;
  assign n1245_o = {n1244_o, n1242_o, n1240_o, n1238_o};
  /* b18.vhd:480:15  */
  always @*
    case (n1245_o)
      4'b1000: n1246_o = n327_reg0;
      4'b0100: n1246_o = n327_reg0;
      4'b0010: n1246_o = n327_reg0;
      4'b0001: n1246_o = n1236_o;
      default: n1246_o = n327_reg0;
    endcase
  /* b18.vhd:480:15  */
  always @*
    case (n1245_o)
      4'b1000: n1247_o = n327_reg1;
      4'b0100: n1247_o = n327_reg1;
      4'b0010: n1247_o = n1236_o;
      4'b0001: n1247_o = n327_reg1;
      default: n1247_o = n327_reg1;
    endcase
  /* b18.vhd:480:15  */
  always @*
    case (n1245_o)
      4'b1000: n1248_o = n327_reg2;
      4'b0100: n1248_o = n1236_o;
      4'b0010: n1248_o = n327_reg2;
      4'b0001: n1248_o = n327_reg2;
      default: n1248_o = n327_reg2;
    endcase
  /* b18.vhd:480:15  */
  always @*
    case (n1245_o)
      4'b1000: n1249_o = n1236_o;
      4'b0100: n1249_o = n379_o;
      4'b0010: n1249_o = n379_o;
      4'b0001: n1249_o = n379_o;
      default: n1249_o = n379_o;
    endcase
  /* b18.vhd:464:13  */
  assign n1251_o = n368_o == 4'b1100;
  /* b18.vhd:487:13  */
  assign n1253_o = n368_o == 4'b1101;
  /* b18.vhd:487:21  */
  assign n1255_o = n368_o == 4'b1110;
  /* b18.vhd:487:21  */
  assign n1256_o = n1253_o | n1255_o;
  /* b18.vhd:487:26  */
  assign n1258_o = n368_o == 4'b1111;
  /* b18.vhd:487:26  */
  assign n1259_o = n1256_o | n1258_o;
  assign n1260_o = {n1259_o, n1251_o, n1205_o, n1150_o, n1095_o, n1040_o, n985_o, n930_o, n875_o, n820_o, n765_o, n722_o, n679_o, n649_o};
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1262_o = n1511_q;
      14'b01000000000000: n1262_o = n1511_q;
      14'b00100000000000: n1262_o = n1170_o;
      14'b00010000000000: n1262_o = n1115_o;
      14'b00001000000000: n1262_o = n1060_o;
      14'b00000100000000: n1262_o = n1005_o;
      14'b00000010000000: n1262_o = n950_o;
      14'b00000001000000: n1262_o = n895_o;
      14'b00000000100000: n1262_o = n840_o;
      14'b00000000010000: n1262_o = n785_o;
      14'b00000000001000: n1262_o = n742_o;
      14'b00000000000100: n1262_o = n699_o;
      14'b00000000000010: n1262_o = n669_o;
      14'b00000000000001: n1262_o = n618_o;
      default: n1262_o = 20'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1265_o = 1'b0;
      14'b01000000000000: n1265_o = 1'b0;
      14'b00100000000000: n1265_o = n1176_o;
      14'b00010000000000: n1265_o = n1121_o;
      14'b00001000000000: n1265_o = n1066_o;
      14'b00000100000000: n1265_o = n1011_o;
      14'b00000010000000: n1265_o = n956_o;
      14'b00000001000000: n1265_o = n901_o;
      14'b00000000100000: n1265_o = n846_o;
      14'b00000000010000: n1265_o = n791_o;
      14'b00000000001000: n1265_o = n748_o;
      14'b00000000000100: n1265_o = n705_o;
      14'b00000000000010: n1265_o = n675_o;
      14'b00000000000001: n1265_o = n624_o;
      default: n1265_o = 1'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1267_o = n327_reg0;
      14'b01000000000000: n1267_o = n1246_o;
      14'b00100000000000: n1267_o = n1200_o;
      14'b00010000000000: n1267_o = n1145_o;
      14'b00001000000000: n1267_o = n1090_o;
      14'b00000100000000: n1267_o = n1035_o;
      14'b00000010000000: n1267_o = n980_o;
      14'b00000001000000: n1267_o = n925_o;
      14'b00000000100000: n1267_o = n870_o;
      14'b00000000010000: n1267_o = n815_o;
      14'b00000000001000: n1267_o = n760_o;
      14'b00000000000100: n1267_o = n717_o;
      14'b00000000000010: n1267_o = n327_reg0;
      14'b00000000000001: n1267_o = n644_o;
      default: n1267_o = 32'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1269_o = n327_reg1;
      14'b01000000000000: n1269_o = n1247_o;
      14'b00100000000000: n1269_o = n1201_o;
      14'b00010000000000: n1269_o = n1146_o;
      14'b00001000000000: n1269_o = n1091_o;
      14'b00000100000000: n1269_o = n1036_o;
      14'b00000010000000: n1269_o = n981_o;
      14'b00000001000000: n1269_o = n926_o;
      14'b00000000100000: n1269_o = n871_o;
      14'b00000000010000: n1269_o = n816_o;
      14'b00000000001000: n1269_o = n761_o;
      14'b00000000000100: n1269_o = n718_o;
      14'b00000000000010: n1269_o = n327_reg1;
      14'b00000000000001: n1269_o = n645_o;
      default: n1269_o = 32'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1271_o = n327_reg2;
      14'b01000000000000: n1271_o = n1248_o;
      14'b00100000000000: n1271_o = n1202_o;
      14'b00010000000000: n1271_o = n1147_o;
      14'b00001000000000: n1271_o = n1092_o;
      14'b00000100000000: n1271_o = n1037_o;
      14'b00000010000000: n1271_o = n982_o;
      14'b00000001000000: n1271_o = n927_o;
      14'b00000000100000: n1271_o = n872_o;
      14'b00000000010000: n1271_o = n817_o;
      14'b00000000001000: n1271_o = n762_o;
      14'b00000000000100: n1271_o = n719_o;
      14'b00000000000010: n1271_o = n379_o;
      14'b00000000000001: n1271_o = n646_o;
      default: n1271_o = 32'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1273_o = n379_o;
      14'b01000000000000: n1273_o = n1249_o;
      14'b00100000000000: n1273_o = n1203_o;
      14'b00010000000000: n1273_o = n1148_o;
      14'b00001000000000: n1273_o = n1093_o;
      14'b00000100000000: n1273_o = n1038_o;
      14'b00000010000000: n1273_o = n983_o;
      14'b00000001000000: n1273_o = n928_o;
      14'b00000000100000: n1273_o = n873_o;
      14'b00000000010000: n1273_o = n818_o;
      14'b00000000001000: n1273_o = n763_o;
      14'b00000000000100: n1273_o = n720_o;
      14'b00000000000010: n1273_o = n677_o;
      14'b00000000000001: n1273_o = n647_o;
      default: n1273_o = 32'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1275_o = n327_b;
      14'b01000000000000: n1275_o = n1235_o;
      14'b00100000000000: n1275_o = n327_b;
      14'b00010000000000: n1275_o = n327_b;
      14'b00001000000000: n1275_o = n327_b;
      14'b00000100000000: n1275_o = n327_b;
      14'b00000010000000: n1275_o = n327_b;
      14'b00000001000000: n1275_o = n327_b;
      14'b00000000100000: n1275_o = n327_b;
      14'b00000000010000: n1275_o = n327_b;
      14'b00000000001000: n1275_o = n327_b;
      14'b00000000000100: n1275_o = n327_b;
      14'b00000000000010: n1275_o = n327_b;
      14'b00000000000001: n1275_o = n327_b;
      default: n1275_o = 1'bX;
    endcase
  /* b18.vhd:227:13  */
  always @*
    case (n1260_o)
      14'b10000000000000: n1280_o = n327_t;
      14'b01000000000000: n1280_o = n1236_o;
      14'b00100000000000: n1280_o = n327_t;
      14'b00010000000000: n1280_o = n327_t;
      14'b00001000000000: n1280_o = n327_t;
      14'b00000100000000: n1280_o = n327_t;
      14'b00000010000000: n1280_o = n327_t;
      14'b00000001000000: n1280_o = n327_t;
      14'b00000000100000: n1280_o = n327_t;
      14'b00000000010000: n1280_o = n327_t;
      14'b00000000001000: n1280_o = n327_t;
      14'b00000000000100: n1280_o = n327_t;
      14'b00000000000010: n1280_o = n327_t;
      14'b00000000000001: n1280_o = 32'b00000000000000000000000000000000;
      default: n1280_o = 32'bX;
    endcase
  /* b18.vhd:489:20  */
  assign n1281_o = {29'b0, n364_o};  //  uext
  /* b18.vhd:489:20  */
  assign n1283_o = n1281_o == 32'b00000000000000000000000000000111;
  /* b18.vhd:491:23  */
  assign n1284_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:491:13  */
  assign n1286_o = n360_o == 2'b00;
  /* b18.vhd:492:23  */
  assign n1287_o = {12'b0, n374_o};  //  uext
  /* b18.vhd:492:13  */
  assign n1289_o = n360_o == 2'b01;
  assign n1290_o = n327_reg1[19:0];
  /* b18.vhd:493:34  */
  assign n1291_o = {12'b0, n1290_o};  //  uext
  /* b18.vhd:493:53  */
  assign n1292_o = {12'b0, n374_o};  //  uext
  assign n1293_o = n1292_o[19:0];
  /* b18.vhd:493:53  */
  assign n1294_o = {12'b0, n1293_o};  //  uext
  /* b18.vhd:493:45  */
  assign n1295_o = n1291_o + n1294_o;
  /* b18.vhd:493:13  */
  assign n1297_o = n360_o == 2'b10;
  assign n1298_o = n327_reg2[19:0];
  /* b18.vhd:494:34  */
  assign n1299_o = {12'b0, n1298_o};  //  uext
  /* b18.vhd:494:53  */
  assign n1300_o = {12'b0, n374_o};  //  uext
  assign n1301_o = n1300_o[19:0];
  /* b18.vhd:494:53  */
  assign n1302_o = {12'b0, n1301_o};  //  uext
  /* b18.vhd:494:45  */
  assign n1303_o = n1299_o + n1302_o;
  /* b18.vhd:494:13  */
  assign n1305_o = n360_o == 2'b11;
  assign n1306_o = {n1305_o, n1297_o, n1289_o, n1286_o};
  /* b18.vhd:490:13  */
  always @*
    case (n1306_o)
      4'b1000: n1308_o = n1303_o;
      4'b0100: n1308_o = n1295_o;
      4'b0010: n1308_o = n1287_o;
      4'b0001: n1308_o = n1284_o;
      default: n1308_o = 32'bX;
    endcase
  assign n1309_o = n1308_o[0];
  /* b18.vhd:497:23  */
  assign n1310_o = {31'b0, n1309_o};  //  uext
  /* b18.vhd:497:28  */
  assign n1312_o = n1310_o * 32'b00000000000000000000000000010100; // smul
  /* b18.vhd:497:21  */
  assign n1313_o = n1312_o[19:0];  // trunc
  /* b18.vhd:489:11  */
  assign n1314_o = n1283_o ? n1313_o : n1511_q;
  /* b18.vhd:489:11  */
  assign n1315_o = n1283_o ? n394_o : n1512_q;
  /* b18.vhd:489:11  */
  assign n1318_o = n1283_o ? 1'b1 : 1'b0;
  /* b18.vhd:212:13  */
  assign n1320_o = n565_o ? n1262_o : n1314_o;
  /* b18.vhd:212:13  */
  assign n1321_o = n565_o ? n1512_q : n1315_o;
  /* b18.vhd:212:13  */
  assign n1323_o = n565_o ? n1265_o : 1'b0;
  /* b18.vhd:212:13  */
  assign n1325_o = n565_o ? 1'b0 : n1318_o;
  /* b18.vhd:212:13  */
  assign n1326_o = n565_o ? n1267_o : n327_reg0;
  /* b18.vhd:212:13  */
  assign n1327_o = n565_o ? n1269_o : n327_reg1;
  /* b18.vhd:212:13  */
  assign n1328_o = n565_o ? n1271_o : n327_reg2;
  /* b18.vhd:212:13  */
  assign n1329_o = n565_o ? n1273_o : n379_o;
  /* b18.vhd:212:13  */
  assign n1330_o = n565_o ? n1275_o : n327_b;
  /* b18.vhd:212:13  */
  assign n1332_o = n565_o ? n1280_o : n327_t;
  /* b18.vhd:212:13  */
  assign n1333_o = n565_o ? n598_o : n327_d;
  /* b18.vhd:211:9  */
  assign n1335_o = n372_o == 1'b0;
  assign n1336_o = {n1335_o, n561_o};
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1338_o = n1320_o;
      2'b01: n1338_o = n414_o;
      default: n1338_o = 20'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1340_o = n1321_o;
      2'b01: n1340_o = n1512_q;
      default: n1340_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1342_o = n1323_o;
      2'b01: n1342_o = n420_o;
      default: n1342_o = 1'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1345_o = n1325_o;
      2'b01: n1345_o = 1'b0;
      default: n1345_o = 1'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1347_o = n1326_o;
      2'b01: n1347_o = n327_reg0;
      default: n1347_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1349_o = n1327_o;
      2'b01: n1349_o = n327_reg1;
      default: n1349_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1351_o = n1328_o;
      2'b01: n1351_o = n327_reg2;
      default: n1351_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1353_o = n1329_o;
      2'b01: n1353_o = n379_o;
      default: n1353_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1355_o = n1330_o;
      2'b01: n1355_o = n557_o;
      default: n1355_o = 1'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1361_o = n1332_o;
      2'b01: n1361_o = n327_t;
      default: n1361_o = 32'bX;
    endcase
  /* b18.vhd:103:9  */
  always @*
    case (n1336_o)
      2'b10: n1363_o = n1333_o;
      2'b01: n1363_o = n327_d;
      default: n1363_o = 32'bX;
    endcase
  /* b18.vhd:82:7  */
  assign n1365_o = n327_state == 1'b1;
  assign n1366_o = {n1365_o, n353_o};
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1368_o = n1338_o;
      2'b01: n1368_o = n350_o;
      default: n1368_o = 20'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1370_o = n1340_o;
      2'b01: n1370_o = n1512_q;
      default: n1370_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1373_o = n1342_o;
      2'b01: n1373_o = 1'b1;
      default: n1373_o = 1'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1377_o = n1345_o;
      2'b01: n1377_o = 1'b0;
      default: n1377_o = 1'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1380_o = n1347_o;
      2'b01: n1380_o = n327_reg0;
      default: n1380_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1382_o = n1349_o;
      2'b01: n1382_o = n327_reg1;
      default: n1382_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1384_o = n1351_o;
      2'b01: n1384_o = n327_reg2;
      default: n1384_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1386_o = n1353_o;
      2'b01: n1386_o = n327_reg3;
      default: n1386_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1388_o = n1355_o;
      2'b01: n1388_o = n327_b;
      default: n1388_o = 1'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1404_o = n357_o;
      2'b01: n1404_o = datai;
      default: n1404_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1408_o = 1'b0;
      2'b01: n1408_o = 1'b1;
      default: n1408_o = 1'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1414_o = n1361_o;
      2'b01: n1414_o = n327_t;
      default: n1414_o = 32'bX;
    endcase
  /* b18.vhd:74:7  */
  always @*
    case (n1366_o)
      2'b10: n1416_o = n1363_o;
      2'b01: n1416_o = n327_d;
      default: n1416_o = 32'bX;
    endcase
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1490_q <= 32'b00000000000000000000000000000000;
    else
      n1490_q <= n1380_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1491_q <= 32'b00000000000000000000000000000000;
    else
      n1491_q <= n1382_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1492_q <= 32'b00000000000000000000000000000000;
    else
      n1492_q <= n1384_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1493_q <= 32'b00000000000000000000000000000000;
    else
      n1493_q <= n1386_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1494_q <= 1'b0;
    else
      n1494_q <= n1388_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1502_q <= 32'b00000000000000000000000000000000;
    else
      n1502_q <= n1404_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1503_q <= 1'b0;
    else
      n1503_q <= n1408_o;
  /* b18.vhd:15:1  */
  assign n1506_o = ~reset;
  /* b18.vhd:71:2  */
  assign n1507_o = n1506_o ? n1414_o : n327_t;
  /* b18.vhd:71:2  */
  always @(posedge clock)
    n1508_q <= n1507_o;
  initial
    n1508_q = 32'b10000000000000000000000000000000;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1509_q <= 32'b00000000000000000000000000000000;
    else
      n1509_q <= n1416_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1511_q <= 20'b00000000000000000000;
    else
      n1511_q <= n1368_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1512_q <= 32'b00000000000000000000000000000000;
    else
      n1512_q <= n1370_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1513_q <= 1'b0;
    else
      n1513_q <= n1373_o;
  /* b18.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1514_q <= 1'b0;
    else
      n1514_q <= n1377_o;
endmodule

module b17
  (input  clock,
   input  reset,
   input  [31:0] datai,
   input  hold,
   input  na,
   input  bs16,
   input  ready1,
   input  ready2,
   output [31:0] datao,
   output [29:0] address1,
   output [29:0] address2,
   output wr,
   output dc,
   output mio,
   output ast1,
   output ast2);
  wire [31:0] buf1;
  wire [31:0] buf2;
  wire [3:0] be1;
  wire [3:0] be2;
  wire [3:0] be3;
  wire [29:0] addr1;
  wire [29:0] addr2;
  wire [29:0] addr3;
  wire wr1;
  wire wr2;
  wire wr3;
  wire dc1;
  wire dc2;
  wire dc3;
  wire mio1;
  wire mio2;
  wire mio3;
  wire ads1;
  wire ads2;
  wire ads3;
  wire [31:0] di1;
  wire [31:0] di2;
  wire [31:0] di3;
  wire [31:0] do1;
  wire [31:0] do2;
  wire [31:0] do3;
  wire rdy1;
  wire rdy2;
  wire rdy3;
  wire ready11;
  wire ready12;
  wire ready21;
  wire ready22;
  wire [31:0] n134_o;
  wire n136_o;
  wire n137_o;
  wire n138_o;
  wire n139_o;
  wire n140_o;
  wire n141_o;
  wire n142_o;
  wire n144_o;
  wire n145_o;
  wire [31:0] n146_o;
  wire n148_o;
  wire n149_o;
  wire n150_o;
  wire n151_o;
  wire n152_o;
  wire n153_o;
  wire n154_o;
  wire n156_o;
  wire n157_o;
  wire [31:0] n158_o;
  wire n161_o;
  wire [31:0] n162_o;
  wire n165_o;
  wire n167_o;
  wire [31:0] n181_o;
  wire n183_o;
  wire n184_o;
  wire n185_o;
  wire n186_o;
  wire n187_o;
  wire n188_o;
  wire n189_o;
  wire n191_o;
  wire n192_o;
  wire n193_o;
  wire n194_o;
  wire n195_o;
  wire n196_o;
  wire n197_o;
  wire n198_o;
  wire n200_o;
  wire n201_o;
  wire n204_o;
  wire n208_o;
  wire n210_o;
  wire [31:0] n223_o;
  wire n225_o;
  wire [31:0] n226_o;
  wire [31:0] n230_o;
  wire n232_o;
  wire [31:0] n233_o;
  wire n238_o;
  wire n240_o;
  wire n241_o;
  wire n243_o;
  wire n244_o;
  wire [29:0] n245_o;
  wire n249_o;
  wire n250_o;
  wire n251_o;
  wire [3:0] p1_n253;
  wire [29:0] p1_n254;
  wire p1_n255;
  wire p1_n256;
  wire p1_n257;
  wire p1_n258;
  wire [31:0] p1_n259;
  wire [3:0] p1_be_n;
  wire [29:0] p1_address;
  wire p1_w_r_n;
  wire p1_d_c_n;
  wire p1_m_io_n;
  wire p1_ads_n;
  wire [31:0] p1_datao;
  wire [3:0] p2_n274;
  wire [29:0] p2_n275;
  wire p2_n276;
  wire p2_n277;
  wire p2_n278;
  wire p2_n279;
  wire [31:0] p2_n280;
  wire [3:0] p2_be_n;
  wire [29:0] p2_address;
  wire p2_w_r_n;
  wire p2_d_c_n;
  wire p2_m_io_n;
  wire p2_ads_n;
  wire [31:0] p2_datao;
  wire [3:0] p3_n295;
  wire [29:0] p3_n296;
  wire p3_n297;
  wire p3_n298;
  wire p3_n299;
  wire p3_n300;
  wire [31:0] p3_n301;
  wire [3:0] p3_be_n;
  wire [29:0] p3_address;
  wire p3_w_r_n;
  wire p3_d_c_n;
  wire p3_m_io_n;
  wire p3_ads_n;
  wire [31:0] p3_datao;
  reg [31:0] n316_q;
  wire [31:0] n317_o;
  reg [31:0] n318_q;
  reg n319_q;
  reg n320_q;
  reg n321_q;
  reg n322_q;
  assign datao = do3;
  assign address1 = addr1;
  assign address2 = n245_o;
  assign wr = wr3;
  assign dc = dc3;
  assign mio = mio3;
  assign ast1 = ads1;
  assign ast2 = ads3;
  /* b18.vhd:1197:8  */
  assign buf1 = n316_q; // (signal)
  /* b18.vhd:1197:13  */
  assign buf2 = n318_q; // (signal)
  /* b18.vhd:1198:8  */
  assign be1 = p1_n253; // (signal)
  /* b18.vhd:1198:12  */
  assign be2 = p2_n274; // (signal)
  /* b18.vhd:1198:16  */
  assign be3 = p3_n295; // (signal)
  /* b18.vhd:1199:8  */
  assign addr1 = p1_n254; // (signal)
  /* b18.vhd:1199:14  */
  assign addr2 = p2_n275; // (signal)
  /* b18.vhd:1199:20  */
  assign addr3 = p3_n296; // (signal)
  /* b18.vhd:1200:8  */
  assign wr1 = p1_n255; // (signal)
  /* b18.vhd:1200:12  */
  assign wr2 = p2_n276; // (signal)
  /* b18.vhd:1200:16  */
  assign wr3 = p3_n297; // (signal)
  /* b18.vhd:1201:8  */
  assign dc1 = p1_n256; // (signal)
  /* b18.vhd:1201:12  */
  assign dc2 = p2_n277; // (signal)
  /* b18.vhd:1201:16  */
  assign dc3 = p3_n298; // (signal)
  /* b18.vhd:1202:8  */
  assign mio1 = p1_n257; // (signal)
  /* b18.vhd:1202:13  */
  assign mio2 = p2_n278; // (signal)
  /* b18.vhd:1202:18  */
  assign mio3 = p3_n299; // (signal)
  /* b18.vhd:1203:8  */
  assign ads1 = p1_n258; // (signal)
  /* b18.vhd:1203:13  */
  assign ads2 = p2_n279; // (signal)
  /* b18.vhd:1203:18  */
  assign ads3 = p3_n300; // (signal)
  /* b18.vhd:1204:8  */
  assign di1 = n226_o; // (signal)
  /* b18.vhd:1204:12  */
  assign di2 = n233_o; // (signal)
  /* b18.vhd:1204:16  */
  assign di3 = buf2; // (signal)
  /* b18.vhd:1205:8  */
  assign do1 = p1_n259; // (signal)
  /* b18.vhd:1205:12  */
  assign do2 = p2_n280; // (signal)
  /* b18.vhd:1205:16  */
  assign do3 = p3_n301; // (signal)
  /* b18.vhd:1206:8  */
  assign rdy1 = n249_o; // (signal)
  /* b18.vhd:1206:13  */
  assign rdy2 = n250_o; // (signal)
  /* b18.vhd:1206:18  */
  assign rdy3 = n251_o; // (signal)
  /* b18.vhd:1207:8  */
  assign ready11 = n319_q; // (signal)
  /* b18.vhd:1207:16  */
  assign ready12 = n320_q; // (signal)
  /* b18.vhd:1207:24  */
  assign ready21 = n321_q; // (signal)
  /* b18.vhd:1207:32  */
  assign ready22 = n322_q; // (signal)
  /* b18.vhd:1236:18  */
  assign n134_o = {2'b0, addr1};  //  uext
  /* b18.vhd:1236:18  */
  assign n136_o = $signed(n134_o) > $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1236:35  */
  assign n137_o = ~ads1;
  /* b18.vhd:1236:26  */
  assign n138_o = n137_o & n136_o;
  /* b18.vhd:1236:41  */
  assign n139_o = mio1 & n138_o;
  /* b18.vhd:1236:64  */
  assign n140_o = ~dc1;
  /* b18.vhd:1236:56  */
  assign n141_o = n140_o & n139_o;
  /* b18.vhd:1236:70  */
  assign n142_o = wr1 & n141_o;
  /* b18.vhd:1236:92  */
  assign n144_o = be1 == 4'b0000;
  /* b18.vhd:1236:84  */
  assign n145_o = n144_o & n142_o;
  /* b18.vhd:1240:21  */
  assign n146_o = {2'b0, addr2};  //  uext
  /* b18.vhd:1240:21  */
  assign n148_o = $signed(n146_o) > $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1240:38  */
  assign n149_o = ~ads2;
  /* b18.vhd:1240:29  */
  assign n150_o = n149_o & n148_o;
  /* b18.vhd:1240:44  */
  assign n151_o = mio2 & n150_o;
  /* b18.vhd:1240:67  */
  assign n152_o = ~dc2;
  /* b18.vhd:1240:59  */
  assign n153_o = n152_o & n151_o;
  /* b18.vhd:1240:73  */
  assign n154_o = wr2 & n153_o;
  /* b18.vhd:1240:95  */
  assign n156_o = be2 == 4'b0000;
  /* b18.vhd:1240:87  */
  assign n157_o = n156_o & n154_o;
  /* b18.vhd:1240:9  */
  assign n158_o = n157_o ? do2 : buf1;
  /* b18.vhd:1240:9  */
  assign n161_o = n157_o ? 1'b0 : 1'b1;
  /* b18.vhd:1236:9  */
  assign n162_o = n145_o ? do1 : n158_o;
  /* b18.vhd:1236:9  */
  assign n165_o = n145_o ? 1'b0 : 1'b1;
  /* b18.vhd:1236:9  */
  assign n167_o = n145_o ? 1'b1 : n161_o;
  /* b18.vhd:1258:18  */
  assign n181_o = {2'b0, addr2};  //  uext
  /* b18.vhd:1258:18  */
  assign n183_o = $signed(n181_o) < $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1258:35  */
  assign n184_o = ~ads2;
  /* b18.vhd:1258:26  */
  assign n185_o = n184_o & n183_o;
  /* b18.vhd:1258:41  */
  assign n186_o = mio2 & n185_o;
  /* b18.vhd:1258:64  */
  assign n187_o = ~dc2;
  /* b18.vhd:1258:56  */
  assign n188_o = n187_o & n186_o;
  /* b18.vhd:1258:70  */
  assign n189_o = wr2 & n188_o;
  /* b18.vhd:1258:92  */
  assign n191_o = be2 == 4'b0000;
  /* b18.vhd:1258:84  */
  assign n192_o = n191_o & n189_o;
  /* b18.vhd:1262:20  */
  assign n193_o = ~ads3;
  /* b18.vhd:1262:26  */
  assign n194_o = mio3 & n193_o;
  /* b18.vhd:1262:49  */
  assign n195_o = ~dc3;
  /* b18.vhd:1262:41  */
  assign n196_o = n195_o & n194_o;
  /* b18.vhd:1262:63  */
  assign n197_o = ~wr3;
  /* b18.vhd:1262:55  */
  assign n198_o = n197_o & n196_o;
  /* b18.vhd:1262:77  */
  assign n200_o = be3 == 4'b0000;
  /* b18.vhd:1262:69  */
  assign n201_o = n200_o & n198_o;
  /* b18.vhd:1262:9  */
  assign n204_o = n201_o ? 1'b0 : 1'b1;
  /* b18.vhd:1258:9  */
  assign n208_o = n192_o ? 1'b0 : 1'b1;
  /* b18.vhd:1258:9  */
  assign n210_o = n192_o ? 1'b1 : n204_o;
  /* b18.vhd:1274:14  */
  assign n223_o = {2'b0, addr1};  //  uext
  /* b18.vhd:1274:14  */
  assign n225_o = $signed(n223_o) > $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1274:5  */
  assign n226_o = n225_o ? buf1 : datai;
  /* b18.vhd:1283:14  */
  assign n230_o = {2'b0, addr2};  //  uext
  /* b18.vhd:1283:14  */
  assign n232_o = $signed(n230_o) > $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1283:5  */
  assign n233_o = n232_o ? buf1 : buf2;
  /* b18.vhd:1292:13  */
  assign n238_o = $signed(do1) < $signed(32'b01000000000000000000000000000000);
  /* b18.vhd:1292:32  */
  assign n240_o = $signed(do2) < $signed(32'b01000000000000000000000000000000);
  /* b18.vhd:1292:23  */
  assign n241_o = n240_o & n238_o;
  /* b18.vhd:1292:51  */
  assign n243_o = $signed(do3) < $signed(32'b01000000000000000000000000000000);
  /* b18.vhd:1292:42  */
  assign n244_o = n243_o & n241_o;
  /* b18.vhd:1292:5  */
  assign n245_o = n244_o ? addr3 : addr2;
  /* b18.vhd:1309:21  */
  assign n249_o = ready1 & ready11;
  /* b18.vhd:1310:21  */
  assign n250_o = ready21 & ready12;
  /* b18.vhd:1311:21  */
  assign n251_o = ready2 & ready22;
  /* b18.vhd:1314:20  */
  assign p1_n253 = p1_be_n; // (signal)
  /* b18.vhd:1314:24  */
  assign p1_n254 = p1_address; // (signal)
  /* b18.vhd:1314:30  */
  assign p1_n255 = p1_w_r_n; // (signal)
  /* b18.vhd:1314:34  */
  assign p1_n256 = p1_d_c_n; // (signal)
  /* b18.vhd:1314:38  */
  assign p1_n257 = p1_m_io_n; // (signal)
  /* b18.vhd:1314:43  */
  assign p1_n258 = p1_ads_n; // (signal)
  /* b18.vhd:1314:52  */
  assign p1_n259 = p1_datao; // (signal)
  /* b18.vhd:1314:1  */
  b15 p1 (
    .datai(di1),
    .clock(clock),
    .na_n(na),
    .bs16_n(bs16),
    .ready_n(rdy1),
    .hold(hold),
    .reset(reset),
    .be_n(p1_be_n),
    .address(p1_address),
    .w_r_n(p1_w_r_n),
    .d_c_n(p1_d_c_n),
    .m_io_n(p1_m_io_n),
    .ads_n(p1_ads_n),
    .datao(p1_datao));
  /* b18.vhd:1315:20  */
  assign p2_n274 = p2_be_n; // (signal)
  /* b18.vhd:1315:24  */
  assign p2_n275 = p2_address; // (signal)
  /* b18.vhd:1315:30  */
  assign p2_n276 = p2_w_r_n; // (signal)
  /* b18.vhd:1315:34  */
  assign p2_n277 = p2_d_c_n; // (signal)
  /* b18.vhd:1315:38  */
  assign p2_n278 = p2_m_io_n; // (signal)
  /* b18.vhd:1315:43  */
  assign p2_n279 = p2_ads_n; // (signal)
  /* b18.vhd:1315:52  */
  assign p2_n280 = p2_datao; // (signal)
  /* b18.vhd:1315:1  */
  b15 p2 (
    .datai(di2),
    .clock(clock),
    .na_n(na),
    .bs16_n(bs16),
    .ready_n(rdy2),
    .hold(hold),
    .reset(reset),
    .be_n(p2_be_n),
    .address(p2_address),
    .w_r_n(p2_w_r_n),
    .d_c_n(p2_d_c_n),
    .m_io_n(p2_m_io_n),
    .ads_n(p2_ads_n),
    .datao(p2_datao));
  /* b18.vhd:1316:20  */
  assign p3_n295 = p3_be_n; // (signal)
  /* b18.vhd:1316:24  */
  assign p3_n296 = p3_address; // (signal)
  /* b18.vhd:1316:30  */
  assign p3_n297 = p3_w_r_n; // (signal)
  /* b18.vhd:1316:34  */
  assign p3_n298 = p3_d_c_n; // (signal)
  /* b18.vhd:1316:38  */
  assign p3_n299 = p3_m_io_n; // (signal)
  /* b18.vhd:1316:43  */
  assign p3_n300 = p3_ads_n; // (signal)
  /* b18.vhd:1316:52  */
  assign p3_n301 = p3_datao; // (signal)
  /* b18.vhd:1316:1  */
  b15 p3 (
    .datai(di3),
    .clock(clock),
    .na_n(na),
    .bs16_n(bs16),
    .ready_n(rdy3),
    .hold(hold),
    .reset(reset),
    .be_n(p3_be_n),
    .address(p3_address),
    .w_r_n(p3_w_r_n),
    .d_c_n(p3_d_c_n),
    .m_io_n(p3_m_io_n),
    .ads_n(p3_ads_n),
    .datao(p3_datao));
  /* b18.vhd:1235:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n316_q <= 32'b00000000000000000000000000000000;
    else
      n316_q <= n162_o;
  /* b18.vhd:1257:5  */
  assign n317_o = n192_o ? do2 : buf2;
  /* b18.vhd:1257:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n318_q <= 32'b00000000000000000000000000000000;
    else
      n318_q <= n317_o;
  /* b18.vhd:1235:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n319_q <= 1'b0;
    else
      n319_q <= n165_o;
  /* b18.vhd:1235:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n320_q <= 1'b0;
    else
      n320_q <= n167_o;
  /* b18.vhd:1257:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n321_q <= 1'b0;
    else
      n321_q <= n208_o;
  /* b18.vhd:1257:5  */
  always @(posedge clock or posedge reset)
    if (reset)
      n322_q <= 1'b0;
    else
      n322_q <= n210_o;
endmodule

module b18
  (input  clock,
   input  reset,
   input  hold,
   input  na,
   input  bs,
   input  sel,
   input  [31:0] din,
   output [19:0] dout,
   output [2:0] aux);
  wire [31:0] di1;
  wire [31:0] di2;
  wire [31:0] do1;
  wire [31:0] do2;
  wire [31:0] td1;
  wire [31:0] td2;
  wire [31:0] di3;
  wire [31:0] di4;
  wire [31:0] do3;
  wire [31:0] do4;
  wire [29:0] tad1;
  wire [29:0] tad2;
  wire [29:0] ad11;
  wire [29:0] ad12;
  wire [29:0] ad21;
  wire [29:0] ad22;
  wire [19:0] ad31;
  wire [19:0] ad41;
  wire [19:0] tad3;
  wire [19:0] tad4;
  wire wr1;
  wire wr2;
  wire wr3;
  wire wr4;
  wire dc1;
  wire dc2;
  wire mio1;
  wire mio2;
  wire as11;
  wire as12;
  wire as21;
  wire as22;
  wire r11;
  wire r12;
  wire r21;
  wire r22;
  wire rd3;
  wire rd4;
  wire [31:0] p1_n2;
  wire [29:0] p1_n3;
  wire [29:0] p1_n4;
  wire p1_n5;
  wire p1_n6;
  wire p1_n7;
  wire p1_n8;
  wire p1_n9;
  wire [31:0] p1_datao;
  wire [29:0] p1_address1;
  wire [29:0] p1_address2;
  wire p1_wr;
  wire p1_dc;
  wire p1_mio;
  wire p1_ast1;
  wire p1_ast2;
  wire [31:0] p2_n26;
  wire [29:0] p2_n27;
  wire [29:0] p2_n28;
  wire p2_n29;
  wire p2_n30;
  wire p2_n31;
  wire p2_n32;
  wire p2_n33;
  wire [31:0] p2_datao;
  wire [29:0] p2_address1;
  wire [29:0] p2_address2;
  wire p2_wr;
  wire p2_dc;
  wire p2_mio;
  wire p2_ast1;
  wire p2_ast2;
  wire [19:0] p3_n50;
  wire [31:0] p3_n51;
  wire p3_n52;
  wire p3_n53;
  wire [19:0] p3_addr;
  wire [31:0] p3_datao;
  wire p3_rd;
  wire p3_wr;
  wire [19:0] p4_n62;
  wire [31:0] p4_n63;
  wire p4_n64;
  wire p4_n65;
  wire [19:0] p4_addr;
  wire [31:0] p4_datao;
  wire p4_rd;
  wire p4_wr;
  wire [19:0] n76_o;
  wire [31:0] n77_o;
  wire n78_o;
  wire n79_o;
  wire n80_o;
  wire n81_o;
  wire n82_o;
  wire n83_o;
  wire n84_o;
  wire n85_o;
  wire n86_o;
  wire n87_o;
  wire n88_o;
  wire n89_o;
  wire [31:0] n90_o;
  wire [19:0] n91_o;
  wire [19:0] n93_o;
  wire [31:0] n94_o;
  wire [19:0] n95_o;
  wire [19:0] n97_o;
  wire n99_o;
  wire [29:0] n100_o;
  wire n102_o;
  wire [29:0] n103_o;
  wire [31:0] n104_o;
  wire [31:0] n105_o;
  wire [31:0] n106_o;
  wire [18:0] n107_o;
  wire [19:0] n109_o;
  wire n110_o;
  wire [31:0] n112_o;
  wire [31:0] n114_o;
  wire [31:0] n115_o;
  wire [31:0] n116_o;
  wire [31:0] n117_o;
  wire [31:0] n118_o;
  wire [31:0] n119_o;
  wire [2:0] n120_o;
  assign dout = n109_o;
  assign aux = n120_o;
  /* b18.vhd:1356:8  */
  assign di1 = n115_o; // (signal)
  /* b18.vhd:1356:12  */
  assign di2 = n116_o; // (signal)
  /* b18.vhd:1356:16  */
  assign do1 = p1_n2; // (signal)
  /* b18.vhd:1356:20  */
  assign do2 = p2_n26; // (signal)
  /* b18.vhd:1356:24  */
  assign td1 = n112_o; // (signal)
  /* b18.vhd:1356:28  */
  assign td2 = n114_o; // (signal)
  /* b18.vhd:1357:8  */
  assign di3 = n77_o; // (signal)
  /* b18.vhd:1357:12  */
  assign di4 = do2; // (signal)
  /* b18.vhd:1357:16  */
  assign do3 = p3_n51; // (signal)
  /* b18.vhd:1357:20  */
  assign do4 = p4_n63; // (signal)
  /* b18.vhd:1358:8  */
  assign tad1 = n100_o; // (signal)
  /* b18.vhd:1358:13  */
  assign tad2 = n103_o; // (signal)
  /* b18.vhd:1358:18  */
  assign ad11 = p1_n3; // (signal)
  /* b18.vhd:1358:23  */
  assign ad12 = p1_n4; // (signal)
  /* b18.vhd:1358:28  */
  assign ad21 = p2_n27; // (signal)
  /* b18.vhd:1358:33  */
  assign ad22 = p2_n28; // (signal)
  /* b18.vhd:1359:8  */
  assign ad31 = p3_n50; // (signal)
  /* b18.vhd:1359:13  */
  assign ad41 = p4_n62; // (signal)
  /* b18.vhd:1360:8  */
  assign tad3 = n93_o; // (signal)
  /* b18.vhd:1360:13  */
  assign tad4 = n97_o; // (signal)
  /* b18.vhd:1361:8  */
  assign wr1 = p1_n5; // (signal)
  /* b18.vhd:1361:12  */
  assign wr2 = p2_n29; // (signal)
  /* b18.vhd:1361:16  */
  assign wr3 = p3_n53; // (signal)
  /* b18.vhd:1361:20  */
  assign wr4 = p4_n65; // (signal)
  /* b18.vhd:1361:24  */
  assign dc1 = p1_n6; // (signal)
  /* b18.vhd:1361:28  */
  assign dc2 = p2_n30; // (signal)
  /* b18.vhd:1361:32  */
  assign mio1 = p1_n7; // (signal)
  /* b18.vhd:1361:37  */
  assign mio2 = p2_n31; // (signal)
  /* b18.vhd:1362:8  */
  assign as11 = p1_n8; // (signal)
  /* b18.vhd:1362:13  */
  assign as12 = p1_n9; // (signal)
  /* b18.vhd:1362:18  */
  assign as21 = p2_n32; // (signal)
  /* b18.vhd:1362:23  */
  assign as22 = p2_n33; // (signal)
  /* b18.vhd:1362:28  */
  assign r11 = as21; // (signal)
  /* b18.vhd:1362:32  */
  assign r12 = n83_o; // (signal)
  /* b18.vhd:1362:36  */
  assign r21 = as11; // (signal)
  /* b18.vhd:1362:40  */
  assign r22 = n89_o; // (signal)
  /* b18.vhd:1363:8  */
  assign rd3 = p3_n52; // (signal)
  /* b18.vhd:1363:12  */
  assign rd4 = p4_n64; // (signal)
  /* b18.vhd:1370:36  */
  assign p1_n2 = p1_datao; // (signal)
  /* b18.vhd:1370:51  */
  assign p1_n3 = p1_address1; // (signal)
  /* b18.vhd:1370:56  */
  assign p1_n4 = p1_address2; // (signal)
  /* b18.vhd:1370:61  */
  assign p1_n5 = p1_wr; // (signal)
  /* b18.vhd:1370:65  */
  assign p1_n6 = p1_dc; // (signal)
  /* b18.vhd:1370:69  */
  assign p1_n7 = p1_mio; // (signal)
  /* b18.vhd:1370:74  */
  assign p1_n8 = p1_ast1; // (signal)
  /* b18.vhd:1370:79  */
  assign p1_n9 = p1_ast2; // (signal)
  /* b18.vhd:1370:1  */
  b17 p1 (
    .clock(clock),
    .reset(reset),
    .datai(di1),
    .hold(hold),
    .na(na),
    .bs16(bs),
    .ready1(r11),
    .ready2(r12),
    .datao(p1_datao),
    .address1(p1_address1),
    .address2(p1_address2),
    .wr(p1_wr),
    .dc(p1_dc),
    .mio(p1_mio),
    .ast1(p1_ast1),
    .ast2(p1_ast2));
  /* b18.vhd:1371:36  */
  assign p2_n26 = p2_datao; // (signal)
  /* b18.vhd:1371:51  */
  assign p2_n27 = p2_address1; // (signal)
  /* b18.vhd:1371:56  */
  assign p2_n28 = p2_address2; // (signal)
  /* b18.vhd:1371:61  */
  assign p2_n29 = p2_wr; // (signal)
  /* b18.vhd:1371:65  */
  assign p2_n30 = p2_dc; // (signal)
  /* b18.vhd:1371:69  */
  assign p2_n31 = p2_mio; // (signal)
  /* b18.vhd:1371:74  */
  assign p2_n32 = p2_ast1; // (signal)
  /* b18.vhd:1371:79  */
  assign p2_n33 = p2_ast2; // (signal)
  /* b18.vhd:1371:1  */
  b17 p2 (
    .clock(clock),
    .reset(reset),
    .datai(di2),
    .hold(hold),
    .na(na),
    .bs16(bs),
    .ready1(r21),
    .ready2(r22),
    .datao(p2_datao),
    .address1(p2_address1),
    .address2(p2_address2),
    .wr(p2_wr),
    .dc(p2_dc),
    .mio(p2_mio),
    .ast1(p2_ast1),
    .ast2(p2_ast2));
  /* b18.vhd:1372:32  */
  assign p3_n50 = p3_addr; // (signal)
  /* b18.vhd:1372:41  */
  assign p3_n51 = p3_datao; // (signal)
  /* b18.vhd:1372:45  */
  assign p3_n52 = p3_rd; // (signal)
  /* b18.vhd:1372:49  */
  assign p3_n53 = p3_wr; // (signal)
  /* b18.vhd:1372:1  */
  b14 p3 (
    .clock(clock),
    .reset(reset),
    .datai(di3),
    .addr(p3_addr),
    .datao(p3_datao),
    .rd(p3_rd),
    .wr(p3_wr));
  /* b18.vhd:1373:32  */
  assign p4_n62 = p4_addr; // (signal)
  /* b18.vhd:1373:41  */
  assign p4_n63 = p4_datao; // (signal)
  /* b18.vhd:1373:45  */
  assign p4_n64 = p4_rd; // (signal)
  /* b18.vhd:1373:49  */
  assign p4_n65 = p4_wr; // (signal)
  /* b18.vhd:1373:1  */
  b14 p4 (
    .clock(clock),
    .reset(reset),
    .datai(di4),
    .addr(p4_addr),
    .datao(p4_datao),
    .rd(p4_rd),
    .wr(p4_wr));
  assign n76_o = do1[19:0];
  /* b18.vhd:1379:16  */
  assign n77_o = {12'b0, n76_o};  //  uext
  /* b18.vhd:1382:21  */
  assign n78_o = wr1 & rd3;
  /* b18.vhd:1382:29  */
  assign n79_o = mio1 & n78_o;
  /* b18.vhd:1382:38  */
  assign n80_o = dc1 & n79_o;
  /* b18.vhd:1382:50  */
  assign n81_o = ~as12;
  /* b18.vhd:1382:46  */
  assign n82_o = n81_o & n80_o;
  /* b18.vhd:1382:12  */
  assign n83_o = ~n82_o;
  /* b18.vhd:1384:21  */
  assign n84_o = wr2 & rd4;
  /* b18.vhd:1384:29  */
  assign n85_o = mio2 & n84_o;
  /* b18.vhd:1384:38  */
  assign n86_o = dc2 & n85_o;
  /* b18.vhd:1384:50  */
  assign n87_o = ~as22;
  /* b18.vhd:1384:46  */
  assign n88_o = n87_o & n86_o;
  /* b18.vhd:1384:12  */
  assign n89_o = ~n88_o;
  /* b18.vhd:1391:22  */
  assign n90_o = {2'b0, tad2};  //  uext
  assign n91_o = n90_o[19:0];
  /* b18.vhd:1387:5  */
  assign n93_o = wr3 ? ad31 : n91_o;
  /* b18.vhd:1398:22  */
  assign n94_o = {2'b0, tad1};  //  uext
  assign n95_o = n94_o[19:0];
  /* b18.vhd:1394:5  */
  assign n97_o = wr4 ? ad41 : n95_o;
  /* b18.vhd:1401:12  */
  assign n99_o = $signed(do3) > $signed(32'b00010000000000000000000000000000);
  /* b18.vhd:1401:5  */
  assign n100_o = n99_o ? ad11 : ad12;
  /* b18.vhd:1406:12  */
  assign n102_o = $signed(do4) > $signed(32'b00100000000000000000000000000000);
  /* b18.vhd:1406:5  */
  assign n103_o = n102_o ? ad21 : ad22;
  /* b18.vhd:1411:19  */
  assign n104_o = {12'b0, tad3};  //  uext
  /* b18.vhd:1411:19  */
  assign n105_o = {12'b0, tad4};  //  uext
  /* b18.vhd:1411:19  */
  assign n106_o = n104_o * n105_o; // smul
  assign n107_o = n106_o[18:0];
  /* b18.vhd:1411:13  */
  assign n109_o = {1'b0, n107_o};  //  uext
  /* b18.vhd:1412:12  */
  assign n110_o = ~sel;
  /* b18.vhd:1412:5  */
  assign n112_o = n110_o ? 32'b00000000000000000000000000000000 : din;
  /* b18.vhd:1412:5  */
  assign n114_o = n110_o ? din : 32'b00000000000000000000000000000000;
  /* b18.vhd:1419:16  */
  assign n115_o = do4 * td1; // smul
  /* b18.vhd:1420:16  */
  assign n116_o = do3 * td2; // smul
  /* b18.vhd:1421:18  */
  assign n117_o = {2'b0, tad1};  //  uext
  /* b18.vhd:1421:18  */
  assign n118_o = {2'b0, tad2};  //  uext
  /* b18.vhd:1421:18  */
  assign n119_o = n117_o * n118_o; // smul
  assign n120_o = n119_o[2:0];
endmodule

