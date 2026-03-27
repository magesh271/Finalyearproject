

module b14rev
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n1258_reg0;
  reg [31:0] n1258_reg1;
  reg [31:0] n1258_reg2;
  reg [31:0] n1258_reg3;
  reg n1258_b;
  reg [31:0] n1258_ir;
  reg n1258_state;
  reg [31:0] n1258_t;
  reg [31:0] n1258_d;
  wire [19:0] n1281_o;
  wire n1284_o;
  wire n1286_o;
  wire [31:0] n1287_o;
  wire [31:0] n1288_o;
  wire [31:0] n1290_o;
  wire [1:0] n1291_o;
  wire [31:0] n1294_o;
  wire [2:0] n1295_o;
  wire [31:0] n1298_o;
  wire [3:0] n1299_o;
  wire [31:0] n1302_o;
  wire n1303_o;
  wire [19:0] n1305_o;
  wire [28:0] n1307_o;
  wire [31:0] n1308_o;
  wire [31:0] n1310_o;
  wire [31:0] n1312_o;
  wire [1:0] n1313_o;
  wire n1316_o;
  wire n1318_o;
  wire n1320_o;
  wire n1322_o;
  wire [3:0] n1323_o;
  reg [31:0] n1325_o;
  wire [31:0] n1326_o;
  wire n1328_o;
  wire n1330_o;
  wire [31:0] n1331_o;
  wire [31:0] n1332_o;
  wire [19:0] n1333_o;
  wire n1336_o;
  wire [31:0] n1337_o;
  wire [31:0] n1338_o;
  wire [19:0] n1339_o;
  wire n1342_o;
  wire [3:0] n1343_o;
  reg [19:0] n1345_o;
  reg n1351_o;
  reg [31:0] n1353_o;
  wire n1354_o;
  wire n1357_o;
  wire n1359_o;
  wire n1360_o;
  wire n1361_o;
  wire n1364_o;
  wire n1366_o;
  wire n1367_o;
  wire n1370_o;
  wire n1372_o;
  wire n1373_o;
  wire n1374_o;
  wire n1377_o;
  wire n1379_o;
  wire n1380_o;
  wire n1381_o;
  wire n1384_o;
  wire n1386_o;
  wire n1387_o;
  wire n1390_o;
  wire n1392_o;
  wire n1394_o;
  wire [31:0] n1396_o;
  wire [31:0] n1397_o;
  wire n1398_o;
  wire n1401_o;
  wire n1403_o;
  wire n1405_o;
  wire [31:0] n1407_o;
  wire [31:0] n1408_o;
  wire n1409_o;
  wire n1410_o;
  wire n1413_o;
  wire n1415_o;
  wire n1416_o;
  wire n1417_o;
  wire n1420_o;
  wire n1422_o;
  wire n1423_o;
  wire n1424_o;
  wire n1425_o;
  wire n1428_o;
  wire n1430_o;
  wire n1431_o;
  wire n1432_o;
  wire n1435_o;
  wire n1437_o;
  wire n1438_o;
  wire n1439_o;
  wire n1440_o;
  wire n1443_o;
  wire n1445_o;
  wire n1446_o;
  wire n1447_o;
  wire n1448_o;
  wire n1451_o;
  wire n1453_o;
  wire n1454_o;
  wire n1455_o;
  wire n1458_o;
  wire n1460_o;
  wire n1462_o;
  wire [31:0] n1464_o;
  wire [31:0] n1465_o;
  wire n1466_o;
  wire n1467_o;
  wire n1470_o;
  wire n1472_o;
  wire n1474_o;
  wire [31:0] n1476_o;
  wire [31:0] n1477_o;
  wire n1478_o;
  wire n1479_o;
  wire n1480_o;
  wire n1483_o;
  wire n1485_o;
  wire [15:0] n1486_o;
  reg n1488_o;
  wire n1492_o;
  wire [31:0] n1493_o;
  wire n1495_o;
  wire n1496_o;
  wire [31:0] n1497_o;
  wire n1499_o;
  wire n1500_o;
  wire [31:0] n1502_o;
  wire [31:0] n1503_o;
  wire n1505_o;
  wire [31:0] n1507_o;
  wire [31:0] n1508_o;
  wire n1510_o;
  wire [31:0] n1511_o;
  wire n1513_o;
  wire [31:0] n1514_o;
  wire n1516_o;
  wire [31:0] n1517_o;
  wire n1519_o;
  wire [31:0] n1521_o;
  wire [31:0] n1523_o;
  wire [31:0] n1525_o;
  wire [31:0] n1527_o;
  wire [31:0] n1528_o;
  wire [31:0] n1529_o;
  wire [31:0] n1530_o;
  wire n1532_o;
  wire n1534_o;
  wire [31:0] n1535_o;
  wire [31:0] n1536_o;
  wire [19:0] n1537_o;
  wire n1540_o;
  wire [31:0] n1541_o;
  wire [31:0] n1542_o;
  wire [19:0] n1543_o;
  wire n1546_o;
  wire [3:0] n1547_o;
  reg [19:0] n1549_o;
  reg n1555_o;
  reg [31:0] n1557_o;
  wire [31:0] n1559_o;
  wire n1561_o;
  wire [31:0] n1563_o;
  wire n1565_o;
  wire [31:0] n1567_o;
  wire n1569_o;
  wire [31:0] n1571_o;
  wire n1573_o;
  wire [3:0] n1574_o;
  reg [31:0] n1575_o;
  reg [31:0] n1576_o;
  reg [31:0] n1577_o;
  reg [31:0] n1578_o;
  wire n1580_o;
  wire [31:0] n1581_o;
  wire n1583_o;
  wire n1585_o;
  wire [31:0] n1586_o;
  wire [31:0] n1587_o;
  wire [19:0] n1588_o;
  wire n1591_o;
  wire [31:0] n1592_o;
  wire [31:0] n1593_o;
  wire [19:0] n1594_o;
  wire n1597_o;
  wire [3:0] n1598_o;
  reg [19:0] n1600_o;
  reg n1606_o;
  reg [31:0] n1608_o;
  wire n1610_o;
  wire [31:0] n1611_o;
  wire n1613_o;
  wire n1615_o;
  wire [31:0] n1616_o;
  wire [31:0] n1617_o;
  wire [19:0] n1618_o;
  wire n1621_o;
  wire [31:0] n1622_o;
  wire [31:0] n1623_o;
  wire [19:0] n1624_o;
  wire n1627_o;
  wire [3:0] n1628_o;
  reg [19:0] n1630_o;
  reg n1636_o;
  reg [31:0] n1638_o;
  wire n1640_o;
  wire n1642_o;
  wire n1644_o;
  wire n1646_o;
  wire [3:0] n1647_o;
  reg [31:0] n1648_o;
  reg [31:0] n1649_o;
  reg [31:0] n1650_o;
  reg [31:0] n1651_o;
  wire n1653_o;
  wire [31:0] n1654_o;
  wire n1656_o;
  wire n1658_o;
  wire [31:0] n1659_o;
  wire [31:0] n1660_o;
  wire [19:0] n1661_o;
  wire n1664_o;
  wire [31:0] n1665_o;
  wire [31:0] n1666_o;
  wire [19:0] n1667_o;
  wire n1670_o;
  wire [3:0] n1671_o;
  reg [19:0] n1673_o;
  reg n1679_o;
  reg [31:0] n1681_o;
  wire n1683_o;
  wire n1685_o;
  wire n1687_o;
  wire n1689_o;
  wire [3:0] n1690_o;
  reg [31:0] n1691_o;
  reg [31:0] n1692_o;
  reg [31:0] n1693_o;
  reg [31:0] n1694_o;
  wire n1696_o;
  wire [31:0] n1697_o;
  wire n1699_o;
  wire n1701_o;
  wire [31:0] n1702_o;
  wire [31:0] n1703_o;
  wire [19:0] n1704_o;
  wire n1707_o;
  wire [31:0] n1708_o;
  wire [31:0] n1709_o;
  wire [19:0] n1710_o;
  wire n1713_o;
  wire [3:0] n1714_o;
  reg [19:0] n1716_o;
  reg n1722_o;
  reg [31:0] n1724_o;
  wire [31:0] n1725_o;
  wire [29:0] n1726_o;
  wire [31:0] n1727_o;
  wire n1729_o;
  wire [31:0] n1730_o;
  wire [29:0] n1731_o;
  wire [31:0] n1732_o;
  wire n1734_o;
  wire [31:0] n1735_o;
  wire [29:0] n1736_o;
  wire [31:0] n1737_o;
  wire n1739_o;
  wire [31:0] n1740_o;
  wire [29:0] n1741_o;
  wire [31:0] n1742_o;
  wire n1744_o;
  wire [3:0] n1745_o;
  reg [31:0] n1746_o;
  reg [31:0] n1747_o;
  reg [31:0] n1748_o;
  reg [31:0] n1749_o;
  wire n1751_o;
  wire [31:0] n1752_o;
  wire n1754_o;
  wire n1756_o;
  wire [31:0] n1757_o;
  wire [31:0] n1758_o;
  wire [19:0] n1759_o;
  wire n1762_o;
  wire [31:0] n1763_o;
  wire [31:0] n1764_o;
  wire [19:0] n1765_o;
  wire n1768_o;
  wire [3:0] n1769_o;
  reg [19:0] n1771_o;
  reg n1777_o;
  reg [31:0] n1779_o;
  wire [31:0] n1780_o;
  wire [29:0] n1781_o;
  wire [31:0] n1782_o;
  wire n1784_o;
  wire [31:0] n1785_o;
  wire [29:0] n1786_o;
  wire [31:0] n1787_o;
  wire n1789_o;
  wire [31:0] n1790_o;
  wire [29:0] n1791_o;
  wire [31:0] n1792_o;
  wire n1794_o;
  wire [31:0] n1795_o;
  wire [29:0] n1796_o;
  wire [31:0] n1797_o;
  wire n1799_o;
  wire [3:0] n1800_o;
  reg [31:0] n1801_o;
  reg [31:0] n1802_o;
  reg [31:0] n1803_o;
  reg [31:0] n1804_o;
  wire n1806_o;
  wire [31:0] n1807_o;
  wire n1809_o;
  wire n1811_o;
  wire [31:0] n1812_o;
  wire [31:0] n1813_o;
  wire [19:0] n1814_o;
  wire n1817_o;
  wire [31:0] n1818_o;
  wire [31:0] n1819_o;
  wire [19:0] n1820_o;
  wire n1823_o;
  wire [3:0] n1824_o;
  reg [19:0] n1826_o;
  reg n1832_o;
  reg [31:0] n1834_o;
  wire [31:0] n1835_o;
  wire [29:0] n1836_o;
  wire [31:0] n1837_o;
  wire n1839_o;
  wire [31:0] n1840_o;
  wire [29:0] n1841_o;
  wire [31:0] n1842_o;
  wire n1844_o;
  wire [31:0] n1845_o;
  wire [29:0] n1846_o;
  wire [31:0] n1847_o;
  wire n1849_o;
  wire [31:0] n1850_o;
  wire [29:0] n1851_o;
  wire [31:0] n1852_o;
  wire n1854_o;
  wire [3:0] n1855_o;
  reg [31:0] n1856_o;
  reg [31:0] n1857_o;
  reg [31:0] n1858_o;
  reg [31:0] n1859_o;
  wire n1861_o;
  wire [31:0] n1862_o;
  wire n1864_o;
  wire n1866_o;
  wire [31:0] n1867_o;
  wire [31:0] n1868_o;
  wire [19:0] n1869_o;
  wire n1872_o;
  wire [31:0] n1873_o;
  wire [31:0] n1874_o;
  wire [19:0] n1875_o;
  wire n1878_o;
  wire [3:0] n1879_o;
  reg [19:0] n1881_o;
  reg n1887_o;
  reg [31:0] n1889_o;
  wire [31:0] n1890_o;
  wire [29:0] n1891_o;
  wire [31:0] n1892_o;
  wire n1894_o;
  wire [31:0] n1895_o;
  wire [29:0] n1896_o;
  wire [31:0] n1897_o;
  wire n1899_o;
  wire [31:0] n1900_o;
  wire [29:0] n1901_o;
  wire [31:0] n1902_o;
  wire n1904_o;
  wire [31:0] n1905_o;
  wire [29:0] n1906_o;
  wire [31:0] n1907_o;
  wire n1909_o;
  wire [3:0] n1910_o;
  reg [31:0] n1911_o;
  reg [31:0] n1912_o;
  reg [31:0] n1913_o;
  reg [31:0] n1914_o;
  wire n1916_o;
  wire [31:0] n1917_o;
  wire n1919_o;
  wire n1921_o;
  wire [31:0] n1922_o;
  wire [31:0] n1923_o;
  wire [19:0] n1924_o;
  wire n1927_o;
  wire [31:0] n1928_o;
  wire [31:0] n1929_o;
  wire [19:0] n1930_o;
  wire n1933_o;
  wire [3:0] n1934_o;
  reg [19:0] n1936_o;
  reg n1942_o;
  reg [31:0] n1944_o;
  wire [31:0] n1945_o;
  wire [29:0] n1946_o;
  wire [31:0] n1947_o;
  wire n1949_o;
  wire [31:0] n1950_o;
  wire [29:0] n1951_o;
  wire [31:0] n1952_o;
  wire n1954_o;
  wire [31:0] n1955_o;
  wire [29:0] n1956_o;
  wire [31:0] n1957_o;
  wire n1959_o;
  wire [31:0] n1960_o;
  wire [29:0] n1961_o;
  wire [31:0] n1962_o;
  wire n1964_o;
  wire [3:0] n1965_o;
  reg [31:0] n1966_o;
  reg [31:0] n1967_o;
  reg [31:0] n1968_o;
  reg [31:0] n1969_o;
  wire n1971_o;
  wire [31:0] n1972_o;
  wire n1974_o;
  wire n1976_o;
  wire [31:0] n1977_o;
  wire [31:0] n1978_o;
  wire [19:0] n1979_o;
  wire n1982_o;
  wire [31:0] n1983_o;
  wire [31:0] n1984_o;
  wire [19:0] n1985_o;
  wire n1988_o;
  wire [3:0] n1989_o;
  reg [19:0] n1991_o;
  reg n1997_o;
  reg [31:0] n1999_o;
  wire [31:0] n2000_o;
  wire [29:0] n2001_o;
  wire [31:0] n2002_o;
  wire n2004_o;
  wire [31:0] n2005_o;
  wire [29:0] n2006_o;
  wire [31:0] n2007_o;
  wire n2009_o;
  wire [31:0] n2010_o;
  wire [29:0] n2011_o;
  wire [31:0] n2012_o;
  wire n2014_o;
  wire [31:0] n2015_o;
  wire [29:0] n2016_o;
  wire [31:0] n2017_o;
  wire n2019_o;
  wire [3:0] n2020_o;
  reg [31:0] n2021_o;
  reg [31:0] n2022_o;
  reg [31:0] n2023_o;
  reg [31:0] n2024_o;
  wire n2026_o;
  wire [31:0] n2027_o;
  wire n2029_o;
  wire n2031_o;
  wire [31:0] n2032_o;
  wire [31:0] n2033_o;
  wire [19:0] n2034_o;
  wire n2037_o;
  wire [31:0] n2038_o;
  wire [31:0] n2039_o;
  wire [19:0] n2040_o;
  wire n2043_o;
  wire [3:0] n2044_o;
  reg [19:0] n2046_o;
  reg n2052_o;
  reg [31:0] n2054_o;
  wire [31:0] n2055_o;
  wire [29:0] n2056_o;
  wire [31:0] n2057_o;
  wire n2059_o;
  wire [31:0] n2060_o;
  wire [29:0] n2061_o;
  wire [31:0] n2062_o;
  wire n2064_o;
  wire [31:0] n2065_o;
  wire [29:0] n2066_o;
  wire [31:0] n2067_o;
  wire n2069_o;
  wire [31:0] n2070_o;
  wire [29:0] n2071_o;
  wire [31:0] n2072_o;
  wire n2074_o;
  wire [3:0] n2075_o;
  reg [31:0] n2076_o;
  reg [31:0] n2077_o;
  reg [31:0] n2078_o;
  reg [31:0] n2079_o;
  wire n2081_o;
  wire [31:0] n2082_o;
  wire n2084_o;
  wire n2086_o;
  wire [31:0] n2087_o;
  wire [31:0] n2088_o;
  wire [19:0] n2089_o;
  wire n2092_o;
  wire [31:0] n2093_o;
  wire [31:0] n2094_o;
  wire [19:0] n2095_o;
  wire n2098_o;
  wire [3:0] n2099_o;
  reg [19:0] n2101_o;
  reg n2107_o;
  reg [31:0] n2109_o;
  wire [31:0] n2110_o;
  wire [29:0] n2111_o;
  wire [31:0] n2112_o;
  wire n2114_o;
  wire [31:0] n2115_o;
  wire [29:0] n2116_o;
  wire [31:0] n2117_o;
  wire n2119_o;
  wire [31:0] n2120_o;
  wire [29:0] n2121_o;
  wire [31:0] n2122_o;
  wire n2124_o;
  wire [31:0] n2125_o;
  wire [29:0] n2126_o;
  wire [31:0] n2127_o;
  wire n2129_o;
  wire [3:0] n2130_o;
  reg [31:0] n2131_o;
  reg [31:0] n2132_o;
  reg [31:0] n2133_o;
  reg [31:0] n2134_o;
  wire n2136_o;
  wire [31:0] n2138_o;
  wire n2140_o;
  wire [31:0] n2142_o;
  wire [28:0] n2143_o;
  wire [31:0] n2144_o;
  wire [31:0] n2145_o;
  wire n2147_o;
  wire [28:0] n2148_o;
  wire [31:0] n2149_o;
  wire [31:0] n2151_o;
  wire n2153_o;
  wire [28:0] n2154_o;
  wire [31:0] n2155_o;
  wire [31:0] n2157_o;
  wire n2159_o;
  wire n2162_o;
  wire n2164_o;
  wire [3:0] n2165_o;
  reg n2166_o;
  reg [31:0] n2167_o;
  wire n2169_o;
  wire n2171_o;
  wire n2173_o;
  wire n2175_o;
  wire [3:0] n2176_o;
  reg [31:0] n2177_o;
  reg [31:0] n2178_o;
  reg [31:0] n2179_o;
  reg [31:0] n2180_o;
  wire n2182_o;
  wire n2184_o;
  wire n2186_o;
  wire n2187_o;
  wire n2189_o;
  wire n2190_o;
  wire [13:0] n2191_o;
  reg [19:0] n2193_o;
  reg n2196_o;
  reg [31:0] n2198_o;
  reg [31:0] n2200_o;
  reg [31:0] n2202_o;
  reg [31:0] n2204_o;
  reg n2206_o;
  reg [31:0] n2211_o;
  wire [31:0] n2212_o;
  wire n2214_o;
  wire [31:0] n2215_o;
  wire n2217_o;
  wire [31:0] n2218_o;
  wire n2220_o;
  wire [19:0] n2221_o;
  wire [31:0] n2222_o;
  wire [31:0] n2223_o;
  wire [19:0] n2224_o;
  wire [31:0] n2225_o;
  wire [31:0] n2226_o;
  wire n2228_o;
  wire [19:0] n2229_o;
  wire [31:0] n2230_o;
  wire [31:0] n2231_o;
  wire [19:0] n2232_o;
  wire [31:0] n2233_o;
  wire [31:0] n2234_o;
  wire n2236_o;
  wire [3:0] n2237_o;
  reg [31:0] n2239_o;
  wire [19:0] n2240_o;
  wire [19:0] n2242_o;
  wire [31:0] n2243_o;
  wire n2246_o;
  wire [19:0] n2248_o;
  wire [31:0] n2249_o;
  wire n2251_o;
  wire n2253_o;
  wire [31:0] n2254_o;
  wire [31:0] n2255_o;
  wire [31:0] n2256_o;
  wire [31:0] n2257_o;
  wire n2258_o;
  wire [31:0] n2260_o;
  wire [31:0] n2261_o;
  wire n2263_o;
  wire [1:0] n2264_o;
  reg [19:0] n2266_o;
  reg [31:0] n2268_o;
  reg n2270_o;
  reg n2273_o;
  reg [31:0] n2275_o;
  reg [31:0] n2277_o;
  reg [31:0] n2279_o;
  reg [31:0] n2281_o;
  reg n2283_o;
  reg [31:0] n2289_o;
  reg [31:0] n2291_o;
  wire n2293_o;
  wire [1:0] n2294_o;
  reg [19:0] n2296_o;
  reg [31:0] n2298_o;
  reg n2301_o;
  reg n2305_o;
  reg [31:0] n2308_o;
  reg [31:0] n2310_o;
  reg [31:0] n2312_o;
  reg [31:0] n2314_o;
  reg n2316_o;
  reg [31:0] n2332_o;
  reg n2336_o;
  reg [31:0] n2342_o;
  reg [31:0] n2344_o;
  reg [31:0] n2418_q;
  reg [31:0] n2419_q;
  reg [31:0] n2420_q;
  reg [31:0] n2421_q;
  reg n2422_q;
  reg [31:0] n2430_q;
  reg n2431_q;
  wire n2434_o;
  wire [31:0] n2435_o;
  reg [31:0] n2436_q;
  reg [31:0] n2437_q;
  reg [19:0] n2439_q;
  reg [31:0] n2440_q;
  reg n2441_q;
  reg n2442_q;
  assign addr = n2439_q;
  assign datao = n2440_q;
  assign rd = n2441_q;
  assign wr = n2442_q;
  /* b20.vhd:527:10  */
  always @*
    n1258_reg0 = n2418_q; // (isignal)
  initial
    n1258_reg0 = 32'b10000000000000000000000000000000;
  /* b20.vhd:528:10  */
  always @*
    n1258_reg1 = n2419_q; // (isignal)
  initial
    n1258_reg1 = 32'b10000000000000000000000000000000;
  /* b20.vhd:529:10  */
  always @*
    n1258_reg2 = n2420_q; // (isignal)
  initial
    n1258_reg2 = 32'b10000000000000000000000000000000;
  /* b20.vhd:530:10  */
  always @*
    n1258_reg3 = n2421_q; // (isignal)
  initial
    n1258_reg3 = 32'b10000000000000000000000000000000;
  /* b20.vhd:532:10  */
  always @*
    n1258_b = n2422_q; // (isignal)
  initial
    n1258_b = 1'b0;
  /* b20.vhd:543:10  */
  always @*
    n1258_ir = n2430_q; // (isignal)
  initial
    n1258_ir = 32'b10000000000000000000000000000000;
  /* b20.vhd:545:10  */
  always @*
    n1258_state = n2431_q; // (isignal)
  initial
    n1258_state = 1'b1;
  /* b20.vhd:547:14  */
  always @*
    n1258_t = n2436_q; // (isignal)
  initial
    n1258_t = 32'b10000000000000000000000000000000;
  /* b20.vhd:548:10  */
  always @*
    n1258_d = n2437_q; // (isignal)
  initial
    n1258_d = 32'b10000000000000000000000000000000;
  assign n1281_o = n1258_reg3[19:0];
  /* b20.vhd:585:7  */
  assign n1284_o = n1258_state == 1'b0;
  /* b20.vhd:593:14  */
  assign n1286_o = $signed(n1258_ir) < $signed(32'b00000000000000000000000000000000);
  /* b20.vhd:594:17  */
  assign n1287_o = -n1258_ir;
  /* b20.vhd:593:9  */
  assign n1288_o = n1286_o ? n1287_o : n1258_ir;
  /* b20.vhd:596:19  */
  assign n1290_o = n1288_o / 32'b00001000000000000000000000000000; // sdiv
  /* b20.vhd:453:47  */
  assign n1291_o = n1290_o[1:0];
  /* b20.vhd:598:19  */
  assign n1294_o = n1288_o / 32'b00000001000000000000000000000000; // sdiv
  /* b20.vhd:413:47  */
  assign n1295_o = n1294_o[2:0];
  /* b20.vhd:600:19  */
  assign n1298_o = n1288_o / 32'b00000000000010000000000000000000; // sdiv
  /* b20.vhd:373:47  */
  assign n1299_o = n1298_o[3:0];
  /* b20.vhd:602:19  */
  assign n1302_o = n1288_o / 32'b00000000100000000000000000000000; // sdiv
  /* b20.vhd:333:47  */
  assign n1303_o = n1302_o[0];
  /* b20.vhd:313:47  */
  assign n1305_o = n1288_o[19:0];
  /* b20.vhd:293:47  */
  assign n1307_o = n1258_reg3[28:0];
  /* b20.vhd:605:24  */
  assign n1308_o = {3'b0, n1307_o};  //  uext
  /* b20.vhd:605:34  */
  assign n1310_o = n1308_o - 32'b00000000000000000000000000001000;
  /* b20.vhd:606:17  */
  assign n1312_o = n1288_o / 32'b00100000000000000000000000000000; // sdiv
  /* b20.vhd:237:47  */
  assign n1313_o = n1312_o[1:0];
  /* b20.vhd:608:9  */
  assign n1316_o = n1313_o == 2'b00;
  /* b20.vhd:609:9  */
  assign n1318_o = n1313_o == 2'b01;
  /* b20.vhd:610:9  */
  assign n1320_o = n1313_o == 2'b10;
  /* b20.vhd:611:9  */
  assign n1322_o = n1313_o == 2'b11;
  /* b20.vhd:88:28  */
  assign n1323_o = {n1322_o, n1320_o, n1318_o, n1316_o};
  /* b20.vhd:607:9  */
  always @*
    case (n1323_o)
      4'b1000: n1325_o = n1310_o;
      4'b0100: n1325_o = n1258_reg2;
      4'b0010: n1325_o = n1258_reg1;
      4'b0001: n1325_o = n1258_reg0;
      default: n1325_o = 32'bX;
    endcase
  /* b20.vhd:616:21  */
  assign n1326_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:616:11  */
  assign n1328_o = n1291_o == 2'b00;
  /* b20.vhd:617:11  */
  assign n1330_o = n1291_o == 2'b01;
  /* b20.vhd:620:35  */
  assign n1331_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:620:35  */
  assign n1332_o = n1331_o - n1258_reg1;
  /* b20.vhd:37:10  */
  assign n1333_o = n1332_o[19:0];
  /* b20.vhd:620:11  */
  assign n1336_o = n1291_o == 2'b10;
  /* b20.vhd:623:35  */
  assign n1337_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:623:35  */
  assign n1338_o = n1337_o - n1258_reg2;
  /* b20.vhd:29:10  */
  assign n1339_o = n1338_o[19:0];
  /* b20.vhd:623:11  */
  assign n1342_o = n1291_o == 2'b11;
  /* b20.vhd:27:10  */
  assign n1343_o = {n1342_o, n1336_o, n1330_o, n1328_o};
  /* b20.vhd:615:11  */
  always @*
    case (n1343_o)
      4'b1000: n1345_o = n1339_o;
      4'b0100: n1345_o = n1333_o;
      4'b0010: n1345_o = n1305_o;
      4'b0001: n1345_o = n2439_q;
      default: n1345_o = 20'bX;
    endcase
  /* b20.vhd:615:11  */
  always @*
    case (n1343_o)
      4'b1000: n1351_o = 1'b1;
      4'b0100: n1351_o = 1'b1;
      4'b0010: n1351_o = 1'b1;
      4'b0001: n1351_o = 1'b0;
      default: n1351_o = 1'bX;
    endcase
  /* b20.vhd:615:11  */
  always @*
    case (n1343_o)
      4'b1000: n1353_o = datai;
      4'b0100: n1353_o = datai;
      4'b0010: n1353_o = datai;
      4'b0001: n1353_o = n1326_o;
      default: n1353_o = 32'bX;
    endcase
  /* b20.vhd:628:26  */
  assign n1354_o = $signed(n1325_o) < $signed(n1353_o);
  /* b20.vhd:628:21  */
  assign n1357_o = n1354_o ? 1'b1 : 1'b0;
  /* b20.vhd:628:11  */
  assign n1359_o = n1299_o == 4'b0000;
  /* b20.vhd:633:30  */
  assign n1360_o = $signed(n1325_o) < $signed(n1353_o);
  /* b20.vhd:633:24  */
  assign n1361_o = ~n1360_o;
  /* b20.vhd:633:21  */
  assign n1364_o = n1361_o ? 1'b1 : 1'b0;
  /* b20.vhd:633:11  */
  assign n1366_o = n1299_o == 4'b0001;
  /* b20.vhd:638:26  */
  assign n1367_o = n1325_o == n1353_o;
  /* b20.vhd:638:21  */
  assign n1370_o = n1367_o ? 1'b1 : 1'b0;
  /* b20.vhd:638:11  */
  assign n1372_o = n1299_o == 4'b0010;
  /* b20.vhd:643:30  */
  assign n1373_o = n1325_o == n1353_o;
  /* b20.vhd:643:24  */
  assign n1374_o = ~n1373_o;
  /* b20.vhd:643:21  */
  assign n1377_o = n1374_o ? 1'b1 : 1'b0;
  /* b20.vhd:643:11  */
  assign n1379_o = n1299_o == 4'b0011;
  /* b20.vhd:648:30  */
  assign n1380_o = $signed(n1325_o) > $signed(n1353_o);
  /* b20.vhd:648:24  */
  assign n1381_o = ~n1380_o;
  /* b20.vhd:648:21  */
  assign n1384_o = n1381_o ? 1'b1 : 1'b0;
  /* b20.vhd:648:11  */
  assign n1386_o = n1299_o == 4'b0100;
  /* b20.vhd:653:26  */
  assign n1387_o = $signed(n1325_o) > $signed(n1353_o);
  /* b20.vhd:653:21  */
  assign n1390_o = n1387_o ? 1'b1 : 1'b0;
  /* b20.vhd:653:11  */
  assign n1392_o = n1299_o == 4'b0101;
  /* b20.vhd:658:26  */
  assign n1394_o = $signed(n1325_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:659:27  */
  assign n1396_o = n1325_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:658:21  */
  assign n1397_o = n1394_o ? n1396_o : n1325_o;
  /* b20.vhd:661:24  */
  assign n1398_o = $signed(n1397_o) < $signed(n1353_o);
  /* b20.vhd:661:19  */
  assign n1401_o = n1398_o ? 1'b1 : 1'b0;
  /* b20.vhd:658:11  */
  assign n1403_o = n1299_o == 4'b0110;
  /* b20.vhd:666:26  */
  assign n1405_o = $signed(n1325_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:667:27  */
  assign n1407_o = n1325_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:666:21  */
  assign n1408_o = n1405_o ? n1407_o : n1325_o;
  /* b20.vhd:669:28  */
  assign n1409_o = $signed(n1408_o) < $signed(n1353_o);
  /* b20.vhd:669:22  */
  assign n1410_o = ~n1409_o;
  /* b20.vhd:669:19  */
  assign n1413_o = n1410_o ? 1'b1 : 1'b0;
  /* b20.vhd:666:11  */
  assign n1415_o = n1299_o == 4'b0111;
  /* b20.vhd:674:27  */
  assign n1416_o = $signed(n1325_o) < $signed(n1353_o);
  /* b20.vhd:674:32  */
  assign n1417_o = n1416_o | n1258_b;
  /* b20.vhd:674:21  */
  assign n1420_o = n1417_o ? 1'b1 : 1'b0;
  /* b20.vhd:674:11  */
  assign n1422_o = n1299_o == 4'b1000;
  /* b20.vhd:679:30  */
  assign n1423_o = $signed(n1325_o) < $signed(n1353_o);
  /* b20.vhd:679:24  */
  assign n1424_o = ~n1423_o;
  /* b20.vhd:679:35  */
  assign n1425_o = n1424_o | n1258_b;
  /* b20.vhd:679:21  */
  assign n1428_o = n1425_o ? 1'b1 : 1'b0;
  /* b20.vhd:679:11  */
  assign n1430_o = n1299_o == 4'b1001;
  /* b20.vhd:684:28  */
  assign n1431_o = n1325_o == n1353_o;
  /* b20.vhd:684:33  */
  assign n1432_o = n1431_o | n1258_b;
  /* b20.vhd:684:22  */
  assign n1435_o = n1432_o ? 1'b1 : 1'b0;
  /* b20.vhd:684:11  */
  assign n1437_o = n1299_o == 4'b1010;
  /* b20.vhd:689:31  */
  assign n1438_o = n1325_o == n1353_o;
  /* b20.vhd:689:25  */
  assign n1439_o = ~n1438_o;
  /* b20.vhd:689:36  */
  assign n1440_o = n1439_o | n1258_b;
  /* b20.vhd:689:22  */
  assign n1443_o = n1440_o ? 1'b1 : 1'b0;
  /* b20.vhd:689:11  */
  assign n1445_o = n1299_o == 4'b1011;
  /* b20.vhd:694:31  */
  assign n1446_o = $signed(n1325_o) > $signed(n1353_o);
  /* b20.vhd:694:25  */
  assign n1447_o = ~n1446_o;
  /* b20.vhd:694:36  */
  assign n1448_o = n1447_o | n1258_b;
  /* b20.vhd:694:22  */
  assign n1451_o = n1448_o ? 1'b1 : 1'b0;
  /* b20.vhd:694:11  */
  assign n1453_o = n1299_o == 4'b1100;
  /* b20.vhd:699:28  */
  assign n1454_o = $signed(n1325_o) > $signed(n1353_o);
  /* b20.vhd:699:33  */
  assign n1455_o = n1454_o | n1258_b;
  /* b20.vhd:699:22  */
  assign n1458_o = n1455_o ? 1'b1 : 1'b0;
  /* b20.vhd:699:11  */
  assign n1460_o = n1299_o == 4'b1101;
  /* b20.vhd:704:27  */
  assign n1462_o = $signed(n1325_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:705:27  */
  assign n1464_o = n1325_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:704:22  */
  assign n1465_o = n1462_o ? n1464_o : n1325_o;
  /* b20.vhd:707:26  */
  assign n1466_o = $signed(n1465_o) < $signed(n1353_o);
  /* b20.vhd:707:31  */
  assign n1467_o = n1466_o | n1258_b;
  /* b20.vhd:707:20  */
  assign n1470_o = n1467_o ? 1'b1 : 1'b0;
  /* b20.vhd:704:11  */
  assign n1472_o = n1299_o == 4'b1110;
  /* b20.vhd:712:27  */
  assign n1474_o = $signed(n1325_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:713:27  */
  assign n1476_o = n1325_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:712:22  */
  assign n1477_o = n1474_o ? n1476_o : n1325_o;
  /* b20.vhd:715:29  */
  assign n1478_o = $signed(n1477_o) < $signed(n1353_o);
  /* b20.vhd:715:23  */
  assign n1479_o = ~n1478_o;
  /* b20.vhd:715:34  */
  assign n1480_o = n1479_o | n1258_b;
  /* b20.vhd:715:20  */
  assign n1483_o = n1480_o ? 1'b1 : 1'b0;
  /* b20.vhd:712:11  */
  assign n1485_o = n1299_o == 4'b1111;
  assign n1486_o = {n1485_o, n1472_o, n1460_o, n1453_o, n1445_o, n1437_o, n1430_o, n1422_o, n1415_o, n1403_o, n1392_o, n1386_o, n1379_o, n1372_o, n1366_o, n1359_o};
  /* b20.vhd:627:11  */
  always @*
    case (n1486_o)
      16'b1000000000000000: n1488_o = n1483_o;
      16'b0100000000000000: n1488_o = n1470_o;
      16'b0010000000000000: n1488_o = n1458_o;
      16'b0001000000000000: n1488_o = n1451_o;
      16'b0000100000000000: n1488_o = n1443_o;
      16'b0000010000000000: n1488_o = n1435_o;
      16'b0000001000000000: n1488_o = n1428_o;
      16'b0000000100000000: n1488_o = n1420_o;
      16'b0000000010000000: n1488_o = n1413_o;
      16'b0000000001000000: n1488_o = n1401_o;
      16'b0000000000100000: n1488_o = n1390_o;
      16'b0000000000010000: n1488_o = n1384_o;
      16'b0000000000001000: n1488_o = n1377_o;
      16'b0000000000000100: n1488_o = n1370_o;
      16'b0000000000000010: n1488_o = n1364_o;
      16'b0000000000000001: n1488_o = n1357_o;
      default: n1488_o = 1'bX;
    endcase
  /* b20.vhd:614:9  */
  assign n1492_o = n1303_o == 1'b1;
  /* b20.vhd:722:23  */
  assign n1493_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:722:23  */
  assign n1495_o = n1493_o == 32'b00000000000000000000000000000111;
  /* b20.vhd:722:16  */
  assign n1496_o = ~n1495_o;
  /* b20.vhd:723:23  */
  assign n1497_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:723:23  */
  assign n1499_o = n1497_o == 32'b00000000000000000000000000000101;
  /* b20.vhd:724:22  */
  assign n1500_o = ~n1258_b;
  /* b20.vhd:724:19  */
  assign n1502_o = n1500_o ? 32'b00000000000000000000000000000011 : n1258_d;
  /* b20.vhd:727:26  */
  assign n1503_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:727:26  */
  assign n1505_o = n1503_o == 32'b00000000000000000000000000000100;
  /* b20.vhd:728:19  */
  assign n1507_o = n1258_b ? 32'b00000000000000000000000000000011 : n1258_d;
  /* b20.vhd:731:26  */
  assign n1508_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:731:26  */
  assign n1510_o = n1508_o == 32'b00000000000000000000000000000011;
  /* b20.vhd:733:26  */
  assign n1511_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:733:26  */
  assign n1513_o = n1511_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:734:26  */
  assign n1514_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:734:26  */
  assign n1516_o = n1514_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:735:26  */
  assign n1517_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:735:26  */
  assign n1519_o = n1517_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:735:17  */
  assign n1521_o = n1519_o ? 32'b00000000000000000000000000000000 : n1258_d;
  /* b20.vhd:734:17  */
  assign n1523_o = n1516_o ? 32'b00000000000000000000000000000001 : n1521_o;
  /* b20.vhd:733:17  */
  assign n1525_o = n1513_o ? 32'b00000000000000000000000000000010 : n1523_o;
  /* b20.vhd:731:17  */
  assign n1527_o = n1510_o ? 32'b00000000000000000000000000000011 : n1525_o;
  /* b20.vhd:727:17  */
  assign n1528_o = n1505_o ? n1507_o : n1527_o;
  /* b20.vhd:723:17  */
  assign n1529_o = n1499_o ? n1502_o : n1528_o;
  /* b20.vhd:740:25  */
  assign n1530_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:740:15  */
  assign n1532_o = n1291_o == 2'b00;
  /* b20.vhd:741:15  */
  assign n1534_o = n1291_o == 2'b01;
  /* b20.vhd:744:39  */
  assign n1535_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:744:39  */
  assign n1536_o = n1535_o - n1258_reg1;
  assign n1537_o = n1536_o[19:0];
  /* b20.vhd:744:15  */
  assign n1540_o = n1291_o == 2'b10;
  /* b20.vhd:747:39  */
  assign n1541_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:747:39  */
  assign n1542_o = n1541_o - n1258_reg2;
  assign n1543_o = n1542_o[19:0];
  /* b20.vhd:747:15  */
  assign n1546_o = n1291_o == 2'b11;
  assign n1547_o = {n1546_o, n1540_o, n1534_o, n1532_o};
  /* b20.vhd:739:15  */
  always @*
    case (n1547_o)
      4'b1000: n1549_o = n1543_o;
      4'b0100: n1549_o = n1537_o;
      4'b0010: n1549_o = n1305_o;
      4'b0001: n1549_o = n2439_q;
      default: n1549_o = 20'bX;
    endcase
  /* b20.vhd:739:15  */
  always @*
    case (n1547_o)
      4'b1000: n1555_o = 1'b1;
      4'b0100: n1555_o = 1'b1;
      4'b0010: n1555_o = 1'b1;
      4'b0001: n1555_o = 1'b0;
      default: n1555_o = 1'bX;
    endcase
  /* b20.vhd:739:15  */
  always @*
    case (n1547_o)
      4'b1000: n1557_o = datai;
      4'b0100: n1557_o = datai;
      4'b0010: n1557_o = datai;
      4'b0001: n1557_o = n1530_o;
      default: n1557_o = 32'bX;
    endcase
  /* b20.vhd:753:35  */
  assign n1559_o = 32'b00000000000000000000000000000000 + n1557_o;
  /* b20.vhd:753:15  */
  assign n1561_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:754:35  */
  assign n1563_o = 32'b00000000000000000000000000000000 + n1557_o;
  /* b20.vhd:754:15  */
  assign n1565_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:755:35  */
  assign n1567_o = 32'b00000000000000000000000000000000 + n1557_o;
  /* b20.vhd:755:15  */
  assign n1569_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:756:35  */
  assign n1571_o = 32'b00000000000000000000000000000000 + n1557_o;
  /* b20.vhd:756:15  */
  assign n1573_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1574_o = {n1573_o, n1569_o, n1565_o, n1561_o};
  /* b20.vhd:752:15  */
  always @*
    case (n1574_o)
      4'b1000: n1575_o = n1258_reg0;
      4'b0100: n1575_o = n1258_reg0;
      4'b0010: n1575_o = n1258_reg0;
      4'b0001: n1575_o = n1559_o;
      default: n1575_o = n1258_reg0;
    endcase
  /* b20.vhd:752:15  */
  always @*
    case (n1574_o)
      4'b1000: n1576_o = n1258_reg1;
      4'b0100: n1576_o = n1258_reg1;
      4'b0010: n1576_o = n1563_o;
      4'b0001: n1576_o = n1258_reg1;
      default: n1576_o = n1258_reg1;
    endcase
  /* b20.vhd:752:15  */
  always @*
    case (n1574_o)
      4'b1000: n1577_o = n1258_reg2;
      4'b0100: n1577_o = n1567_o;
      4'b0010: n1577_o = n1258_reg2;
      4'b0001: n1577_o = n1258_reg2;
      default: n1577_o = n1258_reg2;
    endcase
  /* b20.vhd:752:15  */
  always @*
    case (n1574_o)
      4'b1000: n1578_o = n1571_o;
      4'b0100: n1578_o = n1310_o;
      4'b0010: n1578_o = n1310_o;
      4'b0001: n1578_o = n1310_o;
      default: n1578_o = n1310_o;
    endcase
  /* b20.vhd:738:13  */
  assign n1580_o = n1299_o == 4'b0000;
  /* b20.vhd:761:25  */
  assign n1581_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:761:15  */
  assign n1583_o = n1291_o == 2'b00;
  /* b20.vhd:762:15  */
  assign n1585_o = n1291_o == 2'b01;
  /* b20.vhd:765:39  */
  assign n1586_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:765:39  */
  assign n1587_o = n1586_o - n1258_reg1;
  assign n1588_o = n1587_o[19:0];
  /* b20.vhd:765:15  */
  assign n1591_o = n1291_o == 2'b10;
  /* b20.vhd:768:39  */
  assign n1592_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:768:39  */
  assign n1593_o = n1592_o - n1258_reg2;
  assign n1594_o = n1593_o[19:0];
  /* b20.vhd:768:15  */
  assign n1597_o = n1291_o == 2'b11;
  assign n1598_o = {n1597_o, n1591_o, n1585_o, n1583_o};
  /* b20.vhd:760:15  */
  always @*
    case (n1598_o)
      4'b1000: n1600_o = n1594_o;
      4'b0100: n1600_o = n1588_o;
      4'b0010: n1600_o = n1305_o;
      4'b0001: n1600_o = n2439_q;
      default: n1600_o = 20'bX;
    endcase
  /* b20.vhd:760:15  */
  always @*
    case (n1598_o)
      4'b1000: n1606_o = 1'b1;
      4'b0100: n1606_o = 1'b1;
      4'b0010: n1606_o = 1'b1;
      4'b0001: n1606_o = 1'b0;
      default: n1606_o = 1'bX;
    endcase
  /* b20.vhd:760:15  */
  always @*
    case (n1598_o)
      4'b1000: n1608_o = datai;
      4'b0100: n1608_o = datai;
      4'b0010: n1608_o = datai;
      4'b0001: n1608_o = n1581_o;
      default: n1608_o = 32'bX;
    endcase
  /* b20.vhd:759:13  */
  assign n1610_o = n1299_o == 4'b0001;
  /* b20.vhd:776:25  */
  assign n1611_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:776:15  */
  assign n1613_o = n1291_o == 2'b00;
  /* b20.vhd:777:15  */
  assign n1615_o = n1291_o == 2'b01;
  /* b20.vhd:780:39  */
  assign n1616_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:780:39  */
  assign n1617_o = n1616_o - n1258_reg1;
  assign n1618_o = n1617_o[19:0];
  /* b20.vhd:780:15  */
  assign n1621_o = n1291_o == 2'b10;
  /* b20.vhd:783:39  */
  assign n1622_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:783:39  */
  assign n1623_o = n1622_o - n1258_reg2;
  assign n1624_o = n1623_o[19:0];
  /* b20.vhd:783:15  */
  assign n1627_o = n1291_o == 2'b11;
  assign n1628_o = {n1627_o, n1621_o, n1615_o, n1613_o};
  /* b20.vhd:775:15  */
  always @*
    case (n1628_o)
      4'b1000: n1630_o = n1624_o;
      4'b0100: n1630_o = n1618_o;
      4'b0010: n1630_o = n1305_o;
      4'b0001: n1630_o = n2439_q;
      default: n1630_o = 20'bX;
    endcase
  /* b20.vhd:775:15  */
  always @*
    case (n1628_o)
      4'b1000: n1636_o = 1'b1;
      4'b0100: n1636_o = 1'b1;
      4'b0010: n1636_o = 1'b1;
      4'b0001: n1636_o = 1'b0;
      default: n1636_o = 1'bX;
    endcase
  /* b20.vhd:775:15  */
  always @*
    case (n1628_o)
      4'b1000: n1638_o = datai;
      4'b0100: n1638_o = datai;
      4'b0010: n1638_o = datai;
      4'b0001: n1638_o = n1611_o;
      default: n1638_o = 32'bX;
    endcase
  /* b20.vhd:788:15  */
  assign n1640_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:789:15  */
  assign n1642_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:790:15  */
  assign n1644_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:791:15  */
  assign n1646_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1647_o = {n1646_o, n1644_o, n1642_o, n1640_o};
  /* b20.vhd:787:15  */
  always @*
    case (n1647_o)
      4'b1000: n1648_o = n1258_reg0;
      4'b0100: n1648_o = n1258_reg0;
      4'b0010: n1648_o = n1258_reg0;
      4'b0001: n1648_o = n1638_o;
      default: n1648_o = n1258_reg0;
    endcase
  /* b20.vhd:787:15  */
  always @*
    case (n1647_o)
      4'b1000: n1649_o = n1258_reg1;
      4'b0100: n1649_o = n1258_reg1;
      4'b0010: n1649_o = n1638_o;
      4'b0001: n1649_o = n1258_reg1;
      default: n1649_o = n1258_reg1;
    endcase
  /* b20.vhd:787:15  */
  always @*
    case (n1647_o)
      4'b1000: n1650_o = n1258_reg2;
      4'b0100: n1650_o = n1638_o;
      4'b0010: n1650_o = n1258_reg2;
      4'b0001: n1650_o = n1258_reg2;
      default: n1650_o = n1258_reg2;
    endcase
  /* b20.vhd:787:15  */
  always @*
    case (n1647_o)
      4'b1000: n1651_o = n1638_o;
      4'b0100: n1651_o = n1310_o;
      4'b0010: n1651_o = n1310_o;
      4'b0001: n1651_o = n1310_o;
      default: n1651_o = n1310_o;
    endcase
  /* b20.vhd:774:13  */
  assign n1653_o = n1299_o == 4'b0010;
  /* b20.vhd:796:25  */
  assign n1654_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:796:15  */
  assign n1656_o = n1291_o == 2'b00;
  /* b20.vhd:797:15  */
  assign n1658_o = n1291_o == 2'b01;
  /* b20.vhd:800:39  */
  assign n1659_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:800:39  */
  assign n1660_o = n1659_o - n1258_reg1;
  assign n1661_o = n1660_o[19:0];
  /* b20.vhd:800:15  */
  assign n1664_o = n1291_o == 2'b10;
  /* b20.vhd:803:39  */
  assign n1665_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:803:39  */
  assign n1666_o = n1665_o - n1258_reg2;
  assign n1667_o = n1666_o[19:0];
  /* b20.vhd:803:15  */
  assign n1670_o = n1291_o == 2'b11;
  assign n1671_o = {n1670_o, n1664_o, n1658_o, n1656_o};
  /* b20.vhd:795:15  */
  always @*
    case (n1671_o)
      4'b1000: n1673_o = n1667_o;
      4'b0100: n1673_o = n1661_o;
      4'b0010: n1673_o = n1305_o;
      4'b0001: n1673_o = n2439_q;
      default: n1673_o = 20'bX;
    endcase
  /* b20.vhd:795:15  */
  always @*
    case (n1671_o)
      4'b1000: n1679_o = 1'b1;
      4'b0100: n1679_o = 1'b1;
      4'b0010: n1679_o = 1'b1;
      4'b0001: n1679_o = 1'b0;
      default: n1679_o = 1'bX;
    endcase
  /* b20.vhd:795:15  */
  always @*
    case (n1671_o)
      4'b1000: n1681_o = datai;
      4'b0100: n1681_o = datai;
      4'b0010: n1681_o = datai;
      4'b0001: n1681_o = n1654_o;
      default: n1681_o = 32'bX;
    endcase
  /* b20.vhd:808:15  */
  assign n1683_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:809:15  */
  assign n1685_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:810:15  */
  assign n1687_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:811:15  */
  assign n1689_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1690_o = {n1689_o, n1687_o, n1685_o, n1683_o};
  /* b20.vhd:807:15  */
  always @*
    case (n1690_o)
      4'b1000: n1691_o = n1258_reg0;
      4'b0100: n1691_o = n1258_reg0;
      4'b0010: n1691_o = n1258_reg0;
      4'b0001: n1691_o = n1681_o;
      default: n1691_o = n1258_reg0;
    endcase
  /* b20.vhd:807:15  */
  always @*
    case (n1690_o)
      4'b1000: n1692_o = n1258_reg1;
      4'b0100: n1692_o = n1258_reg1;
      4'b0010: n1692_o = n1681_o;
      4'b0001: n1692_o = n1258_reg1;
      default: n1692_o = n1258_reg1;
    endcase
  /* b20.vhd:807:15  */
  always @*
    case (n1690_o)
      4'b1000: n1693_o = n1258_reg2;
      4'b0100: n1693_o = n1681_o;
      4'b0010: n1693_o = n1258_reg2;
      4'b0001: n1693_o = n1258_reg2;
      default: n1693_o = n1258_reg2;
    endcase
  /* b20.vhd:807:15  */
  always @*
    case (n1690_o)
      4'b1000: n1694_o = n1681_o;
      4'b0100: n1694_o = n1310_o;
      4'b0010: n1694_o = n1310_o;
      4'b0001: n1694_o = n1310_o;
      default: n1694_o = n1310_o;
    endcase
  /* b20.vhd:794:13  */
  assign n1696_o = n1299_o == 4'b0011;
  /* b20.vhd:816:25  */
  assign n1697_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:816:15  */
  assign n1699_o = n1291_o == 2'b00;
  /* b20.vhd:817:15  */
  assign n1701_o = n1291_o == 2'b01;
  /* b20.vhd:820:39  */
  assign n1702_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:820:39  */
  assign n1703_o = n1702_o - n1258_reg1;
  assign n1704_o = n1703_o[19:0];
  /* b20.vhd:820:15  */
  assign n1707_o = n1291_o == 2'b10;
  /* b20.vhd:823:39  */
  assign n1708_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:823:39  */
  assign n1709_o = n1708_o - n1258_reg2;
  assign n1710_o = n1709_o[19:0];
  /* b20.vhd:823:15  */
  assign n1713_o = n1291_o == 2'b11;
  assign n1714_o = {n1713_o, n1707_o, n1701_o, n1699_o};
  /* b20.vhd:815:15  */
  always @*
    case (n1714_o)
      4'b1000: n1716_o = n1710_o;
      4'b0100: n1716_o = n1704_o;
      4'b0010: n1716_o = n1305_o;
      4'b0001: n1716_o = n2439_q;
      default: n1716_o = 20'bX;
    endcase
  /* b20.vhd:815:15  */
  always @*
    case (n1714_o)
      4'b1000: n1722_o = 1'b1;
      4'b0100: n1722_o = 1'b1;
      4'b0010: n1722_o = 1'b1;
      4'b0001: n1722_o = 1'b0;
      default: n1722_o = 1'bX;
    endcase
  /* b20.vhd:815:15  */
  always @*
    case (n1714_o)
      4'b1000: n1724_o = datai;
      4'b0100: n1724_o = datai;
      4'b0010: n1724_o = datai;
      4'b0001: n1724_o = n1697_o;
      default: n1724_o = 32'bX;
    endcase
  /* b20.vhd:828:36  */
  assign n1725_o = n1325_o - n1724_o;
  assign n1726_o = n1725_o[29:0];
  /* b20.vhd:828:41  */
  assign n1727_o = {2'b0, n1726_o};  //  uext
  /* b20.vhd:828:15  */
  assign n1729_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:829:36  */
  assign n1730_o = n1325_o - n1724_o;
  assign n1731_o = n1730_o[29:0];
  /* b20.vhd:829:41  */
  assign n1732_o = {2'b0, n1731_o};  //  uext
  /* b20.vhd:829:15  */
  assign n1734_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:830:36  */
  assign n1735_o = n1325_o - n1724_o;
  assign n1736_o = n1735_o[29:0];
  /* b20.vhd:830:41  */
  assign n1737_o = {2'b0, n1736_o};  //  uext
  /* b20.vhd:830:15  */
  assign n1739_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:831:36  */
  assign n1740_o = n1325_o - n1724_o;
  assign n1741_o = n1740_o[29:0];
  /* b20.vhd:831:41  */
  assign n1742_o = {2'b0, n1741_o};  //  uext
  /* b20.vhd:831:15  */
  assign n1744_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1745_o = {n1744_o, n1739_o, n1734_o, n1729_o};
  /* b20.vhd:827:15  */
  always @*
    case (n1745_o)
      4'b1000: n1746_o = n1258_reg0;
      4'b0100: n1746_o = n1258_reg0;
      4'b0010: n1746_o = n1258_reg0;
      4'b0001: n1746_o = n1727_o;
      default: n1746_o = n1258_reg0;
    endcase
  /* b20.vhd:827:15  */
  always @*
    case (n1745_o)
      4'b1000: n1747_o = n1258_reg1;
      4'b0100: n1747_o = n1258_reg1;
      4'b0010: n1747_o = n1732_o;
      4'b0001: n1747_o = n1258_reg1;
      default: n1747_o = n1258_reg1;
    endcase
  /* b20.vhd:827:15  */
  always @*
    case (n1745_o)
      4'b1000: n1748_o = n1258_reg2;
      4'b0100: n1748_o = n1737_o;
      4'b0010: n1748_o = n1258_reg2;
      4'b0001: n1748_o = n1258_reg2;
      default: n1748_o = n1258_reg2;
    endcase
  /* b20.vhd:827:15  */
  always @*
    case (n1745_o)
      4'b1000: n1749_o = n1742_o;
      4'b0100: n1749_o = n1310_o;
      4'b0010: n1749_o = n1310_o;
      4'b0001: n1749_o = n1310_o;
      default: n1749_o = n1310_o;
    endcase
  /* b20.vhd:814:13  */
  assign n1751_o = n1299_o == 4'b0100;
  /* b20.vhd:836:25  */
  assign n1752_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:836:15  */
  assign n1754_o = n1291_o == 2'b00;
  /* b20.vhd:837:15  */
  assign n1756_o = n1291_o == 2'b01;
  /* b20.vhd:840:39  */
  assign n1757_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:840:39  */
  assign n1758_o = n1757_o - n1258_reg1;
  assign n1759_o = n1758_o[19:0];
  /* b20.vhd:840:15  */
  assign n1762_o = n1291_o == 2'b10;
  /* b20.vhd:843:39  */
  assign n1763_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:843:39  */
  assign n1764_o = n1763_o - n1258_reg2;
  assign n1765_o = n1764_o[19:0];
  /* b20.vhd:843:15  */
  assign n1768_o = n1291_o == 2'b11;
  assign n1769_o = {n1768_o, n1762_o, n1756_o, n1754_o};
  /* b20.vhd:835:15  */
  always @*
    case (n1769_o)
      4'b1000: n1771_o = n1765_o;
      4'b0100: n1771_o = n1759_o;
      4'b0010: n1771_o = n1305_o;
      4'b0001: n1771_o = n2439_q;
      default: n1771_o = 20'bX;
    endcase
  /* b20.vhd:835:15  */
  always @*
    case (n1769_o)
      4'b1000: n1777_o = 1'b1;
      4'b0100: n1777_o = 1'b1;
      4'b0010: n1777_o = 1'b1;
      4'b0001: n1777_o = 1'b0;
      default: n1777_o = 1'bX;
    endcase
  /* b20.vhd:835:15  */
  always @*
    case (n1769_o)
      4'b1000: n1779_o = datai;
      4'b0100: n1779_o = datai;
      4'b0010: n1779_o = datai;
      4'b0001: n1779_o = n1752_o;
      default: n1779_o = 32'bX;
    endcase
  /* b20.vhd:848:36  */
  assign n1780_o = n1325_o - n1779_o;
  assign n1781_o = n1780_o[29:0];
  /* b20.vhd:848:41  */
  assign n1782_o = {2'b0, n1781_o};  //  uext
  /* b20.vhd:848:15  */
  assign n1784_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:849:36  */
  assign n1785_o = n1325_o - n1779_o;
  assign n1786_o = n1785_o[29:0];
  /* b20.vhd:849:41  */
  assign n1787_o = {2'b0, n1786_o};  //  uext
  /* b20.vhd:849:15  */
  assign n1789_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:850:36  */
  assign n1790_o = n1325_o - n1779_o;
  assign n1791_o = n1790_o[29:0];
  /* b20.vhd:850:41  */
  assign n1792_o = {2'b0, n1791_o};  //  uext
  /* b20.vhd:850:15  */
  assign n1794_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:851:36  */
  assign n1795_o = n1325_o - n1779_o;
  assign n1796_o = n1795_o[29:0];
  /* b20.vhd:851:41  */
  assign n1797_o = {2'b0, n1796_o};  //  uext
  /* b20.vhd:851:15  */
  assign n1799_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1800_o = {n1799_o, n1794_o, n1789_o, n1784_o};
  /* b20.vhd:847:15  */
  always @*
    case (n1800_o)
      4'b1000: n1801_o = n1258_reg0;
      4'b0100: n1801_o = n1258_reg0;
      4'b0010: n1801_o = n1258_reg0;
      4'b0001: n1801_o = n1782_o;
      default: n1801_o = n1258_reg0;
    endcase
  /* b20.vhd:847:15  */
  always @*
    case (n1800_o)
      4'b1000: n1802_o = n1258_reg1;
      4'b0100: n1802_o = n1258_reg1;
      4'b0010: n1802_o = n1787_o;
      4'b0001: n1802_o = n1258_reg1;
      default: n1802_o = n1258_reg1;
    endcase
  /* b20.vhd:847:15  */
  always @*
    case (n1800_o)
      4'b1000: n1803_o = n1258_reg2;
      4'b0100: n1803_o = n1792_o;
      4'b0010: n1803_o = n1258_reg2;
      4'b0001: n1803_o = n1258_reg2;
      default: n1803_o = n1258_reg2;
    endcase
  /* b20.vhd:847:15  */
  always @*
    case (n1800_o)
      4'b1000: n1804_o = n1797_o;
      4'b0100: n1804_o = n1310_o;
      4'b0010: n1804_o = n1310_o;
      4'b0001: n1804_o = n1310_o;
      default: n1804_o = n1310_o;
    endcase
  /* b20.vhd:834:13  */
  assign n1806_o = n1299_o == 4'b0101;
  /* b20.vhd:856:25  */
  assign n1807_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:856:15  */
  assign n1809_o = n1291_o == 2'b00;
  /* b20.vhd:857:15  */
  assign n1811_o = n1291_o == 2'b01;
  /* b20.vhd:860:39  */
  assign n1812_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:860:39  */
  assign n1813_o = n1812_o - n1258_reg1;
  assign n1814_o = n1813_o[19:0];
  /* b20.vhd:860:15  */
  assign n1817_o = n1291_o == 2'b10;
  /* b20.vhd:863:39  */
  assign n1818_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:863:39  */
  assign n1819_o = n1818_o - n1258_reg2;
  assign n1820_o = n1819_o[19:0];
  /* b20.vhd:863:15  */
  assign n1823_o = n1291_o == 2'b11;
  assign n1824_o = {n1823_o, n1817_o, n1811_o, n1809_o};
  /* b20.vhd:855:15  */
  always @*
    case (n1824_o)
      4'b1000: n1826_o = n1820_o;
      4'b0100: n1826_o = n1814_o;
      4'b0010: n1826_o = n1305_o;
      4'b0001: n1826_o = n2439_q;
      default: n1826_o = 20'bX;
    endcase
  /* b20.vhd:855:15  */
  always @*
    case (n1824_o)
      4'b1000: n1832_o = 1'b1;
      4'b0100: n1832_o = 1'b1;
      4'b0010: n1832_o = 1'b1;
      4'b0001: n1832_o = 1'b0;
      default: n1832_o = 1'bX;
    endcase
  /* b20.vhd:855:15  */
  always @*
    case (n1824_o)
      4'b1000: n1834_o = datai;
      4'b0100: n1834_o = datai;
      4'b0010: n1834_o = datai;
      4'b0001: n1834_o = n1807_o;
      default: n1834_o = 32'bX;
    endcase
  /* b20.vhd:868:36  */
  assign n1835_o = n1325_o + n1834_o;
  assign n1836_o = n1835_o[29:0];
  /* b20.vhd:868:41  */
  assign n1837_o = {2'b0, n1836_o};  //  uext
  /* b20.vhd:868:15  */
  assign n1839_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:869:36  */
  assign n1840_o = n1325_o + n1834_o;
  assign n1841_o = n1840_o[29:0];
  /* b20.vhd:869:41  */
  assign n1842_o = {2'b0, n1841_o};  //  uext
  /* b20.vhd:869:15  */
  assign n1844_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:870:36  */
  assign n1845_o = n1325_o + n1834_o;
  assign n1846_o = n1845_o[29:0];
  /* b20.vhd:870:41  */
  assign n1847_o = {2'b0, n1846_o};  //  uext
  /* b20.vhd:870:15  */
  assign n1849_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:871:36  */
  assign n1850_o = n1325_o + n1834_o;
  assign n1851_o = n1850_o[29:0];
  /* b20.vhd:871:41  */
  assign n1852_o = {2'b0, n1851_o};  //  uext
  /* b20.vhd:871:15  */
  assign n1854_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1855_o = {n1854_o, n1849_o, n1844_o, n1839_o};
  /* b20.vhd:867:15  */
  always @*
    case (n1855_o)
      4'b1000: n1856_o = n1258_reg0;
      4'b0100: n1856_o = n1258_reg0;
      4'b0010: n1856_o = n1258_reg0;
      4'b0001: n1856_o = n1837_o;
      default: n1856_o = n1258_reg0;
    endcase
  /* b20.vhd:867:15  */
  always @*
    case (n1855_o)
      4'b1000: n1857_o = n1258_reg1;
      4'b0100: n1857_o = n1258_reg1;
      4'b0010: n1857_o = n1842_o;
      4'b0001: n1857_o = n1258_reg1;
      default: n1857_o = n1258_reg1;
    endcase
  /* b20.vhd:867:15  */
  always @*
    case (n1855_o)
      4'b1000: n1858_o = n1258_reg2;
      4'b0100: n1858_o = n1847_o;
      4'b0010: n1858_o = n1258_reg2;
      4'b0001: n1858_o = n1258_reg2;
      default: n1858_o = n1258_reg2;
    endcase
  /* b20.vhd:867:15  */
  always @*
    case (n1855_o)
      4'b1000: n1859_o = n1852_o;
      4'b0100: n1859_o = n1310_o;
      4'b0010: n1859_o = n1310_o;
      4'b0001: n1859_o = n1310_o;
      default: n1859_o = n1310_o;
    endcase
  /* b20.vhd:854:13  */
  assign n1861_o = n1299_o == 4'b0110;
  /* b20.vhd:876:25  */
  assign n1862_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:876:15  */
  assign n1864_o = n1291_o == 2'b00;
  /* b20.vhd:877:15  */
  assign n1866_o = n1291_o == 2'b01;
  /* b20.vhd:880:39  */
  assign n1867_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:880:39  */
  assign n1868_o = n1867_o - n1258_reg1;
  assign n1869_o = n1868_o[19:0];
  /* b20.vhd:880:15  */
  assign n1872_o = n1291_o == 2'b10;
  /* b20.vhd:883:39  */
  assign n1873_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:883:39  */
  assign n1874_o = n1873_o - n1258_reg2;
  assign n1875_o = n1874_o[19:0];
  /* b20.vhd:883:15  */
  assign n1878_o = n1291_o == 2'b11;
  assign n1879_o = {n1878_o, n1872_o, n1866_o, n1864_o};
  /* b20.vhd:875:15  */
  always @*
    case (n1879_o)
      4'b1000: n1881_o = n1875_o;
      4'b0100: n1881_o = n1869_o;
      4'b0010: n1881_o = n1305_o;
      4'b0001: n1881_o = n2439_q;
      default: n1881_o = 20'bX;
    endcase
  /* b20.vhd:875:15  */
  always @*
    case (n1879_o)
      4'b1000: n1887_o = 1'b1;
      4'b0100: n1887_o = 1'b1;
      4'b0010: n1887_o = 1'b1;
      4'b0001: n1887_o = 1'b0;
      default: n1887_o = 1'bX;
    endcase
  /* b20.vhd:875:15  */
  always @*
    case (n1879_o)
      4'b1000: n1889_o = datai;
      4'b0100: n1889_o = datai;
      4'b0010: n1889_o = datai;
      4'b0001: n1889_o = n1862_o;
      default: n1889_o = 32'bX;
    endcase
  /* b20.vhd:888:36  */
  assign n1890_o = n1325_o + n1889_o;
  assign n1891_o = n1890_o[29:0];
  /* b20.vhd:888:41  */
  assign n1892_o = {2'b0, n1891_o};  //  uext
  /* b20.vhd:888:15  */
  assign n1894_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:889:36  */
  assign n1895_o = n1325_o + n1889_o;
  assign n1896_o = n1895_o[29:0];
  /* b20.vhd:889:41  */
  assign n1897_o = {2'b0, n1896_o};  //  uext
  /* b20.vhd:889:15  */
  assign n1899_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:890:36  */
  assign n1900_o = n1325_o + n1889_o;
  assign n1901_o = n1900_o[29:0];
  /* b20.vhd:890:41  */
  assign n1902_o = {2'b0, n1901_o};  //  uext
  /* b20.vhd:890:15  */
  assign n1904_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:891:36  */
  assign n1905_o = n1325_o + n1889_o;
  assign n1906_o = n1905_o[29:0];
  /* b20.vhd:891:41  */
  assign n1907_o = {2'b0, n1906_o};  //  uext
  /* b20.vhd:891:15  */
  assign n1909_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1910_o = {n1909_o, n1904_o, n1899_o, n1894_o};
  /* b20.vhd:887:15  */
  always @*
    case (n1910_o)
      4'b1000: n1911_o = n1258_reg0;
      4'b0100: n1911_o = n1258_reg0;
      4'b0010: n1911_o = n1258_reg0;
      4'b0001: n1911_o = n1892_o;
      default: n1911_o = n1258_reg0;
    endcase
  /* b20.vhd:887:15  */
  always @*
    case (n1910_o)
      4'b1000: n1912_o = n1258_reg1;
      4'b0100: n1912_o = n1258_reg1;
      4'b0010: n1912_o = n1897_o;
      4'b0001: n1912_o = n1258_reg1;
      default: n1912_o = n1258_reg1;
    endcase
  /* b20.vhd:887:15  */
  always @*
    case (n1910_o)
      4'b1000: n1913_o = n1258_reg2;
      4'b0100: n1913_o = n1902_o;
      4'b0010: n1913_o = n1258_reg2;
      4'b0001: n1913_o = n1258_reg2;
      default: n1913_o = n1258_reg2;
    endcase
  /* b20.vhd:887:15  */
  always @*
    case (n1910_o)
      4'b1000: n1914_o = n1907_o;
      4'b0100: n1914_o = n1310_o;
      4'b0010: n1914_o = n1310_o;
      4'b0001: n1914_o = n1310_o;
      default: n1914_o = n1310_o;
    endcase
  /* b20.vhd:874:13  */
  assign n1916_o = n1299_o == 4'b0111;
  /* b20.vhd:896:25  */
  assign n1917_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:896:15  */
  assign n1919_o = n1291_o == 2'b00;
  /* b20.vhd:897:15  */
  assign n1921_o = n1291_o == 2'b01;
  /* b20.vhd:900:39  */
  assign n1922_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:900:39  */
  assign n1923_o = n1922_o - n1258_reg1;
  assign n1924_o = n1923_o[19:0];
  /* b20.vhd:900:15  */
  assign n1927_o = n1291_o == 2'b10;
  /* b20.vhd:903:39  */
  assign n1928_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:903:39  */
  assign n1929_o = n1928_o - n1258_reg2;
  assign n1930_o = n1929_o[19:0];
  /* b20.vhd:903:15  */
  assign n1933_o = n1291_o == 2'b11;
  assign n1934_o = {n1933_o, n1927_o, n1921_o, n1919_o};
  /* b20.vhd:895:15  */
  always @*
    case (n1934_o)
      4'b1000: n1936_o = n1930_o;
      4'b0100: n1936_o = n1924_o;
      4'b0010: n1936_o = n1305_o;
      4'b0001: n1936_o = n2439_q;
      default: n1936_o = 20'bX;
    endcase
  /* b20.vhd:895:15  */
  always @*
    case (n1934_o)
      4'b1000: n1942_o = 1'b1;
      4'b0100: n1942_o = 1'b1;
      4'b0010: n1942_o = 1'b1;
      4'b0001: n1942_o = 1'b0;
      default: n1942_o = 1'bX;
    endcase
  /* b20.vhd:895:15  */
  always @*
    case (n1934_o)
      4'b1000: n1944_o = datai;
      4'b0100: n1944_o = datai;
      4'b0010: n1944_o = datai;
      4'b0001: n1944_o = n1917_o;
      default: n1944_o = 32'bX;
    endcase
  /* b20.vhd:908:36  */
  assign n1945_o = n1325_o - n1944_o;
  assign n1946_o = n1945_o[29:0];
  /* b20.vhd:908:41  */
  assign n1947_o = {2'b0, n1946_o};  //  uext
  /* b20.vhd:908:15  */
  assign n1949_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:909:36  */
  assign n1950_o = n1325_o - n1944_o;
  assign n1951_o = n1950_o[29:0];
  /* b20.vhd:909:41  */
  assign n1952_o = {2'b0, n1951_o};  //  uext
  /* b20.vhd:909:15  */
  assign n1954_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:910:36  */
  assign n1955_o = n1325_o - n1944_o;
  assign n1956_o = n1955_o[29:0];
  /* b20.vhd:910:41  */
  assign n1957_o = {2'b0, n1956_o};  //  uext
  /* b20.vhd:910:15  */
  assign n1959_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:911:36  */
  assign n1960_o = n1325_o - n1944_o;
  assign n1961_o = n1960_o[29:0];
  /* b20.vhd:911:41  */
  assign n1962_o = {2'b0, n1961_o};  //  uext
  /* b20.vhd:911:15  */
  assign n1964_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n1965_o = {n1964_o, n1959_o, n1954_o, n1949_o};
  /* b20.vhd:907:15  */
  always @*
    case (n1965_o)
      4'b1000: n1966_o = n1258_reg0;
      4'b0100: n1966_o = n1258_reg0;
      4'b0010: n1966_o = n1258_reg0;
      4'b0001: n1966_o = n1947_o;
      default: n1966_o = n1258_reg0;
    endcase
  /* b20.vhd:907:15  */
  always @*
    case (n1965_o)
      4'b1000: n1967_o = n1258_reg1;
      4'b0100: n1967_o = n1258_reg1;
      4'b0010: n1967_o = n1952_o;
      4'b0001: n1967_o = n1258_reg1;
      default: n1967_o = n1258_reg1;
    endcase
  /* b20.vhd:907:15  */
  always @*
    case (n1965_o)
      4'b1000: n1968_o = n1258_reg2;
      4'b0100: n1968_o = n1957_o;
      4'b0010: n1968_o = n1258_reg2;
      4'b0001: n1968_o = n1258_reg2;
      default: n1968_o = n1258_reg2;
    endcase
  /* b20.vhd:907:15  */
  always @*
    case (n1965_o)
      4'b1000: n1969_o = n1962_o;
      4'b0100: n1969_o = n1310_o;
      4'b0010: n1969_o = n1310_o;
      4'b0001: n1969_o = n1310_o;
      default: n1969_o = n1310_o;
    endcase
  /* b20.vhd:894:13  */
  assign n1971_o = n1299_o == 4'b1000;
  /* b20.vhd:916:25  */
  assign n1972_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:916:15  */
  assign n1974_o = n1291_o == 2'b00;
  /* b20.vhd:917:15  */
  assign n1976_o = n1291_o == 2'b01;
  /* b20.vhd:920:39  */
  assign n1977_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:920:39  */
  assign n1978_o = n1977_o - n1258_reg1;
  assign n1979_o = n1978_o[19:0];
  /* b20.vhd:920:15  */
  assign n1982_o = n1291_o == 2'b10;
  /* b20.vhd:923:39  */
  assign n1983_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:923:39  */
  assign n1984_o = n1983_o - n1258_reg2;
  assign n1985_o = n1984_o[19:0];
  /* b20.vhd:923:15  */
  assign n1988_o = n1291_o == 2'b11;
  assign n1989_o = {n1988_o, n1982_o, n1976_o, n1974_o};
  /* b20.vhd:915:15  */
  always @*
    case (n1989_o)
      4'b1000: n1991_o = n1985_o;
      4'b0100: n1991_o = n1979_o;
      4'b0010: n1991_o = n1305_o;
      4'b0001: n1991_o = n2439_q;
      default: n1991_o = 20'bX;
    endcase
  /* b20.vhd:915:15  */
  always @*
    case (n1989_o)
      4'b1000: n1997_o = 1'b1;
      4'b0100: n1997_o = 1'b1;
      4'b0010: n1997_o = 1'b1;
      4'b0001: n1997_o = 1'b0;
      default: n1997_o = 1'bX;
    endcase
  /* b20.vhd:915:15  */
  always @*
    case (n1989_o)
      4'b1000: n1999_o = datai;
      4'b0100: n1999_o = datai;
      4'b0010: n1999_o = datai;
      4'b0001: n1999_o = n1972_o;
      default: n1999_o = 32'bX;
    endcase
  /* b20.vhd:928:36  */
  assign n2000_o = n1325_o + n1999_o;
  assign n2001_o = n2000_o[29:0];
  /* b20.vhd:928:41  */
  assign n2002_o = {2'b0, n2001_o};  //  uext
  /* b20.vhd:928:15  */
  assign n2004_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:929:36  */
  assign n2005_o = n1325_o + n1999_o;
  assign n2006_o = n2005_o[29:0];
  /* b20.vhd:929:41  */
  assign n2007_o = {2'b0, n2006_o};  //  uext
  /* b20.vhd:929:15  */
  assign n2009_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:930:36  */
  assign n2010_o = n1325_o + n1999_o;
  assign n2011_o = n2010_o[29:0];
  /* b20.vhd:930:41  */
  assign n2012_o = {2'b0, n2011_o};  //  uext
  /* b20.vhd:930:15  */
  assign n2014_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:931:36  */
  assign n2015_o = n1325_o + n1999_o;
  assign n2016_o = n2015_o[29:0];
  /* b20.vhd:931:41  */
  assign n2017_o = {2'b0, n2016_o};  //  uext
  /* b20.vhd:931:15  */
  assign n2019_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n2020_o = {n2019_o, n2014_o, n2009_o, n2004_o};
  /* b20.vhd:927:15  */
  always @*
    case (n2020_o)
      4'b1000: n2021_o = n1258_reg0;
      4'b0100: n2021_o = n1258_reg0;
      4'b0010: n2021_o = n1258_reg0;
      4'b0001: n2021_o = n2002_o;
      default: n2021_o = n1258_reg0;
    endcase
  /* b20.vhd:927:15  */
  always @*
    case (n2020_o)
      4'b1000: n2022_o = n1258_reg1;
      4'b0100: n2022_o = n1258_reg1;
      4'b0010: n2022_o = n2007_o;
      4'b0001: n2022_o = n1258_reg1;
      default: n2022_o = n1258_reg1;
    endcase
  /* b20.vhd:927:15  */
  always @*
    case (n2020_o)
      4'b1000: n2023_o = n1258_reg2;
      4'b0100: n2023_o = n2012_o;
      4'b0010: n2023_o = n1258_reg2;
      4'b0001: n2023_o = n1258_reg2;
      default: n2023_o = n1258_reg2;
    endcase
  /* b20.vhd:927:15  */
  always @*
    case (n2020_o)
      4'b1000: n2024_o = n2017_o;
      4'b0100: n2024_o = n1310_o;
      4'b0010: n2024_o = n1310_o;
      4'b0001: n2024_o = n1310_o;
      default: n2024_o = n1310_o;
    endcase
  /* b20.vhd:914:13  */
  assign n2026_o = n1299_o == 4'b1001;
  /* b20.vhd:936:25  */
  assign n2027_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:936:15  */
  assign n2029_o = n1291_o == 2'b00;
  /* b20.vhd:937:15  */
  assign n2031_o = n1291_o == 2'b01;
  /* b20.vhd:940:39  */
  assign n2032_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:940:39  */
  assign n2033_o = n2032_o - n1258_reg1;
  assign n2034_o = n2033_o[19:0];
  /* b20.vhd:940:15  */
  assign n2037_o = n1291_o == 2'b10;
  /* b20.vhd:943:39  */
  assign n2038_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:943:39  */
  assign n2039_o = n2038_o - n1258_reg2;
  assign n2040_o = n2039_o[19:0];
  /* b20.vhd:943:15  */
  assign n2043_o = n1291_o == 2'b11;
  assign n2044_o = {n2043_o, n2037_o, n2031_o, n2029_o};
  /* b20.vhd:935:15  */
  always @*
    case (n2044_o)
      4'b1000: n2046_o = n2040_o;
      4'b0100: n2046_o = n2034_o;
      4'b0010: n2046_o = n1305_o;
      4'b0001: n2046_o = n2439_q;
      default: n2046_o = 20'bX;
    endcase
  /* b20.vhd:935:15  */
  always @*
    case (n2044_o)
      4'b1000: n2052_o = 1'b1;
      4'b0100: n2052_o = 1'b1;
      4'b0010: n2052_o = 1'b1;
      4'b0001: n2052_o = 1'b0;
      default: n2052_o = 1'bX;
    endcase
  /* b20.vhd:935:15  */
  always @*
    case (n2044_o)
      4'b1000: n2054_o = datai;
      4'b0100: n2054_o = datai;
      4'b0010: n2054_o = datai;
      4'b0001: n2054_o = n2027_o;
      default: n2054_o = 32'bX;
    endcase
  /* b20.vhd:948:36  */
  assign n2055_o = n1325_o - n2054_o;
  assign n2056_o = n2055_o[29:0];
  /* b20.vhd:948:41  */
  assign n2057_o = {2'b0, n2056_o};  //  uext
  /* b20.vhd:948:15  */
  assign n2059_o = n1529_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:949:36  */
  assign n2060_o = n1325_o - n2054_o;
  assign n2061_o = n2060_o[29:0];
  /* b20.vhd:949:41  */
  assign n2062_o = {2'b0, n2061_o};  //  uext
  /* b20.vhd:949:15  */
  assign n2064_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:950:36  */
  assign n2065_o = n1325_o - n2054_o;
  assign n2066_o = n2065_o[29:0];
  /* b20.vhd:950:41  */
  assign n2067_o = {2'b0, n2066_o};  //  uext
  /* b20.vhd:950:15  */
  assign n2069_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:951:36  */
  assign n2070_o = n1325_o - n2054_o;
  assign n2071_o = n2070_o[29:0];
  /* b20.vhd:951:41  */
  assign n2072_o = {2'b0, n2071_o};  //  uext
  /* b20.vhd:951:15  */
  assign n2074_o = n1529_o == 32'b00000000000000000000000000000011;
  assign n2075_o = {n2074_o, n2069_o, n2064_o, n2059_o};
  /* b20.vhd:947:15  */
  always @*
    case (n2075_o)
      4'b1000: n2076_o = n1258_reg0;
      4'b0100: n2076_o = n1258_reg0;
      4'b0010: n2076_o = n1258_reg0;
      4'b0001: n2076_o = n2057_o;
      default: n2076_o = n1258_reg0;
    endcase
  /* b20.vhd:947:15  */
  always @*
    case (n2075_o)
      4'b1000: n2077_o = n1258_reg1;
      4'b0100: n2077_o = n1258_reg1;
      4'b0010: n2077_o = n2062_o;
      4'b0001: n2077_o = n1258_reg1;
      default: n2077_o = n1258_reg1;
    endcase
  /* b20.vhd:947:15  */
  always @*
    case (n2075_o)
      4'b1000: n2078_o = n1258_reg2;
      4'b0100: n2078_o = n2067_o;
      4'b0010: n2078_o = n1258_reg2;
      4'b0001: n2078_o = n1258_reg2;
      default: n2078_o = n1258_reg2;
    endcase
  /* b20.vhd:947:15  */
  always @*
    case (n2075_o)
      4'b1000: n2079_o = n2072_o;
      4'b0100: n2079_o = n1310_o;
      4'b0010: n2079_o = n1310_o;
      4'b0001: n2079_o = n1310_o;
      default: n2079_o = n1310_o;
    endcase
  /* b20.vhd:934:13  */
  assign n2081_o = n1299_o == 4'b1010;
  /* b20.vhd:956:25  */
  assign n2082_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:956:15  */
  assign n2084_o = n1291_o == 2'b00;
  /* b20.vhd:957:15  */
  assign n2086_o = n1291_o == 2'b01;
  /* b20.vhd:960:39  */
  assign n2087_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:960:39  */
  assign n2088_o = n2087_o - n1258_reg1;
  assign n2089_o = n2088_o[19:0];
  /* b20.vhd:960:15  */
  assign n2092_o = n1291_o == 2'b10;
  /* b20.vhd:963:39  */
  assign n2093_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:963:39  */
  assign n2094_o = n2093_o - n1258_reg2;
  assign n2095_o = n2094_o[19:0];
  /* b20.vhd:963:15  */
  assign n2098_o = n1291_o == 2'b11;
  assign n2099_o = {n2098_o, n2092_o, n2086_o, n2084_o};
  /* b20.vhd:955:15  */
  always @*
    case (n2099_o)
      4'b1000: n2101_o = n2095_o;
      4'b0100: n2101_o = n2089_o;
      4'b0010: n2101_o = n1305_o;
      4'b0001: n2101_o = n2439_q;
      default: n2101_o = 20'bX;
    endcase
  /* b20.vhd:955:15  */
  always @*
    case (n2099_o)
      4'b1000: n2107_o = 1'b1;
      4'b0100: n2107_o = 1'b1;
      4'b0010: n2107_o = 1'b1;
      4'b0001: n2107_o = 1'b0;
      default: n2107_o = 1'bX;
    endcase
  /* b20.vhd:955:15  */
  always @*
    case (n2099_o)
      4'b1000: n2109_o = datai;
      4'b0100: n2109_o = datai;
      4'b0010: n2109_o = datai;
      4'b0001: n2109_o = n2082_o;
      default: n2109_o = 32'bX;
    endcase
  /* b20.vhd:968:36  */
  assign n2110_o = n1325_o + n2109_o;
  assign n2111_o = n2110_o[29:0];
  /* b20.vhd:968:41  */
  assign n2112_o = {2'b0, n2111_o};  //  uext
  /* b20.vhd:968:15  */
  assign n2114_o = n1529_o == 32'b00000000000000000000000000000011;
  /* b20.vhd:969:36  */
  assign n2115_o = n1325_o + n2109_o;
  assign n2116_o = n2115_o[29:0];
  /* b20.vhd:969:41  */
  assign n2117_o = {2'b0, n2116_o};  //  uext
  /* b20.vhd:969:15  */
  assign n2119_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:970:36  */
  assign n2120_o = n1325_o + n2109_o;
  assign n2121_o = n2120_o[29:0];
  /* b20.vhd:970:41  */
  assign n2122_o = {2'b0, n2121_o};  //  uext
  /* b20.vhd:970:15  */
  assign n2124_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:971:36  */
  assign n2125_o = n1325_o + n2109_o;
  assign n2126_o = n2125_o[29:0];
  /* b20.vhd:971:41  */
  assign n2127_o = {2'b0, n2126_o};  //  uext
  /* b20.vhd:971:15  */
  assign n2129_o = n1529_o == 32'b00000000000000000000000000000000;
  assign n2130_o = {n2129_o, n2124_o, n2119_o, n2114_o};
  /* b20.vhd:967:15  */
  always @*
    case (n2130_o)
      4'b1000: n2131_o = n1258_reg0;
      4'b0100: n2131_o = n1258_reg0;
      4'b0010: n2131_o = n1258_reg0;
      4'b0001: n2131_o = n2112_o;
      default: n2131_o = n1258_reg0;
    endcase
  /* b20.vhd:967:15  */
  always @*
    case (n2130_o)
      4'b1000: n2132_o = n1258_reg1;
      4'b0100: n2132_o = n1258_reg1;
      4'b0010: n2132_o = n2117_o;
      4'b0001: n2132_o = n1258_reg1;
      default: n2132_o = n1258_reg1;
    endcase
  /* b20.vhd:967:15  */
  always @*
    case (n2130_o)
      4'b1000: n2133_o = n1258_reg2;
      4'b0100: n2133_o = n2122_o;
      4'b0010: n2133_o = n1258_reg2;
      4'b0001: n2133_o = n1258_reg2;
      default: n2133_o = n1258_reg2;
    endcase
  /* b20.vhd:967:15  */
  always @*
    case (n2130_o)
      4'b1000: n2134_o = n2127_o;
      4'b0100: n2134_o = n1310_o;
      4'b0010: n2134_o = n1310_o;
      4'b0001: n2134_o = n1310_o;
      default: n2134_o = n1310_o;
    endcase
  /* b20.vhd:954:13  */
  assign n2136_o = n1299_o == 4'b1011;
  /* b20.vhd:976:32  */
  assign n2138_o = n1325_o / 32'b00000000000000000000000000000010; // sdiv
  /* b20.vhd:976:15  */
  assign n2140_o = n1291_o == 2'b00;
  /* b20.vhd:977:32  */
  assign n2142_o = n1325_o / 32'b00000000000000000000000000000010; // sdiv
  assign n2143_o = n2142_o[28:0];
  /* b20.vhd:979:26  */
  assign n2144_o = {3'b0, n2143_o};  //  uext
  /* b20.vhd:978:17  */
  assign n2145_o = n1258_b ? n2144_o : n2142_o;
  /* b20.vhd:977:15  */
  assign n2147_o = n1291_o == 2'b11;
  assign n2148_o = n1325_o[28:0];
  /* b20.vhd:981:33  */
  assign n2149_o = {3'b0, n2148_o};  //  uext
  /* b20.vhd:981:44  */
  assign n2151_o = n2149_o * 32'b00000000000000000000000000000010; // smul
  /* b20.vhd:981:15  */
  assign n2153_o = n1291_o == 2'b01;
  assign n2154_o = n1325_o[28:0];
  /* b20.vhd:982:33  */
  assign n2155_o = {3'b0, n2154_o};  //  uext
  /* b20.vhd:982:44  */
  assign n2157_o = n2155_o * 32'b00000000000000000000000000000010; // smul
  /* b20.vhd:983:22  */
  assign n2159_o = $signed(n2157_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:983:17  */
  assign n2162_o = n2159_o ? 1'b1 : 1'b0;
  /* b20.vhd:982:15  */
  assign n2164_o = n1291_o == 2'b10;
  assign n2165_o = {n2164_o, n2153_o, n2147_o, n2140_o};
  /* b20.vhd:975:15  */
  always @*
    case (n2165_o)
      4'b1000: n2166_o = n2162_o;
      4'b0100: n2166_o = n1258_b;
      4'b0010: n2166_o = n1258_b;
      4'b0001: n2166_o = n1258_b;
      default: n2166_o = n1258_b;
    endcase
  /* b20.vhd:975:15  */
  always @*
    case (n2165_o)
      4'b1000: n2167_o = n2157_o;
      4'b0100: n2167_o = n2151_o;
      4'b0010: n2167_o = n2145_o;
      4'b0001: n2167_o = n2138_o;
      default: n2167_o = n1258_t;
    endcase
  /* b20.vhd:991:15  */
  assign n2169_o = n1529_o == 32'b00000000000000000000000000000011;
  /* b20.vhd:992:15  */
  assign n2171_o = n1529_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:993:15  */
  assign n2173_o = n1529_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:994:15  */
  assign n2175_o = n1529_o == 32'b00000000000000000000000000000000;
  assign n2176_o = {n2175_o, n2173_o, n2171_o, n2169_o};
  /* b20.vhd:990:15  */
  always @*
    case (n2176_o)
      4'b1000: n2177_o = n1258_reg0;
      4'b0100: n2177_o = n1258_reg0;
      4'b0010: n2177_o = n1258_reg0;
      4'b0001: n2177_o = n2167_o;
      default: n2177_o = n1258_reg0;
    endcase
  /* b20.vhd:990:15  */
  always @*
    case (n2176_o)
      4'b1000: n2178_o = n1258_reg1;
      4'b0100: n2178_o = n1258_reg1;
      4'b0010: n2178_o = n2167_o;
      4'b0001: n2178_o = n1258_reg1;
      default: n2178_o = n1258_reg1;
    endcase
  /* b20.vhd:990:15  */
  always @*
    case (n2176_o)
      4'b1000: n2179_o = n1258_reg2;
      4'b0100: n2179_o = n2167_o;
      4'b0010: n2179_o = n1258_reg2;
      4'b0001: n2179_o = n1258_reg2;
      default: n2179_o = n1258_reg2;
    endcase
  /* b20.vhd:990:15  */
  always @*
    case (n2176_o)
      4'b1000: n2180_o = n2167_o;
      4'b0100: n2180_o = n1310_o;
      4'b0010: n2180_o = n1310_o;
      4'b0001: n2180_o = n1310_o;
      default: n2180_o = n1310_o;
    endcase
  /* b20.vhd:974:13  */
  assign n2182_o = n1299_o == 4'b1100;
  /* b20.vhd:997:13  */
  assign n2184_o = n1299_o == 4'b1101;
  /* b20.vhd:997:21  */
  assign n2186_o = n1299_o == 4'b1110;
  /* b20.vhd:997:21  */
  assign n2187_o = n2184_o | n2186_o;
  /* b20.vhd:997:26  */
  assign n2189_o = n1299_o == 4'b1111;
  /* b20.vhd:997:26  */
  assign n2190_o = n2187_o | n2189_o;
  assign n2191_o = {n2190_o, n2182_o, n2136_o, n2081_o, n2026_o, n1971_o, n1916_o, n1861_o, n1806_o, n1751_o, n1696_o, n1653_o, n1610_o, n1580_o};
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2193_o = n2439_q;
      14'b01000000000000: n2193_o = n2439_q;
      14'b00100000000000: n2193_o = n2101_o;
      14'b00010000000000: n2193_o = n2046_o;
      14'b00001000000000: n2193_o = n1991_o;
      14'b00000100000000: n2193_o = n1936_o;
      14'b00000010000000: n2193_o = n1881_o;
      14'b00000001000000: n2193_o = n1826_o;
      14'b00000000100000: n2193_o = n1771_o;
      14'b00000000010000: n2193_o = n1716_o;
      14'b00000000001000: n2193_o = n1673_o;
      14'b00000000000100: n2193_o = n1630_o;
      14'b00000000000010: n2193_o = n1600_o;
      14'b00000000000001: n2193_o = n1549_o;
      default: n2193_o = 20'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2196_o = 1'b0;
      14'b01000000000000: n2196_o = 1'b0;
      14'b00100000000000: n2196_o = n2107_o;
      14'b00010000000000: n2196_o = n2052_o;
      14'b00001000000000: n2196_o = n1997_o;
      14'b00000100000000: n2196_o = n1942_o;
      14'b00000010000000: n2196_o = n1887_o;
      14'b00000001000000: n2196_o = n1832_o;
      14'b00000000100000: n2196_o = n1777_o;
      14'b00000000010000: n2196_o = n1722_o;
      14'b00000000001000: n2196_o = n1679_o;
      14'b00000000000100: n2196_o = n1636_o;
      14'b00000000000010: n2196_o = n1606_o;
      14'b00000000000001: n2196_o = n1555_o;
      default: n2196_o = 1'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2198_o = n1258_reg0;
      14'b01000000000000: n2198_o = n2177_o;
      14'b00100000000000: n2198_o = n2131_o;
      14'b00010000000000: n2198_o = n2076_o;
      14'b00001000000000: n2198_o = n2021_o;
      14'b00000100000000: n2198_o = n1966_o;
      14'b00000010000000: n2198_o = n1911_o;
      14'b00000001000000: n2198_o = n1856_o;
      14'b00000000100000: n2198_o = n1801_o;
      14'b00000000010000: n2198_o = n1746_o;
      14'b00000000001000: n2198_o = n1691_o;
      14'b00000000000100: n2198_o = n1648_o;
      14'b00000000000010: n2198_o = n1258_reg0;
      14'b00000000000001: n2198_o = n1575_o;
      default: n2198_o = 32'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2200_o = n1258_reg1;
      14'b01000000000000: n2200_o = n2178_o;
      14'b00100000000000: n2200_o = n2132_o;
      14'b00010000000000: n2200_o = n2077_o;
      14'b00001000000000: n2200_o = n2022_o;
      14'b00000100000000: n2200_o = n1967_o;
      14'b00000010000000: n2200_o = n1912_o;
      14'b00000001000000: n2200_o = n1857_o;
      14'b00000000100000: n2200_o = n1802_o;
      14'b00000000010000: n2200_o = n1747_o;
      14'b00000000001000: n2200_o = n1692_o;
      14'b00000000000100: n2200_o = n1649_o;
      14'b00000000000010: n2200_o = n1258_reg1;
      14'b00000000000001: n2200_o = n1576_o;
      default: n2200_o = 32'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2202_o = n1258_reg2;
      14'b01000000000000: n2202_o = n2179_o;
      14'b00100000000000: n2202_o = n2133_o;
      14'b00010000000000: n2202_o = n2078_o;
      14'b00001000000000: n2202_o = n2023_o;
      14'b00000100000000: n2202_o = n1968_o;
      14'b00000010000000: n2202_o = n1913_o;
      14'b00000001000000: n2202_o = n1858_o;
      14'b00000000100000: n2202_o = n1803_o;
      14'b00000000010000: n2202_o = n1748_o;
      14'b00000000001000: n2202_o = n1693_o;
      14'b00000000000100: n2202_o = n1650_o;
      14'b00000000000010: n2202_o = n1310_o;
      14'b00000000000001: n2202_o = n1577_o;
      default: n2202_o = 32'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2204_o = n1310_o;
      14'b01000000000000: n2204_o = n2180_o;
      14'b00100000000000: n2204_o = n2134_o;
      14'b00010000000000: n2204_o = n2079_o;
      14'b00001000000000: n2204_o = n2024_o;
      14'b00000100000000: n2204_o = n1969_o;
      14'b00000010000000: n2204_o = n1914_o;
      14'b00000001000000: n2204_o = n1859_o;
      14'b00000000100000: n2204_o = n1804_o;
      14'b00000000010000: n2204_o = n1749_o;
      14'b00000000001000: n2204_o = n1694_o;
      14'b00000000000100: n2204_o = n1651_o;
      14'b00000000000010: n2204_o = n1608_o;
      14'b00000000000001: n2204_o = n1578_o;
      default: n2204_o = 32'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2206_o = n1258_b;
      14'b01000000000000: n2206_o = n2166_o;
      14'b00100000000000: n2206_o = n1258_b;
      14'b00010000000000: n2206_o = n1258_b;
      14'b00001000000000: n2206_o = n1258_b;
      14'b00000100000000: n2206_o = n1258_b;
      14'b00000010000000: n2206_o = n1258_b;
      14'b00000001000000: n2206_o = n1258_b;
      14'b00000000100000: n2206_o = n1258_b;
      14'b00000000010000: n2206_o = n1258_b;
      14'b00000000001000: n2206_o = n1258_b;
      14'b00000000000100: n2206_o = n1258_b;
      14'b00000000000010: n2206_o = n1258_b;
      14'b00000000000001: n2206_o = n1258_b;
      default: n2206_o = 1'bX;
    endcase
  /* b20.vhd:737:13  */
  always @*
    case (n2191_o)
      14'b10000000000000: n2211_o = n1258_t;
      14'b01000000000000: n2211_o = n2167_o;
      14'b00100000000000: n2211_o = n1258_t;
      14'b00010000000000: n2211_o = n1258_t;
      14'b00001000000000: n2211_o = n1258_t;
      14'b00000100000000: n2211_o = n1258_t;
      14'b00000010000000: n2211_o = n1258_t;
      14'b00000001000000: n2211_o = n1258_t;
      14'b00000000100000: n2211_o = n1258_t;
      14'b00000000010000: n2211_o = n1258_t;
      14'b00000000001000: n2211_o = n1258_t;
      14'b00000000000100: n2211_o = n1258_t;
      14'b00000000000010: n2211_o = n1258_t;
      14'b00000000000001: n2211_o = 32'b00000000000000000000000000000000;
      default: n2211_o = 32'bX;
    endcase
  /* b20.vhd:999:20  */
  assign n2212_o = {29'b0, n1295_o};  //  uext
  /* b20.vhd:999:20  */
  assign n2214_o = n2212_o == 32'b00000000000000000000000000000111;
  /* b20.vhd:1001:23  */
  assign n2215_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:1001:13  */
  assign n2217_o = n1291_o == 2'b11;
  /* b20.vhd:1002:23  */
  assign n2218_o = {12'b0, n1305_o};  //  uext
  /* b20.vhd:1002:13  */
  assign n2220_o = n1291_o == 2'b10;
  assign n2221_o = n1258_reg1[19:0];
  /* b20.vhd:1003:34  */
  assign n2222_o = {12'b0, n2221_o};  //  uext
  /* b20.vhd:1003:53  */
  assign n2223_o = {12'b0, n1305_o};  //  uext
  assign n2224_o = n2223_o[19:0];
  /* b20.vhd:1003:53  */
  assign n2225_o = {12'b0, n2224_o};  //  uext
  /* b20.vhd:1003:45  */
  assign n2226_o = n2222_o - n2225_o;
  /* b20.vhd:1003:13  */
  assign n2228_o = n1291_o == 2'b00;
  assign n2229_o = n1258_reg2[19:0];
  /* b20.vhd:1004:34  */
  assign n2230_o = {12'b0, n2229_o};  //  uext
  /* b20.vhd:1004:53  */
  assign n2231_o = {12'b0, n1305_o};  //  uext
  assign n2232_o = n2231_o[19:0];
  /* b20.vhd:1004:53  */
  assign n2233_o = {12'b0, n2232_o};  //  uext
  /* b20.vhd:1004:45  */
  assign n2234_o = n2230_o - n2233_o;
  /* b20.vhd:1004:13  */
  assign n2236_o = n1291_o == 2'b01;
  assign n2237_o = {n2236_o, n2228_o, n2220_o, n2217_o};
  /* b20.vhd:1000:13  */
  always @*
    case (n2237_o)
      4'b1000: n2239_o = n2234_o;
      4'b0100: n2239_o = n2226_o;
      4'b0010: n2239_o = n2218_o;
      4'b0001: n2239_o = n2215_o;
      default: n2239_o = 32'bX;
    endcase
  assign n2240_o = n2239_o[19:0];
  /* b20.vhd:999:11  */
  assign n2242_o = n2214_o ? n2240_o : n2439_q;
  /* b20.vhd:999:11  */
  assign n2243_o = n2214_o ? n1325_o : n2440_q;
  /* b20.vhd:999:11  */
  assign n2246_o = n2214_o ? 1'b1 : 1'b0;
  /* b20.vhd:722:13  */
  assign n2248_o = n1496_o ? n2193_o : n2242_o;
  /* b20.vhd:722:13  */
  assign n2249_o = n1496_o ? n2440_q : n2243_o;
  /* b20.vhd:722:13  */
  assign n2251_o = n1496_o ? n2196_o : 1'b0;
  /* b20.vhd:722:13  */
  assign n2253_o = n1496_o ? 1'b0 : n2246_o;
  /* b20.vhd:722:13  */
  assign n2254_o = n1496_o ? n2198_o : n1258_reg0;
  /* b20.vhd:722:13  */
  assign n2255_o = n1496_o ? n2200_o : n1258_reg1;
  /* b20.vhd:722:13  */
  assign n2256_o = n1496_o ? n2202_o : n1258_reg2;
  /* b20.vhd:722:13  */
  assign n2257_o = n1496_o ? n2204_o : n1310_o;
  /* b20.vhd:722:13  */
  assign n2258_o = n1496_o ? n2206_o : n1258_b;
  /* b20.vhd:722:13  */
  assign n2260_o = n1496_o ? n2211_o : n1258_t;
  /* b20.vhd:722:13  */
  assign n2261_o = n1496_o ? n1529_o : n1258_d;
  /* b20.vhd:721:9  */
  assign n2263_o = n1303_o == 1'b0;
  assign n2264_o = {n2263_o, n1492_o};
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2266_o = n2248_o;
      2'b01: n2266_o = n1345_o;
      default: n2266_o = 20'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2268_o = n2249_o;
      2'b01: n2268_o = n2440_q;
      default: n2268_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2270_o = n2251_o;
      2'b01: n2270_o = n1351_o;
      default: n2270_o = 1'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2273_o = n2253_o;
      2'b01: n2273_o = 1'b0;
      default: n2273_o = 1'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2275_o = n2254_o;
      2'b01: n2275_o = n1258_reg0;
      default: n2275_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2277_o = n2255_o;
      2'b01: n2277_o = n1258_reg1;
      default: n2277_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2279_o = n2256_o;
      2'b01: n2279_o = n1258_reg2;
      default: n2279_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2281_o = n2257_o;
      2'b01: n2281_o = n1310_o;
      default: n2281_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2283_o = n2258_o;
      2'b01: n2283_o = n1488_o;
      default: n2283_o = 1'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2289_o = n2260_o;
      2'b01: n2289_o = n1258_t;
      default: n2289_o = 32'bX;
    endcase
  /* b20.vhd:613:9  */
  always @*
    case (n2264_o)
      2'b10: n2291_o = n2261_o;
      2'b01: n2291_o = n1258_d;
      default: n2291_o = 32'bX;
    endcase
  /* b20.vhd:592:7  */
  assign n2293_o = n1258_state == 1'b1;
  assign n2294_o = {n2293_o, n1284_o};
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2296_o = n2266_o;
      2'b01: n2296_o = n1281_o;
      default: n2296_o = 20'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2298_o = n2268_o;
      2'b01: n2298_o = n2440_q;
      default: n2298_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2301_o = n2270_o;
      2'b01: n2301_o = 1'b1;
      default: n2301_o = 1'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2305_o = n2273_o;
      2'b01: n2305_o = 1'b0;
      default: n2305_o = 1'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2308_o = n2275_o;
      2'b01: n2308_o = n1258_reg0;
      default: n2308_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2310_o = n2277_o;
      2'b01: n2310_o = n1258_reg1;
      default: n2310_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2312_o = n2279_o;
      2'b01: n2312_o = n1258_reg2;
      default: n2312_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2314_o = n2281_o;
      2'b01: n2314_o = n1258_reg3;
      default: n2314_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2316_o = n2283_o;
      2'b01: n2316_o = n1258_b;
      default: n2316_o = 1'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2332_o = n1288_o;
      2'b01: n2332_o = datai;
      default: n2332_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2336_o = 1'b0;
      2'b01: n2336_o = 1'b1;
      default: n2336_o = 1'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2342_o = n2289_o;
      2'b01: n2342_o = n1258_t;
      default: n2342_o = 32'bX;
    endcase
  /* b20.vhd:584:7  */
  always @*
    case (n2294_o)
      2'b10: n2344_o = n2291_o;
      2'b01: n2344_o = n1258_d;
      default: n2344_o = 32'bX;
    endcase
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2418_q <= 32'b00000000000000000000000000000000;
    else
      n2418_q <= n2308_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2419_q <= 32'b00000000000000000000000000000000;
    else
      n2419_q <= n2310_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2420_q <= 32'b00000000000000000000000000000000;
    else
      n2420_q <= n2312_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2421_q <= 32'b00000000000000000000000000000000;
    else
      n2421_q <= n2314_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2422_q <= 1'b0;
    else
      n2422_q <= n2316_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2430_q <= 32'b00000000000000000000000000000000;
    else
      n2430_q <= n2332_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2431_q <= 1'b0;
    else
      n2431_q <= n2336_o;
  /* b20.vhd:525:1  */
  assign n2434_o = ~reset;
  /* b20.vhd:581:2  */
  assign n2435_o = n2434_o ? n2342_o : n1258_t;
  /* b20.vhd:581:2  */
  always @(posedge clock)
    n2436_q <= n2435_o;
  initial
    n2436_q = 32'b10000000000000000000000000000000;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2437_q <= 32'b00000000000000000000000000000000;
    else
      n2437_q <= n2344_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2439_q <= 20'b00000000000000000000;
    else
      n2439_q <= n2296_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2440_q <= 32'b00000000000000000000000000000000;
    else
      n2440_q <= n2298_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2441_q <= 1'b0;
    else
      n2441_q <= n2301_o;
  /* b20.vhd:581:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2442_q <= 1'b0;
    else
      n2442_q <= n2305_o;
endmodule

module b14
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n66_reg0;
  reg [31:0] n66_reg1;
  reg [31:0] n66_reg2;
  reg [31:0] n66_reg3;
  reg n66_b;
  reg [31:0] n66_ir;
  reg n66_state;
  reg [31:0] n66_t;
  reg [31:0] n66_d;
  wire [19:0] n89_o;
  wire n92_o;
  wire n94_o;
  wire [31:0] n95_o;
  wire [31:0] n96_o;
  wire [31:0] n98_o;
  wire [1:0] n99_o;
  wire [31:0] n102_o;
  wire [2:0] n103_o;
  wire [31:0] n106_o;
  wire [3:0] n107_o;
  wire [31:0] n110_o;
  wire n111_o;
  wire [19:0] n113_o;
  wire [28:0] n115_o;
  wire [31:0] n116_o;
  wire [31:0] n118_o;
  wire [31:0] n120_o;
  wire [1:0] n121_o;
  wire n124_o;
  wire n126_o;
  wire n128_o;
  wire n130_o;
  wire [3:0] n131_o;
  reg [31:0] n133_o;
  wire [31:0] n134_o;
  wire n136_o;
  wire n138_o;
  wire [31:0] n139_o;
  wire [31:0] n140_o;
  wire [19:0] n141_o;
  wire n144_o;
  wire [31:0] n145_o;
  wire [31:0] n146_o;
  wire [19:0] n147_o;
  wire n150_o;
  wire [3:0] n151_o;
  reg [19:0] n153_o;
  reg n159_o;
  reg [31:0] n161_o;
  wire n162_o;
  wire n165_o;
  wire n167_o;
  wire n168_o;
  wire n169_o;
  wire n172_o;
  wire n174_o;
  wire n175_o;
  wire n178_o;
  wire n180_o;
  wire n181_o;
  wire n182_o;
  wire n185_o;
  wire n187_o;
  wire n188_o;
  wire n189_o;
  wire n192_o;
  wire n194_o;
  wire n195_o;
  wire n198_o;
  wire n200_o;
  wire n202_o;
  wire [31:0] n204_o;
  wire [31:0] n205_o;
  wire n206_o;
  wire n209_o;
  wire n211_o;
  wire n213_o;
  wire [31:0] n215_o;
  wire [31:0] n216_o;
  wire n217_o;
  wire n218_o;
  wire n221_o;
  wire n223_o;
  wire n224_o;
  wire n225_o;
  wire n228_o;
  wire n230_o;
  wire n231_o;
  wire n232_o;
  wire n233_o;
  wire n236_o;
  wire n238_o;
  wire n239_o;
  wire n240_o;
  wire n243_o;
  wire n245_o;
  wire n246_o;
  wire n247_o;
  wire n248_o;
  wire n251_o;
  wire n253_o;
  wire n254_o;
  wire n255_o;
  wire n256_o;
  wire n259_o;
  wire n261_o;
  wire n262_o;
  wire n263_o;
  wire n266_o;
  wire n268_o;
  wire n270_o;
  wire [31:0] n272_o;
  wire [31:0] n273_o;
  wire n274_o;
  wire n275_o;
  wire n278_o;
  wire n280_o;
  wire n282_o;
  wire [31:0] n284_o;
  wire [31:0] n285_o;
  wire n286_o;
  wire n287_o;
  wire n288_o;
  wire n291_o;
  wire n293_o;
  wire [15:0] n294_o;
  reg n296_o;
  wire n300_o;
  wire [31:0] n301_o;
  wire n303_o;
  wire n304_o;
  wire [31:0] n305_o;
  wire n307_o;
  wire n308_o;
  wire [31:0] n310_o;
  wire [31:0] n311_o;
  wire n313_o;
  wire [31:0] n315_o;
  wire [31:0] n316_o;
  wire n318_o;
  wire [31:0] n319_o;
  wire n321_o;
  wire [31:0] n322_o;
  wire n324_o;
  wire [31:0] n325_o;
  wire n327_o;
  wire [31:0] n329_o;
  wire [31:0] n331_o;
  wire [31:0] n333_o;
  wire [31:0] n335_o;
  wire [31:0] n336_o;
  wire [31:0] n337_o;
  wire [31:0] n338_o;
  wire n340_o;
  wire n342_o;
  wire [31:0] n343_o;
  wire [31:0] n344_o;
  wire [19:0] n345_o;
  wire n348_o;
  wire [31:0] n349_o;
  wire [31:0] n350_o;
  wire [19:0] n351_o;
  wire n354_o;
  wire [3:0] n355_o;
  reg [19:0] n357_o;
  reg n363_o;
  reg [31:0] n365_o;
  wire [31:0] n367_o;
  wire n369_o;
  wire [31:0] n371_o;
  wire n373_o;
  wire [31:0] n375_o;
  wire n377_o;
  wire [31:0] n379_o;
  wire n381_o;
  wire [3:0] n382_o;
  reg [31:0] n383_o;
  reg [31:0] n384_o;
  reg [31:0] n385_o;
  reg [31:0] n386_o;
  wire n388_o;
  wire [31:0] n389_o;
  wire n391_o;
  wire n393_o;
  wire [31:0] n394_o;
  wire [31:0] n395_o;
  wire [19:0] n396_o;
  wire n399_o;
  wire [31:0] n400_o;
  wire [31:0] n401_o;
  wire [19:0] n402_o;
  wire n405_o;
  wire [3:0] n406_o;
  reg [19:0] n408_o;
  reg n414_o;
  reg [31:0] n416_o;
  wire n418_o;
  wire [31:0] n419_o;
  wire n421_o;
  wire n423_o;
  wire [31:0] n424_o;
  wire [31:0] n425_o;
  wire [19:0] n426_o;
  wire n429_o;
  wire [31:0] n430_o;
  wire [31:0] n431_o;
  wire [19:0] n432_o;
  wire n435_o;
  wire [3:0] n436_o;
  reg [19:0] n438_o;
  reg n444_o;
  reg [31:0] n446_o;
  wire n448_o;
  wire n450_o;
  wire n452_o;
  wire n454_o;
  wire [3:0] n455_o;
  reg [31:0] n456_o;
  reg [31:0] n457_o;
  reg [31:0] n458_o;
  reg [31:0] n459_o;
  wire n461_o;
  wire [31:0] n462_o;
  wire n464_o;
  wire n466_o;
  wire [31:0] n467_o;
  wire [31:0] n468_o;
  wire [19:0] n469_o;
  wire n472_o;
  wire [31:0] n473_o;
  wire [31:0] n474_o;
  wire [19:0] n475_o;
  wire n478_o;
  wire [3:0] n479_o;
  reg [19:0] n481_o;
  reg n487_o;
  reg [31:0] n489_o;
  wire n491_o;
  wire n493_o;
  wire n495_o;
  wire n497_o;
  wire [3:0] n498_o;
  reg [31:0] n499_o;
  reg [31:0] n500_o;
  reg [31:0] n501_o;
  reg [31:0] n502_o;
  wire n504_o;
  wire [31:0] n505_o;
  wire n507_o;
  wire n509_o;
  wire [31:0] n510_o;
  wire [31:0] n511_o;
  wire [19:0] n512_o;
  wire n515_o;
  wire [31:0] n516_o;
  wire [31:0] n517_o;
  wire [19:0] n518_o;
  wire n521_o;
  wire [3:0] n522_o;
  reg [19:0] n524_o;
  reg n530_o;
  reg [31:0] n532_o;
  wire [31:0] n533_o;
  wire [29:0] n534_o;
  wire [31:0] n535_o;
  wire n537_o;
  wire [31:0] n538_o;
  wire [29:0] n539_o;
  wire [31:0] n540_o;
  wire n542_o;
  wire [31:0] n543_o;
  wire [29:0] n544_o;
  wire [31:0] n545_o;
  wire n547_o;
  wire [31:0] n548_o;
  wire [29:0] n549_o;
  wire [31:0] n550_o;
  wire n552_o;
  wire [3:0] n553_o;
  reg [31:0] n554_o;
  reg [31:0] n555_o;
  reg [31:0] n556_o;
  reg [31:0] n557_o;
  wire n559_o;
  wire [31:0] n560_o;
  wire n562_o;
  wire n564_o;
  wire [31:0] n565_o;
  wire [31:0] n566_o;
  wire [19:0] n567_o;
  wire n570_o;
  wire [31:0] n571_o;
  wire [31:0] n572_o;
  wire [19:0] n573_o;
  wire n576_o;
  wire [3:0] n577_o;
  reg [19:0] n579_o;
  reg n585_o;
  reg [31:0] n587_o;
  wire [31:0] n588_o;
  wire [29:0] n589_o;
  wire [31:0] n590_o;
  wire n592_o;
  wire [31:0] n593_o;
  wire [29:0] n594_o;
  wire [31:0] n595_o;
  wire n597_o;
  wire [31:0] n598_o;
  wire [29:0] n599_o;
  wire [31:0] n600_o;
  wire n602_o;
  wire [31:0] n603_o;
  wire [29:0] n604_o;
  wire [31:0] n605_o;
  wire n607_o;
  wire [3:0] n608_o;
  reg [31:0] n609_o;
  reg [31:0] n610_o;
  reg [31:0] n611_o;
  reg [31:0] n612_o;
  wire n614_o;
  wire [31:0] n615_o;
  wire n617_o;
  wire n619_o;
  wire [31:0] n620_o;
  wire [31:0] n621_o;
  wire [19:0] n622_o;
  wire n625_o;
  wire [31:0] n626_o;
  wire [31:0] n627_o;
  wire [19:0] n628_o;
  wire n631_o;
  wire [3:0] n632_o;
  reg [19:0] n634_o;
  reg n640_o;
  reg [31:0] n642_o;
  wire [31:0] n643_o;
  wire [29:0] n644_o;
  wire [31:0] n645_o;
  wire n647_o;
  wire [31:0] n648_o;
  wire [29:0] n649_o;
  wire [31:0] n650_o;
  wire n652_o;
  wire [31:0] n653_o;
  wire [29:0] n654_o;
  wire [31:0] n655_o;
  wire n657_o;
  wire [31:0] n658_o;
  wire [29:0] n659_o;
  wire [31:0] n660_o;
  wire n662_o;
  wire [3:0] n663_o;
  reg [31:0] n664_o;
  reg [31:0] n665_o;
  reg [31:0] n666_o;
  reg [31:0] n667_o;
  wire n669_o;
  wire [31:0] n670_o;
  wire n672_o;
  wire n674_o;
  wire [31:0] n675_o;
  wire [31:0] n676_o;
  wire [19:0] n677_o;
  wire n680_o;
  wire [31:0] n681_o;
  wire [31:0] n682_o;
  wire [19:0] n683_o;
  wire n686_o;
  wire [3:0] n687_o;
  reg [19:0] n689_o;
  reg n695_o;
  reg [31:0] n697_o;
  wire [31:0] n698_o;
  wire [29:0] n699_o;
  wire [31:0] n700_o;
  wire n702_o;
  wire [31:0] n703_o;
  wire [29:0] n704_o;
  wire [31:0] n705_o;
  wire n707_o;
  wire [31:0] n708_o;
  wire [29:0] n709_o;
  wire [31:0] n710_o;
  wire n712_o;
  wire [31:0] n713_o;
  wire [29:0] n714_o;
  wire [31:0] n715_o;
  wire n717_o;
  wire [3:0] n718_o;
  reg [31:0] n719_o;
  reg [31:0] n720_o;
  reg [31:0] n721_o;
  reg [31:0] n722_o;
  wire n724_o;
  wire [31:0] n725_o;
  wire n727_o;
  wire n729_o;
  wire [31:0] n730_o;
  wire [31:0] n731_o;
  wire [19:0] n732_o;
  wire n735_o;
  wire [31:0] n736_o;
  wire [31:0] n737_o;
  wire [19:0] n738_o;
  wire n741_o;
  wire [3:0] n742_o;
  reg [19:0] n744_o;
  reg n750_o;
  reg [31:0] n752_o;
  wire [31:0] n753_o;
  wire [29:0] n754_o;
  wire [31:0] n755_o;
  wire n757_o;
  wire [31:0] n758_o;
  wire [29:0] n759_o;
  wire [31:0] n760_o;
  wire n762_o;
  wire [31:0] n763_o;
  wire [29:0] n764_o;
  wire [31:0] n765_o;
  wire n767_o;
  wire [31:0] n768_o;
  wire [29:0] n769_o;
  wire [31:0] n770_o;
  wire n772_o;
  wire [3:0] n773_o;
  reg [31:0] n774_o;
  reg [31:0] n775_o;
  reg [31:0] n776_o;
  reg [31:0] n777_o;
  wire n779_o;
  wire [31:0] n780_o;
  wire n782_o;
  wire n784_o;
  wire [31:0] n785_o;
  wire [31:0] n786_o;
  wire [19:0] n787_o;
  wire n790_o;
  wire [31:0] n791_o;
  wire [31:0] n792_o;
  wire [19:0] n793_o;
  wire n796_o;
  wire [3:0] n797_o;
  reg [19:0] n799_o;
  reg n805_o;
  reg [31:0] n807_o;
  wire [31:0] n808_o;
  wire [29:0] n809_o;
  wire [31:0] n810_o;
  wire n812_o;
  wire [31:0] n813_o;
  wire [29:0] n814_o;
  wire [31:0] n815_o;
  wire n817_o;
  wire [31:0] n818_o;
  wire [29:0] n819_o;
  wire [31:0] n820_o;
  wire n822_o;
  wire [31:0] n823_o;
  wire [29:0] n824_o;
  wire [31:0] n825_o;
  wire n827_o;
  wire [3:0] n828_o;
  reg [31:0] n829_o;
  reg [31:0] n830_o;
  reg [31:0] n831_o;
  reg [31:0] n832_o;
  wire n834_o;
  wire [31:0] n835_o;
  wire n837_o;
  wire n839_o;
  wire [31:0] n840_o;
  wire [31:0] n841_o;
  wire [19:0] n842_o;
  wire n845_o;
  wire [31:0] n846_o;
  wire [31:0] n847_o;
  wire [19:0] n848_o;
  wire n851_o;
  wire [3:0] n852_o;
  reg [19:0] n854_o;
  reg n860_o;
  reg [31:0] n862_o;
  wire [31:0] n863_o;
  wire [29:0] n864_o;
  wire [31:0] n865_o;
  wire n867_o;
  wire [31:0] n868_o;
  wire [29:0] n869_o;
  wire [31:0] n870_o;
  wire n872_o;
  wire [31:0] n873_o;
  wire [29:0] n874_o;
  wire [31:0] n875_o;
  wire n877_o;
  wire [31:0] n878_o;
  wire [29:0] n879_o;
  wire [31:0] n880_o;
  wire n882_o;
  wire [3:0] n883_o;
  reg [31:0] n884_o;
  reg [31:0] n885_o;
  reg [31:0] n886_o;
  reg [31:0] n887_o;
  wire n889_o;
  wire [31:0] n890_o;
  wire n892_o;
  wire n894_o;
  wire [31:0] n895_o;
  wire [31:0] n896_o;
  wire [19:0] n897_o;
  wire n900_o;
  wire [31:0] n901_o;
  wire [31:0] n902_o;
  wire [19:0] n903_o;
  wire n906_o;
  wire [3:0] n907_o;
  reg [19:0] n909_o;
  reg n915_o;
  reg [31:0] n917_o;
  wire [31:0] n918_o;
  wire [29:0] n919_o;
  wire [31:0] n920_o;
  wire n922_o;
  wire [31:0] n923_o;
  wire [29:0] n924_o;
  wire [31:0] n925_o;
  wire n927_o;
  wire [31:0] n928_o;
  wire [29:0] n929_o;
  wire [31:0] n930_o;
  wire n932_o;
  wire [31:0] n933_o;
  wire [29:0] n934_o;
  wire [31:0] n935_o;
  wire n937_o;
  wire [3:0] n938_o;
  reg [31:0] n939_o;
  reg [31:0] n940_o;
  reg [31:0] n941_o;
  reg [31:0] n942_o;
  wire n944_o;
  wire [31:0] n946_o;
  wire n948_o;
  wire [31:0] n950_o;
  wire [28:0] n951_o;
  wire [31:0] n952_o;
  wire [31:0] n953_o;
  wire n955_o;
  wire [28:0] n956_o;
  wire [31:0] n957_o;
  wire [31:0] n959_o;
  wire n961_o;
  wire [28:0] n962_o;
  wire [31:0] n963_o;
  wire [31:0] n965_o;
  wire n967_o;
  wire n970_o;
  wire n972_o;
  wire [3:0] n973_o;
  reg n974_o;
  reg [31:0] n975_o;
  wire n977_o;
  wire n979_o;
  wire n981_o;
  wire n983_o;
  wire [3:0] n984_o;
  reg [31:0] n985_o;
  reg [31:0] n986_o;
  reg [31:0] n987_o;
  reg [31:0] n988_o;
  wire n990_o;
  wire n992_o;
  wire n994_o;
  wire n995_o;
  wire n997_o;
  wire n998_o;
  wire [13:0] n999_o;
  reg [19:0] n1001_o;
  reg n1004_o;
  reg [31:0] n1006_o;
  reg [31:0] n1008_o;
  reg [31:0] n1010_o;
  reg [31:0] n1012_o;
  reg n1014_o;
  reg [31:0] n1019_o;
  wire [31:0] n1020_o;
  wire n1022_o;
  wire [31:0] n1023_o;
  wire n1025_o;
  wire [31:0] n1026_o;
  wire n1028_o;
  wire [19:0] n1029_o;
  wire [31:0] n1030_o;
  wire [31:0] n1031_o;
  wire [19:0] n1032_o;
  wire [31:0] n1033_o;
  wire [31:0] n1034_o;
  wire n1036_o;
  wire [19:0] n1037_o;
  wire [31:0] n1038_o;
  wire [31:0] n1039_o;
  wire [19:0] n1040_o;
  wire [31:0] n1041_o;
  wire [31:0] n1042_o;
  wire n1044_o;
  wire [3:0] n1045_o;
  reg [31:0] n1047_o;
  wire n1048_o;
  wire [31:0] n1049_o;
  wire [31:0] n1051_o;
  wire [19:0] n1052_o;
  wire [19:0] n1053_o;
  wire [31:0] n1054_o;
  wire n1057_o;
  wire [19:0] n1059_o;
  wire [31:0] n1060_o;
  wire n1062_o;
  wire n1064_o;
  wire [31:0] n1065_o;
  wire [31:0] n1066_o;
  wire [31:0] n1067_o;
  wire [31:0] n1068_o;
  wire n1069_o;
  wire [31:0] n1071_o;
  wire [31:0] n1072_o;
  wire n1074_o;
  wire [1:0] n1075_o;
  reg [19:0] n1077_o;
  reg [31:0] n1079_o;
  reg n1081_o;
  reg n1084_o;
  reg [31:0] n1086_o;
  reg [31:0] n1088_o;
  reg [31:0] n1090_o;
  reg [31:0] n1092_o;
  reg n1094_o;
  reg [31:0] n1100_o;
  reg [31:0] n1102_o;
  wire n1104_o;
  wire [1:0] n1105_o;
  reg [19:0] n1107_o;
  reg [31:0] n1109_o;
  reg n1112_o;
  reg n1116_o;
  reg [31:0] n1119_o;
  reg [31:0] n1121_o;
  reg [31:0] n1123_o;
  reg [31:0] n1125_o;
  reg n1127_o;
  reg [31:0] n1143_o;
  reg n1147_o;
  reg [31:0] n1153_o;
  reg [31:0] n1155_o;
  reg [31:0] n1229_q;
  reg [31:0] n1230_q;
  reg [31:0] n1231_q;
  reg [31:0] n1232_q;
  reg n1233_q;
  reg [31:0] n1241_q;
  reg n1242_q;
  wire n1245_o;
  wire [31:0] n1246_o;
  reg [31:0] n1247_q;
  reg [31:0] n1248_q;
  reg [19:0] n1250_q;
  reg [31:0] n1251_q;
  reg n1252_q;
  reg n1253_q;
  assign addr = n1250_q;
  assign datao = n1251_q;
  assign rd = n1252_q;
  assign wr = n1253_q;
  /* b20.vhd:17:10  */
  always @*
    n66_reg0 = n1229_q; // (isignal)
  initial
    n66_reg0 = 32'b10000000000000000000000000000000;
  /* b20.vhd:18:10  */
  always @*
    n66_reg1 = n1230_q; // (isignal)
  initial
    n66_reg1 = 32'b10000000000000000000000000000000;
  /* b20.vhd:19:10  */
  always @*
    n66_reg2 = n1231_q; // (isignal)
  initial
    n66_reg2 = 32'b10000000000000000000000000000000;
  /* b20.vhd:20:10  */
  always @*
    n66_reg3 = n1232_q; // (isignal)
  initial
    n66_reg3 = 32'b10000000000000000000000000000000;
  /* b20.vhd:22:10  */
  always @*
    n66_b = n1233_q; // (isignal)
  initial
    n66_b = 1'b0;
  /* b20.vhd:33:10  */
  always @*
    n66_ir = n1241_q; // (isignal)
  initial
    n66_ir = 32'b10000000000000000000000000000000;
  /* b20.vhd:35:10  */
  always @*
    n66_state = n1242_q; // (isignal)
  initial
    n66_state = 1'b1;
  /* b20.vhd:37:14  */
  always @*
    n66_t = n1247_q; // (isignal)
  initial
    n66_t = 32'b10000000000000000000000000000000;
  /* b20.vhd:38:10  */
  always @*
    n66_d = n1248_q; // (isignal)
  initial
    n66_d = 32'b10000000000000000000000000000000;
  assign n89_o = n66_reg3[19:0];
  /* b20.vhd:75:7  */
  assign n92_o = n66_state == 1'b0;
  /* b20.vhd:83:14  */
  assign n94_o = $signed(n66_ir) < $signed(32'b00000000000000000000000000000000);
  /* b20.vhd:84:17  */
  assign n95_o = -n66_ir;
  /* b20.vhd:83:9  */
  assign n96_o = n94_o ? n95_o : n66_ir;
  /* b20.vhd:86:19  */
  assign n98_o = n96_o / 32'b00001000000000000000000000000000; // sdiv
  assign n99_o = n98_o[1:0];
  /* b20.vhd:88:19  */
  assign n102_o = n96_o / 32'b00000001000000000000000000000000; // sdiv
  assign n103_o = n102_o[2:0];
  /* b20.vhd:90:19  */
  assign n106_o = n96_o / 32'b00000000000010000000000000000000; // sdiv
  assign n107_o = n106_o[3:0];
  /* b20.vhd:92:19  */
  assign n110_o = n96_o / 32'b00000000100000000000000000000000; // sdiv
  assign n111_o = n110_o[0];
  assign n113_o = n96_o[19:0];
  assign n115_o = n66_reg3[28:0];
  /* b20.vhd:95:24  */
  assign n116_o = {3'b0, n115_o};  //  uext
  /* b20.vhd:95:34  */
  assign n118_o = n116_o + 32'b00000000000000000000000000001000;
  /* b20.vhd:96:17  */
  assign n120_o = n96_o / 32'b00100000000000000000000000000000; // sdiv
  assign n121_o = n120_o[1:0];
  /* b20.vhd:98:9  */
  assign n124_o = n121_o == 2'b00;
  /* b20.vhd:99:9  */
  assign n126_o = n121_o == 2'b01;
  /* b20.vhd:100:9  */
  assign n128_o = n121_o == 2'b10;
  /* b20.vhd:101:9  */
  assign n130_o = n121_o == 2'b11;
  assign n131_o = {n130_o, n128_o, n126_o, n124_o};
  /* b20.vhd:97:9  */
  always @*
    case (n131_o)
      4'b1000: n133_o = n118_o;
      4'b0100: n133_o = n66_reg2;
      4'b0010: n133_o = n66_reg1;
      4'b0001: n133_o = n66_reg0;
      default: n133_o = 32'bX;
    endcase
  /* b20.vhd:106:21  */
  assign n134_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:106:11  */
  assign n136_o = n99_o == 2'b00;
  /* b20.vhd:107:11  */
  assign n138_o = n99_o == 2'b01;
  /* b20.vhd:110:35  */
  assign n139_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:110:35  */
  assign n140_o = n139_o + n66_reg1;
  assign n141_o = n140_o[19:0];
  /* b20.vhd:110:11  */
  assign n144_o = n99_o == 2'b10;
  /* b20.vhd:113:35  */
  assign n145_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:113:35  */
  assign n146_o = n145_o + n66_reg2;
  assign n147_o = n146_o[19:0];
  /* b20.vhd:113:11  */
  assign n150_o = n99_o == 2'b11;
  assign n151_o = {n150_o, n144_o, n138_o, n136_o};
  /* b20.vhd:105:11  */
  always @*
    case (n151_o)
      4'b1000: n153_o = n147_o;
      4'b0100: n153_o = n141_o;
      4'b0010: n153_o = n113_o;
      4'b0001: n153_o = n1250_q;
      default: n153_o = 20'bX;
    endcase
  /* b20.vhd:105:11  */
  always @*
    case (n151_o)
      4'b1000: n159_o = 1'b1;
      4'b0100: n159_o = 1'b1;
      4'b0010: n159_o = 1'b1;
      4'b0001: n159_o = 1'b0;
      default: n159_o = 1'bX;
    endcase
  /* b20.vhd:105:11  */
  always @*
    case (n151_o)
      4'b1000: n161_o = datai;
      4'b0100: n161_o = datai;
      4'b0010: n161_o = datai;
      4'b0001: n161_o = n134_o;
      default: n161_o = 32'bX;
    endcase
  /* b20.vhd:118:26  */
  assign n162_o = $signed(n133_o) < $signed(n161_o);
  /* b20.vhd:118:21  */
  assign n165_o = n162_o ? 1'b1 : 1'b0;
  /* b20.vhd:118:11  */
  assign n167_o = n107_o == 4'b0000;
  /* b20.vhd:123:30  */
  assign n168_o = $signed(n133_o) < $signed(n161_o);
  /* b20.vhd:123:24  */
  assign n169_o = ~n168_o;
  /* b20.vhd:123:21  */
  assign n172_o = n169_o ? 1'b1 : 1'b0;
  /* b20.vhd:123:11  */
  assign n174_o = n107_o == 4'b0001;
  /* b20.vhd:128:26  */
  assign n175_o = n133_o == n161_o;
  /* b20.vhd:128:21  */
  assign n178_o = n175_o ? 1'b1 : 1'b0;
  /* b20.vhd:128:11  */
  assign n180_o = n107_o == 4'b0010;
  /* b20.vhd:133:30  */
  assign n181_o = n133_o == n161_o;
  /* b20.vhd:133:24  */
  assign n182_o = ~n181_o;
  /* b20.vhd:133:21  */
  assign n185_o = n182_o ? 1'b1 : 1'b0;
  /* b20.vhd:133:11  */
  assign n187_o = n107_o == 4'b0011;
  /* b20.vhd:138:30  */
  assign n188_o = $signed(n133_o) > $signed(n161_o);
  /* b20.vhd:138:24  */
  assign n189_o = ~n188_o;
  /* b20.vhd:138:21  */
  assign n192_o = n189_o ? 1'b1 : 1'b0;
  /* b20.vhd:138:11  */
  assign n194_o = n107_o == 4'b0100;
  /* b20.vhd:143:26  */
  assign n195_o = $signed(n133_o) > $signed(n161_o);
  /* b20.vhd:143:21  */
  assign n198_o = n195_o ? 1'b1 : 1'b0;
  /* b20.vhd:143:11  */
  assign n200_o = n107_o == 4'b0101;
  /* b20.vhd:148:26  */
  assign n202_o = $signed(n133_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:149:27  */
  assign n204_o = n133_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:148:21  */
  assign n205_o = n202_o ? n204_o : n133_o;
  /* b20.vhd:151:24  */
  assign n206_o = $signed(n205_o) < $signed(n161_o);
  /* b20.vhd:151:19  */
  assign n209_o = n206_o ? 1'b1 : 1'b0;
  /* b20.vhd:148:11  */
  assign n211_o = n107_o == 4'b0110;
  /* b20.vhd:156:26  */
  assign n213_o = $signed(n133_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:157:27  */
  assign n215_o = n133_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:156:21  */
  assign n216_o = n213_o ? n215_o : n133_o;
  /* b20.vhd:159:28  */
  assign n217_o = $signed(n216_o) < $signed(n161_o);
  /* b20.vhd:159:22  */
  assign n218_o = ~n217_o;
  /* b20.vhd:159:19  */
  assign n221_o = n218_o ? 1'b1 : 1'b0;
  /* b20.vhd:156:11  */
  assign n223_o = n107_o == 4'b0111;
  /* b20.vhd:164:27  */
  assign n224_o = $signed(n133_o) < $signed(n161_o);
  /* b20.vhd:164:32  */
  assign n225_o = n224_o | n66_b;
  /* b20.vhd:164:21  */
  assign n228_o = n225_o ? 1'b1 : 1'b0;
  /* b20.vhd:164:11  */
  assign n230_o = n107_o == 4'b1000;
  /* b20.vhd:169:30  */
  assign n231_o = $signed(n133_o) < $signed(n161_o);
  /* b20.vhd:169:24  */
  assign n232_o = ~n231_o;
  /* b20.vhd:169:35  */
  assign n233_o = n232_o | n66_b;
  /* b20.vhd:169:21  */
  assign n236_o = n233_o ? 1'b1 : 1'b0;
  /* b20.vhd:169:11  */
  assign n238_o = n107_o == 4'b1001;
  /* b20.vhd:174:28  */
  assign n239_o = n133_o == n161_o;
  /* b20.vhd:174:33  */
  assign n240_o = n239_o | n66_b;
  /* b20.vhd:174:22  */
  assign n243_o = n240_o ? 1'b1 : 1'b0;
  /* b20.vhd:174:11  */
  assign n245_o = n107_o == 4'b1010;
  /* b20.vhd:179:31  */
  assign n246_o = n133_o == n161_o;
  /* b20.vhd:179:25  */
  assign n247_o = ~n246_o;
  /* b20.vhd:179:36  */
  assign n248_o = n247_o | n66_b;
  /* b20.vhd:179:22  */
  assign n251_o = n248_o ? 1'b1 : 1'b0;
  /* b20.vhd:179:11  */
  assign n253_o = n107_o == 4'b1011;
  /* b20.vhd:184:31  */
  assign n254_o = $signed(n133_o) > $signed(n161_o);
  /* b20.vhd:184:25  */
  assign n255_o = ~n254_o;
  /* b20.vhd:184:36  */
  assign n256_o = n255_o | n66_b;
  /* b20.vhd:184:22  */
  assign n259_o = n256_o ? 1'b1 : 1'b0;
  /* b20.vhd:184:11  */
  assign n261_o = n107_o == 4'b1100;
  /* b20.vhd:189:28  */
  assign n262_o = $signed(n133_o) > $signed(n161_o);
  /* b20.vhd:189:33  */
  assign n263_o = n262_o | n66_b;
  /* b20.vhd:189:22  */
  assign n266_o = n263_o ? 1'b1 : 1'b0;
  /* b20.vhd:189:11  */
  assign n268_o = n107_o == 4'b1101;
  /* b20.vhd:194:27  */
  assign n270_o = $signed(n133_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:195:27  */
  assign n272_o = n133_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:194:22  */
  assign n273_o = n270_o ? n272_o : n133_o;
  /* b20.vhd:197:26  */
  assign n274_o = $signed(n273_o) < $signed(n161_o);
  /* b20.vhd:197:31  */
  assign n275_o = n274_o | n66_b;
  /* b20.vhd:197:20  */
  assign n278_o = n275_o ? 1'b1 : 1'b0;
  /* b20.vhd:194:11  */
  assign n280_o = n107_o == 4'b1110;
  /* b20.vhd:202:27  */
  assign n282_o = $signed(n133_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:203:27  */
  assign n284_o = n133_o - 32'b01000000000000000000000000000000;
  /* b20.vhd:202:22  */
  assign n285_o = n282_o ? n284_o : n133_o;
  /* b20.vhd:205:29  */
  assign n286_o = $signed(n285_o) < $signed(n161_o);
  /* b20.vhd:205:23  */
  assign n287_o = ~n286_o;
  /* b20.vhd:205:34  */
  assign n288_o = n287_o | n66_b;
  /* b20.vhd:205:20  */
  assign n291_o = n288_o ? 1'b1 : 1'b0;
  /* b20.vhd:202:11  */
  assign n293_o = n107_o == 4'b1111;
  assign n294_o = {n293_o, n280_o, n268_o, n261_o, n253_o, n245_o, n238_o, n230_o, n223_o, n211_o, n200_o, n194_o, n187_o, n180_o, n174_o, n167_o};
  /* b20.vhd:117:11  */
  always @*
    case (n294_o)
      16'b1000000000000000: n296_o = n291_o;
      16'b0100000000000000: n296_o = n278_o;
      16'b0010000000000000: n296_o = n266_o;
      16'b0001000000000000: n296_o = n259_o;
      16'b0000100000000000: n296_o = n251_o;
      16'b0000010000000000: n296_o = n243_o;
      16'b0000001000000000: n296_o = n236_o;
      16'b0000000100000000: n296_o = n228_o;
      16'b0000000010000000: n296_o = n221_o;
      16'b0000000001000000: n296_o = n209_o;
      16'b0000000000100000: n296_o = n198_o;
      16'b0000000000010000: n296_o = n192_o;
      16'b0000000000001000: n296_o = n185_o;
      16'b0000000000000100: n296_o = n178_o;
      16'b0000000000000010: n296_o = n172_o;
      16'b0000000000000001: n296_o = n165_o;
      default: n296_o = 1'bX;
    endcase
  /* b20.vhd:104:9  */
  assign n300_o = n111_o == 1'b1;
  /* b20.vhd:212:23  */
  assign n301_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:212:23  */
  assign n303_o = n301_o == 32'b00000000000000000000000000000111;
  /* b20.vhd:212:16  */
  assign n304_o = ~n303_o;
  /* b20.vhd:213:23  */
  assign n305_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:213:23  */
  assign n307_o = n305_o == 32'b00000000000000000000000000000101;
  /* b20.vhd:214:22  */
  assign n308_o = ~n66_b;
  /* b20.vhd:214:19  */
  assign n310_o = n308_o ? 32'b00000000000000000000000000000011 : n66_d;
  /* b20.vhd:217:26  */
  assign n311_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:217:26  */
  assign n313_o = n311_o == 32'b00000000000000000000000000000100;
  /* b20.vhd:218:19  */
  assign n315_o = n66_b ? 32'b00000000000000000000000000000011 : n66_d;
  /* b20.vhd:221:26  */
  assign n316_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:221:26  */
  assign n318_o = n316_o == 32'b00000000000000000000000000000011;
  /* b20.vhd:223:26  */
  assign n319_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:223:26  */
  assign n321_o = n319_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:224:26  */
  assign n322_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:224:26  */
  assign n324_o = n322_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:225:26  */
  assign n325_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:225:26  */
  assign n327_o = n325_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:225:17  */
  assign n329_o = n327_o ? 32'b00000000000000000000000000000000 : n66_d;
  /* b20.vhd:224:17  */
  assign n331_o = n324_o ? 32'b00000000000000000000000000000001 : n329_o;
  /* b20.vhd:223:17  */
  assign n333_o = n321_o ? 32'b00000000000000000000000000000010 : n331_o;
  /* b20.vhd:221:17  */
  assign n335_o = n318_o ? 32'b00000000000000000000000000000011 : n333_o;
  /* b20.vhd:217:17  */
  assign n336_o = n313_o ? n315_o : n335_o;
  /* b20.vhd:213:17  */
  assign n337_o = n307_o ? n310_o : n336_o;
  /* b20.vhd:230:25  */
  assign n338_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:230:15  */
  assign n340_o = n99_o == 2'b00;
  /* b20.vhd:231:15  */
  assign n342_o = n99_o == 2'b01;
  /* b20.vhd:234:39  */
  assign n343_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:234:39  */
  assign n344_o = n343_o + n66_reg1;
  assign n345_o = n344_o[19:0];
  /* b20.vhd:234:15  */
  assign n348_o = n99_o == 2'b10;
  /* b20.vhd:237:39  */
  assign n349_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:237:39  */
  assign n350_o = n349_o + n66_reg2;
  assign n351_o = n350_o[19:0];
  /* b20.vhd:237:15  */
  assign n354_o = n99_o == 2'b11;
  assign n355_o = {n354_o, n348_o, n342_o, n340_o};
  /* b20.vhd:229:15  */
  always @*
    case (n355_o)
      4'b1000: n357_o = n351_o;
      4'b0100: n357_o = n345_o;
      4'b0010: n357_o = n113_o;
      4'b0001: n357_o = n1250_q;
      default: n357_o = 20'bX;
    endcase
  /* b20.vhd:229:15  */
  always @*
    case (n355_o)
      4'b1000: n363_o = 1'b1;
      4'b0100: n363_o = 1'b1;
      4'b0010: n363_o = 1'b1;
      4'b0001: n363_o = 1'b0;
      default: n363_o = 1'bX;
    endcase
  /* b20.vhd:229:15  */
  always @*
    case (n355_o)
      4'b1000: n365_o = datai;
      4'b0100: n365_o = datai;
      4'b0010: n365_o = datai;
      4'b0001: n365_o = n338_o;
      default: n365_o = 32'bX;
    endcase
  /* b20.vhd:243:35  */
  assign n367_o = 32'b00000000000000000000000000000000 - n365_o;
  /* b20.vhd:243:15  */
  assign n369_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:244:35  */
  assign n371_o = 32'b00000000000000000000000000000000 - n365_o;
  /* b20.vhd:244:15  */
  assign n373_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:245:35  */
  assign n375_o = 32'b00000000000000000000000000000000 - n365_o;
  /* b20.vhd:245:15  */
  assign n377_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:246:35  */
  assign n379_o = 32'b00000000000000000000000000000000 - n365_o;
  /* b20.vhd:246:15  */
  assign n381_o = n337_o == 32'b00000000000000000000000000000011;
  assign n382_o = {n381_o, n377_o, n373_o, n369_o};
  /* b20.vhd:242:15  */
  always @*
    case (n382_o)
      4'b1000: n383_o = n66_reg0;
      4'b0100: n383_o = n66_reg0;
      4'b0010: n383_o = n66_reg0;
      4'b0001: n383_o = n367_o;
      default: n383_o = n66_reg0;
    endcase
  /* b20.vhd:242:15  */
  always @*
    case (n382_o)
      4'b1000: n384_o = n66_reg1;
      4'b0100: n384_o = n66_reg1;
      4'b0010: n384_o = n371_o;
      4'b0001: n384_o = n66_reg1;
      default: n384_o = n66_reg1;
    endcase
  /* b20.vhd:242:15  */
  always @*
    case (n382_o)
      4'b1000: n385_o = n66_reg2;
      4'b0100: n385_o = n375_o;
      4'b0010: n385_o = n66_reg2;
      4'b0001: n385_o = n66_reg2;
      default: n385_o = n66_reg2;
    endcase
  /* b20.vhd:242:15  */
  always @*
    case (n382_o)
      4'b1000: n386_o = n379_o;
      4'b0100: n386_o = n118_o;
      4'b0010: n386_o = n118_o;
      4'b0001: n386_o = n118_o;
      default: n386_o = n118_o;
    endcase
  /* b20.vhd:228:13  */
  assign n388_o = n107_o == 4'b0000;
  /* b20.vhd:251:25  */
  assign n389_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:251:15  */
  assign n391_o = n99_o == 2'b00;
  /* b20.vhd:252:15  */
  assign n393_o = n99_o == 2'b01;
  /* b20.vhd:255:39  */
  assign n394_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:255:39  */
  assign n395_o = n394_o + n66_reg1;
  assign n396_o = n395_o[19:0];
  /* b20.vhd:255:15  */
  assign n399_o = n99_o == 2'b10;
  /* b20.vhd:258:39  */
  assign n400_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:258:39  */
  assign n401_o = n400_o + n66_reg2;
  assign n402_o = n401_o[19:0];
  /* b20.vhd:258:15  */
  assign n405_o = n99_o == 2'b11;
  assign n406_o = {n405_o, n399_o, n393_o, n391_o};
  /* b20.vhd:250:15  */
  always @*
    case (n406_o)
      4'b1000: n408_o = n402_o;
      4'b0100: n408_o = n396_o;
      4'b0010: n408_o = n113_o;
      4'b0001: n408_o = n1250_q;
      default: n408_o = 20'bX;
    endcase
  /* b20.vhd:250:15  */
  always @*
    case (n406_o)
      4'b1000: n414_o = 1'b1;
      4'b0100: n414_o = 1'b1;
      4'b0010: n414_o = 1'b1;
      4'b0001: n414_o = 1'b0;
      default: n414_o = 1'bX;
    endcase
  /* b20.vhd:250:15  */
  always @*
    case (n406_o)
      4'b1000: n416_o = datai;
      4'b0100: n416_o = datai;
      4'b0010: n416_o = datai;
      4'b0001: n416_o = n389_o;
      default: n416_o = 32'bX;
    endcase
  /* b20.vhd:249:13  */
  assign n418_o = n107_o == 4'b0001;
  /* b20.vhd:266:25  */
  assign n419_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:266:15  */
  assign n421_o = n99_o == 2'b00;
  /* b20.vhd:267:15  */
  assign n423_o = n99_o == 2'b01;
  /* b20.vhd:270:39  */
  assign n424_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:270:39  */
  assign n425_o = n424_o + n66_reg1;
  assign n426_o = n425_o[19:0];
  /* b20.vhd:270:15  */
  assign n429_o = n99_o == 2'b10;
  /* b20.vhd:273:39  */
  assign n430_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:273:39  */
  assign n431_o = n430_o + n66_reg2;
  assign n432_o = n431_o[19:0];
  /* b20.vhd:273:15  */
  assign n435_o = n99_o == 2'b11;
  assign n436_o = {n435_o, n429_o, n423_o, n421_o};
  /* b20.vhd:265:15  */
  always @*
    case (n436_o)
      4'b1000: n438_o = n432_o;
      4'b0100: n438_o = n426_o;
      4'b0010: n438_o = n113_o;
      4'b0001: n438_o = n1250_q;
      default: n438_o = 20'bX;
    endcase
  /* b20.vhd:265:15  */
  always @*
    case (n436_o)
      4'b1000: n444_o = 1'b1;
      4'b0100: n444_o = 1'b1;
      4'b0010: n444_o = 1'b1;
      4'b0001: n444_o = 1'b0;
      default: n444_o = 1'bX;
    endcase
  /* b20.vhd:265:15  */
  always @*
    case (n436_o)
      4'b1000: n446_o = datai;
      4'b0100: n446_o = datai;
      4'b0010: n446_o = datai;
      4'b0001: n446_o = n419_o;
      default: n446_o = 32'bX;
    endcase
  /* b20.vhd:278:15  */
  assign n448_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:279:15  */
  assign n450_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:280:15  */
  assign n452_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:281:15  */
  assign n454_o = n337_o == 32'b00000000000000000000000000000011;
  assign n455_o = {n454_o, n452_o, n450_o, n448_o};
  /* b20.vhd:277:15  */
  always @*
    case (n455_o)
      4'b1000: n456_o = n66_reg0;
      4'b0100: n456_o = n66_reg0;
      4'b0010: n456_o = n66_reg0;
      4'b0001: n456_o = n446_o;
      default: n456_o = n66_reg0;
    endcase
  /* b20.vhd:277:15  */
  always @*
    case (n455_o)
      4'b1000: n457_o = n66_reg1;
      4'b0100: n457_o = n66_reg1;
      4'b0010: n457_o = n446_o;
      4'b0001: n457_o = n66_reg1;
      default: n457_o = n66_reg1;
    endcase
  /* b20.vhd:277:15  */
  always @*
    case (n455_o)
      4'b1000: n458_o = n66_reg2;
      4'b0100: n458_o = n446_o;
      4'b0010: n458_o = n66_reg2;
      4'b0001: n458_o = n66_reg2;
      default: n458_o = n66_reg2;
    endcase
  /* b20.vhd:277:15  */
  always @*
    case (n455_o)
      4'b1000: n459_o = n446_o;
      4'b0100: n459_o = n118_o;
      4'b0010: n459_o = n118_o;
      4'b0001: n459_o = n118_o;
      default: n459_o = n118_o;
    endcase
  /* b20.vhd:264:13  */
  assign n461_o = n107_o == 4'b0010;
  /* b20.vhd:286:25  */
  assign n462_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:286:15  */
  assign n464_o = n99_o == 2'b00;
  /* b20.vhd:287:15  */
  assign n466_o = n99_o == 2'b01;
  /* b20.vhd:290:39  */
  assign n467_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:290:39  */
  assign n468_o = n467_o + n66_reg1;
  assign n469_o = n468_o[19:0];
  /* b20.vhd:290:15  */
  assign n472_o = n99_o == 2'b10;
  /* b20.vhd:293:39  */
  assign n473_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:293:39  */
  assign n474_o = n473_o + n66_reg2;
  assign n475_o = n474_o[19:0];
  /* b20.vhd:293:15  */
  assign n478_o = n99_o == 2'b11;
  assign n479_o = {n478_o, n472_o, n466_o, n464_o};
  /* b20.vhd:285:15  */
  always @*
    case (n479_o)
      4'b1000: n481_o = n475_o;
      4'b0100: n481_o = n469_o;
      4'b0010: n481_o = n113_o;
      4'b0001: n481_o = n1250_q;
      default: n481_o = 20'bX;
    endcase
  /* b20.vhd:285:15  */
  always @*
    case (n479_o)
      4'b1000: n487_o = 1'b1;
      4'b0100: n487_o = 1'b1;
      4'b0010: n487_o = 1'b1;
      4'b0001: n487_o = 1'b0;
      default: n487_o = 1'bX;
    endcase
  /* b20.vhd:285:15  */
  always @*
    case (n479_o)
      4'b1000: n489_o = datai;
      4'b0100: n489_o = datai;
      4'b0010: n489_o = datai;
      4'b0001: n489_o = n462_o;
      default: n489_o = 32'bX;
    endcase
  /* b20.vhd:298:15  */
  assign n491_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:299:15  */
  assign n493_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:300:15  */
  assign n495_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:301:15  */
  assign n497_o = n337_o == 32'b00000000000000000000000000000011;
  assign n498_o = {n497_o, n495_o, n493_o, n491_o};
  /* b20.vhd:297:15  */
  always @*
    case (n498_o)
      4'b1000: n499_o = n66_reg0;
      4'b0100: n499_o = n66_reg0;
      4'b0010: n499_o = n66_reg0;
      4'b0001: n499_o = n489_o;
      default: n499_o = n66_reg0;
    endcase
  /* b20.vhd:297:15  */
  always @*
    case (n498_o)
      4'b1000: n500_o = n66_reg1;
      4'b0100: n500_o = n66_reg1;
      4'b0010: n500_o = n489_o;
      4'b0001: n500_o = n66_reg1;
      default: n500_o = n66_reg1;
    endcase
  /* b20.vhd:297:15  */
  always @*
    case (n498_o)
      4'b1000: n501_o = n66_reg2;
      4'b0100: n501_o = n489_o;
      4'b0010: n501_o = n66_reg2;
      4'b0001: n501_o = n66_reg2;
      default: n501_o = n66_reg2;
    endcase
  /* b20.vhd:297:15  */
  always @*
    case (n498_o)
      4'b1000: n502_o = n489_o;
      4'b0100: n502_o = n118_o;
      4'b0010: n502_o = n118_o;
      4'b0001: n502_o = n118_o;
      default: n502_o = n118_o;
    endcase
  /* b20.vhd:284:13  */
  assign n504_o = n107_o == 4'b0011;
  /* b20.vhd:306:25  */
  assign n505_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:306:15  */
  assign n507_o = n99_o == 2'b00;
  /* b20.vhd:307:15  */
  assign n509_o = n99_o == 2'b01;
  /* b20.vhd:310:39  */
  assign n510_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:310:39  */
  assign n511_o = n510_o + n66_reg1;
  assign n512_o = n511_o[19:0];
  /* b20.vhd:310:15  */
  assign n515_o = n99_o == 2'b10;
  /* b20.vhd:313:39  */
  assign n516_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:313:39  */
  assign n517_o = n516_o + n66_reg2;
  assign n518_o = n517_o[19:0];
  /* b20.vhd:313:15  */
  assign n521_o = n99_o == 2'b11;
  assign n522_o = {n521_o, n515_o, n509_o, n507_o};
  /* b20.vhd:305:15  */
  always @*
    case (n522_o)
      4'b1000: n524_o = n518_o;
      4'b0100: n524_o = n512_o;
      4'b0010: n524_o = n113_o;
      4'b0001: n524_o = n1250_q;
      default: n524_o = 20'bX;
    endcase
  /* b20.vhd:305:15  */
  always @*
    case (n522_o)
      4'b1000: n530_o = 1'b1;
      4'b0100: n530_o = 1'b1;
      4'b0010: n530_o = 1'b1;
      4'b0001: n530_o = 1'b0;
      default: n530_o = 1'bX;
    endcase
  /* b20.vhd:305:15  */
  always @*
    case (n522_o)
      4'b1000: n532_o = datai;
      4'b0100: n532_o = datai;
      4'b0010: n532_o = datai;
      4'b0001: n532_o = n505_o;
      default: n532_o = 32'bX;
    endcase
  /* b20.vhd:318:36  */
  assign n533_o = n133_o + n532_o;
  assign n534_o = n533_o[29:0];
  /* b20.vhd:318:41  */
  assign n535_o = {2'b0, n534_o};  //  uext
  /* b20.vhd:318:15  */
  assign n537_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:319:36  */
  assign n538_o = n133_o + n532_o;
  assign n539_o = n538_o[29:0];
  /* b20.vhd:319:41  */
  assign n540_o = {2'b0, n539_o};  //  uext
  /* b20.vhd:319:15  */
  assign n542_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:320:36  */
  assign n543_o = n133_o + n532_o;
  assign n544_o = n543_o[29:0];
  /* b20.vhd:320:41  */
  assign n545_o = {2'b0, n544_o};  //  uext
  /* b20.vhd:320:15  */
  assign n547_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:321:36  */
  assign n548_o = n133_o + n532_o;
  assign n549_o = n548_o[29:0];
  /* b20.vhd:321:41  */
  assign n550_o = {2'b0, n549_o};  //  uext
  /* b20.vhd:321:15  */
  assign n552_o = n337_o == 32'b00000000000000000000000000000011;
  assign n553_o = {n552_o, n547_o, n542_o, n537_o};
  /* b20.vhd:317:15  */
  always @*
    case (n553_o)
      4'b1000: n554_o = n66_reg0;
      4'b0100: n554_o = n66_reg0;
      4'b0010: n554_o = n66_reg0;
      4'b0001: n554_o = n535_o;
      default: n554_o = n66_reg0;
    endcase
  /* b20.vhd:317:15  */
  always @*
    case (n553_o)
      4'b1000: n555_o = n66_reg1;
      4'b0100: n555_o = n66_reg1;
      4'b0010: n555_o = n540_o;
      4'b0001: n555_o = n66_reg1;
      default: n555_o = n66_reg1;
    endcase
  /* b20.vhd:317:15  */
  always @*
    case (n553_o)
      4'b1000: n556_o = n66_reg2;
      4'b0100: n556_o = n545_o;
      4'b0010: n556_o = n66_reg2;
      4'b0001: n556_o = n66_reg2;
      default: n556_o = n66_reg2;
    endcase
  /* b20.vhd:317:15  */
  always @*
    case (n553_o)
      4'b1000: n557_o = n550_o;
      4'b0100: n557_o = n118_o;
      4'b0010: n557_o = n118_o;
      4'b0001: n557_o = n118_o;
      default: n557_o = n118_o;
    endcase
  /* b20.vhd:304:13  */
  assign n559_o = n107_o == 4'b0100;
  /* b20.vhd:326:25  */
  assign n560_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:326:15  */
  assign n562_o = n99_o == 2'b00;
  /* b20.vhd:327:15  */
  assign n564_o = n99_o == 2'b01;
  /* b20.vhd:330:39  */
  assign n565_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:330:39  */
  assign n566_o = n565_o + n66_reg1;
  assign n567_o = n566_o[19:0];
  /* b20.vhd:330:15  */
  assign n570_o = n99_o == 2'b10;
  /* b20.vhd:333:39  */
  assign n571_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:333:39  */
  assign n572_o = n571_o + n66_reg2;
  assign n573_o = n572_o[19:0];
  /* b20.vhd:333:15  */
  assign n576_o = n99_o == 2'b11;
  assign n577_o = {n576_o, n570_o, n564_o, n562_o};
  /* b20.vhd:325:15  */
  always @*
    case (n577_o)
      4'b1000: n579_o = n573_o;
      4'b0100: n579_o = n567_o;
      4'b0010: n579_o = n113_o;
      4'b0001: n579_o = n1250_q;
      default: n579_o = 20'bX;
    endcase
  /* b20.vhd:325:15  */
  always @*
    case (n577_o)
      4'b1000: n585_o = 1'b1;
      4'b0100: n585_o = 1'b1;
      4'b0010: n585_o = 1'b1;
      4'b0001: n585_o = 1'b0;
      default: n585_o = 1'bX;
    endcase
  /* b20.vhd:325:15  */
  always @*
    case (n577_o)
      4'b1000: n587_o = datai;
      4'b0100: n587_o = datai;
      4'b0010: n587_o = datai;
      4'b0001: n587_o = n560_o;
      default: n587_o = 32'bX;
    endcase
  /* b20.vhd:338:36  */
  assign n588_o = n133_o + n587_o;
  assign n589_o = n588_o[29:0];
  /* b20.vhd:338:41  */
  assign n590_o = {2'b0, n589_o};  //  uext
  /* b20.vhd:338:15  */
  assign n592_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:339:36  */
  assign n593_o = n133_o + n587_o;
  assign n594_o = n593_o[29:0];
  /* b20.vhd:339:41  */
  assign n595_o = {2'b0, n594_o};  //  uext
  /* b20.vhd:339:15  */
  assign n597_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:340:36  */
  assign n598_o = n133_o + n587_o;
  assign n599_o = n598_o[29:0];
  /* b20.vhd:340:41  */
  assign n600_o = {2'b0, n599_o};  //  uext
  /* b20.vhd:340:15  */
  assign n602_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:341:36  */
  assign n603_o = n133_o + n587_o;
  assign n604_o = n603_o[29:0];
  /* b20.vhd:341:41  */
  assign n605_o = {2'b0, n604_o};  //  uext
  /* b20.vhd:341:15  */
  assign n607_o = n337_o == 32'b00000000000000000000000000000011;
  assign n608_o = {n607_o, n602_o, n597_o, n592_o};
  /* b20.vhd:337:15  */
  always @*
    case (n608_o)
      4'b1000: n609_o = n66_reg0;
      4'b0100: n609_o = n66_reg0;
      4'b0010: n609_o = n66_reg0;
      4'b0001: n609_o = n590_o;
      default: n609_o = n66_reg0;
    endcase
  /* b20.vhd:337:15  */
  always @*
    case (n608_o)
      4'b1000: n610_o = n66_reg1;
      4'b0100: n610_o = n66_reg1;
      4'b0010: n610_o = n595_o;
      4'b0001: n610_o = n66_reg1;
      default: n610_o = n66_reg1;
    endcase
  /* b20.vhd:337:15  */
  always @*
    case (n608_o)
      4'b1000: n611_o = n66_reg2;
      4'b0100: n611_o = n600_o;
      4'b0010: n611_o = n66_reg2;
      4'b0001: n611_o = n66_reg2;
      default: n611_o = n66_reg2;
    endcase
  /* b20.vhd:337:15  */
  always @*
    case (n608_o)
      4'b1000: n612_o = n605_o;
      4'b0100: n612_o = n118_o;
      4'b0010: n612_o = n118_o;
      4'b0001: n612_o = n118_o;
      default: n612_o = n118_o;
    endcase
  /* b20.vhd:324:13  */
  assign n614_o = n107_o == 4'b0101;
  /* b20.vhd:346:25  */
  assign n615_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:346:15  */
  assign n617_o = n99_o == 2'b00;
  /* b20.vhd:347:15  */
  assign n619_o = n99_o == 2'b01;
  /* b20.vhd:350:39  */
  assign n620_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:350:39  */
  assign n621_o = n620_o + n66_reg1;
  assign n622_o = n621_o[19:0];
  /* b20.vhd:350:15  */
  assign n625_o = n99_o == 2'b10;
  /* b20.vhd:353:39  */
  assign n626_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:353:39  */
  assign n627_o = n626_o + n66_reg2;
  assign n628_o = n627_o[19:0];
  /* b20.vhd:353:15  */
  assign n631_o = n99_o == 2'b11;
  assign n632_o = {n631_o, n625_o, n619_o, n617_o};
  /* b20.vhd:345:15  */
  always @*
    case (n632_o)
      4'b1000: n634_o = n628_o;
      4'b0100: n634_o = n622_o;
      4'b0010: n634_o = n113_o;
      4'b0001: n634_o = n1250_q;
      default: n634_o = 20'bX;
    endcase
  /* b20.vhd:345:15  */
  always @*
    case (n632_o)
      4'b1000: n640_o = 1'b1;
      4'b0100: n640_o = 1'b1;
      4'b0010: n640_o = 1'b1;
      4'b0001: n640_o = 1'b0;
      default: n640_o = 1'bX;
    endcase
  /* b20.vhd:345:15  */
  always @*
    case (n632_o)
      4'b1000: n642_o = datai;
      4'b0100: n642_o = datai;
      4'b0010: n642_o = datai;
      4'b0001: n642_o = n615_o;
      default: n642_o = 32'bX;
    endcase
  /* b20.vhd:358:36  */
  assign n643_o = n133_o - n642_o;
  assign n644_o = n643_o[29:0];
  /* b20.vhd:358:41  */
  assign n645_o = {2'b0, n644_o};  //  uext
  /* b20.vhd:358:15  */
  assign n647_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:359:36  */
  assign n648_o = n133_o - n642_o;
  assign n649_o = n648_o[29:0];
  /* b20.vhd:359:41  */
  assign n650_o = {2'b0, n649_o};  //  uext
  /* b20.vhd:359:15  */
  assign n652_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:360:36  */
  assign n653_o = n133_o - n642_o;
  assign n654_o = n653_o[29:0];
  /* b20.vhd:360:41  */
  assign n655_o = {2'b0, n654_o};  //  uext
  /* b20.vhd:360:15  */
  assign n657_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:361:36  */
  assign n658_o = n133_o - n642_o;
  assign n659_o = n658_o[29:0];
  /* b20.vhd:361:41  */
  assign n660_o = {2'b0, n659_o};  //  uext
  /* b20.vhd:361:15  */
  assign n662_o = n337_o == 32'b00000000000000000000000000000011;
  assign n663_o = {n662_o, n657_o, n652_o, n647_o};
  /* b20.vhd:357:15  */
  always @*
    case (n663_o)
      4'b1000: n664_o = n66_reg0;
      4'b0100: n664_o = n66_reg0;
      4'b0010: n664_o = n66_reg0;
      4'b0001: n664_o = n645_o;
      default: n664_o = n66_reg0;
    endcase
  /* b20.vhd:357:15  */
  always @*
    case (n663_o)
      4'b1000: n665_o = n66_reg1;
      4'b0100: n665_o = n66_reg1;
      4'b0010: n665_o = n650_o;
      4'b0001: n665_o = n66_reg1;
      default: n665_o = n66_reg1;
    endcase
  /* b20.vhd:357:15  */
  always @*
    case (n663_o)
      4'b1000: n666_o = n66_reg2;
      4'b0100: n666_o = n655_o;
      4'b0010: n666_o = n66_reg2;
      4'b0001: n666_o = n66_reg2;
      default: n666_o = n66_reg2;
    endcase
  /* b20.vhd:357:15  */
  always @*
    case (n663_o)
      4'b1000: n667_o = n660_o;
      4'b0100: n667_o = n118_o;
      4'b0010: n667_o = n118_o;
      4'b0001: n667_o = n118_o;
      default: n667_o = n118_o;
    endcase
  /* b20.vhd:344:13  */
  assign n669_o = n107_o == 4'b0110;
  /* b20.vhd:366:25  */
  assign n670_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:366:15  */
  assign n672_o = n99_o == 2'b00;
  /* b20.vhd:367:15  */
  assign n674_o = n99_o == 2'b01;
  /* b20.vhd:370:39  */
  assign n675_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:370:39  */
  assign n676_o = n675_o + n66_reg1;
  assign n677_o = n676_o[19:0];
  /* b20.vhd:370:15  */
  assign n680_o = n99_o == 2'b10;
  /* b20.vhd:373:39  */
  assign n681_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:373:39  */
  assign n682_o = n681_o + n66_reg2;
  assign n683_o = n682_o[19:0];
  /* b20.vhd:373:15  */
  assign n686_o = n99_o == 2'b11;
  assign n687_o = {n686_o, n680_o, n674_o, n672_o};
  /* b20.vhd:365:15  */
  always @*
    case (n687_o)
      4'b1000: n689_o = n683_o;
      4'b0100: n689_o = n677_o;
      4'b0010: n689_o = n113_o;
      4'b0001: n689_o = n1250_q;
      default: n689_o = 20'bX;
    endcase
  /* b20.vhd:365:15  */
  always @*
    case (n687_o)
      4'b1000: n695_o = 1'b1;
      4'b0100: n695_o = 1'b1;
      4'b0010: n695_o = 1'b1;
      4'b0001: n695_o = 1'b0;
      default: n695_o = 1'bX;
    endcase
  /* b20.vhd:365:15  */
  always @*
    case (n687_o)
      4'b1000: n697_o = datai;
      4'b0100: n697_o = datai;
      4'b0010: n697_o = datai;
      4'b0001: n697_o = n670_o;
      default: n697_o = 32'bX;
    endcase
  /* b20.vhd:378:36  */
  assign n698_o = n133_o - n697_o;
  assign n699_o = n698_o[29:0];
  /* b20.vhd:378:41  */
  assign n700_o = {2'b0, n699_o};  //  uext
  /* b20.vhd:378:15  */
  assign n702_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:379:36  */
  assign n703_o = n133_o - n697_o;
  assign n704_o = n703_o[29:0];
  /* b20.vhd:379:41  */
  assign n705_o = {2'b0, n704_o};  //  uext
  /* b20.vhd:379:15  */
  assign n707_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:380:36  */
  assign n708_o = n133_o - n697_o;
  assign n709_o = n708_o[29:0];
  /* b20.vhd:380:41  */
  assign n710_o = {2'b0, n709_o};  //  uext
  /* b20.vhd:380:15  */
  assign n712_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:381:36  */
  assign n713_o = n133_o - n697_o;
  assign n714_o = n713_o[29:0];
  /* b20.vhd:381:41  */
  assign n715_o = {2'b0, n714_o};  //  uext
  /* b20.vhd:381:15  */
  assign n717_o = n337_o == 32'b00000000000000000000000000000011;
  assign n718_o = {n717_o, n712_o, n707_o, n702_o};
  /* b20.vhd:377:15  */
  always @*
    case (n718_o)
      4'b1000: n719_o = n66_reg0;
      4'b0100: n719_o = n66_reg0;
      4'b0010: n719_o = n66_reg0;
      4'b0001: n719_o = n700_o;
      default: n719_o = n66_reg0;
    endcase
  /* b20.vhd:377:15  */
  always @*
    case (n718_o)
      4'b1000: n720_o = n66_reg1;
      4'b0100: n720_o = n66_reg1;
      4'b0010: n720_o = n705_o;
      4'b0001: n720_o = n66_reg1;
      default: n720_o = n66_reg1;
    endcase
  /* b20.vhd:377:15  */
  always @*
    case (n718_o)
      4'b1000: n721_o = n66_reg2;
      4'b0100: n721_o = n710_o;
      4'b0010: n721_o = n66_reg2;
      4'b0001: n721_o = n66_reg2;
      default: n721_o = n66_reg2;
    endcase
  /* b20.vhd:377:15  */
  always @*
    case (n718_o)
      4'b1000: n722_o = n715_o;
      4'b0100: n722_o = n118_o;
      4'b0010: n722_o = n118_o;
      4'b0001: n722_o = n118_o;
      default: n722_o = n118_o;
    endcase
  /* b20.vhd:364:13  */
  assign n724_o = n107_o == 4'b0111;
  /* b20.vhd:386:25  */
  assign n725_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:386:15  */
  assign n727_o = n99_o == 2'b00;
  /* b20.vhd:387:15  */
  assign n729_o = n99_o == 2'b01;
  /* b20.vhd:390:39  */
  assign n730_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:390:39  */
  assign n731_o = n730_o + n66_reg1;
  assign n732_o = n731_o[19:0];
  /* b20.vhd:390:15  */
  assign n735_o = n99_o == 2'b10;
  /* b20.vhd:393:39  */
  assign n736_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:393:39  */
  assign n737_o = n736_o + n66_reg2;
  assign n738_o = n737_o[19:0];
  /* b20.vhd:393:15  */
  assign n741_o = n99_o == 2'b11;
  assign n742_o = {n741_o, n735_o, n729_o, n727_o};
  /* b20.vhd:385:15  */
  always @*
    case (n742_o)
      4'b1000: n744_o = n738_o;
      4'b0100: n744_o = n732_o;
      4'b0010: n744_o = n113_o;
      4'b0001: n744_o = n1250_q;
      default: n744_o = 20'bX;
    endcase
  /* b20.vhd:385:15  */
  always @*
    case (n742_o)
      4'b1000: n750_o = 1'b1;
      4'b0100: n750_o = 1'b1;
      4'b0010: n750_o = 1'b1;
      4'b0001: n750_o = 1'b0;
      default: n750_o = 1'bX;
    endcase
  /* b20.vhd:385:15  */
  always @*
    case (n742_o)
      4'b1000: n752_o = datai;
      4'b0100: n752_o = datai;
      4'b0010: n752_o = datai;
      4'b0001: n752_o = n725_o;
      default: n752_o = 32'bX;
    endcase
  /* b20.vhd:398:36  */
  assign n753_o = n133_o + n752_o;
  assign n754_o = n753_o[29:0];
  /* b20.vhd:398:41  */
  assign n755_o = {2'b0, n754_o};  //  uext
  /* b20.vhd:398:15  */
  assign n757_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:399:36  */
  assign n758_o = n133_o + n752_o;
  assign n759_o = n758_o[29:0];
  /* b20.vhd:399:41  */
  assign n760_o = {2'b0, n759_o};  //  uext
  /* b20.vhd:399:15  */
  assign n762_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:400:36  */
  assign n763_o = n133_o + n752_o;
  assign n764_o = n763_o[29:0];
  /* b20.vhd:400:41  */
  assign n765_o = {2'b0, n764_o};  //  uext
  /* b20.vhd:400:15  */
  assign n767_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:401:36  */
  assign n768_o = n133_o + n752_o;
  assign n769_o = n768_o[29:0];
  /* b20.vhd:401:41  */
  assign n770_o = {2'b0, n769_o};  //  uext
  /* b20.vhd:401:15  */
  assign n772_o = n337_o == 32'b00000000000000000000000000000011;
  assign n773_o = {n772_o, n767_o, n762_o, n757_o};
  /* b20.vhd:397:15  */
  always @*
    case (n773_o)
      4'b1000: n774_o = n66_reg0;
      4'b0100: n774_o = n66_reg0;
      4'b0010: n774_o = n66_reg0;
      4'b0001: n774_o = n755_o;
      default: n774_o = n66_reg0;
    endcase
  /* b20.vhd:397:15  */
  always @*
    case (n773_o)
      4'b1000: n775_o = n66_reg1;
      4'b0100: n775_o = n66_reg1;
      4'b0010: n775_o = n760_o;
      4'b0001: n775_o = n66_reg1;
      default: n775_o = n66_reg1;
    endcase
  /* b20.vhd:397:15  */
  always @*
    case (n773_o)
      4'b1000: n776_o = n66_reg2;
      4'b0100: n776_o = n765_o;
      4'b0010: n776_o = n66_reg2;
      4'b0001: n776_o = n66_reg2;
      default: n776_o = n66_reg2;
    endcase
  /* b20.vhd:397:15  */
  always @*
    case (n773_o)
      4'b1000: n777_o = n770_o;
      4'b0100: n777_o = n118_o;
      4'b0010: n777_o = n118_o;
      4'b0001: n777_o = n118_o;
      default: n777_o = n118_o;
    endcase
  /* b20.vhd:384:13  */
  assign n779_o = n107_o == 4'b1000;
  /* b20.vhd:406:25  */
  assign n780_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:406:15  */
  assign n782_o = n99_o == 2'b00;
  /* b20.vhd:407:15  */
  assign n784_o = n99_o == 2'b01;
  /* b20.vhd:410:39  */
  assign n785_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:410:39  */
  assign n786_o = n785_o + n66_reg1;
  assign n787_o = n786_o[19:0];
  /* b20.vhd:410:15  */
  assign n790_o = n99_o == 2'b10;
  /* b20.vhd:413:39  */
  assign n791_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:413:39  */
  assign n792_o = n791_o + n66_reg2;
  assign n793_o = n792_o[19:0];
  /* b20.vhd:413:15  */
  assign n796_o = n99_o == 2'b11;
  assign n797_o = {n796_o, n790_o, n784_o, n782_o};
  /* b20.vhd:405:15  */
  always @*
    case (n797_o)
      4'b1000: n799_o = n793_o;
      4'b0100: n799_o = n787_o;
      4'b0010: n799_o = n113_o;
      4'b0001: n799_o = n1250_q;
      default: n799_o = 20'bX;
    endcase
  /* b20.vhd:405:15  */
  always @*
    case (n797_o)
      4'b1000: n805_o = 1'b1;
      4'b0100: n805_o = 1'b1;
      4'b0010: n805_o = 1'b1;
      4'b0001: n805_o = 1'b0;
      default: n805_o = 1'bX;
    endcase
  /* b20.vhd:405:15  */
  always @*
    case (n797_o)
      4'b1000: n807_o = datai;
      4'b0100: n807_o = datai;
      4'b0010: n807_o = datai;
      4'b0001: n807_o = n780_o;
      default: n807_o = 32'bX;
    endcase
  /* b20.vhd:418:36  */
  assign n808_o = n133_o - n807_o;
  assign n809_o = n808_o[29:0];
  /* b20.vhd:418:41  */
  assign n810_o = {2'b0, n809_o};  //  uext
  /* b20.vhd:418:15  */
  assign n812_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:419:36  */
  assign n813_o = n133_o - n807_o;
  assign n814_o = n813_o[29:0];
  /* b20.vhd:419:41  */
  assign n815_o = {2'b0, n814_o};  //  uext
  /* b20.vhd:419:15  */
  assign n817_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:420:36  */
  assign n818_o = n133_o - n807_o;
  assign n819_o = n818_o[29:0];
  /* b20.vhd:420:41  */
  assign n820_o = {2'b0, n819_o};  //  uext
  /* b20.vhd:420:15  */
  assign n822_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:421:36  */
  assign n823_o = n133_o - n807_o;
  assign n824_o = n823_o[29:0];
  /* b20.vhd:421:41  */
  assign n825_o = {2'b0, n824_o};  //  uext
  /* b20.vhd:421:15  */
  assign n827_o = n337_o == 32'b00000000000000000000000000000011;
  assign n828_o = {n827_o, n822_o, n817_o, n812_o};
  /* b20.vhd:417:15  */
  always @*
    case (n828_o)
      4'b1000: n829_o = n66_reg0;
      4'b0100: n829_o = n66_reg0;
      4'b0010: n829_o = n66_reg0;
      4'b0001: n829_o = n810_o;
      default: n829_o = n66_reg0;
    endcase
  /* b20.vhd:417:15  */
  always @*
    case (n828_o)
      4'b1000: n830_o = n66_reg1;
      4'b0100: n830_o = n66_reg1;
      4'b0010: n830_o = n815_o;
      4'b0001: n830_o = n66_reg1;
      default: n830_o = n66_reg1;
    endcase
  /* b20.vhd:417:15  */
  always @*
    case (n828_o)
      4'b1000: n831_o = n66_reg2;
      4'b0100: n831_o = n820_o;
      4'b0010: n831_o = n66_reg2;
      4'b0001: n831_o = n66_reg2;
      default: n831_o = n66_reg2;
    endcase
  /* b20.vhd:417:15  */
  always @*
    case (n828_o)
      4'b1000: n832_o = n825_o;
      4'b0100: n832_o = n118_o;
      4'b0010: n832_o = n118_o;
      4'b0001: n832_o = n118_o;
      default: n832_o = n118_o;
    endcase
  /* b20.vhd:404:13  */
  assign n834_o = n107_o == 4'b1001;
  /* b20.vhd:426:25  */
  assign n835_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:426:15  */
  assign n837_o = n99_o == 2'b00;
  /* b20.vhd:427:15  */
  assign n839_o = n99_o == 2'b01;
  /* b20.vhd:430:39  */
  assign n840_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:430:39  */
  assign n841_o = n840_o + n66_reg1;
  assign n842_o = n841_o[19:0];
  /* b20.vhd:430:15  */
  assign n845_o = n99_o == 2'b10;
  /* b20.vhd:433:39  */
  assign n846_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:433:39  */
  assign n847_o = n846_o + n66_reg2;
  assign n848_o = n847_o[19:0];
  /* b20.vhd:433:15  */
  assign n851_o = n99_o == 2'b11;
  assign n852_o = {n851_o, n845_o, n839_o, n837_o};
  /* b20.vhd:425:15  */
  always @*
    case (n852_o)
      4'b1000: n854_o = n848_o;
      4'b0100: n854_o = n842_o;
      4'b0010: n854_o = n113_o;
      4'b0001: n854_o = n1250_q;
      default: n854_o = 20'bX;
    endcase
  /* b20.vhd:425:15  */
  always @*
    case (n852_o)
      4'b1000: n860_o = 1'b1;
      4'b0100: n860_o = 1'b1;
      4'b0010: n860_o = 1'b1;
      4'b0001: n860_o = 1'b0;
      default: n860_o = 1'bX;
    endcase
  /* b20.vhd:425:15  */
  always @*
    case (n852_o)
      4'b1000: n862_o = datai;
      4'b0100: n862_o = datai;
      4'b0010: n862_o = datai;
      4'b0001: n862_o = n835_o;
      default: n862_o = 32'bX;
    endcase
  /* b20.vhd:438:36  */
  assign n863_o = n133_o + n862_o;
  assign n864_o = n863_o[29:0];
  /* b20.vhd:438:41  */
  assign n865_o = {2'b0, n864_o};  //  uext
  /* b20.vhd:438:15  */
  assign n867_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:439:36  */
  assign n868_o = n133_o + n862_o;
  assign n869_o = n868_o[29:0];
  /* b20.vhd:439:41  */
  assign n870_o = {2'b0, n869_o};  //  uext
  /* b20.vhd:439:15  */
  assign n872_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:440:36  */
  assign n873_o = n133_o + n862_o;
  assign n874_o = n873_o[29:0];
  /* b20.vhd:440:41  */
  assign n875_o = {2'b0, n874_o};  //  uext
  /* b20.vhd:440:15  */
  assign n877_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:441:36  */
  assign n878_o = n133_o + n862_o;
  assign n879_o = n878_o[29:0];
  /* b20.vhd:441:41  */
  assign n880_o = {2'b0, n879_o};  //  uext
  /* b20.vhd:441:15  */
  assign n882_o = n337_o == 32'b00000000000000000000000000000011;
  assign n883_o = {n882_o, n877_o, n872_o, n867_o};
  /* b20.vhd:437:15  */
  always @*
    case (n883_o)
      4'b1000: n884_o = n66_reg0;
      4'b0100: n884_o = n66_reg0;
      4'b0010: n884_o = n66_reg0;
      4'b0001: n884_o = n865_o;
      default: n884_o = n66_reg0;
    endcase
  /* b20.vhd:437:15  */
  always @*
    case (n883_o)
      4'b1000: n885_o = n66_reg1;
      4'b0100: n885_o = n66_reg1;
      4'b0010: n885_o = n870_o;
      4'b0001: n885_o = n66_reg1;
      default: n885_o = n66_reg1;
    endcase
  /* b20.vhd:437:15  */
  always @*
    case (n883_o)
      4'b1000: n886_o = n66_reg2;
      4'b0100: n886_o = n875_o;
      4'b0010: n886_o = n66_reg2;
      4'b0001: n886_o = n66_reg2;
      default: n886_o = n66_reg2;
    endcase
  /* b20.vhd:437:15  */
  always @*
    case (n883_o)
      4'b1000: n887_o = n880_o;
      4'b0100: n887_o = n118_o;
      4'b0010: n887_o = n118_o;
      4'b0001: n887_o = n118_o;
      default: n887_o = n118_o;
    endcase
  /* b20.vhd:424:13  */
  assign n889_o = n107_o == 4'b1010;
  /* b20.vhd:446:25  */
  assign n890_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:446:15  */
  assign n892_o = n99_o == 2'b00;
  /* b20.vhd:447:15  */
  assign n894_o = n99_o == 2'b01;
  /* b20.vhd:450:39  */
  assign n895_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:450:39  */
  assign n896_o = n895_o + n66_reg1;
  assign n897_o = n896_o[19:0];
  /* b20.vhd:450:15  */
  assign n900_o = n99_o == 2'b10;
  /* b20.vhd:453:39  */
  assign n901_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:453:39  */
  assign n902_o = n901_o + n66_reg2;
  assign n903_o = n902_o[19:0];
  /* b20.vhd:453:15  */
  assign n906_o = n99_o == 2'b11;
  assign n907_o = {n906_o, n900_o, n894_o, n892_o};
  /* b20.vhd:445:15  */
  always @*
    case (n907_o)
      4'b1000: n909_o = n903_o;
      4'b0100: n909_o = n897_o;
      4'b0010: n909_o = n113_o;
      4'b0001: n909_o = n1250_q;
      default: n909_o = 20'bX;
    endcase
  /* b20.vhd:445:15  */
  always @*
    case (n907_o)
      4'b1000: n915_o = 1'b1;
      4'b0100: n915_o = 1'b1;
      4'b0010: n915_o = 1'b1;
      4'b0001: n915_o = 1'b0;
      default: n915_o = 1'bX;
    endcase
  /* b20.vhd:445:15  */
  always @*
    case (n907_o)
      4'b1000: n917_o = datai;
      4'b0100: n917_o = datai;
      4'b0010: n917_o = datai;
      4'b0001: n917_o = n890_o;
      default: n917_o = 32'bX;
    endcase
  /* b20.vhd:458:36  */
  assign n918_o = n133_o - n917_o;
  assign n919_o = n918_o[29:0];
  /* b20.vhd:458:41  */
  assign n920_o = {2'b0, n919_o};  //  uext
  /* b20.vhd:458:15  */
  assign n922_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:459:36  */
  assign n923_o = n133_o - n917_o;
  assign n924_o = n923_o[29:0];
  /* b20.vhd:459:41  */
  assign n925_o = {2'b0, n924_o};  //  uext
  /* b20.vhd:459:15  */
  assign n927_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:460:36  */
  assign n928_o = n133_o - n917_o;
  assign n929_o = n928_o[29:0];
  /* b20.vhd:460:41  */
  assign n930_o = {2'b0, n929_o};  //  uext
  /* b20.vhd:460:15  */
  assign n932_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:461:36  */
  assign n933_o = n133_o - n917_o;
  assign n934_o = n933_o[29:0];
  /* b20.vhd:461:41  */
  assign n935_o = {2'b0, n934_o};  //  uext
  /* b20.vhd:461:15  */
  assign n937_o = n337_o == 32'b00000000000000000000000000000011;
  assign n938_o = {n937_o, n932_o, n927_o, n922_o};
  /* b20.vhd:457:15  */
  always @*
    case (n938_o)
      4'b1000: n939_o = n66_reg0;
      4'b0100: n939_o = n66_reg0;
      4'b0010: n939_o = n66_reg0;
      4'b0001: n939_o = n920_o;
      default: n939_o = n66_reg0;
    endcase
  /* b20.vhd:457:15  */
  always @*
    case (n938_o)
      4'b1000: n940_o = n66_reg1;
      4'b0100: n940_o = n66_reg1;
      4'b0010: n940_o = n925_o;
      4'b0001: n940_o = n66_reg1;
      default: n940_o = n66_reg1;
    endcase
  /* b20.vhd:457:15  */
  always @*
    case (n938_o)
      4'b1000: n941_o = n66_reg2;
      4'b0100: n941_o = n930_o;
      4'b0010: n941_o = n66_reg2;
      4'b0001: n941_o = n66_reg2;
      default: n941_o = n66_reg2;
    endcase
  /* b20.vhd:457:15  */
  always @*
    case (n938_o)
      4'b1000: n942_o = n935_o;
      4'b0100: n942_o = n118_o;
      4'b0010: n942_o = n118_o;
      4'b0001: n942_o = n118_o;
      default: n942_o = n118_o;
    endcase
  /* b20.vhd:444:13  */
  assign n944_o = n107_o == 4'b1011;
  /* b20.vhd:466:32  */
  assign n946_o = n133_o / 32'b00000000000000000000000000000010; // sdiv
  /* b20.vhd:466:15  */
  assign n948_o = n99_o == 2'b00;
  /* b20.vhd:467:32  */
  assign n950_o = n133_o / 32'b00000000000000000000000000000010; // sdiv
  assign n951_o = n950_o[28:0];
  /* b20.vhd:469:26  */
  assign n952_o = {3'b0, n951_o};  //  uext
  /* b20.vhd:468:17  */
  assign n953_o = n66_b ? n952_o : n950_o;
  /* b20.vhd:467:15  */
  assign n955_o = n99_o == 2'b01;
  assign n956_o = n133_o[28:0];
  /* b20.vhd:471:33  */
  assign n957_o = {3'b0, n956_o};  //  uext
  /* b20.vhd:471:44  */
  assign n959_o = n957_o * 32'b00000000000000000000000000000010; // smul
  /* b20.vhd:471:15  */
  assign n961_o = n99_o == 2'b10;
  assign n962_o = n133_o[28:0];
  /* b20.vhd:472:33  */
  assign n963_o = {3'b0, n962_o};  //  uext
  /* b20.vhd:472:44  */
  assign n965_o = n963_o * 32'b00000000000000000000000000000010; // smul
  /* b20.vhd:473:22  */
  assign n967_o = $signed(n965_o) > $signed(32'b00111111111111111111111111111111);
  /* b20.vhd:473:17  */
  assign n970_o = n967_o ? 1'b1 : 1'b0;
  /* b20.vhd:472:15  */
  assign n972_o = n99_o == 2'b11;
  assign n973_o = {n972_o, n961_o, n955_o, n948_o};
  /* b20.vhd:465:15  */
  always @*
    case (n973_o)
      4'b1000: n974_o = n970_o;
      4'b0100: n974_o = n66_b;
      4'b0010: n974_o = n66_b;
      4'b0001: n974_o = n66_b;
      default: n974_o = n66_b;
    endcase
  /* b20.vhd:465:15  */
  always @*
    case (n973_o)
      4'b1000: n975_o = n965_o;
      4'b0100: n975_o = n959_o;
      4'b0010: n975_o = n953_o;
      4'b0001: n975_o = n946_o;
      default: n975_o = n66_t;
    endcase
  /* b20.vhd:481:15  */
  assign n977_o = n337_o == 32'b00000000000000000000000000000000;
  /* b20.vhd:482:15  */
  assign n979_o = n337_o == 32'b00000000000000000000000000000001;
  /* b20.vhd:483:15  */
  assign n981_o = n337_o == 32'b00000000000000000000000000000010;
  /* b20.vhd:484:15  */
  assign n983_o = n337_o == 32'b00000000000000000000000000000011;
  assign n984_o = {n983_o, n981_o, n979_o, n977_o};
  /* b20.vhd:480:15  */
  always @*
    case (n984_o)
      4'b1000: n985_o = n66_reg0;
      4'b0100: n985_o = n66_reg0;
      4'b0010: n985_o = n66_reg0;
      4'b0001: n985_o = n975_o;
      default: n985_o = n66_reg0;
    endcase
  /* b20.vhd:480:15  */
  always @*
    case (n984_o)
      4'b1000: n986_o = n66_reg1;
      4'b0100: n986_o = n66_reg1;
      4'b0010: n986_o = n975_o;
      4'b0001: n986_o = n66_reg1;
      default: n986_o = n66_reg1;
    endcase
  /* b20.vhd:480:15  */
  always @*
    case (n984_o)
      4'b1000: n987_o = n66_reg2;
      4'b0100: n987_o = n975_o;
      4'b0010: n987_o = n66_reg2;
      4'b0001: n987_o = n66_reg2;
      default: n987_o = n66_reg2;
    endcase
  /* b20.vhd:480:15  */
  always @*
    case (n984_o)
      4'b1000: n988_o = n975_o;
      4'b0100: n988_o = n118_o;
      4'b0010: n988_o = n118_o;
      4'b0001: n988_o = n118_o;
      default: n988_o = n118_o;
    endcase
  /* b20.vhd:464:13  */
  assign n990_o = n107_o == 4'b1100;
  /* b20.vhd:487:13  */
  assign n992_o = n107_o == 4'b1101;
  /* b20.vhd:487:21  */
  assign n994_o = n107_o == 4'b1110;
  /* b20.vhd:487:21  */
  assign n995_o = n992_o | n994_o;
  /* b20.vhd:487:26  */
  assign n997_o = n107_o == 4'b1111;
  /* b20.vhd:487:26  */
  assign n998_o = n995_o | n997_o;
  assign n999_o = {n998_o, n990_o, n944_o, n889_o, n834_o, n779_o, n724_o, n669_o, n614_o, n559_o, n504_o, n461_o, n418_o, n388_o};
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1001_o = n1250_q;
      14'b01000000000000: n1001_o = n1250_q;
      14'b00100000000000: n1001_o = n909_o;
      14'b00010000000000: n1001_o = n854_o;
      14'b00001000000000: n1001_o = n799_o;
      14'b00000100000000: n1001_o = n744_o;
      14'b00000010000000: n1001_o = n689_o;
      14'b00000001000000: n1001_o = n634_o;
      14'b00000000100000: n1001_o = n579_o;
      14'b00000000010000: n1001_o = n524_o;
      14'b00000000001000: n1001_o = n481_o;
      14'b00000000000100: n1001_o = n438_o;
      14'b00000000000010: n1001_o = n408_o;
      14'b00000000000001: n1001_o = n357_o;
      default: n1001_o = 20'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1004_o = 1'b0;
      14'b01000000000000: n1004_o = 1'b0;
      14'b00100000000000: n1004_o = n915_o;
      14'b00010000000000: n1004_o = n860_o;
      14'b00001000000000: n1004_o = n805_o;
      14'b00000100000000: n1004_o = n750_o;
      14'b00000010000000: n1004_o = n695_o;
      14'b00000001000000: n1004_o = n640_o;
      14'b00000000100000: n1004_o = n585_o;
      14'b00000000010000: n1004_o = n530_o;
      14'b00000000001000: n1004_o = n487_o;
      14'b00000000000100: n1004_o = n444_o;
      14'b00000000000010: n1004_o = n414_o;
      14'b00000000000001: n1004_o = n363_o;
      default: n1004_o = 1'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1006_o = n66_reg0;
      14'b01000000000000: n1006_o = n985_o;
      14'b00100000000000: n1006_o = n939_o;
      14'b00010000000000: n1006_o = n884_o;
      14'b00001000000000: n1006_o = n829_o;
      14'b00000100000000: n1006_o = n774_o;
      14'b00000010000000: n1006_o = n719_o;
      14'b00000001000000: n1006_o = n664_o;
      14'b00000000100000: n1006_o = n609_o;
      14'b00000000010000: n1006_o = n554_o;
      14'b00000000001000: n1006_o = n499_o;
      14'b00000000000100: n1006_o = n456_o;
      14'b00000000000010: n1006_o = n66_reg0;
      14'b00000000000001: n1006_o = n383_o;
      default: n1006_o = 32'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1008_o = n66_reg1;
      14'b01000000000000: n1008_o = n986_o;
      14'b00100000000000: n1008_o = n940_o;
      14'b00010000000000: n1008_o = n885_o;
      14'b00001000000000: n1008_o = n830_o;
      14'b00000100000000: n1008_o = n775_o;
      14'b00000010000000: n1008_o = n720_o;
      14'b00000001000000: n1008_o = n665_o;
      14'b00000000100000: n1008_o = n610_o;
      14'b00000000010000: n1008_o = n555_o;
      14'b00000000001000: n1008_o = n500_o;
      14'b00000000000100: n1008_o = n457_o;
      14'b00000000000010: n1008_o = n66_reg1;
      14'b00000000000001: n1008_o = n384_o;
      default: n1008_o = 32'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1010_o = n66_reg2;
      14'b01000000000000: n1010_o = n987_o;
      14'b00100000000000: n1010_o = n941_o;
      14'b00010000000000: n1010_o = n886_o;
      14'b00001000000000: n1010_o = n831_o;
      14'b00000100000000: n1010_o = n776_o;
      14'b00000010000000: n1010_o = n721_o;
      14'b00000001000000: n1010_o = n666_o;
      14'b00000000100000: n1010_o = n611_o;
      14'b00000000010000: n1010_o = n556_o;
      14'b00000000001000: n1010_o = n501_o;
      14'b00000000000100: n1010_o = n458_o;
      14'b00000000000010: n1010_o = n118_o;
      14'b00000000000001: n1010_o = n385_o;
      default: n1010_o = 32'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1012_o = n118_o;
      14'b01000000000000: n1012_o = n988_o;
      14'b00100000000000: n1012_o = n942_o;
      14'b00010000000000: n1012_o = n887_o;
      14'b00001000000000: n1012_o = n832_o;
      14'b00000100000000: n1012_o = n777_o;
      14'b00000010000000: n1012_o = n722_o;
      14'b00000001000000: n1012_o = n667_o;
      14'b00000000100000: n1012_o = n612_o;
      14'b00000000010000: n1012_o = n557_o;
      14'b00000000001000: n1012_o = n502_o;
      14'b00000000000100: n1012_o = n459_o;
      14'b00000000000010: n1012_o = n416_o;
      14'b00000000000001: n1012_o = n386_o;
      default: n1012_o = 32'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1014_o = n66_b;
      14'b01000000000000: n1014_o = n974_o;
      14'b00100000000000: n1014_o = n66_b;
      14'b00010000000000: n1014_o = n66_b;
      14'b00001000000000: n1014_o = n66_b;
      14'b00000100000000: n1014_o = n66_b;
      14'b00000010000000: n1014_o = n66_b;
      14'b00000001000000: n1014_o = n66_b;
      14'b00000000100000: n1014_o = n66_b;
      14'b00000000010000: n1014_o = n66_b;
      14'b00000000001000: n1014_o = n66_b;
      14'b00000000000100: n1014_o = n66_b;
      14'b00000000000010: n1014_o = n66_b;
      14'b00000000000001: n1014_o = n66_b;
      default: n1014_o = 1'bX;
    endcase
  /* b20.vhd:227:13  */
  always @*
    case (n999_o)
      14'b10000000000000: n1019_o = n66_t;
      14'b01000000000000: n1019_o = n975_o;
      14'b00100000000000: n1019_o = n66_t;
      14'b00010000000000: n1019_o = n66_t;
      14'b00001000000000: n1019_o = n66_t;
      14'b00000100000000: n1019_o = n66_t;
      14'b00000010000000: n1019_o = n66_t;
      14'b00000001000000: n1019_o = n66_t;
      14'b00000000100000: n1019_o = n66_t;
      14'b00000000010000: n1019_o = n66_t;
      14'b00000000001000: n1019_o = n66_t;
      14'b00000000000100: n1019_o = n66_t;
      14'b00000000000010: n1019_o = n66_t;
      14'b00000000000001: n1019_o = 32'b00000000000000000000000000000000;
      default: n1019_o = 32'bX;
    endcase
  /* b20.vhd:489:20  */
  assign n1020_o = {29'b0, n103_o};  //  uext
  /* b20.vhd:489:20  */
  assign n1022_o = n1020_o == 32'b00000000000000000000000000000111;
  /* b20.vhd:491:23  */
  assign n1023_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:491:13  */
  assign n1025_o = n99_o == 2'b00;
  /* b20.vhd:492:23  */
  assign n1026_o = {12'b0, n113_o};  //  uext
  /* b20.vhd:492:13  */
  assign n1028_o = n99_o == 2'b01;
  assign n1029_o = n66_reg1[19:0];
  /* b20.vhd:493:34  */
  assign n1030_o = {12'b0, n1029_o};  //  uext
  /* b20.vhd:493:53  */
  assign n1031_o = {12'b0, n113_o};  //  uext
  assign n1032_o = n1031_o[19:0];
  /* b20.vhd:493:53  */
  assign n1033_o = {12'b0, n1032_o};  //  uext
  /* b20.vhd:493:45  */
  assign n1034_o = n1030_o + n1033_o;
  /* b20.vhd:493:13  */
  assign n1036_o = n99_o == 2'b10;
  assign n1037_o = n66_reg2[19:0];
  /* b20.vhd:494:34  */
  assign n1038_o = {12'b0, n1037_o};  //  uext
  /* b20.vhd:494:53  */
  assign n1039_o = {12'b0, n113_o};  //  uext
  assign n1040_o = n1039_o[19:0];
  /* b20.vhd:494:53  */
  assign n1041_o = {12'b0, n1040_o};  //  uext
  /* b20.vhd:494:45  */
  assign n1042_o = n1038_o + n1041_o;
  /* b20.vhd:494:13  */
  assign n1044_o = n99_o == 2'b11;
  assign n1045_o = {n1044_o, n1036_o, n1028_o, n1025_o};
  /* b20.vhd:490:13  */
  always @*
    case (n1045_o)
      4'b1000: n1047_o = n1042_o;
      4'b0100: n1047_o = n1034_o;
      4'b0010: n1047_o = n1026_o;
      4'b0001: n1047_o = n1023_o;
      default: n1047_o = 32'bX;
    endcase
  assign n1048_o = n1047_o[0];
  /* b20.vhd:497:23  */
  assign n1049_o = {31'b0, n1048_o};  //  uext
  /* b20.vhd:497:28  */
  assign n1051_o = n1049_o * 32'b00000000000000000000000000010100; // smul
  /* b20.vhd:497:21  */
  assign n1052_o = n1051_o[19:0];  // trunc
  /* b20.vhd:489:11  */
  assign n1053_o = n1022_o ? n1052_o : n1250_q;
  /* b20.vhd:489:11  */
  assign n1054_o = n1022_o ? n133_o : n1251_q;
  /* b20.vhd:489:11  */
  assign n1057_o = n1022_o ? 1'b1 : 1'b0;
  /* b20.vhd:212:13  */
  assign n1059_o = n304_o ? n1001_o : n1053_o;
  /* b20.vhd:212:13  */
  assign n1060_o = n304_o ? n1251_q : n1054_o;
  /* b20.vhd:212:13  */
  assign n1062_o = n304_o ? n1004_o : 1'b0;
  /* b20.vhd:212:13  */
  assign n1064_o = n304_o ? 1'b0 : n1057_o;
  /* b20.vhd:212:13  */
  assign n1065_o = n304_o ? n1006_o : n66_reg0;
  /* b20.vhd:212:13  */
  assign n1066_o = n304_o ? n1008_o : n66_reg1;
  /* b20.vhd:212:13  */
  assign n1067_o = n304_o ? n1010_o : n66_reg2;
  /* b20.vhd:212:13  */
  assign n1068_o = n304_o ? n1012_o : n118_o;
  /* b20.vhd:212:13  */
  assign n1069_o = n304_o ? n1014_o : n66_b;
  /* b20.vhd:212:13  */
  assign n1071_o = n304_o ? n1019_o : n66_t;
  /* b20.vhd:212:13  */
  assign n1072_o = n304_o ? n337_o : n66_d;
  /* b20.vhd:211:9  */
  assign n1074_o = n111_o == 1'b0;
  assign n1075_o = {n1074_o, n300_o};
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1077_o = n1059_o;
      2'b01: n1077_o = n153_o;
      default: n1077_o = 20'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1079_o = n1060_o;
      2'b01: n1079_o = n1251_q;
      default: n1079_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1081_o = n1062_o;
      2'b01: n1081_o = n159_o;
      default: n1081_o = 1'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1084_o = n1064_o;
      2'b01: n1084_o = 1'b0;
      default: n1084_o = 1'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1086_o = n1065_o;
      2'b01: n1086_o = n66_reg0;
      default: n1086_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1088_o = n1066_o;
      2'b01: n1088_o = n66_reg1;
      default: n1088_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1090_o = n1067_o;
      2'b01: n1090_o = n66_reg2;
      default: n1090_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1092_o = n1068_o;
      2'b01: n1092_o = n118_o;
      default: n1092_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1094_o = n1069_o;
      2'b01: n1094_o = n296_o;
      default: n1094_o = 1'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1100_o = n1071_o;
      2'b01: n1100_o = n66_t;
      default: n1100_o = 32'bX;
    endcase
  /* b20.vhd:103:9  */
  always @*
    case (n1075_o)
      2'b10: n1102_o = n1072_o;
      2'b01: n1102_o = n66_d;
      default: n1102_o = 32'bX;
    endcase
  /* b20.vhd:82:7  */
  assign n1104_o = n66_state == 1'b1;
  assign n1105_o = {n1104_o, n92_o};
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1107_o = n1077_o;
      2'b01: n1107_o = n89_o;
      default: n1107_o = 20'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1109_o = n1079_o;
      2'b01: n1109_o = n1251_q;
      default: n1109_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1112_o = n1081_o;
      2'b01: n1112_o = 1'b1;
      default: n1112_o = 1'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1116_o = n1084_o;
      2'b01: n1116_o = 1'b0;
      default: n1116_o = 1'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1119_o = n1086_o;
      2'b01: n1119_o = n66_reg0;
      default: n1119_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1121_o = n1088_o;
      2'b01: n1121_o = n66_reg1;
      default: n1121_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1123_o = n1090_o;
      2'b01: n1123_o = n66_reg2;
      default: n1123_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1125_o = n1092_o;
      2'b01: n1125_o = n66_reg3;
      default: n1125_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1127_o = n1094_o;
      2'b01: n1127_o = n66_b;
      default: n1127_o = 1'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1143_o = n96_o;
      2'b01: n1143_o = datai;
      default: n1143_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1147_o = 1'b0;
      2'b01: n1147_o = 1'b1;
      default: n1147_o = 1'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1153_o = n1100_o;
      2'b01: n1153_o = n66_t;
      default: n1153_o = 32'bX;
    endcase
  /* b20.vhd:74:7  */
  always @*
    case (n1105_o)
      2'b10: n1155_o = n1102_o;
      2'b01: n1155_o = n66_d;
      default: n1155_o = 32'bX;
    endcase
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1229_q <= 32'b00000000000000000000000000000000;
    else
      n1229_q <= n1119_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1230_q <= 32'b00000000000000000000000000000000;
    else
      n1230_q <= n1121_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1231_q <= 32'b00000000000000000000000000000000;
    else
      n1231_q <= n1123_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1232_q <= 32'b00000000000000000000000000000000;
    else
      n1232_q <= n1125_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1233_q <= 1'b0;
    else
      n1233_q <= n1127_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1241_q <= 32'b00000000000000000000000000000000;
    else
      n1241_q <= n1143_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1242_q <= 1'b0;
    else
      n1242_q <= n1147_o;
  /* b20.vhd:15:1  */
  assign n1245_o = ~reset;
  /* b20.vhd:71:2  */
  assign n1246_o = n1245_o ? n1153_o : n66_t;
  /* b20.vhd:71:2  */
  always @(posedge clock)
    n1247_q <= n1246_o;
  initial
    n1247_q = 32'b10000000000000000000000000000000;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1248_q <= 32'b00000000000000000000000000000000;
    else
      n1248_q <= n1155_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1250_q <= 20'b00000000000000000000;
    else
      n1250_q <= n1107_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1251_q <= 32'b00000000000000000000000000000000;
    else
      n1251_q <= n1109_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1252_q <= 1'b0;
    else
      n1252_q <= n1112_o;
  /* b20.vhd:71:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1253_q <= 1'b0;
    else
      n1253_q <= n1116_o;
endmodule

module b20
  (input  clock,
   input  reset,
   input  [31:0] si,
   output [19:0] so,
   output rd,
   output wr);
  wire [19:0] addr_1;
  wire [19:0] addr_2;
  wire [31:0] datai_1;
  wire [31:0] datai_2;
  wire [31:0] datao_1;
  wire [31:0] datao_2;
  wire rd_1;
  wire rd_2;
  wire wr_1;
  wire wr_2;
  wire [19:0] p1_n3;
  wire [31:0] p1_n4;
  wire p1_n5;
  wire p1_n6;
  wire [19:0] p1_addr;
  wire [31:0] p1_datao;
  wire p1_rd;
  wire p1_wr;
  wire [19:0] p2_n15;
  wire [31:0] p2_n16;
  wire p2_n17;
  wire p2_n18;
  wire [19:0] p2_addr;
  wire [31:0] p2_datao;
  wire p2_rd;
  wire p2_wr;
  wire [31:0] n29_o;
  wire [31:0] n30_o;
  wire [31:0] n31_o;
  wire [19:0] n32_o;
  wire n34_o;
  wire n35_o;
  wire n36_o;
  wire n37_o;
  wire [31:0] n38_o;
  wire n40_o;
  wire [31:0] n41_o;
  wire n43_o;
  wire n44_o;
  wire n45_o;
  wire n46_o;
  wire [31:0] n47_o;
  wire n49_o;
  wire [31:0] n50_o;
  wire n52_o;
  wire n53_o;
  wire n54_o;
  wire n55_o;
  wire n56_o;
  wire [31:0] n57_o;
  wire [31:0] n58_o;
  wire [31:0] n59_o;
  wire [31:0] n60_o;
  assign so = n32_o;
  assign rd = n35_o;
  assign wr = n37_o;
  /* b20.vhd:1054:8  */
  assign addr_1 = p1_n3; // (signal)
  /* b20.vhd:1054:15  */
  assign addr_2 = p2_n15; // (signal)
  /* b20.vhd:1055:8  */
  assign datai_1 = n59_o; // (signal)
  /* b20.vhd:1055:16  */
  assign datai_2 = n60_o; // (signal)
  /* b20.vhd:1056:8  */
  assign datao_1 = p1_n4; // (signal)
  /* b20.vhd:1056:16  */
  assign datao_2 = p2_n16; // (signal)
  /* b20.vhd:1057:8  */
  assign rd_1 = p1_n5; // (signal)
  /* b20.vhd:1057:13  */
  assign rd_2 = p2_n17; // (signal)
  /* b20.vhd:1057:18  */
  assign wr_1 = p1_n6; // (signal)
  /* b20.vhd:1057:23  */
  assign wr_2 = p2_n18; // (signal)
  /* b20.vhd:1061:34  */
  assign p1_n3 = p1_addr; // (signal)
  /* b20.vhd:1061:50  */
  assign p1_n4 = p1_datao; // (signal)
  /* b20.vhd:1061:58  */
  assign p1_n5 = p1_rd; // (signal)
  /* b20.vhd:1061:63  */
  assign p1_n6 = p1_wr; // (signal)
  /* b20.vhd:1061:1  */
  b14 p1 (
    .clock(clock),
    .reset(reset),
    .datai(datai_1),
    .addr(p1_addr),
    .datao(p1_datao),
    .rd(p1_rd),
    .wr(p1_wr));
  /* b20.vhd:1063:37  */
  assign p2_n15 = p2_addr; // (signal)
  /* b20.vhd:1063:53  */
  assign p2_n16 = p2_datao; // (signal)
  /* b20.vhd:1063:61  */
  assign p2_n17 = p2_rd; // (signal)
  /* b20.vhd:1063:66  */
  assign p2_n18 = p2_wr; // (signal)
  /* b20.vhd:1063:1  */
  b14rev p2 (
    .clock(clock),
    .reset(reset),
    .datai(datai_2),
    .addr(p2_addr),
    .datao(p2_datao),
    .rd(p2_rd),
    .wr(p2_wr));
  /* b20.vhd:1068:19  */
  assign n29_o = {12'b0, addr_1};  //  uext
  /* b20.vhd:1068:19  */
  assign n30_o = {12'b0, addr_2};  //  uext
  /* b20.vhd:1068:19  */
  assign n31_o = n29_o + n30_o;
  assign n32_o = n31_o[19:0];
  /* b20.vhd:1071:20  */
  assign n34_o = ~rd_2;
  /* b20.vhd:1071:16  */
  assign n35_o = rd_1 ^ n34_o;
  /* b20.vhd:1073:20  */
  assign n36_o = ~wr_2;
  /* b20.vhd:1073:16  */
  assign n37_o = wr_1 ^ n36_o;
  /* b20.vhd:1075:16  */
  assign n38_o = {12'b0, addr_1};  //  uext
  /* b20.vhd:1075:16  */
  assign n40_o = $signed(n38_o) < $signed(32'b00000000000010000000000000000000);
  /* b20.vhd:1075:35  */
  assign n41_o = {12'b0, addr_2};  //  uext
  /* b20.vhd:1075:35  */
  assign n43_o = $signed(n41_o) < $signed(32'b00000000000010000000000000000000);
  /* b20.vhd:1075:24  */
  assign n44_o = n43_o & n40_o;
  /* b20.vhd:1075:52  */
  assign n45_o = ~rd_1;
  /* b20.vhd:1075:43  */
  assign n46_o = n45_o & n44_o;
  /* b20.vhd:1076:17  */
  assign n47_o = {12'b0, addr_1};  //  uext
  /* b20.vhd:1076:17  */
  assign n49_o = $signed(n47_o) > $signed(32'b00000000000001111111111111111111);
  /* b20.vhd:1076:38  */
  assign n50_o = {12'b0, addr_2};  //  uext
  /* b20.vhd:1076:38  */
  assign n52_o = $signed(n50_o) > $signed(32'b00000000000001111111111111111111);
  /* b20.vhd:1076:27  */
  assign n53_o = n52_o & n49_o;
  /* b20.vhd:1076:57  */
  assign n54_o = ~rd_2;
  /* b20.vhd:1076:48  */
  assign n55_o = n54_o & n53_o;
  /* b20.vhd:1075:59  */
  assign n56_o = n46_o | n55_o;
  /* b20.vhd:1077:28  */
  assign n57_o = datao_2 + si;
  /* b20.vhd:1081:28  */
  assign n58_o = datao_1 + si;
  /* b20.vhd:1075:5  */
  assign n59_o = n56_o ? n57_o : datao_2;
  /* b20.vhd:1075:5  */
  assign n60_o = n56_o ? datao_1 : n58_o;
endmodule

