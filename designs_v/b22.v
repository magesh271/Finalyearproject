

module b14rev
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n2473_reg0;
  reg [31:0] n2473_reg1;
  reg [31:0] n2473_reg2;
  reg [31:0] n2473_reg3;
  reg n2473_b;
  reg [31:0] n2473_ir;
  reg n2473_state;
  reg [31:0] n2473_t;
  reg [31:0] n2473_d;
  wire [19:0] n2496_o;
  wire n2499_o;
  wire n2501_o;
  wire [31:0] n2502_o;
  wire [31:0] n2503_o;
  wire [31:0] n2505_o;
  wire [1:0] n2506_o;
  wire [31:0] n2509_o;
  wire [2:0] n2510_o;
  wire [31:0] n2513_o;
  wire [3:0] n2514_o;
  wire [31:0] n2517_o;
  wire n2518_o;
  wire [19:0] n2520_o;
  wire [28:0] n2522_o;
  wire [31:0] n2523_o;
  wire [31:0] n2525_o;
  wire [31:0] n2527_o;
  wire [1:0] n2528_o;
  wire n2531_o;
  wire n2533_o;
  wire n2535_o;
  wire n2537_o;
  wire [3:0] n2538_o;
  reg [31:0] n2540_o;
  wire [31:0] n2541_o;
  wire n2543_o;
  wire n2545_o;
  wire [31:0] n2546_o;
  wire [31:0] n2547_o;
  wire [19:0] n2548_o;
  wire n2551_o;
  wire [31:0] n2552_o;
  wire [31:0] n2553_o;
  wire [19:0] n2554_o;
  wire n2557_o;
  wire [3:0] n2558_o;
  reg [19:0] n2560_o;
  reg n2566_o;
  reg [31:0] n2568_o;
  wire n2569_o;
  wire n2572_o;
  wire n2574_o;
  wire n2575_o;
  wire n2576_o;
  wire n2579_o;
  wire n2581_o;
  wire n2582_o;
  wire n2585_o;
  wire n2587_o;
  wire n2588_o;
  wire n2589_o;
  wire n2592_o;
  wire n2594_o;
  wire n2595_o;
  wire n2596_o;
  wire n2599_o;
  wire n2601_o;
  wire n2602_o;
  wire n2605_o;
  wire n2607_o;
  wire n2609_o;
  wire [31:0] n2611_o;
  wire [31:0] n2612_o;
  wire n2613_o;
  wire n2616_o;
  wire n2618_o;
  wire n2620_o;
  wire [31:0] n2622_o;
  wire [31:0] n2623_o;
  wire n2624_o;
  wire n2625_o;
  wire n2628_o;
  wire n2630_o;
  wire n2631_o;
  wire n2632_o;
  wire n2635_o;
  wire n2637_o;
  wire n2638_o;
  wire n2639_o;
  wire n2640_o;
  wire n2643_o;
  wire n2645_o;
  wire n2646_o;
  wire n2647_o;
  wire n2650_o;
  wire n2652_o;
  wire n2653_o;
  wire n2654_o;
  wire n2655_o;
  wire n2658_o;
  wire n2660_o;
  wire n2661_o;
  wire n2662_o;
  wire n2663_o;
  wire n2666_o;
  wire n2668_o;
  wire n2669_o;
  wire n2670_o;
  wire n2673_o;
  wire n2675_o;
  wire n2677_o;
  wire [31:0] n2679_o;
  wire [31:0] n2680_o;
  wire n2681_o;
  wire n2682_o;
  wire n2685_o;
  wire n2687_o;
  wire n2689_o;
  wire [31:0] n2691_o;
  wire [31:0] n2692_o;
  wire n2693_o;
  wire n2694_o;
  wire n2695_o;
  wire n2698_o;
  wire n2700_o;
  wire [15:0] n2701_o;
  reg n2703_o;
  wire n2707_o;
  wire [31:0] n2708_o;
  wire n2710_o;
  wire n2711_o;
  wire [31:0] n2712_o;
  wire n2714_o;
  wire n2715_o;
  wire [31:0] n2717_o;
  wire [31:0] n2718_o;
  wire n2720_o;
  wire [31:0] n2722_o;
  wire [31:0] n2723_o;
  wire n2725_o;
  wire [31:0] n2726_o;
  wire n2728_o;
  wire [31:0] n2729_o;
  wire n2731_o;
  wire [31:0] n2732_o;
  wire n2734_o;
  wire [31:0] n2736_o;
  wire [31:0] n2738_o;
  wire [31:0] n2740_o;
  wire [31:0] n2742_o;
  wire [31:0] n2743_o;
  wire [31:0] n2744_o;
  wire [31:0] n2745_o;
  wire n2747_o;
  wire n2749_o;
  wire [31:0] n2750_o;
  wire [31:0] n2751_o;
  wire [19:0] n2752_o;
  wire n2755_o;
  wire [31:0] n2756_o;
  wire [31:0] n2757_o;
  wire [19:0] n2758_o;
  wire n2761_o;
  wire [3:0] n2762_o;
  reg [19:0] n2764_o;
  reg n2770_o;
  reg [31:0] n2772_o;
  wire [31:0] n2774_o;
  wire n2776_o;
  wire [31:0] n2778_o;
  wire n2780_o;
  wire [31:0] n2782_o;
  wire n2784_o;
  wire [31:0] n2786_o;
  wire n2788_o;
  wire [3:0] n2789_o;
  reg [31:0] n2790_o;
  reg [31:0] n2791_o;
  reg [31:0] n2792_o;
  reg [31:0] n2793_o;
  wire n2795_o;
  wire [31:0] n2796_o;
  wire n2798_o;
  wire n2800_o;
  wire [31:0] n2801_o;
  wire [31:0] n2802_o;
  wire [19:0] n2803_o;
  wire n2806_o;
  wire [31:0] n2807_o;
  wire [31:0] n2808_o;
  wire [19:0] n2809_o;
  wire n2812_o;
  wire [3:0] n2813_o;
  reg [19:0] n2815_o;
  reg n2821_o;
  reg [31:0] n2823_o;
  wire n2825_o;
  wire [31:0] n2826_o;
  wire n2828_o;
  wire n2830_o;
  wire [31:0] n2831_o;
  wire [31:0] n2832_o;
  wire [19:0] n2833_o;
  wire n2836_o;
  wire [31:0] n2837_o;
  wire [31:0] n2838_o;
  wire [19:0] n2839_o;
  wire n2842_o;
  wire [3:0] n2843_o;
  reg [19:0] n2845_o;
  reg n2851_o;
  reg [31:0] n2853_o;
  wire n2855_o;
  wire n2857_o;
  wire n2859_o;
  wire n2861_o;
  wire [3:0] n2862_o;
  reg [31:0] n2863_o;
  reg [31:0] n2864_o;
  reg [31:0] n2865_o;
  reg [31:0] n2866_o;
  wire n2868_o;
  wire [31:0] n2869_o;
  wire n2871_o;
  wire n2873_o;
  wire [31:0] n2874_o;
  wire [31:0] n2875_o;
  wire [19:0] n2876_o;
  wire n2879_o;
  wire [31:0] n2880_o;
  wire [31:0] n2881_o;
  wire [19:0] n2882_o;
  wire n2885_o;
  wire [3:0] n2886_o;
  reg [19:0] n2888_o;
  reg n2894_o;
  reg [31:0] n2896_o;
  wire n2898_o;
  wire n2900_o;
  wire n2902_o;
  wire n2904_o;
  wire [3:0] n2905_o;
  reg [31:0] n2906_o;
  reg [31:0] n2907_o;
  reg [31:0] n2908_o;
  reg [31:0] n2909_o;
  wire n2911_o;
  wire [31:0] n2912_o;
  wire n2914_o;
  wire n2916_o;
  wire [31:0] n2917_o;
  wire [31:0] n2918_o;
  wire [19:0] n2919_o;
  wire n2922_o;
  wire [31:0] n2923_o;
  wire [31:0] n2924_o;
  wire [19:0] n2925_o;
  wire n2928_o;
  wire [3:0] n2929_o;
  reg [19:0] n2931_o;
  reg n2937_o;
  reg [31:0] n2939_o;
  wire [31:0] n2940_o;
  wire [29:0] n2941_o;
  wire [31:0] n2942_o;
  wire n2944_o;
  wire [31:0] n2945_o;
  wire [29:0] n2946_o;
  wire [31:0] n2947_o;
  wire n2949_o;
  wire [31:0] n2950_o;
  wire [29:0] n2951_o;
  wire [31:0] n2952_o;
  wire n2954_o;
  wire [31:0] n2955_o;
  wire [29:0] n2956_o;
  wire [31:0] n2957_o;
  wire n2959_o;
  wire [3:0] n2960_o;
  reg [31:0] n2961_o;
  reg [31:0] n2962_o;
  reg [31:0] n2963_o;
  reg [31:0] n2964_o;
  wire n2966_o;
  wire [31:0] n2967_o;
  wire n2969_o;
  wire n2971_o;
  wire [31:0] n2972_o;
  wire [31:0] n2973_o;
  wire [19:0] n2974_o;
  wire n2977_o;
  wire [31:0] n2978_o;
  wire [31:0] n2979_o;
  wire [19:0] n2980_o;
  wire n2983_o;
  wire [3:0] n2984_o;
  reg [19:0] n2986_o;
  reg n2992_o;
  reg [31:0] n2994_o;
  wire [31:0] n2995_o;
  wire [29:0] n2996_o;
  wire [31:0] n2997_o;
  wire n2999_o;
  wire [31:0] n3000_o;
  wire [29:0] n3001_o;
  wire [31:0] n3002_o;
  wire n3004_o;
  wire [31:0] n3005_o;
  wire [29:0] n3006_o;
  wire [31:0] n3007_o;
  wire n3009_o;
  wire [31:0] n3010_o;
  wire [29:0] n3011_o;
  wire [31:0] n3012_o;
  wire n3014_o;
  wire [3:0] n3015_o;
  reg [31:0] n3016_o;
  reg [31:0] n3017_o;
  reg [31:0] n3018_o;
  reg [31:0] n3019_o;
  wire n3021_o;
  wire [31:0] n3022_o;
  wire n3024_o;
  wire n3026_o;
  wire [31:0] n3027_o;
  wire [31:0] n3028_o;
  wire [19:0] n3029_o;
  wire n3032_o;
  wire [31:0] n3033_o;
  wire [31:0] n3034_o;
  wire [19:0] n3035_o;
  wire n3038_o;
  wire [3:0] n3039_o;
  reg [19:0] n3041_o;
  reg n3047_o;
  reg [31:0] n3049_o;
  wire [31:0] n3050_o;
  wire [29:0] n3051_o;
  wire [31:0] n3052_o;
  wire n3054_o;
  wire [31:0] n3055_o;
  wire [29:0] n3056_o;
  wire [31:0] n3057_o;
  wire n3059_o;
  wire [31:0] n3060_o;
  wire [29:0] n3061_o;
  wire [31:0] n3062_o;
  wire n3064_o;
  wire [31:0] n3065_o;
  wire [29:0] n3066_o;
  wire [31:0] n3067_o;
  wire n3069_o;
  wire [3:0] n3070_o;
  reg [31:0] n3071_o;
  reg [31:0] n3072_o;
  reg [31:0] n3073_o;
  reg [31:0] n3074_o;
  wire n3076_o;
  wire [31:0] n3077_o;
  wire n3079_o;
  wire n3081_o;
  wire [31:0] n3082_o;
  wire [31:0] n3083_o;
  wire [19:0] n3084_o;
  wire n3087_o;
  wire [31:0] n3088_o;
  wire [31:0] n3089_o;
  wire [19:0] n3090_o;
  wire n3093_o;
  wire [3:0] n3094_o;
  reg [19:0] n3096_o;
  reg n3102_o;
  reg [31:0] n3104_o;
  wire [31:0] n3105_o;
  wire [29:0] n3106_o;
  wire [31:0] n3107_o;
  wire n3109_o;
  wire [31:0] n3110_o;
  wire [29:0] n3111_o;
  wire [31:0] n3112_o;
  wire n3114_o;
  wire [31:0] n3115_o;
  wire [29:0] n3116_o;
  wire [31:0] n3117_o;
  wire n3119_o;
  wire [31:0] n3120_o;
  wire [29:0] n3121_o;
  wire [31:0] n3122_o;
  wire n3124_o;
  wire [3:0] n3125_o;
  reg [31:0] n3126_o;
  reg [31:0] n3127_o;
  reg [31:0] n3128_o;
  reg [31:0] n3129_o;
  wire n3131_o;
  wire [31:0] n3132_o;
  wire n3134_o;
  wire n3136_o;
  wire [31:0] n3137_o;
  wire [31:0] n3138_o;
  wire [19:0] n3139_o;
  wire n3142_o;
  wire [31:0] n3143_o;
  wire [31:0] n3144_o;
  wire [19:0] n3145_o;
  wire n3148_o;
  wire [3:0] n3149_o;
  reg [19:0] n3151_o;
  reg n3157_o;
  reg [31:0] n3159_o;
  wire [31:0] n3160_o;
  wire [29:0] n3161_o;
  wire [31:0] n3162_o;
  wire n3164_o;
  wire [31:0] n3165_o;
  wire [29:0] n3166_o;
  wire [31:0] n3167_o;
  wire n3169_o;
  wire [31:0] n3170_o;
  wire [29:0] n3171_o;
  wire [31:0] n3172_o;
  wire n3174_o;
  wire [31:0] n3175_o;
  wire [29:0] n3176_o;
  wire [31:0] n3177_o;
  wire n3179_o;
  wire [3:0] n3180_o;
  reg [31:0] n3181_o;
  reg [31:0] n3182_o;
  reg [31:0] n3183_o;
  reg [31:0] n3184_o;
  wire n3186_o;
  wire [31:0] n3187_o;
  wire n3189_o;
  wire n3191_o;
  wire [31:0] n3192_o;
  wire [31:0] n3193_o;
  wire [19:0] n3194_o;
  wire n3197_o;
  wire [31:0] n3198_o;
  wire [31:0] n3199_o;
  wire [19:0] n3200_o;
  wire n3203_o;
  wire [3:0] n3204_o;
  reg [19:0] n3206_o;
  reg n3212_o;
  reg [31:0] n3214_o;
  wire [31:0] n3215_o;
  wire [29:0] n3216_o;
  wire [31:0] n3217_o;
  wire n3219_o;
  wire [31:0] n3220_o;
  wire [29:0] n3221_o;
  wire [31:0] n3222_o;
  wire n3224_o;
  wire [31:0] n3225_o;
  wire [29:0] n3226_o;
  wire [31:0] n3227_o;
  wire n3229_o;
  wire [31:0] n3230_o;
  wire [29:0] n3231_o;
  wire [31:0] n3232_o;
  wire n3234_o;
  wire [3:0] n3235_o;
  reg [31:0] n3236_o;
  reg [31:0] n3237_o;
  reg [31:0] n3238_o;
  reg [31:0] n3239_o;
  wire n3241_o;
  wire [31:0] n3242_o;
  wire n3244_o;
  wire n3246_o;
  wire [31:0] n3247_o;
  wire [31:0] n3248_o;
  wire [19:0] n3249_o;
  wire n3252_o;
  wire [31:0] n3253_o;
  wire [31:0] n3254_o;
  wire [19:0] n3255_o;
  wire n3258_o;
  wire [3:0] n3259_o;
  reg [19:0] n3261_o;
  reg n3267_o;
  reg [31:0] n3269_o;
  wire [31:0] n3270_o;
  wire [29:0] n3271_o;
  wire [31:0] n3272_o;
  wire n3274_o;
  wire [31:0] n3275_o;
  wire [29:0] n3276_o;
  wire [31:0] n3277_o;
  wire n3279_o;
  wire [31:0] n3280_o;
  wire [29:0] n3281_o;
  wire [31:0] n3282_o;
  wire n3284_o;
  wire [31:0] n3285_o;
  wire [29:0] n3286_o;
  wire [31:0] n3287_o;
  wire n3289_o;
  wire [3:0] n3290_o;
  reg [31:0] n3291_o;
  reg [31:0] n3292_o;
  reg [31:0] n3293_o;
  reg [31:0] n3294_o;
  wire n3296_o;
  wire [31:0] n3297_o;
  wire n3299_o;
  wire n3301_o;
  wire [31:0] n3302_o;
  wire [31:0] n3303_o;
  wire [19:0] n3304_o;
  wire n3307_o;
  wire [31:0] n3308_o;
  wire [31:0] n3309_o;
  wire [19:0] n3310_o;
  wire n3313_o;
  wire [3:0] n3314_o;
  reg [19:0] n3316_o;
  reg n3322_o;
  reg [31:0] n3324_o;
  wire [31:0] n3325_o;
  wire [29:0] n3326_o;
  wire [31:0] n3327_o;
  wire n3329_o;
  wire [31:0] n3330_o;
  wire [29:0] n3331_o;
  wire [31:0] n3332_o;
  wire n3334_o;
  wire [31:0] n3335_o;
  wire [29:0] n3336_o;
  wire [31:0] n3337_o;
  wire n3339_o;
  wire [31:0] n3340_o;
  wire [29:0] n3341_o;
  wire [31:0] n3342_o;
  wire n3344_o;
  wire [3:0] n3345_o;
  reg [31:0] n3346_o;
  reg [31:0] n3347_o;
  reg [31:0] n3348_o;
  reg [31:0] n3349_o;
  wire n3351_o;
  wire [31:0] n3353_o;
  wire n3355_o;
  wire [31:0] n3357_o;
  wire [28:0] n3358_o;
  wire [31:0] n3359_o;
  wire [31:0] n3360_o;
  wire n3362_o;
  wire [28:0] n3363_o;
  wire [31:0] n3364_o;
  wire [31:0] n3366_o;
  wire n3368_o;
  wire [28:0] n3369_o;
  wire [31:0] n3370_o;
  wire [31:0] n3372_o;
  wire n3374_o;
  wire n3377_o;
  wire n3379_o;
  wire [3:0] n3380_o;
  reg n3381_o;
  reg [31:0] n3382_o;
  wire n3384_o;
  wire n3386_o;
  wire n3388_o;
  wire n3390_o;
  wire [3:0] n3391_o;
  reg [31:0] n3392_o;
  reg [31:0] n3393_o;
  reg [31:0] n3394_o;
  reg [31:0] n3395_o;
  wire n3397_o;
  wire n3399_o;
  wire n3401_o;
  wire n3402_o;
  wire n3404_o;
  wire n3405_o;
  wire [13:0] n3406_o;
  reg [19:0] n3408_o;
  reg n3411_o;
  reg [31:0] n3413_o;
  reg [31:0] n3415_o;
  reg [31:0] n3417_o;
  reg [31:0] n3419_o;
  reg n3421_o;
  reg [31:0] n3426_o;
  wire [31:0] n3427_o;
  wire n3429_o;
  wire [31:0] n3430_o;
  wire n3432_o;
  wire [31:0] n3433_o;
  wire n3435_o;
  wire [19:0] n3436_o;
  wire [31:0] n3437_o;
  wire [31:0] n3438_o;
  wire [19:0] n3439_o;
  wire [31:0] n3440_o;
  wire [31:0] n3441_o;
  wire n3443_o;
  wire [19:0] n3444_o;
  wire [31:0] n3445_o;
  wire [31:0] n3446_o;
  wire [19:0] n3447_o;
  wire [31:0] n3448_o;
  wire [31:0] n3449_o;
  wire n3451_o;
  wire [3:0] n3452_o;
  reg [31:0] n3454_o;
  wire [19:0] n3455_o;
  wire [19:0] n3457_o;
  wire [31:0] n3458_o;
  wire n3461_o;
  wire [19:0] n3463_o;
  wire [31:0] n3464_o;
  wire n3466_o;
  wire n3468_o;
  wire [31:0] n3469_o;
  wire [31:0] n3470_o;
  wire [31:0] n3471_o;
  wire [31:0] n3472_o;
  wire n3473_o;
  wire [31:0] n3475_o;
  wire [31:0] n3476_o;
  wire n3478_o;
  wire [1:0] n3479_o;
  reg [19:0] n3481_o;
  reg [31:0] n3483_o;
  reg n3485_o;
  reg n3488_o;
  reg [31:0] n3490_o;
  reg [31:0] n3492_o;
  reg [31:0] n3494_o;
  reg [31:0] n3496_o;
  reg n3498_o;
  reg [31:0] n3504_o;
  reg [31:0] n3506_o;
  wire n3508_o;
  wire [1:0] n3509_o;
  reg [19:0] n3511_o;
  reg [31:0] n3513_o;
  reg n3516_o;
  reg n3520_o;
  reg [31:0] n3523_o;
  reg [31:0] n3525_o;
  reg [31:0] n3527_o;
  reg [31:0] n3529_o;
  reg n3531_o;
  reg [31:0] n3547_o;
  reg n3551_o;
  reg [31:0] n3557_o;
  reg [31:0] n3559_o;
  reg [31:0] n3633_q;
  reg [31:0] n3634_q;
  reg [31:0] n3635_q;
  reg [31:0] n3636_q;
  reg n3637_q;
  reg [31:0] n3645_q;
  reg n3646_q;
  wire n3649_o;
  wire [31:0] n3650_o;
  reg [31:0] n3651_q;
  reg [31:0] n3652_q;
  reg [19:0] n3654_q;
  reg [31:0] n3655_q;
  reg n3656_q;
  reg n3657_q;
  assign addr = n3654_q;
  assign datao = n3655_q;
  assign rd = n3656_q;
  assign wr = n3657_q;
  /* b22.vhd:531:10  */
  always @*
    n2473_reg0 = n3633_q; // (isignal)
  initial
    n2473_reg0 = 32'b10000000000000000000000000000000;
  /* b22.vhd:532:10  */
  always @*
    n2473_reg1 = n3634_q; // (isignal)
  initial
    n2473_reg1 = 32'b10000000000000000000000000000000;
  /* b22.vhd:533:10  */
  always @*
    n2473_reg2 = n3635_q; // (isignal)
  initial
    n2473_reg2 = 32'b10000000000000000000000000000000;
  /* b22.vhd:534:10  */
  always @*
    n2473_reg3 = n3636_q; // (isignal)
  initial
    n2473_reg3 = 32'b10000000000000000000000000000000;
  /* b22.vhd:536:10  */
  always @*
    n2473_b = n3637_q; // (isignal)
  initial
    n2473_b = 1'b0;
  /* b22.vhd:547:10  */
  always @*
    n2473_ir = n3645_q; // (isignal)
  initial
    n2473_ir = 32'b10000000000000000000000000000000;
  /* b22.vhd:549:10  */
  always @*
    n2473_state = n3646_q; // (isignal)
  initial
    n2473_state = 1'b1;
  /* b22.vhd:551:14  */
  always @*
    n2473_t = n3651_q; // (isignal)
  initial
    n2473_t = 32'b10000000000000000000000000000000;
  /* b22.vhd:552:10  */
  always @*
    n2473_d = n3652_q; // (isignal)
  initial
    n2473_d = 32'b10000000000000000000000000000000;
  assign n2496_o = n2473_reg3[19:0];
  /* b22.vhd:589:7  */
  assign n2499_o = n2473_state == 1'b0;
  /* b22.vhd:597:14  */
  assign n2501_o = $signed(n2473_ir) < $signed(32'b00000000000000000000000000000000);
  /* b22.vhd:598:17  */
  assign n2502_o = -n2473_ir;
  /* b22.vhd:597:9  */
  assign n2503_o = n2501_o ? n2502_o : n2473_ir;
  /* b22.vhd:600:19  */
  assign n2505_o = n2503_o / 32'b00001000000000000000000000000000; // sdiv
  assign n2506_o = n2505_o[1:0];
  /* b22.vhd:602:19  */
  assign n2509_o = n2503_o / 32'b00000001000000000000000000000000; // sdiv
  /* b22.vhd:1454:47  */
  assign n2510_o = n2509_o[2:0];
  /* b22.vhd:604:19  */
  assign n2513_o = n2503_o / 32'b00000000000010000000000000000000; // sdiv
  /* b22.vhd:1414:47  */
  assign n2514_o = n2513_o[3:0];
  /* b22.vhd:606:19  */
  assign n2517_o = n2503_o / 32'b00000000100000000000000000000000; // sdiv
  /* b22.vhd:1374:47  */
  assign n2518_o = n2517_o[0];
  /* b22.vhd:1354:47  */
  assign n2520_o = n2503_o[19:0];
  /* b22.vhd:1334:47  */
  assign n2522_o = n2473_reg3[28:0];
  /* b22.vhd:609:24  */
  assign n2523_o = {3'b0, n2522_o};  //  uext
  /* b22.vhd:609:34  */
  assign n2525_o = n2523_o - 32'b00000000000000000000000000001000;
  /* b22.vhd:610:17  */
  assign n2527_o = n2503_o / 32'b00100000000000000000000000000000; // sdiv
  /* b22.vhd:1279:47  */
  assign n2528_o = n2527_o[1:0];
  /* b22.vhd:612:9  */
  assign n2531_o = n2528_o == 2'b00;
  /* b22.vhd:613:9  */
  assign n2533_o = n2528_o == 2'b01;
  /* b22.vhd:614:9  */
  assign n2535_o = n2528_o == 2'b10;
  /* b22.vhd:615:9  */
  assign n2537_o = n2528_o == 2'b11;
  /* b22.vhd:1114:28  */
  assign n2538_o = {n2537_o, n2535_o, n2533_o, n2531_o};
  /* b22.vhd:611:9  */
  always @*
    case (n2538_o)
      4'b1000: n2540_o = n2525_o;
      4'b0100: n2540_o = n2473_reg2;
      4'b0010: n2540_o = n2473_reg1;
      4'b0001: n2540_o = n2473_reg0;
      default: n2540_o = 32'bX;
    endcase
  /* b22.vhd:620:21  */
  assign n2541_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:620:11  */
  assign n2543_o = n2506_o == 2'b00;
  /* b22.vhd:621:11  */
  assign n2545_o = n2506_o == 2'b01;
  /* b22.vhd:624:35  */
  assign n2546_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:624:35  */
  assign n2547_o = n2546_o - n2473_reg1;
  /* b22.vhd:78:7  */
  assign n2548_o = n2547_o[19:0];
  /* b22.vhd:624:11  */
  assign n2551_o = n2506_o == 2'b10;
  /* b22.vhd:627:35  */
  assign n2552_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:627:35  */
  assign n2553_o = n2552_o - n2473_reg2;
  assign n2554_o = n2553_o[19:0];
  /* b22.vhd:627:11  */
  assign n2557_o = n2506_o == 2'b11;
  assign n2558_o = {n2557_o, n2551_o, n2545_o, n2543_o};
  /* b22.vhd:619:11  */
  always @*
    case (n2558_o)
      4'b1000: n2560_o = n2554_o;
      4'b0100: n2560_o = n2548_o;
      4'b0010: n2560_o = n2520_o;
      4'b0001: n2560_o = n3654_q;
      default: n2560_o = 20'bX;
    endcase
  /* b22.vhd:619:11  */
  always @*
    case (n2558_o)
      4'b1000: n2566_o = 1'b1;
      4'b0100: n2566_o = 1'b1;
      4'b0010: n2566_o = 1'b1;
      4'b0001: n2566_o = 1'b0;
      default: n2566_o = 1'bX;
    endcase
  /* b22.vhd:619:11  */
  always @*
    case (n2558_o)
      4'b1000: n2568_o = datai;
      4'b0100: n2568_o = datai;
      4'b0010: n2568_o = datai;
      4'b0001: n2568_o = n2541_o;
      default: n2568_o = 32'bX;
    endcase
  /* b22.vhd:632:26  */
  assign n2569_o = $signed(n2540_o) < $signed(n2568_o);
  /* b22.vhd:632:21  */
  assign n2572_o = n2569_o ? 1'b1 : 1'b0;
  /* b22.vhd:632:11  */
  assign n2574_o = n2514_o == 4'b0000;
  /* b22.vhd:637:30  */
  assign n2575_o = $signed(n2540_o) < $signed(n2568_o);
  /* b22.vhd:637:24  */
  assign n2576_o = ~n2575_o;
  /* b22.vhd:637:21  */
  assign n2579_o = n2576_o ? 1'b1 : 1'b0;
  /* b22.vhd:637:11  */
  assign n2581_o = n2514_o == 4'b0001;
  /* b22.vhd:642:26  */
  assign n2582_o = n2540_o == n2568_o;
  /* b22.vhd:642:21  */
  assign n2585_o = n2582_o ? 1'b1 : 1'b0;
  /* b22.vhd:642:11  */
  assign n2587_o = n2514_o == 4'b0010;
  /* b22.vhd:647:30  */
  assign n2588_o = n2540_o == n2568_o;
  /* b22.vhd:647:24  */
  assign n2589_o = ~n2588_o;
  /* b22.vhd:647:21  */
  assign n2592_o = n2589_o ? 1'b1 : 1'b0;
  /* b22.vhd:647:11  */
  assign n2594_o = n2514_o == 4'b0011;
  /* b22.vhd:652:30  */
  assign n2595_o = $signed(n2540_o) > $signed(n2568_o);
  /* b22.vhd:652:24  */
  assign n2596_o = ~n2595_o;
  /* b22.vhd:652:21  */
  assign n2599_o = n2596_o ? 1'b1 : 1'b0;
  /* b22.vhd:652:11  */
  assign n2601_o = n2514_o == 4'b0100;
  /* b22.vhd:657:26  */
  assign n2602_o = $signed(n2540_o) > $signed(n2568_o);
  /* b22.vhd:657:21  */
  assign n2605_o = n2602_o ? 1'b1 : 1'b0;
  /* b22.vhd:657:11  */
  assign n2607_o = n2514_o == 4'b0101;
  /* b22.vhd:662:26  */
  assign n2609_o = $signed(n2540_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:663:27  */
  assign n2611_o = n2540_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:662:21  */
  assign n2612_o = n2609_o ? n2611_o : n2540_o;
  /* b22.vhd:665:24  */
  assign n2613_o = $signed(n2612_o) < $signed(n2568_o);
  /* b22.vhd:665:19  */
  assign n2616_o = n2613_o ? 1'b1 : 1'b0;
  /* b22.vhd:662:11  */
  assign n2618_o = n2514_o == 4'b0110;
  /* b22.vhd:670:26  */
  assign n2620_o = $signed(n2540_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:671:27  */
  assign n2622_o = n2540_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:670:21  */
  assign n2623_o = n2620_o ? n2622_o : n2540_o;
  /* b22.vhd:673:28  */
  assign n2624_o = $signed(n2623_o) < $signed(n2568_o);
  /* b22.vhd:673:22  */
  assign n2625_o = ~n2624_o;
  /* b22.vhd:673:19  */
  assign n2628_o = n2625_o ? 1'b1 : 1'b0;
  /* b22.vhd:670:11  */
  assign n2630_o = n2514_o == 4'b0111;
  /* b22.vhd:678:27  */
  assign n2631_o = $signed(n2540_o) < $signed(n2568_o);
  /* b22.vhd:678:32  */
  assign n2632_o = n2631_o | n2473_b;
  /* b22.vhd:678:21  */
  assign n2635_o = n2632_o ? 1'b1 : 1'b0;
  /* b22.vhd:678:11  */
  assign n2637_o = n2514_o == 4'b1000;
  /* b22.vhd:683:30  */
  assign n2638_o = $signed(n2540_o) < $signed(n2568_o);
  /* b22.vhd:683:24  */
  assign n2639_o = ~n2638_o;
  /* b22.vhd:683:35  */
  assign n2640_o = n2639_o | n2473_b;
  /* b22.vhd:683:21  */
  assign n2643_o = n2640_o ? 1'b1 : 1'b0;
  /* b22.vhd:683:11  */
  assign n2645_o = n2514_o == 4'b1001;
  /* b22.vhd:688:28  */
  assign n2646_o = n2540_o == n2568_o;
  /* b22.vhd:688:33  */
  assign n2647_o = n2646_o | n2473_b;
  /* b22.vhd:688:22  */
  assign n2650_o = n2647_o ? 1'b1 : 1'b0;
  /* b22.vhd:688:11  */
  assign n2652_o = n2514_o == 4'b1010;
  /* b22.vhd:693:31  */
  assign n2653_o = n2540_o == n2568_o;
  /* b22.vhd:693:25  */
  assign n2654_o = ~n2653_o;
  /* b22.vhd:693:36  */
  assign n2655_o = n2654_o | n2473_b;
  /* b22.vhd:693:22  */
  assign n2658_o = n2655_o ? 1'b1 : 1'b0;
  /* b22.vhd:693:11  */
  assign n2660_o = n2514_o == 4'b1011;
  /* b22.vhd:698:31  */
  assign n2661_o = $signed(n2540_o) > $signed(n2568_o);
  /* b22.vhd:698:25  */
  assign n2662_o = ~n2661_o;
  /* b22.vhd:698:36  */
  assign n2663_o = n2662_o | n2473_b;
  /* b22.vhd:698:22  */
  assign n2666_o = n2663_o ? 1'b1 : 1'b0;
  /* b22.vhd:698:11  */
  assign n2668_o = n2514_o == 4'b1100;
  /* b22.vhd:703:28  */
  assign n2669_o = $signed(n2540_o) > $signed(n2568_o);
  /* b22.vhd:703:33  */
  assign n2670_o = n2669_o | n2473_b;
  /* b22.vhd:703:22  */
  assign n2673_o = n2670_o ? 1'b1 : 1'b0;
  /* b22.vhd:703:11  */
  assign n2675_o = n2514_o == 4'b1101;
  /* b22.vhd:708:27  */
  assign n2677_o = $signed(n2540_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:709:27  */
  assign n2679_o = n2540_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:708:22  */
  assign n2680_o = n2677_o ? n2679_o : n2540_o;
  /* b22.vhd:711:26  */
  assign n2681_o = $signed(n2680_o) < $signed(n2568_o);
  /* b22.vhd:711:31  */
  assign n2682_o = n2681_o | n2473_b;
  /* b22.vhd:711:20  */
  assign n2685_o = n2682_o ? 1'b1 : 1'b0;
  /* b22.vhd:708:11  */
  assign n2687_o = n2514_o == 4'b1110;
  /* b22.vhd:716:27  */
  assign n2689_o = $signed(n2540_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:717:27  */
  assign n2691_o = n2540_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:716:22  */
  assign n2692_o = n2689_o ? n2691_o : n2540_o;
  /* b22.vhd:719:29  */
  assign n2693_o = $signed(n2692_o) < $signed(n2568_o);
  /* b22.vhd:719:23  */
  assign n2694_o = ~n2693_o;
  /* b22.vhd:719:34  */
  assign n2695_o = n2694_o | n2473_b;
  /* b22.vhd:719:20  */
  assign n2698_o = n2695_o ? 1'b1 : 1'b0;
  /* b22.vhd:716:11  */
  assign n2700_o = n2514_o == 4'b1111;
  assign n2701_o = {n2700_o, n2687_o, n2675_o, n2668_o, n2660_o, n2652_o, n2645_o, n2637_o, n2630_o, n2618_o, n2607_o, n2601_o, n2594_o, n2587_o, n2581_o, n2574_o};
  /* b22.vhd:631:11  */
  always @*
    case (n2701_o)
      16'b1000000000000000: n2703_o = n2698_o;
      16'b0100000000000000: n2703_o = n2685_o;
      16'b0010000000000000: n2703_o = n2673_o;
      16'b0001000000000000: n2703_o = n2666_o;
      16'b0000100000000000: n2703_o = n2658_o;
      16'b0000010000000000: n2703_o = n2650_o;
      16'b0000001000000000: n2703_o = n2643_o;
      16'b0000000100000000: n2703_o = n2635_o;
      16'b0000000010000000: n2703_o = n2628_o;
      16'b0000000001000000: n2703_o = n2616_o;
      16'b0000000000100000: n2703_o = n2605_o;
      16'b0000000000010000: n2703_o = n2599_o;
      16'b0000000000001000: n2703_o = n2592_o;
      16'b0000000000000100: n2703_o = n2585_o;
      16'b0000000000000010: n2703_o = n2579_o;
      16'b0000000000000001: n2703_o = n2572_o;
      default: n2703_o = 1'bX;
    endcase
  /* b22.vhd:618:9  */
  assign n2707_o = n2518_o == 1'b1;
  /* b22.vhd:726:23  */
  assign n2708_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:726:23  */
  assign n2710_o = n2708_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:726:16  */
  assign n2711_o = ~n2710_o;
  /* b22.vhd:727:23  */
  assign n2712_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:727:23  */
  assign n2714_o = n2712_o == 32'b00000000000000000000000000000101;
  /* b22.vhd:728:22  */
  assign n2715_o = ~n2473_b;
  /* b22.vhd:728:19  */
  assign n2717_o = n2715_o ? 32'b00000000000000000000000000000011 : n2473_d;
  /* b22.vhd:731:26  */
  assign n2718_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:731:26  */
  assign n2720_o = n2718_o == 32'b00000000000000000000000000000100;
  /* b22.vhd:732:19  */
  assign n2722_o = n2473_b ? 32'b00000000000000000000000000000011 : n2473_d;
  /* b22.vhd:735:26  */
  assign n2723_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:735:26  */
  assign n2725_o = n2723_o == 32'b00000000000000000000000000000011;
  /* b22.vhd:737:26  */
  assign n2726_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:737:26  */
  assign n2728_o = n2726_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:738:26  */
  assign n2729_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:738:26  */
  assign n2731_o = n2729_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:739:26  */
  assign n2732_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:739:26  */
  assign n2734_o = n2732_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:739:17  */
  assign n2736_o = n2734_o ? 32'b00000000000000000000000000000000 : n2473_d;
  /* b22.vhd:738:17  */
  assign n2738_o = n2731_o ? 32'b00000000000000000000000000000001 : n2736_o;
  /* b22.vhd:737:17  */
  assign n2740_o = n2728_o ? 32'b00000000000000000000000000000010 : n2738_o;
  /* b22.vhd:735:17  */
  assign n2742_o = n2725_o ? 32'b00000000000000000000000000000011 : n2740_o;
  /* b22.vhd:731:17  */
  assign n2743_o = n2720_o ? n2722_o : n2742_o;
  /* b22.vhd:727:17  */
  assign n2744_o = n2714_o ? n2717_o : n2743_o;
  /* b22.vhd:744:25  */
  assign n2745_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:744:15  */
  assign n2747_o = n2506_o == 2'b00;
  /* b22.vhd:745:15  */
  assign n2749_o = n2506_o == 2'b01;
  /* b22.vhd:748:39  */
  assign n2750_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:748:39  */
  assign n2751_o = n2750_o - n2473_reg1;
  assign n2752_o = n2751_o[19:0];
  /* b22.vhd:748:15  */
  assign n2755_o = n2506_o == 2'b10;
  /* b22.vhd:751:39  */
  assign n2756_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:751:39  */
  assign n2757_o = n2756_o - n2473_reg2;
  assign n2758_o = n2757_o[19:0];
  /* b22.vhd:751:15  */
  assign n2761_o = n2506_o == 2'b11;
  assign n2762_o = {n2761_o, n2755_o, n2749_o, n2747_o};
  /* b22.vhd:743:15  */
  always @*
    case (n2762_o)
      4'b1000: n2764_o = n2758_o;
      4'b0100: n2764_o = n2752_o;
      4'b0010: n2764_o = n2520_o;
      4'b0001: n2764_o = n3654_q;
      default: n2764_o = 20'bX;
    endcase
  /* b22.vhd:743:15  */
  always @*
    case (n2762_o)
      4'b1000: n2770_o = 1'b1;
      4'b0100: n2770_o = 1'b1;
      4'b0010: n2770_o = 1'b1;
      4'b0001: n2770_o = 1'b0;
      default: n2770_o = 1'bX;
    endcase
  /* b22.vhd:743:15  */
  always @*
    case (n2762_o)
      4'b1000: n2772_o = datai;
      4'b0100: n2772_o = datai;
      4'b0010: n2772_o = datai;
      4'b0001: n2772_o = n2745_o;
      default: n2772_o = 32'bX;
    endcase
  /* b22.vhd:757:35  */
  assign n2774_o = 32'b00000000000000000000000000000000 + n2772_o;
  /* b22.vhd:757:15  */
  assign n2776_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:758:35  */
  assign n2778_o = 32'b00000000000000000000000000000000 + n2772_o;
  /* b22.vhd:758:15  */
  assign n2780_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:759:35  */
  assign n2782_o = 32'b00000000000000000000000000000000 + n2772_o;
  /* b22.vhd:759:15  */
  assign n2784_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:760:35  */
  assign n2786_o = 32'b00000000000000000000000000000000 + n2772_o;
  /* b22.vhd:760:15  */
  assign n2788_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n2789_o = {n2788_o, n2784_o, n2780_o, n2776_o};
  /* b22.vhd:756:15  */
  always @*
    case (n2789_o)
      4'b1000: n2790_o = n2473_reg0;
      4'b0100: n2790_o = n2473_reg0;
      4'b0010: n2790_o = n2473_reg0;
      4'b0001: n2790_o = n2774_o;
      default: n2790_o = n2473_reg0;
    endcase
  /* b22.vhd:756:15  */
  always @*
    case (n2789_o)
      4'b1000: n2791_o = n2473_reg1;
      4'b0100: n2791_o = n2473_reg1;
      4'b0010: n2791_o = n2778_o;
      4'b0001: n2791_o = n2473_reg1;
      default: n2791_o = n2473_reg1;
    endcase
  /* b22.vhd:756:15  */
  always @*
    case (n2789_o)
      4'b1000: n2792_o = n2473_reg2;
      4'b0100: n2792_o = n2782_o;
      4'b0010: n2792_o = n2473_reg2;
      4'b0001: n2792_o = n2473_reg2;
      default: n2792_o = n2473_reg2;
    endcase
  /* b22.vhd:756:15  */
  always @*
    case (n2789_o)
      4'b1000: n2793_o = n2786_o;
      4'b0100: n2793_o = n2525_o;
      4'b0010: n2793_o = n2525_o;
      4'b0001: n2793_o = n2525_o;
      default: n2793_o = n2525_o;
    endcase
  /* b22.vhd:742:13  */
  assign n2795_o = n2514_o == 4'b0000;
  /* b22.vhd:765:25  */
  assign n2796_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:765:15  */
  assign n2798_o = n2506_o == 2'b00;
  /* b22.vhd:766:15  */
  assign n2800_o = n2506_o == 2'b01;
  /* b22.vhd:769:39  */
  assign n2801_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:769:39  */
  assign n2802_o = n2801_o - n2473_reg1;
  assign n2803_o = n2802_o[19:0];
  /* b22.vhd:769:15  */
  assign n2806_o = n2506_o == 2'b10;
  /* b22.vhd:772:39  */
  assign n2807_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:772:39  */
  assign n2808_o = n2807_o - n2473_reg2;
  assign n2809_o = n2808_o[19:0];
  /* b22.vhd:772:15  */
  assign n2812_o = n2506_o == 2'b11;
  assign n2813_o = {n2812_o, n2806_o, n2800_o, n2798_o};
  /* b22.vhd:764:15  */
  always @*
    case (n2813_o)
      4'b1000: n2815_o = n2809_o;
      4'b0100: n2815_o = n2803_o;
      4'b0010: n2815_o = n2520_o;
      4'b0001: n2815_o = n3654_q;
      default: n2815_o = 20'bX;
    endcase
  /* b22.vhd:764:15  */
  always @*
    case (n2813_o)
      4'b1000: n2821_o = 1'b1;
      4'b0100: n2821_o = 1'b1;
      4'b0010: n2821_o = 1'b1;
      4'b0001: n2821_o = 1'b0;
      default: n2821_o = 1'bX;
    endcase
  /* b22.vhd:764:15  */
  always @*
    case (n2813_o)
      4'b1000: n2823_o = datai;
      4'b0100: n2823_o = datai;
      4'b0010: n2823_o = datai;
      4'b0001: n2823_o = n2796_o;
      default: n2823_o = 32'bX;
    endcase
  /* b22.vhd:763:13  */
  assign n2825_o = n2514_o == 4'b0001;
  /* b22.vhd:780:25  */
  assign n2826_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:780:15  */
  assign n2828_o = n2506_o == 2'b00;
  /* b22.vhd:781:15  */
  assign n2830_o = n2506_o == 2'b01;
  /* b22.vhd:784:39  */
  assign n2831_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:784:39  */
  assign n2832_o = n2831_o - n2473_reg1;
  assign n2833_o = n2832_o[19:0];
  /* b22.vhd:784:15  */
  assign n2836_o = n2506_o == 2'b10;
  /* b22.vhd:787:39  */
  assign n2837_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:787:39  */
  assign n2838_o = n2837_o - n2473_reg2;
  assign n2839_o = n2838_o[19:0];
  /* b22.vhd:787:15  */
  assign n2842_o = n2506_o == 2'b11;
  assign n2843_o = {n2842_o, n2836_o, n2830_o, n2828_o};
  /* b22.vhd:779:15  */
  always @*
    case (n2843_o)
      4'b1000: n2845_o = n2839_o;
      4'b0100: n2845_o = n2833_o;
      4'b0010: n2845_o = n2520_o;
      4'b0001: n2845_o = n3654_q;
      default: n2845_o = 20'bX;
    endcase
  /* b22.vhd:779:15  */
  always @*
    case (n2843_o)
      4'b1000: n2851_o = 1'b1;
      4'b0100: n2851_o = 1'b1;
      4'b0010: n2851_o = 1'b1;
      4'b0001: n2851_o = 1'b0;
      default: n2851_o = 1'bX;
    endcase
  /* b22.vhd:779:15  */
  always @*
    case (n2843_o)
      4'b1000: n2853_o = datai;
      4'b0100: n2853_o = datai;
      4'b0010: n2853_o = datai;
      4'b0001: n2853_o = n2826_o;
      default: n2853_o = 32'bX;
    endcase
  /* b22.vhd:792:15  */
  assign n2855_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:793:15  */
  assign n2857_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:794:15  */
  assign n2859_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:795:15  */
  assign n2861_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n2862_o = {n2861_o, n2859_o, n2857_o, n2855_o};
  /* b22.vhd:791:15  */
  always @*
    case (n2862_o)
      4'b1000: n2863_o = n2473_reg0;
      4'b0100: n2863_o = n2473_reg0;
      4'b0010: n2863_o = n2473_reg0;
      4'b0001: n2863_o = n2853_o;
      default: n2863_o = n2473_reg0;
    endcase
  /* b22.vhd:791:15  */
  always @*
    case (n2862_o)
      4'b1000: n2864_o = n2473_reg1;
      4'b0100: n2864_o = n2473_reg1;
      4'b0010: n2864_o = n2853_o;
      4'b0001: n2864_o = n2473_reg1;
      default: n2864_o = n2473_reg1;
    endcase
  /* b22.vhd:791:15  */
  always @*
    case (n2862_o)
      4'b1000: n2865_o = n2473_reg2;
      4'b0100: n2865_o = n2853_o;
      4'b0010: n2865_o = n2473_reg2;
      4'b0001: n2865_o = n2473_reg2;
      default: n2865_o = n2473_reg2;
    endcase
  /* b22.vhd:791:15  */
  always @*
    case (n2862_o)
      4'b1000: n2866_o = n2853_o;
      4'b0100: n2866_o = n2525_o;
      4'b0010: n2866_o = n2525_o;
      4'b0001: n2866_o = n2525_o;
      default: n2866_o = n2525_o;
    endcase
  /* b22.vhd:778:13  */
  assign n2868_o = n2514_o == 4'b0010;
  /* b22.vhd:800:25  */
  assign n2869_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:800:15  */
  assign n2871_o = n2506_o == 2'b00;
  /* b22.vhd:801:15  */
  assign n2873_o = n2506_o == 2'b01;
  /* b22.vhd:804:39  */
  assign n2874_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:804:39  */
  assign n2875_o = n2874_o - n2473_reg1;
  assign n2876_o = n2875_o[19:0];
  /* b22.vhd:804:15  */
  assign n2879_o = n2506_o == 2'b10;
  /* b22.vhd:807:39  */
  assign n2880_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:807:39  */
  assign n2881_o = n2880_o - n2473_reg2;
  assign n2882_o = n2881_o[19:0];
  /* b22.vhd:807:15  */
  assign n2885_o = n2506_o == 2'b11;
  assign n2886_o = {n2885_o, n2879_o, n2873_o, n2871_o};
  /* b22.vhd:799:15  */
  always @*
    case (n2886_o)
      4'b1000: n2888_o = n2882_o;
      4'b0100: n2888_o = n2876_o;
      4'b0010: n2888_o = n2520_o;
      4'b0001: n2888_o = n3654_q;
      default: n2888_o = 20'bX;
    endcase
  /* b22.vhd:799:15  */
  always @*
    case (n2886_o)
      4'b1000: n2894_o = 1'b1;
      4'b0100: n2894_o = 1'b1;
      4'b0010: n2894_o = 1'b1;
      4'b0001: n2894_o = 1'b0;
      default: n2894_o = 1'bX;
    endcase
  /* b22.vhd:799:15  */
  always @*
    case (n2886_o)
      4'b1000: n2896_o = datai;
      4'b0100: n2896_o = datai;
      4'b0010: n2896_o = datai;
      4'b0001: n2896_o = n2869_o;
      default: n2896_o = 32'bX;
    endcase
  /* b22.vhd:812:15  */
  assign n2898_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:813:15  */
  assign n2900_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:814:15  */
  assign n2902_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:815:15  */
  assign n2904_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n2905_o = {n2904_o, n2902_o, n2900_o, n2898_o};
  /* b22.vhd:811:15  */
  always @*
    case (n2905_o)
      4'b1000: n2906_o = n2473_reg0;
      4'b0100: n2906_o = n2473_reg0;
      4'b0010: n2906_o = n2473_reg0;
      4'b0001: n2906_o = n2896_o;
      default: n2906_o = n2473_reg0;
    endcase
  /* b22.vhd:811:15  */
  always @*
    case (n2905_o)
      4'b1000: n2907_o = n2473_reg1;
      4'b0100: n2907_o = n2473_reg1;
      4'b0010: n2907_o = n2896_o;
      4'b0001: n2907_o = n2473_reg1;
      default: n2907_o = n2473_reg1;
    endcase
  /* b22.vhd:811:15  */
  always @*
    case (n2905_o)
      4'b1000: n2908_o = n2473_reg2;
      4'b0100: n2908_o = n2896_o;
      4'b0010: n2908_o = n2473_reg2;
      4'b0001: n2908_o = n2473_reg2;
      default: n2908_o = n2473_reg2;
    endcase
  /* b22.vhd:811:15  */
  always @*
    case (n2905_o)
      4'b1000: n2909_o = n2896_o;
      4'b0100: n2909_o = n2525_o;
      4'b0010: n2909_o = n2525_o;
      4'b0001: n2909_o = n2525_o;
      default: n2909_o = n2525_o;
    endcase
  /* b22.vhd:798:13  */
  assign n2911_o = n2514_o == 4'b0011;
  /* b22.vhd:820:25  */
  assign n2912_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:820:15  */
  assign n2914_o = n2506_o == 2'b00;
  /* b22.vhd:821:15  */
  assign n2916_o = n2506_o == 2'b01;
  /* b22.vhd:824:39  */
  assign n2917_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:824:39  */
  assign n2918_o = n2917_o - n2473_reg1;
  assign n2919_o = n2918_o[19:0];
  /* b22.vhd:824:15  */
  assign n2922_o = n2506_o == 2'b10;
  /* b22.vhd:827:39  */
  assign n2923_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:827:39  */
  assign n2924_o = n2923_o - n2473_reg2;
  assign n2925_o = n2924_o[19:0];
  /* b22.vhd:827:15  */
  assign n2928_o = n2506_o == 2'b11;
  assign n2929_o = {n2928_o, n2922_o, n2916_o, n2914_o};
  /* b22.vhd:819:15  */
  always @*
    case (n2929_o)
      4'b1000: n2931_o = n2925_o;
      4'b0100: n2931_o = n2919_o;
      4'b0010: n2931_o = n2520_o;
      4'b0001: n2931_o = n3654_q;
      default: n2931_o = 20'bX;
    endcase
  /* b22.vhd:819:15  */
  always @*
    case (n2929_o)
      4'b1000: n2937_o = 1'b1;
      4'b0100: n2937_o = 1'b1;
      4'b0010: n2937_o = 1'b1;
      4'b0001: n2937_o = 1'b0;
      default: n2937_o = 1'bX;
    endcase
  /* b22.vhd:819:15  */
  always @*
    case (n2929_o)
      4'b1000: n2939_o = datai;
      4'b0100: n2939_o = datai;
      4'b0010: n2939_o = datai;
      4'b0001: n2939_o = n2912_o;
      default: n2939_o = 32'bX;
    endcase
  /* b22.vhd:832:36  */
  assign n2940_o = n2540_o - n2939_o;
  assign n2941_o = n2940_o[29:0];
  /* b22.vhd:832:41  */
  assign n2942_o = {2'b0, n2941_o};  //  uext
  /* b22.vhd:832:15  */
  assign n2944_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:833:36  */
  assign n2945_o = n2540_o - n2939_o;
  assign n2946_o = n2945_o[29:0];
  /* b22.vhd:833:41  */
  assign n2947_o = {2'b0, n2946_o};  //  uext
  /* b22.vhd:833:15  */
  assign n2949_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:834:36  */
  assign n2950_o = n2540_o - n2939_o;
  assign n2951_o = n2950_o[29:0];
  /* b22.vhd:834:41  */
  assign n2952_o = {2'b0, n2951_o};  //  uext
  /* b22.vhd:834:15  */
  assign n2954_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:835:36  */
  assign n2955_o = n2540_o - n2939_o;
  assign n2956_o = n2955_o[29:0];
  /* b22.vhd:835:41  */
  assign n2957_o = {2'b0, n2956_o};  //  uext
  /* b22.vhd:835:15  */
  assign n2959_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n2960_o = {n2959_o, n2954_o, n2949_o, n2944_o};
  /* b22.vhd:831:15  */
  always @*
    case (n2960_o)
      4'b1000: n2961_o = n2473_reg0;
      4'b0100: n2961_o = n2473_reg0;
      4'b0010: n2961_o = n2473_reg0;
      4'b0001: n2961_o = n2942_o;
      default: n2961_o = n2473_reg0;
    endcase
  /* b22.vhd:831:15  */
  always @*
    case (n2960_o)
      4'b1000: n2962_o = n2473_reg1;
      4'b0100: n2962_o = n2473_reg1;
      4'b0010: n2962_o = n2947_o;
      4'b0001: n2962_o = n2473_reg1;
      default: n2962_o = n2473_reg1;
    endcase
  /* b22.vhd:831:15  */
  always @*
    case (n2960_o)
      4'b1000: n2963_o = n2473_reg2;
      4'b0100: n2963_o = n2952_o;
      4'b0010: n2963_o = n2473_reg2;
      4'b0001: n2963_o = n2473_reg2;
      default: n2963_o = n2473_reg2;
    endcase
  /* b22.vhd:831:15  */
  always @*
    case (n2960_o)
      4'b1000: n2964_o = n2957_o;
      4'b0100: n2964_o = n2525_o;
      4'b0010: n2964_o = n2525_o;
      4'b0001: n2964_o = n2525_o;
      default: n2964_o = n2525_o;
    endcase
  /* b22.vhd:818:13  */
  assign n2966_o = n2514_o == 4'b0100;
  /* b22.vhd:840:25  */
  assign n2967_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:840:15  */
  assign n2969_o = n2506_o == 2'b00;
  /* b22.vhd:841:15  */
  assign n2971_o = n2506_o == 2'b01;
  /* b22.vhd:844:39  */
  assign n2972_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:844:39  */
  assign n2973_o = n2972_o - n2473_reg1;
  assign n2974_o = n2973_o[19:0];
  /* b22.vhd:844:15  */
  assign n2977_o = n2506_o == 2'b10;
  /* b22.vhd:847:39  */
  assign n2978_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:847:39  */
  assign n2979_o = n2978_o - n2473_reg2;
  assign n2980_o = n2979_o[19:0];
  /* b22.vhd:847:15  */
  assign n2983_o = n2506_o == 2'b11;
  assign n2984_o = {n2983_o, n2977_o, n2971_o, n2969_o};
  /* b22.vhd:839:15  */
  always @*
    case (n2984_o)
      4'b1000: n2986_o = n2980_o;
      4'b0100: n2986_o = n2974_o;
      4'b0010: n2986_o = n2520_o;
      4'b0001: n2986_o = n3654_q;
      default: n2986_o = 20'bX;
    endcase
  /* b22.vhd:839:15  */
  always @*
    case (n2984_o)
      4'b1000: n2992_o = 1'b1;
      4'b0100: n2992_o = 1'b1;
      4'b0010: n2992_o = 1'b1;
      4'b0001: n2992_o = 1'b0;
      default: n2992_o = 1'bX;
    endcase
  /* b22.vhd:839:15  */
  always @*
    case (n2984_o)
      4'b1000: n2994_o = datai;
      4'b0100: n2994_o = datai;
      4'b0010: n2994_o = datai;
      4'b0001: n2994_o = n2967_o;
      default: n2994_o = 32'bX;
    endcase
  /* b22.vhd:852:36  */
  assign n2995_o = n2540_o - n2994_o;
  assign n2996_o = n2995_o[29:0];
  /* b22.vhd:852:41  */
  assign n2997_o = {2'b0, n2996_o};  //  uext
  /* b22.vhd:852:15  */
  assign n2999_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:853:36  */
  assign n3000_o = n2540_o - n2994_o;
  assign n3001_o = n3000_o[29:0];
  /* b22.vhd:853:41  */
  assign n3002_o = {2'b0, n3001_o};  //  uext
  /* b22.vhd:853:15  */
  assign n3004_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:854:36  */
  assign n3005_o = n2540_o - n2994_o;
  assign n3006_o = n3005_o[29:0];
  /* b22.vhd:854:41  */
  assign n3007_o = {2'b0, n3006_o};  //  uext
  /* b22.vhd:854:15  */
  assign n3009_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:855:36  */
  assign n3010_o = n2540_o - n2994_o;
  assign n3011_o = n3010_o[29:0];
  /* b22.vhd:855:41  */
  assign n3012_o = {2'b0, n3011_o};  //  uext
  /* b22.vhd:855:15  */
  assign n3014_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3015_o = {n3014_o, n3009_o, n3004_o, n2999_o};
  /* b22.vhd:851:15  */
  always @*
    case (n3015_o)
      4'b1000: n3016_o = n2473_reg0;
      4'b0100: n3016_o = n2473_reg0;
      4'b0010: n3016_o = n2473_reg0;
      4'b0001: n3016_o = n2997_o;
      default: n3016_o = n2473_reg0;
    endcase
  /* b22.vhd:851:15  */
  always @*
    case (n3015_o)
      4'b1000: n3017_o = n2473_reg1;
      4'b0100: n3017_o = n2473_reg1;
      4'b0010: n3017_o = n3002_o;
      4'b0001: n3017_o = n2473_reg1;
      default: n3017_o = n2473_reg1;
    endcase
  /* b22.vhd:851:15  */
  always @*
    case (n3015_o)
      4'b1000: n3018_o = n2473_reg2;
      4'b0100: n3018_o = n3007_o;
      4'b0010: n3018_o = n2473_reg2;
      4'b0001: n3018_o = n2473_reg2;
      default: n3018_o = n2473_reg2;
    endcase
  /* b22.vhd:851:15  */
  always @*
    case (n3015_o)
      4'b1000: n3019_o = n3012_o;
      4'b0100: n3019_o = n2525_o;
      4'b0010: n3019_o = n2525_o;
      4'b0001: n3019_o = n2525_o;
      default: n3019_o = n2525_o;
    endcase
  /* b22.vhd:838:13  */
  assign n3021_o = n2514_o == 4'b0101;
  /* b22.vhd:860:25  */
  assign n3022_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:860:15  */
  assign n3024_o = n2506_o == 2'b00;
  /* b22.vhd:861:15  */
  assign n3026_o = n2506_o == 2'b01;
  /* b22.vhd:864:39  */
  assign n3027_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:864:39  */
  assign n3028_o = n3027_o - n2473_reg1;
  assign n3029_o = n3028_o[19:0];
  /* b22.vhd:864:15  */
  assign n3032_o = n2506_o == 2'b10;
  /* b22.vhd:867:39  */
  assign n3033_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:867:39  */
  assign n3034_o = n3033_o - n2473_reg2;
  assign n3035_o = n3034_o[19:0];
  /* b22.vhd:867:15  */
  assign n3038_o = n2506_o == 2'b11;
  assign n3039_o = {n3038_o, n3032_o, n3026_o, n3024_o};
  /* b22.vhd:859:15  */
  always @*
    case (n3039_o)
      4'b1000: n3041_o = n3035_o;
      4'b0100: n3041_o = n3029_o;
      4'b0010: n3041_o = n2520_o;
      4'b0001: n3041_o = n3654_q;
      default: n3041_o = 20'bX;
    endcase
  /* b22.vhd:859:15  */
  always @*
    case (n3039_o)
      4'b1000: n3047_o = 1'b1;
      4'b0100: n3047_o = 1'b1;
      4'b0010: n3047_o = 1'b1;
      4'b0001: n3047_o = 1'b0;
      default: n3047_o = 1'bX;
    endcase
  /* b22.vhd:859:15  */
  always @*
    case (n3039_o)
      4'b1000: n3049_o = datai;
      4'b0100: n3049_o = datai;
      4'b0010: n3049_o = datai;
      4'b0001: n3049_o = n3022_o;
      default: n3049_o = 32'bX;
    endcase
  /* b22.vhd:872:36  */
  assign n3050_o = n2540_o + n3049_o;
  assign n3051_o = n3050_o[29:0];
  /* b22.vhd:872:41  */
  assign n3052_o = {2'b0, n3051_o};  //  uext
  /* b22.vhd:872:15  */
  assign n3054_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:873:36  */
  assign n3055_o = n2540_o + n3049_o;
  assign n3056_o = n3055_o[29:0];
  /* b22.vhd:873:41  */
  assign n3057_o = {2'b0, n3056_o};  //  uext
  /* b22.vhd:873:15  */
  assign n3059_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:874:36  */
  assign n3060_o = n2540_o + n3049_o;
  assign n3061_o = n3060_o[29:0];
  /* b22.vhd:874:41  */
  assign n3062_o = {2'b0, n3061_o};  //  uext
  /* b22.vhd:874:15  */
  assign n3064_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:875:36  */
  assign n3065_o = n2540_o + n3049_o;
  assign n3066_o = n3065_o[29:0];
  /* b22.vhd:875:41  */
  assign n3067_o = {2'b0, n3066_o};  //  uext
  /* b22.vhd:875:15  */
  assign n3069_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3070_o = {n3069_o, n3064_o, n3059_o, n3054_o};
  /* b22.vhd:871:15  */
  always @*
    case (n3070_o)
      4'b1000: n3071_o = n2473_reg0;
      4'b0100: n3071_o = n2473_reg0;
      4'b0010: n3071_o = n2473_reg0;
      4'b0001: n3071_o = n3052_o;
      default: n3071_o = n2473_reg0;
    endcase
  /* b22.vhd:871:15  */
  always @*
    case (n3070_o)
      4'b1000: n3072_o = n2473_reg1;
      4'b0100: n3072_o = n2473_reg1;
      4'b0010: n3072_o = n3057_o;
      4'b0001: n3072_o = n2473_reg1;
      default: n3072_o = n2473_reg1;
    endcase
  /* b22.vhd:871:15  */
  always @*
    case (n3070_o)
      4'b1000: n3073_o = n2473_reg2;
      4'b0100: n3073_o = n3062_o;
      4'b0010: n3073_o = n2473_reg2;
      4'b0001: n3073_o = n2473_reg2;
      default: n3073_o = n2473_reg2;
    endcase
  /* b22.vhd:871:15  */
  always @*
    case (n3070_o)
      4'b1000: n3074_o = n3067_o;
      4'b0100: n3074_o = n2525_o;
      4'b0010: n3074_o = n2525_o;
      4'b0001: n3074_o = n2525_o;
      default: n3074_o = n2525_o;
    endcase
  /* b22.vhd:858:13  */
  assign n3076_o = n2514_o == 4'b0110;
  /* b22.vhd:880:25  */
  assign n3077_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:880:15  */
  assign n3079_o = n2506_o == 2'b00;
  /* b22.vhd:881:15  */
  assign n3081_o = n2506_o == 2'b01;
  /* b22.vhd:884:39  */
  assign n3082_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:884:39  */
  assign n3083_o = n3082_o - n2473_reg1;
  assign n3084_o = n3083_o[19:0];
  /* b22.vhd:884:15  */
  assign n3087_o = n2506_o == 2'b10;
  /* b22.vhd:887:39  */
  assign n3088_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:887:39  */
  assign n3089_o = n3088_o - n2473_reg2;
  assign n3090_o = n3089_o[19:0];
  /* b22.vhd:887:15  */
  assign n3093_o = n2506_o == 2'b11;
  assign n3094_o = {n3093_o, n3087_o, n3081_o, n3079_o};
  /* b22.vhd:879:15  */
  always @*
    case (n3094_o)
      4'b1000: n3096_o = n3090_o;
      4'b0100: n3096_o = n3084_o;
      4'b0010: n3096_o = n2520_o;
      4'b0001: n3096_o = n3654_q;
      default: n3096_o = 20'bX;
    endcase
  /* b22.vhd:879:15  */
  always @*
    case (n3094_o)
      4'b1000: n3102_o = 1'b1;
      4'b0100: n3102_o = 1'b1;
      4'b0010: n3102_o = 1'b1;
      4'b0001: n3102_o = 1'b0;
      default: n3102_o = 1'bX;
    endcase
  /* b22.vhd:879:15  */
  always @*
    case (n3094_o)
      4'b1000: n3104_o = datai;
      4'b0100: n3104_o = datai;
      4'b0010: n3104_o = datai;
      4'b0001: n3104_o = n3077_o;
      default: n3104_o = 32'bX;
    endcase
  /* b22.vhd:892:36  */
  assign n3105_o = n2540_o + n3104_o;
  assign n3106_o = n3105_o[29:0];
  /* b22.vhd:892:41  */
  assign n3107_o = {2'b0, n3106_o};  //  uext
  /* b22.vhd:892:15  */
  assign n3109_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:893:36  */
  assign n3110_o = n2540_o + n3104_o;
  assign n3111_o = n3110_o[29:0];
  /* b22.vhd:893:41  */
  assign n3112_o = {2'b0, n3111_o};  //  uext
  /* b22.vhd:893:15  */
  assign n3114_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:894:36  */
  assign n3115_o = n2540_o + n3104_o;
  assign n3116_o = n3115_o[29:0];
  /* b22.vhd:894:41  */
  assign n3117_o = {2'b0, n3116_o};  //  uext
  /* b22.vhd:894:15  */
  assign n3119_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:895:36  */
  assign n3120_o = n2540_o + n3104_o;
  assign n3121_o = n3120_o[29:0];
  /* b22.vhd:895:41  */
  assign n3122_o = {2'b0, n3121_o};  //  uext
  /* b22.vhd:895:15  */
  assign n3124_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3125_o = {n3124_o, n3119_o, n3114_o, n3109_o};
  /* b22.vhd:891:15  */
  always @*
    case (n3125_o)
      4'b1000: n3126_o = n2473_reg0;
      4'b0100: n3126_o = n2473_reg0;
      4'b0010: n3126_o = n2473_reg0;
      4'b0001: n3126_o = n3107_o;
      default: n3126_o = n2473_reg0;
    endcase
  /* b22.vhd:891:15  */
  always @*
    case (n3125_o)
      4'b1000: n3127_o = n2473_reg1;
      4'b0100: n3127_o = n2473_reg1;
      4'b0010: n3127_o = n3112_o;
      4'b0001: n3127_o = n2473_reg1;
      default: n3127_o = n2473_reg1;
    endcase
  /* b22.vhd:891:15  */
  always @*
    case (n3125_o)
      4'b1000: n3128_o = n2473_reg2;
      4'b0100: n3128_o = n3117_o;
      4'b0010: n3128_o = n2473_reg2;
      4'b0001: n3128_o = n2473_reg2;
      default: n3128_o = n2473_reg2;
    endcase
  /* b22.vhd:891:15  */
  always @*
    case (n3125_o)
      4'b1000: n3129_o = n3122_o;
      4'b0100: n3129_o = n2525_o;
      4'b0010: n3129_o = n2525_o;
      4'b0001: n3129_o = n2525_o;
      default: n3129_o = n2525_o;
    endcase
  /* b22.vhd:878:13  */
  assign n3131_o = n2514_o == 4'b0111;
  /* b22.vhd:900:25  */
  assign n3132_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:900:15  */
  assign n3134_o = n2506_o == 2'b00;
  /* b22.vhd:901:15  */
  assign n3136_o = n2506_o == 2'b01;
  /* b22.vhd:904:39  */
  assign n3137_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:904:39  */
  assign n3138_o = n3137_o - n2473_reg1;
  assign n3139_o = n3138_o[19:0];
  /* b22.vhd:904:15  */
  assign n3142_o = n2506_o == 2'b10;
  /* b22.vhd:907:39  */
  assign n3143_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:907:39  */
  assign n3144_o = n3143_o - n2473_reg2;
  assign n3145_o = n3144_o[19:0];
  /* b22.vhd:907:15  */
  assign n3148_o = n2506_o == 2'b11;
  assign n3149_o = {n3148_o, n3142_o, n3136_o, n3134_o};
  /* b22.vhd:899:15  */
  always @*
    case (n3149_o)
      4'b1000: n3151_o = n3145_o;
      4'b0100: n3151_o = n3139_o;
      4'b0010: n3151_o = n2520_o;
      4'b0001: n3151_o = n3654_q;
      default: n3151_o = 20'bX;
    endcase
  /* b22.vhd:899:15  */
  always @*
    case (n3149_o)
      4'b1000: n3157_o = 1'b1;
      4'b0100: n3157_o = 1'b1;
      4'b0010: n3157_o = 1'b1;
      4'b0001: n3157_o = 1'b0;
      default: n3157_o = 1'bX;
    endcase
  /* b22.vhd:899:15  */
  always @*
    case (n3149_o)
      4'b1000: n3159_o = datai;
      4'b0100: n3159_o = datai;
      4'b0010: n3159_o = datai;
      4'b0001: n3159_o = n3132_o;
      default: n3159_o = 32'bX;
    endcase
  /* b22.vhd:912:36  */
  assign n3160_o = n2540_o - n3159_o;
  assign n3161_o = n3160_o[29:0];
  /* b22.vhd:912:41  */
  assign n3162_o = {2'b0, n3161_o};  //  uext
  /* b22.vhd:912:15  */
  assign n3164_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:913:36  */
  assign n3165_o = n2540_o - n3159_o;
  assign n3166_o = n3165_o[29:0];
  /* b22.vhd:913:41  */
  assign n3167_o = {2'b0, n3166_o};  //  uext
  /* b22.vhd:913:15  */
  assign n3169_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:914:36  */
  assign n3170_o = n2540_o - n3159_o;
  assign n3171_o = n3170_o[29:0];
  /* b22.vhd:914:41  */
  assign n3172_o = {2'b0, n3171_o};  //  uext
  /* b22.vhd:914:15  */
  assign n3174_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:915:36  */
  assign n3175_o = n2540_o - n3159_o;
  assign n3176_o = n3175_o[29:0];
  /* b22.vhd:915:41  */
  assign n3177_o = {2'b0, n3176_o};  //  uext
  /* b22.vhd:915:15  */
  assign n3179_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3180_o = {n3179_o, n3174_o, n3169_o, n3164_o};
  /* b22.vhd:911:15  */
  always @*
    case (n3180_o)
      4'b1000: n3181_o = n2473_reg0;
      4'b0100: n3181_o = n2473_reg0;
      4'b0010: n3181_o = n2473_reg0;
      4'b0001: n3181_o = n3162_o;
      default: n3181_o = n2473_reg0;
    endcase
  /* b22.vhd:911:15  */
  always @*
    case (n3180_o)
      4'b1000: n3182_o = n2473_reg1;
      4'b0100: n3182_o = n2473_reg1;
      4'b0010: n3182_o = n3167_o;
      4'b0001: n3182_o = n2473_reg1;
      default: n3182_o = n2473_reg1;
    endcase
  /* b22.vhd:911:15  */
  always @*
    case (n3180_o)
      4'b1000: n3183_o = n2473_reg2;
      4'b0100: n3183_o = n3172_o;
      4'b0010: n3183_o = n2473_reg2;
      4'b0001: n3183_o = n2473_reg2;
      default: n3183_o = n2473_reg2;
    endcase
  /* b22.vhd:911:15  */
  always @*
    case (n3180_o)
      4'b1000: n3184_o = n3177_o;
      4'b0100: n3184_o = n2525_o;
      4'b0010: n3184_o = n2525_o;
      4'b0001: n3184_o = n2525_o;
      default: n3184_o = n2525_o;
    endcase
  /* b22.vhd:898:13  */
  assign n3186_o = n2514_o == 4'b1000;
  /* b22.vhd:920:25  */
  assign n3187_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:920:15  */
  assign n3189_o = n2506_o == 2'b00;
  /* b22.vhd:921:15  */
  assign n3191_o = n2506_o == 2'b01;
  /* b22.vhd:924:39  */
  assign n3192_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:924:39  */
  assign n3193_o = n3192_o - n2473_reg1;
  assign n3194_o = n3193_o[19:0];
  /* b22.vhd:924:15  */
  assign n3197_o = n2506_o == 2'b10;
  /* b22.vhd:927:39  */
  assign n3198_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:927:39  */
  assign n3199_o = n3198_o - n2473_reg2;
  assign n3200_o = n3199_o[19:0];
  /* b22.vhd:927:15  */
  assign n3203_o = n2506_o == 2'b11;
  assign n3204_o = {n3203_o, n3197_o, n3191_o, n3189_o};
  /* b22.vhd:919:15  */
  always @*
    case (n3204_o)
      4'b1000: n3206_o = n3200_o;
      4'b0100: n3206_o = n3194_o;
      4'b0010: n3206_o = n2520_o;
      4'b0001: n3206_o = n3654_q;
      default: n3206_o = 20'bX;
    endcase
  /* b22.vhd:919:15  */
  always @*
    case (n3204_o)
      4'b1000: n3212_o = 1'b1;
      4'b0100: n3212_o = 1'b1;
      4'b0010: n3212_o = 1'b1;
      4'b0001: n3212_o = 1'b0;
      default: n3212_o = 1'bX;
    endcase
  /* b22.vhd:919:15  */
  always @*
    case (n3204_o)
      4'b1000: n3214_o = datai;
      4'b0100: n3214_o = datai;
      4'b0010: n3214_o = datai;
      4'b0001: n3214_o = n3187_o;
      default: n3214_o = 32'bX;
    endcase
  /* b22.vhd:932:36  */
  assign n3215_o = n2540_o + n3214_o;
  assign n3216_o = n3215_o[29:0];
  /* b22.vhd:932:41  */
  assign n3217_o = {2'b0, n3216_o};  //  uext
  /* b22.vhd:932:15  */
  assign n3219_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:933:36  */
  assign n3220_o = n2540_o + n3214_o;
  assign n3221_o = n3220_o[29:0];
  /* b22.vhd:933:41  */
  assign n3222_o = {2'b0, n3221_o};  //  uext
  /* b22.vhd:933:15  */
  assign n3224_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:934:36  */
  assign n3225_o = n2540_o + n3214_o;
  assign n3226_o = n3225_o[29:0];
  /* b22.vhd:934:41  */
  assign n3227_o = {2'b0, n3226_o};  //  uext
  /* b22.vhd:934:15  */
  assign n3229_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:935:36  */
  assign n3230_o = n2540_o + n3214_o;
  assign n3231_o = n3230_o[29:0];
  /* b22.vhd:935:41  */
  assign n3232_o = {2'b0, n3231_o};  //  uext
  /* b22.vhd:935:15  */
  assign n3234_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3235_o = {n3234_o, n3229_o, n3224_o, n3219_o};
  /* b22.vhd:931:15  */
  always @*
    case (n3235_o)
      4'b1000: n3236_o = n2473_reg0;
      4'b0100: n3236_o = n2473_reg0;
      4'b0010: n3236_o = n2473_reg0;
      4'b0001: n3236_o = n3217_o;
      default: n3236_o = n2473_reg0;
    endcase
  /* b22.vhd:931:15  */
  always @*
    case (n3235_o)
      4'b1000: n3237_o = n2473_reg1;
      4'b0100: n3237_o = n2473_reg1;
      4'b0010: n3237_o = n3222_o;
      4'b0001: n3237_o = n2473_reg1;
      default: n3237_o = n2473_reg1;
    endcase
  /* b22.vhd:931:15  */
  always @*
    case (n3235_o)
      4'b1000: n3238_o = n2473_reg2;
      4'b0100: n3238_o = n3227_o;
      4'b0010: n3238_o = n2473_reg2;
      4'b0001: n3238_o = n2473_reg2;
      default: n3238_o = n2473_reg2;
    endcase
  /* b22.vhd:931:15  */
  always @*
    case (n3235_o)
      4'b1000: n3239_o = n3232_o;
      4'b0100: n3239_o = n2525_o;
      4'b0010: n3239_o = n2525_o;
      4'b0001: n3239_o = n2525_o;
      default: n3239_o = n2525_o;
    endcase
  /* b22.vhd:918:13  */
  assign n3241_o = n2514_o == 4'b1001;
  /* b22.vhd:940:25  */
  assign n3242_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:940:15  */
  assign n3244_o = n2506_o == 2'b00;
  /* b22.vhd:941:15  */
  assign n3246_o = n2506_o == 2'b01;
  /* b22.vhd:944:39  */
  assign n3247_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:944:39  */
  assign n3248_o = n3247_o - n2473_reg1;
  assign n3249_o = n3248_o[19:0];
  /* b22.vhd:944:15  */
  assign n3252_o = n2506_o == 2'b10;
  /* b22.vhd:947:39  */
  assign n3253_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:947:39  */
  assign n3254_o = n3253_o - n2473_reg2;
  assign n3255_o = n3254_o[19:0];
  /* b22.vhd:947:15  */
  assign n3258_o = n2506_o == 2'b11;
  assign n3259_o = {n3258_o, n3252_o, n3246_o, n3244_o};
  /* b22.vhd:939:15  */
  always @*
    case (n3259_o)
      4'b1000: n3261_o = n3255_o;
      4'b0100: n3261_o = n3249_o;
      4'b0010: n3261_o = n2520_o;
      4'b0001: n3261_o = n3654_q;
      default: n3261_o = 20'bX;
    endcase
  /* b22.vhd:939:15  */
  always @*
    case (n3259_o)
      4'b1000: n3267_o = 1'b1;
      4'b0100: n3267_o = 1'b1;
      4'b0010: n3267_o = 1'b1;
      4'b0001: n3267_o = 1'b0;
      default: n3267_o = 1'bX;
    endcase
  /* b22.vhd:939:15  */
  always @*
    case (n3259_o)
      4'b1000: n3269_o = datai;
      4'b0100: n3269_o = datai;
      4'b0010: n3269_o = datai;
      4'b0001: n3269_o = n3242_o;
      default: n3269_o = 32'bX;
    endcase
  /* b22.vhd:952:36  */
  assign n3270_o = n2540_o - n3269_o;
  assign n3271_o = n3270_o[29:0];
  /* b22.vhd:952:41  */
  assign n3272_o = {2'b0, n3271_o};  //  uext
  /* b22.vhd:952:15  */
  assign n3274_o = n2744_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:953:36  */
  assign n3275_o = n2540_o - n3269_o;
  assign n3276_o = n3275_o[29:0];
  /* b22.vhd:953:41  */
  assign n3277_o = {2'b0, n3276_o};  //  uext
  /* b22.vhd:953:15  */
  assign n3279_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:954:36  */
  assign n3280_o = n2540_o - n3269_o;
  assign n3281_o = n3280_o[29:0];
  /* b22.vhd:954:41  */
  assign n3282_o = {2'b0, n3281_o};  //  uext
  /* b22.vhd:954:15  */
  assign n3284_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:955:36  */
  assign n3285_o = n2540_o - n3269_o;
  assign n3286_o = n3285_o[29:0];
  /* b22.vhd:955:41  */
  assign n3287_o = {2'b0, n3286_o};  //  uext
  /* b22.vhd:955:15  */
  assign n3289_o = n2744_o == 32'b00000000000000000000000000000011;
  assign n3290_o = {n3289_o, n3284_o, n3279_o, n3274_o};
  /* b22.vhd:951:15  */
  always @*
    case (n3290_o)
      4'b1000: n3291_o = n2473_reg0;
      4'b0100: n3291_o = n2473_reg0;
      4'b0010: n3291_o = n2473_reg0;
      4'b0001: n3291_o = n3272_o;
      default: n3291_o = n2473_reg0;
    endcase
  /* b22.vhd:951:15  */
  always @*
    case (n3290_o)
      4'b1000: n3292_o = n2473_reg1;
      4'b0100: n3292_o = n2473_reg1;
      4'b0010: n3292_o = n3277_o;
      4'b0001: n3292_o = n2473_reg1;
      default: n3292_o = n2473_reg1;
    endcase
  /* b22.vhd:951:15  */
  always @*
    case (n3290_o)
      4'b1000: n3293_o = n2473_reg2;
      4'b0100: n3293_o = n3282_o;
      4'b0010: n3293_o = n2473_reg2;
      4'b0001: n3293_o = n2473_reg2;
      default: n3293_o = n2473_reg2;
    endcase
  /* b22.vhd:951:15  */
  always @*
    case (n3290_o)
      4'b1000: n3294_o = n3287_o;
      4'b0100: n3294_o = n2525_o;
      4'b0010: n3294_o = n2525_o;
      4'b0001: n3294_o = n2525_o;
      default: n3294_o = n2525_o;
    endcase
  /* b22.vhd:938:13  */
  assign n3296_o = n2514_o == 4'b1010;
  /* b22.vhd:960:25  */
  assign n3297_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:960:15  */
  assign n3299_o = n2506_o == 2'b00;
  /* b22.vhd:961:15  */
  assign n3301_o = n2506_o == 2'b01;
  /* b22.vhd:964:39  */
  assign n3302_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:964:39  */
  assign n3303_o = n3302_o - n2473_reg1;
  assign n3304_o = n3303_o[19:0];
  /* b22.vhd:964:15  */
  assign n3307_o = n2506_o == 2'b10;
  /* b22.vhd:967:39  */
  assign n3308_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:967:39  */
  assign n3309_o = n3308_o - n2473_reg2;
  assign n3310_o = n3309_o[19:0];
  /* b22.vhd:967:15  */
  assign n3313_o = n2506_o == 2'b11;
  assign n3314_o = {n3313_o, n3307_o, n3301_o, n3299_o};
  /* b22.vhd:959:15  */
  always @*
    case (n3314_o)
      4'b1000: n3316_o = n3310_o;
      4'b0100: n3316_o = n3304_o;
      4'b0010: n3316_o = n2520_o;
      4'b0001: n3316_o = n3654_q;
      default: n3316_o = 20'bX;
    endcase
  /* b22.vhd:959:15  */
  always @*
    case (n3314_o)
      4'b1000: n3322_o = 1'b1;
      4'b0100: n3322_o = 1'b1;
      4'b0010: n3322_o = 1'b1;
      4'b0001: n3322_o = 1'b0;
      default: n3322_o = 1'bX;
    endcase
  /* b22.vhd:959:15  */
  always @*
    case (n3314_o)
      4'b1000: n3324_o = datai;
      4'b0100: n3324_o = datai;
      4'b0010: n3324_o = datai;
      4'b0001: n3324_o = n3297_o;
      default: n3324_o = 32'bX;
    endcase
  /* b22.vhd:972:36  */
  assign n3325_o = n2540_o + n3324_o;
  assign n3326_o = n3325_o[29:0];
  /* b22.vhd:972:41  */
  assign n3327_o = {2'b0, n3326_o};  //  uext
  /* b22.vhd:972:15  */
  assign n3329_o = n2744_o == 32'b00000000000000000000000000000011;
  /* b22.vhd:973:36  */
  assign n3330_o = n2540_o + n3324_o;
  assign n3331_o = n3330_o[29:0];
  /* b22.vhd:973:41  */
  assign n3332_o = {2'b0, n3331_o};  //  uext
  /* b22.vhd:973:15  */
  assign n3334_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:974:36  */
  assign n3335_o = n2540_o + n3324_o;
  assign n3336_o = n3335_o[29:0];
  /* b22.vhd:974:41  */
  assign n3337_o = {2'b0, n3336_o};  //  uext
  /* b22.vhd:974:15  */
  assign n3339_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:975:36  */
  assign n3340_o = n2540_o + n3324_o;
  assign n3341_o = n3340_o[29:0];
  /* b22.vhd:975:41  */
  assign n3342_o = {2'b0, n3341_o};  //  uext
  /* b22.vhd:975:15  */
  assign n3344_o = n2744_o == 32'b00000000000000000000000000000000;
  assign n3345_o = {n3344_o, n3339_o, n3334_o, n3329_o};
  /* b22.vhd:971:15  */
  always @*
    case (n3345_o)
      4'b1000: n3346_o = n2473_reg0;
      4'b0100: n3346_o = n2473_reg0;
      4'b0010: n3346_o = n2473_reg0;
      4'b0001: n3346_o = n3327_o;
      default: n3346_o = n2473_reg0;
    endcase
  /* b22.vhd:971:15  */
  always @*
    case (n3345_o)
      4'b1000: n3347_o = n2473_reg1;
      4'b0100: n3347_o = n2473_reg1;
      4'b0010: n3347_o = n3332_o;
      4'b0001: n3347_o = n2473_reg1;
      default: n3347_o = n2473_reg1;
    endcase
  /* b22.vhd:971:15  */
  always @*
    case (n3345_o)
      4'b1000: n3348_o = n2473_reg2;
      4'b0100: n3348_o = n3337_o;
      4'b0010: n3348_o = n2473_reg2;
      4'b0001: n3348_o = n2473_reg2;
      default: n3348_o = n2473_reg2;
    endcase
  /* b22.vhd:971:15  */
  always @*
    case (n3345_o)
      4'b1000: n3349_o = n3342_o;
      4'b0100: n3349_o = n2525_o;
      4'b0010: n3349_o = n2525_o;
      4'b0001: n3349_o = n2525_o;
      default: n3349_o = n2525_o;
    endcase
  /* b22.vhd:958:13  */
  assign n3351_o = n2514_o == 4'b1011;
  /* b22.vhd:980:32  */
  assign n3353_o = n2540_o / 32'b00000000000000000000000000000010; // sdiv
  /* b22.vhd:980:15  */
  assign n3355_o = n2506_o == 2'b00;
  /* b22.vhd:981:32  */
  assign n3357_o = n2540_o / 32'b00000000000000000000000000000010; // sdiv
  assign n3358_o = n3357_o[28:0];
  /* b22.vhd:983:26  */
  assign n3359_o = {3'b0, n3358_o};  //  uext
  /* b22.vhd:982:17  */
  assign n3360_o = n2473_b ? n3359_o : n3357_o;
  /* b22.vhd:981:15  */
  assign n3362_o = n2506_o == 2'b11;
  assign n3363_o = n2540_o[28:0];
  /* b22.vhd:985:33  */
  assign n3364_o = {3'b0, n3363_o};  //  uext
  /* b22.vhd:985:44  */
  assign n3366_o = n3364_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:985:15  */
  assign n3368_o = n2506_o == 2'b01;
  assign n3369_o = n2540_o[28:0];
  /* b22.vhd:986:33  */
  assign n3370_o = {3'b0, n3369_o};  //  uext
  /* b22.vhd:986:44  */
  assign n3372_o = n3370_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:987:22  */
  assign n3374_o = $signed(n3372_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:987:17  */
  assign n3377_o = n3374_o ? 1'b1 : 1'b0;
  /* b22.vhd:986:15  */
  assign n3379_o = n2506_o == 2'b10;
  assign n3380_o = {n3379_o, n3368_o, n3362_o, n3355_o};
  /* b22.vhd:979:15  */
  always @*
    case (n3380_o)
      4'b1000: n3381_o = n3377_o;
      4'b0100: n3381_o = n2473_b;
      4'b0010: n3381_o = n2473_b;
      4'b0001: n3381_o = n2473_b;
      default: n3381_o = n2473_b;
    endcase
  /* b22.vhd:979:15  */
  always @*
    case (n3380_o)
      4'b1000: n3382_o = n3372_o;
      4'b0100: n3382_o = n3366_o;
      4'b0010: n3382_o = n3360_o;
      4'b0001: n3382_o = n3353_o;
      default: n3382_o = n2473_t;
    endcase
  /* b22.vhd:995:15  */
  assign n3384_o = n2744_o == 32'b00000000000000000000000000000011;
  /* b22.vhd:996:15  */
  assign n3386_o = n2744_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:997:15  */
  assign n3388_o = n2744_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:998:15  */
  assign n3390_o = n2744_o == 32'b00000000000000000000000000000000;
  assign n3391_o = {n3390_o, n3388_o, n3386_o, n3384_o};
  /* b22.vhd:994:15  */
  always @*
    case (n3391_o)
      4'b1000: n3392_o = n2473_reg0;
      4'b0100: n3392_o = n2473_reg0;
      4'b0010: n3392_o = n2473_reg0;
      4'b0001: n3392_o = n3382_o;
      default: n3392_o = n2473_reg0;
    endcase
  /* b22.vhd:994:15  */
  always @*
    case (n3391_o)
      4'b1000: n3393_o = n2473_reg1;
      4'b0100: n3393_o = n2473_reg1;
      4'b0010: n3393_o = n3382_o;
      4'b0001: n3393_o = n2473_reg1;
      default: n3393_o = n2473_reg1;
    endcase
  /* b22.vhd:994:15  */
  always @*
    case (n3391_o)
      4'b1000: n3394_o = n2473_reg2;
      4'b0100: n3394_o = n3382_o;
      4'b0010: n3394_o = n2473_reg2;
      4'b0001: n3394_o = n2473_reg2;
      default: n3394_o = n2473_reg2;
    endcase
  /* b22.vhd:994:15  */
  always @*
    case (n3391_o)
      4'b1000: n3395_o = n3382_o;
      4'b0100: n3395_o = n2525_o;
      4'b0010: n3395_o = n2525_o;
      4'b0001: n3395_o = n2525_o;
      default: n3395_o = n2525_o;
    endcase
  /* b22.vhd:978:13  */
  assign n3397_o = n2514_o == 4'b1100;
  /* b22.vhd:1001:13  */
  assign n3399_o = n2514_o == 4'b1101;
  /* b22.vhd:1001:21  */
  assign n3401_o = n2514_o == 4'b1110;
  /* b22.vhd:1001:21  */
  assign n3402_o = n3399_o | n3401_o;
  /* b22.vhd:1001:26  */
  assign n3404_o = n2514_o == 4'b1111;
  /* b22.vhd:1001:26  */
  assign n3405_o = n3402_o | n3404_o;
  assign n3406_o = {n3405_o, n3397_o, n3351_o, n3296_o, n3241_o, n3186_o, n3131_o, n3076_o, n3021_o, n2966_o, n2911_o, n2868_o, n2825_o, n2795_o};
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3408_o = n3654_q;
      14'b01000000000000: n3408_o = n3654_q;
      14'b00100000000000: n3408_o = n3316_o;
      14'b00010000000000: n3408_o = n3261_o;
      14'b00001000000000: n3408_o = n3206_o;
      14'b00000100000000: n3408_o = n3151_o;
      14'b00000010000000: n3408_o = n3096_o;
      14'b00000001000000: n3408_o = n3041_o;
      14'b00000000100000: n3408_o = n2986_o;
      14'b00000000010000: n3408_o = n2931_o;
      14'b00000000001000: n3408_o = n2888_o;
      14'b00000000000100: n3408_o = n2845_o;
      14'b00000000000010: n3408_o = n2815_o;
      14'b00000000000001: n3408_o = n2764_o;
      default: n3408_o = 20'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3411_o = 1'b0;
      14'b01000000000000: n3411_o = 1'b0;
      14'b00100000000000: n3411_o = n3322_o;
      14'b00010000000000: n3411_o = n3267_o;
      14'b00001000000000: n3411_o = n3212_o;
      14'b00000100000000: n3411_o = n3157_o;
      14'b00000010000000: n3411_o = n3102_o;
      14'b00000001000000: n3411_o = n3047_o;
      14'b00000000100000: n3411_o = n2992_o;
      14'b00000000010000: n3411_o = n2937_o;
      14'b00000000001000: n3411_o = n2894_o;
      14'b00000000000100: n3411_o = n2851_o;
      14'b00000000000010: n3411_o = n2821_o;
      14'b00000000000001: n3411_o = n2770_o;
      default: n3411_o = 1'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3413_o = n2473_reg0;
      14'b01000000000000: n3413_o = n3392_o;
      14'b00100000000000: n3413_o = n3346_o;
      14'b00010000000000: n3413_o = n3291_o;
      14'b00001000000000: n3413_o = n3236_o;
      14'b00000100000000: n3413_o = n3181_o;
      14'b00000010000000: n3413_o = n3126_o;
      14'b00000001000000: n3413_o = n3071_o;
      14'b00000000100000: n3413_o = n3016_o;
      14'b00000000010000: n3413_o = n2961_o;
      14'b00000000001000: n3413_o = n2906_o;
      14'b00000000000100: n3413_o = n2863_o;
      14'b00000000000010: n3413_o = n2473_reg0;
      14'b00000000000001: n3413_o = n2790_o;
      default: n3413_o = 32'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3415_o = n2473_reg1;
      14'b01000000000000: n3415_o = n3393_o;
      14'b00100000000000: n3415_o = n3347_o;
      14'b00010000000000: n3415_o = n3292_o;
      14'b00001000000000: n3415_o = n3237_o;
      14'b00000100000000: n3415_o = n3182_o;
      14'b00000010000000: n3415_o = n3127_o;
      14'b00000001000000: n3415_o = n3072_o;
      14'b00000000100000: n3415_o = n3017_o;
      14'b00000000010000: n3415_o = n2962_o;
      14'b00000000001000: n3415_o = n2907_o;
      14'b00000000000100: n3415_o = n2864_o;
      14'b00000000000010: n3415_o = n2473_reg1;
      14'b00000000000001: n3415_o = n2791_o;
      default: n3415_o = 32'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3417_o = n2473_reg2;
      14'b01000000000000: n3417_o = n3394_o;
      14'b00100000000000: n3417_o = n3348_o;
      14'b00010000000000: n3417_o = n3293_o;
      14'b00001000000000: n3417_o = n3238_o;
      14'b00000100000000: n3417_o = n3183_o;
      14'b00000010000000: n3417_o = n3128_o;
      14'b00000001000000: n3417_o = n3073_o;
      14'b00000000100000: n3417_o = n3018_o;
      14'b00000000010000: n3417_o = n2963_o;
      14'b00000000001000: n3417_o = n2908_o;
      14'b00000000000100: n3417_o = n2865_o;
      14'b00000000000010: n3417_o = n2525_o;
      14'b00000000000001: n3417_o = n2792_o;
      default: n3417_o = 32'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3419_o = n2525_o;
      14'b01000000000000: n3419_o = n3395_o;
      14'b00100000000000: n3419_o = n3349_o;
      14'b00010000000000: n3419_o = n3294_o;
      14'b00001000000000: n3419_o = n3239_o;
      14'b00000100000000: n3419_o = n3184_o;
      14'b00000010000000: n3419_o = n3129_o;
      14'b00000001000000: n3419_o = n3074_o;
      14'b00000000100000: n3419_o = n3019_o;
      14'b00000000010000: n3419_o = n2964_o;
      14'b00000000001000: n3419_o = n2909_o;
      14'b00000000000100: n3419_o = n2866_o;
      14'b00000000000010: n3419_o = n2823_o;
      14'b00000000000001: n3419_o = n2793_o;
      default: n3419_o = 32'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3421_o = n2473_b;
      14'b01000000000000: n3421_o = n3381_o;
      14'b00100000000000: n3421_o = n2473_b;
      14'b00010000000000: n3421_o = n2473_b;
      14'b00001000000000: n3421_o = n2473_b;
      14'b00000100000000: n3421_o = n2473_b;
      14'b00000010000000: n3421_o = n2473_b;
      14'b00000001000000: n3421_o = n2473_b;
      14'b00000000100000: n3421_o = n2473_b;
      14'b00000000010000: n3421_o = n2473_b;
      14'b00000000001000: n3421_o = n2473_b;
      14'b00000000000100: n3421_o = n2473_b;
      14'b00000000000010: n3421_o = n2473_b;
      14'b00000000000001: n3421_o = n2473_b;
      default: n3421_o = 1'bX;
    endcase
  /* b22.vhd:741:13  */
  always @*
    case (n3406_o)
      14'b10000000000000: n3426_o = n2473_t;
      14'b01000000000000: n3426_o = n3382_o;
      14'b00100000000000: n3426_o = n2473_t;
      14'b00010000000000: n3426_o = n2473_t;
      14'b00001000000000: n3426_o = n2473_t;
      14'b00000100000000: n3426_o = n2473_t;
      14'b00000010000000: n3426_o = n2473_t;
      14'b00000001000000: n3426_o = n2473_t;
      14'b00000000100000: n3426_o = n2473_t;
      14'b00000000010000: n3426_o = n2473_t;
      14'b00000000001000: n3426_o = n2473_t;
      14'b00000000000100: n3426_o = n2473_t;
      14'b00000000000010: n3426_o = n2473_t;
      14'b00000000000001: n3426_o = 32'b00000000000000000000000000000000;
      default: n3426_o = 32'bX;
    endcase
  /* b22.vhd:1003:20  */
  assign n3427_o = {29'b0, n2510_o};  //  uext
  /* b22.vhd:1003:20  */
  assign n3429_o = n3427_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:1005:23  */
  assign n3430_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:1005:13  */
  assign n3432_o = n2506_o == 2'b11;
  /* b22.vhd:1006:23  */
  assign n3433_o = {12'b0, n2520_o};  //  uext
  /* b22.vhd:1006:13  */
  assign n3435_o = n2506_o == 2'b10;
  assign n3436_o = n2473_reg1[19:0];
  /* b22.vhd:1007:34  */
  assign n3437_o = {12'b0, n3436_o};  //  uext
  /* b22.vhd:1007:53  */
  assign n3438_o = {12'b0, n2520_o};  //  uext
  assign n3439_o = n3438_o[19:0];
  /* b22.vhd:1007:53  */
  assign n3440_o = {12'b0, n3439_o};  //  uext
  /* b22.vhd:1007:45  */
  assign n3441_o = n3437_o - n3440_o;
  /* b22.vhd:1007:13  */
  assign n3443_o = n2506_o == 2'b00;
  assign n3444_o = n2473_reg2[19:0];
  /* b22.vhd:1008:34  */
  assign n3445_o = {12'b0, n3444_o};  //  uext
  /* b22.vhd:1008:53  */
  assign n3446_o = {12'b0, n2520_o};  //  uext
  assign n3447_o = n3446_o[19:0];
  /* b22.vhd:1008:53  */
  assign n3448_o = {12'b0, n3447_o};  //  uext
  /* b22.vhd:1008:45  */
  assign n3449_o = n3445_o - n3448_o;
  /* b22.vhd:1008:13  */
  assign n3451_o = n2506_o == 2'b01;
  assign n3452_o = {n3451_o, n3443_o, n3435_o, n3432_o};
  /* b22.vhd:1004:13  */
  always @*
    case (n3452_o)
      4'b1000: n3454_o = n3449_o;
      4'b0100: n3454_o = n3441_o;
      4'b0010: n3454_o = n3433_o;
      4'b0001: n3454_o = n3430_o;
      default: n3454_o = 32'bX;
    endcase
  assign n3455_o = n3454_o[19:0];
  /* b22.vhd:1003:11  */
  assign n3457_o = n3429_o ? n3455_o : n3654_q;
  /* b22.vhd:1003:11  */
  assign n3458_o = n3429_o ? n2540_o : n3655_q;
  /* b22.vhd:1003:11  */
  assign n3461_o = n3429_o ? 1'b1 : 1'b0;
  /* b22.vhd:726:13  */
  assign n3463_o = n2711_o ? n3408_o : n3457_o;
  /* b22.vhd:726:13  */
  assign n3464_o = n2711_o ? n3655_q : n3458_o;
  /* b22.vhd:726:13  */
  assign n3466_o = n2711_o ? n3411_o : 1'b0;
  /* b22.vhd:726:13  */
  assign n3468_o = n2711_o ? 1'b0 : n3461_o;
  /* b22.vhd:726:13  */
  assign n3469_o = n2711_o ? n3413_o : n2473_reg0;
  /* b22.vhd:726:13  */
  assign n3470_o = n2711_o ? n3415_o : n2473_reg1;
  /* b22.vhd:726:13  */
  assign n3471_o = n2711_o ? n3417_o : n2473_reg2;
  /* b22.vhd:726:13  */
  assign n3472_o = n2711_o ? n3419_o : n2525_o;
  /* b22.vhd:726:13  */
  assign n3473_o = n2711_o ? n3421_o : n2473_b;
  /* b22.vhd:726:13  */
  assign n3475_o = n2711_o ? n3426_o : n2473_t;
  /* b22.vhd:726:13  */
  assign n3476_o = n2711_o ? n2744_o : n2473_d;
  /* b22.vhd:725:9  */
  assign n3478_o = n2518_o == 1'b0;
  assign n3479_o = {n3478_o, n2707_o};
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3481_o = n3463_o;
      2'b01: n3481_o = n2560_o;
      default: n3481_o = 20'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3483_o = n3464_o;
      2'b01: n3483_o = n3655_q;
      default: n3483_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3485_o = n3466_o;
      2'b01: n3485_o = n2566_o;
      default: n3485_o = 1'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3488_o = n3468_o;
      2'b01: n3488_o = 1'b0;
      default: n3488_o = 1'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3490_o = n3469_o;
      2'b01: n3490_o = n2473_reg0;
      default: n3490_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3492_o = n3470_o;
      2'b01: n3492_o = n2473_reg1;
      default: n3492_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3494_o = n3471_o;
      2'b01: n3494_o = n2473_reg2;
      default: n3494_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3496_o = n3472_o;
      2'b01: n3496_o = n2525_o;
      default: n3496_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3498_o = n3473_o;
      2'b01: n3498_o = n2703_o;
      default: n3498_o = 1'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3504_o = n3475_o;
      2'b01: n3504_o = n2473_t;
      default: n3504_o = 32'bX;
    endcase
  /* b22.vhd:617:9  */
  always @*
    case (n3479_o)
      2'b10: n3506_o = n3476_o;
      2'b01: n3506_o = n2473_d;
      default: n3506_o = 32'bX;
    endcase
  /* b22.vhd:596:7  */
  assign n3508_o = n2473_state == 1'b1;
  assign n3509_o = {n3508_o, n2499_o};
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3511_o = n3481_o;
      2'b01: n3511_o = n2496_o;
      default: n3511_o = 20'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3513_o = n3483_o;
      2'b01: n3513_o = n3655_q;
      default: n3513_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3516_o = n3485_o;
      2'b01: n3516_o = 1'b1;
      default: n3516_o = 1'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3520_o = n3488_o;
      2'b01: n3520_o = 1'b0;
      default: n3520_o = 1'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3523_o = n3490_o;
      2'b01: n3523_o = n2473_reg0;
      default: n3523_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3525_o = n3492_o;
      2'b01: n3525_o = n2473_reg1;
      default: n3525_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3527_o = n3494_o;
      2'b01: n3527_o = n2473_reg2;
      default: n3527_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3529_o = n3496_o;
      2'b01: n3529_o = n2473_reg3;
      default: n3529_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3531_o = n3498_o;
      2'b01: n3531_o = n2473_b;
      default: n3531_o = 1'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3547_o = n2503_o;
      2'b01: n3547_o = datai;
      default: n3547_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3551_o = 1'b0;
      2'b01: n3551_o = 1'b1;
      default: n3551_o = 1'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3557_o = n3504_o;
      2'b01: n3557_o = n2473_t;
      default: n3557_o = 32'bX;
    endcase
  /* b22.vhd:588:7  */
  always @*
    case (n3509_o)
      2'b10: n3559_o = n3506_o;
      2'b01: n3559_o = n2473_d;
      default: n3559_o = 32'bX;
    endcase
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3633_q <= 32'b00000000000000000000000000000000;
    else
      n3633_q <= n3523_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3634_q <= 32'b00000000000000000000000000000000;
    else
      n3634_q <= n3525_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3635_q <= 32'b00000000000000000000000000000000;
    else
      n3635_q <= n3527_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3636_q <= 32'b00000000000000000000000000000000;
    else
      n3636_q <= n3529_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3637_q <= 1'b0;
    else
      n3637_q <= n3531_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3645_q <= 32'b00000000000000000000000000000000;
    else
      n3645_q <= n3547_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3646_q <= 1'b0;
    else
      n3646_q <= n3551_o;
  /* b22.vhd:529:1  */
  assign n3649_o = ~reset;
  /* b22.vhd:585:2  */
  assign n3650_o = n3649_o ? n3557_o : n2473_t;
  /* b22.vhd:585:2  */
  always @(posedge clock)
    n3651_q <= n3650_o;
  initial
    n3651_q = 32'b10000000000000000000000000000000;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3652_q <= 32'b00000000000000000000000000000000;
    else
      n3652_q <= n3559_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3654_q <= 20'b00000000000000000000;
    else
      n3654_q <= n3511_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3655_q <= 32'b00000000000000000000000000000000;
    else
      n3655_q <= n3513_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3656_q <= 1'b0;
    else
      n3656_q <= n3516_o;
  /* b22.vhd:585:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n3657_q <= 1'b0;
    else
      n3657_q <= n3520_o;
endmodule

module b14_1
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n1284_reg0;
  reg [31:0] n1284_reg1;
  reg [31:0] n1284_reg2;
  reg [31:0] n1284_reg3;
  reg n1284_b;
  reg [31:0] n1284_ir;
  reg n1284_state;
  reg [31:0] n1284_t;
  reg [31:0] n1284_d;
  wire [19:0] n1307_o;
  wire n1310_o;
  wire n1312_o;
  wire [31:0] n1313_o;
  wire [31:0] n1314_o;
  wire [31:0] n1316_o;
  wire [1:0] n1317_o;
  wire [31:0] n1320_o;
  wire [2:0] n1321_o;
  wire [31:0] n1324_o;
  wire [3:0] n1325_o;
  wire [31:0] n1328_o;
  wire n1329_o;
  wire [19:0] n1331_o;
  wire [28:0] n1333_o;
  wire [31:0] n1334_o;
  wire [31:0] n1336_o;
  wire [31:0] n1338_o;
  wire [1:0] n1339_o;
  wire n1342_o;
  wire n1344_o;
  wire n1346_o;
  wire n1348_o;
  wire [3:0] n1349_o;
  reg [31:0] n1351_o;
  wire [31:0] n1352_o;
  wire n1354_o;
  wire n1356_o;
  wire [31:0] n1357_o;
  wire [31:0] n1358_o;
  wire [19:0] n1359_o;
  wire n1362_o;
  wire [31:0] n1363_o;
  wire [31:0] n1364_o;
  wire [19:0] n1365_o;
  wire n1368_o;
  wire [3:0] n1369_o;
  reg [19:0] n1371_o;
  reg n1377_o;
  reg [31:0] n1379_o;
  wire n1380_o;
  wire n1383_o;
  wire n1385_o;
  wire n1386_o;
  wire n1387_o;
  wire n1390_o;
  wire n1392_o;
  wire n1393_o;
  wire n1396_o;
  wire n1398_o;
  wire n1399_o;
  wire n1400_o;
  wire n1403_o;
  wire n1405_o;
  wire n1406_o;
  wire n1407_o;
  wire n1410_o;
  wire n1412_o;
  wire n1413_o;
  wire n1416_o;
  wire n1418_o;
  wire n1420_o;
  wire [31:0] n1422_o;
  wire [31:0] n1423_o;
  wire n1424_o;
  wire n1427_o;
  wire n1429_o;
  wire n1431_o;
  wire [31:0] n1433_o;
  wire [31:0] n1434_o;
  wire n1435_o;
  wire n1436_o;
  wire n1439_o;
  wire n1441_o;
  wire n1442_o;
  wire n1443_o;
  wire n1446_o;
  wire n1448_o;
  wire n1449_o;
  wire n1450_o;
  wire n1451_o;
  wire n1454_o;
  wire n1456_o;
  wire n1457_o;
  wire n1458_o;
  wire n1461_o;
  wire n1463_o;
  wire n1464_o;
  wire n1465_o;
  wire n1466_o;
  wire n1469_o;
  wire n1471_o;
  wire n1472_o;
  wire n1473_o;
  wire n1474_o;
  wire n1477_o;
  wire n1479_o;
  wire n1480_o;
  wire n1481_o;
  wire n1484_o;
  wire n1486_o;
  wire n1488_o;
  wire [31:0] n1490_o;
  wire [31:0] n1491_o;
  wire n1492_o;
  wire n1493_o;
  wire n1496_o;
  wire n1498_o;
  wire n1500_o;
  wire [31:0] n1502_o;
  wire [31:0] n1503_o;
  wire n1504_o;
  wire n1505_o;
  wire n1506_o;
  wire n1509_o;
  wire n1511_o;
  wire [15:0] n1512_o;
  reg n1514_o;
  wire n1518_o;
  wire [31:0] n1519_o;
  wire n1521_o;
  wire n1522_o;
  wire [31:0] n1523_o;
  wire n1525_o;
  wire n1526_o;
  wire [31:0] n1528_o;
  wire [31:0] n1529_o;
  wire n1531_o;
  wire [31:0] n1533_o;
  wire [31:0] n1534_o;
  wire n1536_o;
  wire [31:0] n1537_o;
  wire n1539_o;
  wire [31:0] n1540_o;
  wire n1542_o;
  wire [31:0] n1543_o;
  wire n1545_o;
  wire [31:0] n1547_o;
  wire [31:0] n1549_o;
  wire [31:0] n1551_o;
  wire [31:0] n1553_o;
  wire [31:0] n1554_o;
  wire [31:0] n1555_o;
  wire [31:0] n1556_o;
  wire n1558_o;
  wire n1560_o;
  wire [31:0] n1561_o;
  wire [31:0] n1562_o;
  wire [19:0] n1563_o;
  wire n1566_o;
  wire [31:0] n1567_o;
  wire [31:0] n1568_o;
  wire [19:0] n1569_o;
  wire n1572_o;
  wire [3:0] n1573_o;
  reg [19:0] n1575_o;
  reg n1581_o;
  reg [31:0] n1583_o;
  wire [31:0] n1585_o;
  wire n1587_o;
  wire [31:0] n1589_o;
  wire n1591_o;
  wire [31:0] n1593_o;
  wire n1595_o;
  wire [31:0] n1597_o;
  wire n1599_o;
  wire [3:0] n1600_o;
  reg [31:0] n1601_o;
  reg [31:0] n1602_o;
  reg [31:0] n1603_o;
  reg [31:0] n1604_o;
  wire n1606_o;
  wire [31:0] n1607_o;
  wire n1609_o;
  wire n1611_o;
  wire [31:0] n1612_o;
  wire [31:0] n1613_o;
  wire [19:0] n1614_o;
  wire n1617_o;
  wire [31:0] n1618_o;
  wire [31:0] n1619_o;
  wire [19:0] n1620_o;
  wire n1623_o;
  wire [3:0] n1624_o;
  reg [19:0] n1626_o;
  reg n1632_o;
  reg [31:0] n1634_o;
  wire n1636_o;
  wire [31:0] n1637_o;
  wire n1639_o;
  wire n1641_o;
  wire [31:0] n1642_o;
  wire [31:0] n1643_o;
  wire [19:0] n1644_o;
  wire n1647_o;
  wire [31:0] n1648_o;
  wire [31:0] n1649_o;
  wire [19:0] n1650_o;
  wire n1653_o;
  wire [3:0] n1654_o;
  reg [19:0] n1656_o;
  reg n1662_o;
  reg [31:0] n1664_o;
  wire n1666_o;
  wire n1668_o;
  wire n1670_o;
  wire n1672_o;
  wire [3:0] n1673_o;
  reg [31:0] n1674_o;
  reg [31:0] n1675_o;
  reg [31:0] n1676_o;
  reg [31:0] n1677_o;
  wire n1679_o;
  wire [31:0] n1680_o;
  wire n1682_o;
  wire n1684_o;
  wire [31:0] n1685_o;
  wire [31:0] n1686_o;
  wire [19:0] n1687_o;
  wire n1690_o;
  wire [31:0] n1691_o;
  wire [31:0] n1692_o;
  wire [19:0] n1693_o;
  wire n1696_o;
  wire [3:0] n1697_o;
  reg [19:0] n1699_o;
  reg n1705_o;
  reg [31:0] n1707_o;
  wire n1709_o;
  wire n1711_o;
  wire n1713_o;
  wire n1715_o;
  wire [3:0] n1716_o;
  reg [31:0] n1717_o;
  reg [31:0] n1718_o;
  reg [31:0] n1719_o;
  reg [31:0] n1720_o;
  wire n1722_o;
  wire [31:0] n1723_o;
  wire n1725_o;
  wire n1727_o;
  wire [31:0] n1728_o;
  wire [31:0] n1729_o;
  wire [19:0] n1730_o;
  wire n1733_o;
  wire [31:0] n1734_o;
  wire [31:0] n1735_o;
  wire [19:0] n1736_o;
  wire n1739_o;
  wire [3:0] n1740_o;
  reg [19:0] n1742_o;
  reg n1748_o;
  reg [31:0] n1750_o;
  wire [31:0] n1751_o;
  wire [29:0] n1752_o;
  wire [31:0] n1753_o;
  wire n1755_o;
  wire [31:0] n1756_o;
  wire [29:0] n1757_o;
  wire [31:0] n1758_o;
  wire n1760_o;
  wire [31:0] n1761_o;
  wire [29:0] n1762_o;
  wire [31:0] n1763_o;
  wire n1765_o;
  wire [31:0] n1766_o;
  wire [29:0] n1767_o;
  wire [31:0] n1768_o;
  wire n1770_o;
  wire [3:0] n1771_o;
  reg [31:0] n1772_o;
  reg [31:0] n1773_o;
  reg [31:0] n1774_o;
  reg [31:0] n1775_o;
  wire n1777_o;
  wire [31:0] n1778_o;
  wire n1780_o;
  wire n1782_o;
  wire [31:0] n1783_o;
  wire [31:0] n1784_o;
  wire [19:0] n1785_o;
  wire n1788_o;
  wire [31:0] n1789_o;
  wire [31:0] n1790_o;
  wire [19:0] n1791_o;
  wire n1794_o;
  wire [3:0] n1795_o;
  reg [19:0] n1797_o;
  reg n1803_o;
  reg [31:0] n1805_o;
  wire [31:0] n1806_o;
  wire [29:0] n1807_o;
  wire [31:0] n1808_o;
  wire n1810_o;
  wire [31:0] n1811_o;
  wire [29:0] n1812_o;
  wire [31:0] n1813_o;
  wire n1815_o;
  wire [31:0] n1816_o;
  wire [29:0] n1817_o;
  wire [31:0] n1818_o;
  wire n1820_o;
  wire [31:0] n1821_o;
  wire [29:0] n1822_o;
  wire [31:0] n1823_o;
  wire n1825_o;
  wire [3:0] n1826_o;
  reg [31:0] n1827_o;
  reg [31:0] n1828_o;
  reg [31:0] n1829_o;
  reg [31:0] n1830_o;
  wire n1832_o;
  wire [31:0] n1833_o;
  wire n1835_o;
  wire n1837_o;
  wire [31:0] n1838_o;
  wire [31:0] n1839_o;
  wire [19:0] n1840_o;
  wire n1843_o;
  wire [31:0] n1844_o;
  wire [31:0] n1845_o;
  wire [19:0] n1846_o;
  wire n1849_o;
  wire [3:0] n1850_o;
  reg [19:0] n1852_o;
  reg n1858_o;
  reg [31:0] n1860_o;
  wire [31:0] n1861_o;
  wire [29:0] n1862_o;
  wire [31:0] n1863_o;
  wire n1865_o;
  wire [31:0] n1866_o;
  wire [29:0] n1867_o;
  wire [31:0] n1868_o;
  wire n1870_o;
  wire [31:0] n1871_o;
  wire [29:0] n1872_o;
  wire [31:0] n1873_o;
  wire n1875_o;
  wire [31:0] n1876_o;
  wire [29:0] n1877_o;
  wire [31:0] n1878_o;
  wire n1880_o;
  wire [3:0] n1881_o;
  reg [31:0] n1882_o;
  reg [31:0] n1883_o;
  reg [31:0] n1884_o;
  reg [31:0] n1885_o;
  wire n1887_o;
  wire [31:0] n1888_o;
  wire n1890_o;
  wire n1892_o;
  wire [31:0] n1893_o;
  wire [31:0] n1894_o;
  wire [19:0] n1895_o;
  wire n1898_o;
  wire [31:0] n1899_o;
  wire [31:0] n1900_o;
  wire [19:0] n1901_o;
  wire n1904_o;
  wire [3:0] n1905_o;
  reg [19:0] n1907_o;
  reg n1913_o;
  reg [31:0] n1915_o;
  wire [31:0] n1916_o;
  wire [29:0] n1917_o;
  wire [31:0] n1918_o;
  wire n1920_o;
  wire [31:0] n1921_o;
  wire [29:0] n1922_o;
  wire [31:0] n1923_o;
  wire n1925_o;
  wire [31:0] n1926_o;
  wire [29:0] n1927_o;
  wire [31:0] n1928_o;
  wire n1930_o;
  wire [31:0] n1931_o;
  wire [29:0] n1932_o;
  wire [31:0] n1933_o;
  wire n1935_o;
  wire [3:0] n1936_o;
  reg [31:0] n1937_o;
  reg [31:0] n1938_o;
  reg [31:0] n1939_o;
  reg [31:0] n1940_o;
  wire n1942_o;
  wire [31:0] n1943_o;
  wire n1945_o;
  wire n1947_o;
  wire [31:0] n1948_o;
  wire [31:0] n1949_o;
  wire [19:0] n1950_o;
  wire n1953_o;
  wire [31:0] n1954_o;
  wire [31:0] n1955_o;
  wire [19:0] n1956_o;
  wire n1959_o;
  wire [3:0] n1960_o;
  reg [19:0] n1962_o;
  reg n1968_o;
  reg [31:0] n1970_o;
  wire [31:0] n1971_o;
  wire [29:0] n1972_o;
  wire [31:0] n1973_o;
  wire n1975_o;
  wire [31:0] n1976_o;
  wire [29:0] n1977_o;
  wire [31:0] n1978_o;
  wire n1980_o;
  wire [31:0] n1981_o;
  wire [29:0] n1982_o;
  wire [31:0] n1983_o;
  wire n1985_o;
  wire [31:0] n1986_o;
  wire [29:0] n1987_o;
  wire [31:0] n1988_o;
  wire n1990_o;
  wire [3:0] n1991_o;
  reg [31:0] n1992_o;
  reg [31:0] n1993_o;
  reg [31:0] n1994_o;
  reg [31:0] n1995_o;
  wire n1997_o;
  wire [31:0] n1998_o;
  wire n2000_o;
  wire n2002_o;
  wire [31:0] n2003_o;
  wire [31:0] n2004_o;
  wire [19:0] n2005_o;
  wire n2008_o;
  wire [31:0] n2009_o;
  wire [31:0] n2010_o;
  wire [19:0] n2011_o;
  wire n2014_o;
  wire [3:0] n2015_o;
  reg [19:0] n2017_o;
  reg n2023_o;
  reg [31:0] n2025_o;
  wire [31:0] n2026_o;
  wire [29:0] n2027_o;
  wire [31:0] n2028_o;
  wire n2030_o;
  wire [31:0] n2031_o;
  wire [29:0] n2032_o;
  wire [31:0] n2033_o;
  wire n2035_o;
  wire [31:0] n2036_o;
  wire [29:0] n2037_o;
  wire [31:0] n2038_o;
  wire n2040_o;
  wire [31:0] n2041_o;
  wire [29:0] n2042_o;
  wire [31:0] n2043_o;
  wire n2045_o;
  wire [3:0] n2046_o;
  reg [31:0] n2047_o;
  reg [31:0] n2048_o;
  reg [31:0] n2049_o;
  reg [31:0] n2050_o;
  wire n2052_o;
  wire [31:0] n2053_o;
  wire n2055_o;
  wire n2057_o;
  wire [31:0] n2058_o;
  wire [31:0] n2059_o;
  wire [19:0] n2060_o;
  wire n2063_o;
  wire [31:0] n2064_o;
  wire [31:0] n2065_o;
  wire [19:0] n2066_o;
  wire n2069_o;
  wire [3:0] n2070_o;
  reg [19:0] n2072_o;
  reg n2078_o;
  reg [31:0] n2080_o;
  wire [31:0] n2081_o;
  wire [29:0] n2082_o;
  wire [31:0] n2083_o;
  wire n2085_o;
  wire [31:0] n2086_o;
  wire [29:0] n2087_o;
  wire [31:0] n2088_o;
  wire n2090_o;
  wire [31:0] n2091_o;
  wire [29:0] n2092_o;
  wire [31:0] n2093_o;
  wire n2095_o;
  wire [31:0] n2096_o;
  wire [29:0] n2097_o;
  wire [31:0] n2098_o;
  wire n2100_o;
  wire [3:0] n2101_o;
  reg [31:0] n2102_o;
  reg [31:0] n2103_o;
  reg [31:0] n2104_o;
  reg [31:0] n2105_o;
  wire n2107_o;
  wire [31:0] n2108_o;
  wire n2110_o;
  wire n2112_o;
  wire [31:0] n2113_o;
  wire [31:0] n2114_o;
  wire [19:0] n2115_o;
  wire n2118_o;
  wire [31:0] n2119_o;
  wire [31:0] n2120_o;
  wire [19:0] n2121_o;
  wire n2124_o;
  wire [3:0] n2125_o;
  reg [19:0] n2127_o;
  reg n2133_o;
  reg [31:0] n2135_o;
  wire [31:0] n2136_o;
  wire [29:0] n2137_o;
  wire [31:0] n2138_o;
  wire n2140_o;
  wire [31:0] n2141_o;
  wire [29:0] n2142_o;
  wire [31:0] n2143_o;
  wire n2145_o;
  wire [31:0] n2146_o;
  wire [29:0] n2147_o;
  wire [31:0] n2148_o;
  wire n2150_o;
  wire [31:0] n2151_o;
  wire [29:0] n2152_o;
  wire [31:0] n2153_o;
  wire n2155_o;
  wire [3:0] n2156_o;
  reg [31:0] n2157_o;
  reg [31:0] n2158_o;
  reg [31:0] n2159_o;
  reg [31:0] n2160_o;
  wire n2162_o;
  wire [31:0] n2164_o;
  wire n2166_o;
  wire [31:0] n2168_o;
  wire [28:0] n2169_o;
  wire [31:0] n2170_o;
  wire [31:0] n2171_o;
  wire n2173_o;
  wire [28:0] n2174_o;
  wire [31:0] n2175_o;
  wire [31:0] n2177_o;
  wire n2179_o;
  wire [28:0] n2180_o;
  wire [31:0] n2181_o;
  wire [31:0] n2183_o;
  wire n2185_o;
  wire n2188_o;
  wire n2190_o;
  wire [3:0] n2191_o;
  reg n2192_o;
  reg [31:0] n2193_o;
  wire n2195_o;
  wire n2197_o;
  wire n2199_o;
  wire n2201_o;
  wire [3:0] n2202_o;
  reg [31:0] n2203_o;
  reg [31:0] n2204_o;
  reg [31:0] n2205_o;
  reg [31:0] n2206_o;
  wire n2208_o;
  wire n2210_o;
  wire n2212_o;
  wire n2213_o;
  wire n2215_o;
  wire n2216_o;
  wire [13:0] n2217_o;
  reg [19:0] n2219_o;
  reg n2222_o;
  reg [31:0] n2224_o;
  reg [31:0] n2226_o;
  reg [31:0] n2228_o;
  reg [31:0] n2230_o;
  reg n2232_o;
  reg [31:0] n2237_o;
  wire [31:0] n2238_o;
  wire n2240_o;
  wire [31:0] n2241_o;
  wire n2243_o;
  wire [31:0] n2244_o;
  wire n2246_o;
  wire [19:0] n2247_o;
  wire [31:0] n2248_o;
  wire [31:0] n2249_o;
  wire [19:0] n2250_o;
  wire [31:0] n2251_o;
  wire [31:0] n2252_o;
  wire n2254_o;
  wire [19:0] n2255_o;
  wire [31:0] n2256_o;
  wire [31:0] n2257_o;
  wire [19:0] n2258_o;
  wire [31:0] n2259_o;
  wire [31:0] n2260_o;
  wire n2262_o;
  wire [3:0] n2263_o;
  reg [31:0] n2265_o;
  wire [19:0] n2266_o;
  wire [19:0] n2268_o;
  wire [31:0] n2269_o;
  wire n2272_o;
  wire [19:0] n2274_o;
  wire [31:0] n2275_o;
  wire n2277_o;
  wire n2279_o;
  wire [31:0] n2280_o;
  wire [31:0] n2281_o;
  wire [31:0] n2282_o;
  wire [31:0] n2283_o;
  wire n2284_o;
  wire [31:0] n2286_o;
  wire [31:0] n2287_o;
  wire n2289_o;
  wire [1:0] n2290_o;
  reg [19:0] n2292_o;
  reg [31:0] n2294_o;
  reg n2296_o;
  reg n2299_o;
  reg [31:0] n2301_o;
  reg [31:0] n2303_o;
  reg [31:0] n2305_o;
  reg [31:0] n2307_o;
  reg n2309_o;
  reg [31:0] n2315_o;
  reg [31:0] n2317_o;
  wire n2319_o;
  wire [1:0] n2320_o;
  reg [19:0] n2322_o;
  reg [31:0] n2324_o;
  reg n2327_o;
  reg n2331_o;
  reg [31:0] n2334_o;
  reg [31:0] n2336_o;
  reg [31:0] n2338_o;
  reg [31:0] n2340_o;
  reg n2342_o;
  reg [31:0] n2358_o;
  reg n2362_o;
  reg [31:0] n2368_o;
  reg [31:0] n2370_o;
  reg [31:0] n2444_q;
  reg [31:0] n2445_q;
  reg [31:0] n2446_q;
  reg [31:0] n2447_q;
  reg n2448_q;
  reg [31:0] n2456_q;
  reg n2457_q;
  wire n2460_o;
  wire [31:0] n2461_o;
  reg [31:0] n2462_q;
  reg [31:0] n2463_q;
  reg [19:0] n2465_q;
  reg [31:0] n2466_q;
  reg n2467_q;
  reg n2468_q;
  assign addr = n2465_q;
  assign datao = n2466_q;
  assign rd = n2467_q;
  assign wr = n2468_q;
  /* b22.vhd:1041:10  */
  always @*
    n1284_reg0 = n2444_q; // (isignal)
  initial
    n1284_reg0 = 32'b10000000000000000000000000000000;
  /* b22.vhd:1042:10  */
  always @*
    n1284_reg1 = n2445_q; // (isignal)
  initial
    n1284_reg1 = 32'b10000000000000000000000000000000;
  /* b22.vhd:1043:10  */
  always @*
    n1284_reg2 = n2446_q; // (isignal)
  initial
    n1284_reg2 = 32'b10000000000000000000000000000000;
  /* b22.vhd:1044:10  */
  always @*
    n1284_reg3 = n2447_q; // (isignal)
  initial
    n1284_reg3 = 32'b10000000000000000000000000000000;
  /* b22.vhd:1046:10  */
  always @*
    n1284_b = n2448_q; // (isignal)
  initial
    n1284_b = 1'b0;
  /* b22.vhd:1057:10  */
  always @*
    n1284_ir = n2456_q; // (isignal)
  initial
    n1284_ir = 32'b10000000000000000000000000000000;
  /* b22.vhd:1059:10  */
  always @*
    n1284_state = n2457_q; // (isignal)
  initial
    n1284_state = 1'b1;
  /* b22.vhd:1061:14  */
  always @*
    n1284_t = n2462_q; // (isignal)
  initial
    n1284_t = 32'b10000000000000000000000000000000;
  /* b22.vhd:1062:10  */
  always @*
    n1284_d = n2463_q; // (isignal)
  initial
    n1284_d = 32'b10000000000000000000000000000000;
  assign n1307_o = n1284_reg3[19:0];
  /* b22.vhd:1099:7  */
  assign n1310_o = n1284_state == 1'b0;
  /* b22.vhd:1107:14  */
  assign n1312_o = $signed(n1284_ir) < $signed(32'b00000000000000000000000000000000);
  /* b22.vhd:1108:17  */
  assign n1313_o = -n1284_ir;
  /* b22.vhd:1107:9  */
  assign n1314_o = n1312_o ? n1313_o : n1284_ir;
  /* b22.vhd:1110:19  */
  assign n1316_o = n1314_o / 32'b00001000000000000000000000000000; // sdiv
  /* b22.vhd:457:47  */
  assign n1317_o = n1316_o[1:0];
  /* b22.vhd:1112:19  */
  assign n1320_o = n1314_o / 32'b00000001000000000000000000000000; // sdiv
  /* b22.vhd:417:47  */
  assign n1321_o = n1320_o[2:0];
  /* b22.vhd:1114:19  */
  assign n1324_o = n1314_o / 32'b00000000000010000000000000000000; // sdiv
  /* b22.vhd:377:47  */
  assign n1325_o = n1324_o[3:0];
  /* b22.vhd:1116:19  */
  assign n1328_o = n1314_o / 32'b00000000100000000000000000000000; // sdiv
  /* b22.vhd:337:47  */
  assign n1329_o = n1328_o[0];
  /* b22.vhd:317:47  */
  assign n1331_o = n1314_o[19:0];
  /* b22.vhd:297:47  */
  assign n1333_o = n1284_reg3[28:0];
  /* b22.vhd:1119:24  */
  assign n1334_o = {3'b0, n1333_o};  //  uext
  /* b22.vhd:1119:34  */
  assign n1336_o = n1334_o + 32'b00000000000000000000000000001000;
  /* b22.vhd:1120:17  */
  assign n1338_o = n1314_o / 32'b00100000000000000000000000000000; // sdiv
  /* b22.vhd:241:47  */
  assign n1339_o = n1338_o[1:0];
  /* b22.vhd:1122:9  */
  assign n1342_o = n1339_o == 2'b00;
  /* b22.vhd:1123:9  */
  assign n1344_o = n1339_o == 2'b01;
  /* b22.vhd:1124:9  */
  assign n1346_o = n1339_o == 2'b10;
  /* b22.vhd:1125:9  */
  assign n1348_o = n1339_o == 2'b11;
  /* b22.vhd:92:28  */
  assign n1349_o = {n1348_o, n1346_o, n1344_o, n1342_o};
  /* b22.vhd:1121:9  */
  always @*
    case (n1349_o)
      4'b1000: n1351_o = n1336_o;
      4'b0100: n1351_o = n1284_reg2;
      4'b0010: n1351_o = n1284_reg1;
      4'b0001: n1351_o = n1284_reg0;
      default: n1351_o = 32'bX;
    endcase
  /* b22.vhd:1130:21  */
  assign n1352_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1130:11  */
  assign n1354_o = n1317_o == 2'b00;
  /* b22.vhd:1131:11  */
  assign n1356_o = n1317_o == 2'b01;
  /* b22.vhd:1134:35  */
  assign n1357_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1134:35  */
  assign n1358_o = n1357_o + n1284_reg1;
  /* b22.vhd:41:10  */
  assign n1359_o = n1358_o[19:0];
  /* b22.vhd:1134:11  */
  assign n1362_o = n1317_o == 2'b10;
  /* b22.vhd:1137:35  */
  assign n1363_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1137:35  */
  assign n1364_o = n1363_o + n1284_reg2;
  /* b22.vhd:33:10  */
  assign n1365_o = n1364_o[19:0];
  /* b22.vhd:1137:11  */
  assign n1368_o = n1317_o == 2'b11;
  /* b22.vhd:31:10  */
  assign n1369_o = {n1368_o, n1362_o, n1356_o, n1354_o};
  /* b22.vhd:1129:11  */
  always @*
    case (n1369_o)
      4'b1000: n1371_o = n1365_o;
      4'b0100: n1371_o = n1359_o;
      4'b0010: n1371_o = n1331_o;
      4'b0001: n1371_o = n2465_q;
      default: n1371_o = 20'bX;
    endcase
  /* b22.vhd:1129:11  */
  always @*
    case (n1369_o)
      4'b1000: n1377_o = 1'b1;
      4'b0100: n1377_o = 1'b1;
      4'b0010: n1377_o = 1'b1;
      4'b0001: n1377_o = 1'b0;
      default: n1377_o = 1'bX;
    endcase
  /* b22.vhd:1129:11  */
  always @*
    case (n1369_o)
      4'b1000: n1379_o = datai;
      4'b0100: n1379_o = datai;
      4'b0010: n1379_o = datai;
      4'b0001: n1379_o = n1352_o;
      default: n1379_o = 32'bX;
    endcase
  /* b22.vhd:1142:26  */
  assign n1380_o = $signed(n1351_o) < $signed(n1379_o);
  /* b22.vhd:1142:21  */
  assign n1383_o = n1380_o ? 1'b1 : 1'b0;
  /* b22.vhd:1142:11  */
  assign n1385_o = n1325_o == 4'b0000;
  /* b22.vhd:1147:30  */
  assign n1386_o = $signed(n1351_o) < $signed(n1379_o);
  /* b22.vhd:1147:24  */
  assign n1387_o = ~n1386_o;
  /* b22.vhd:1147:21  */
  assign n1390_o = n1387_o ? 1'b1 : 1'b0;
  /* b22.vhd:1147:11  */
  assign n1392_o = n1325_o == 4'b0001;
  /* b22.vhd:1152:26  */
  assign n1393_o = n1351_o == n1379_o;
  /* b22.vhd:1152:21  */
  assign n1396_o = n1393_o ? 1'b1 : 1'b0;
  /* b22.vhd:1152:11  */
  assign n1398_o = n1325_o == 4'b0010;
  /* b22.vhd:1157:30  */
  assign n1399_o = n1351_o == n1379_o;
  /* b22.vhd:1157:24  */
  assign n1400_o = ~n1399_o;
  /* b22.vhd:1157:21  */
  assign n1403_o = n1400_o ? 1'b1 : 1'b0;
  /* b22.vhd:1157:11  */
  assign n1405_o = n1325_o == 4'b0011;
  /* b22.vhd:1162:30  */
  assign n1406_o = $signed(n1351_o) > $signed(n1379_o);
  /* b22.vhd:1162:24  */
  assign n1407_o = ~n1406_o;
  /* b22.vhd:1162:21  */
  assign n1410_o = n1407_o ? 1'b1 : 1'b0;
  /* b22.vhd:1162:11  */
  assign n1412_o = n1325_o == 4'b0100;
  /* b22.vhd:1167:26  */
  assign n1413_o = $signed(n1351_o) > $signed(n1379_o);
  /* b22.vhd:1167:21  */
  assign n1416_o = n1413_o ? 1'b1 : 1'b0;
  /* b22.vhd:1167:11  */
  assign n1418_o = n1325_o == 4'b0101;
  /* b22.vhd:1172:26  */
  assign n1420_o = $signed(n1351_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:1173:27  */
  assign n1422_o = n1351_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:1172:21  */
  assign n1423_o = n1420_o ? n1422_o : n1351_o;
  /* b22.vhd:1175:24  */
  assign n1424_o = $signed(n1423_o) < $signed(n1379_o);
  /* b22.vhd:1175:19  */
  assign n1427_o = n1424_o ? 1'b1 : 1'b0;
  /* b22.vhd:1172:11  */
  assign n1429_o = n1325_o == 4'b0110;
  /* b22.vhd:1180:26  */
  assign n1431_o = $signed(n1351_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:1181:27  */
  assign n1433_o = n1351_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:1180:21  */
  assign n1434_o = n1431_o ? n1433_o : n1351_o;
  /* b22.vhd:1183:28  */
  assign n1435_o = $signed(n1434_o) < $signed(n1379_o);
  /* b22.vhd:1183:22  */
  assign n1436_o = ~n1435_o;
  /* b22.vhd:1183:19  */
  assign n1439_o = n1436_o ? 1'b1 : 1'b0;
  /* b22.vhd:1180:11  */
  assign n1441_o = n1325_o == 4'b0111;
  /* b22.vhd:1188:27  */
  assign n1442_o = $signed(n1351_o) < $signed(n1379_o);
  /* b22.vhd:1188:32  */
  assign n1443_o = n1442_o | n1284_b;
  /* b22.vhd:1188:21  */
  assign n1446_o = n1443_o ? 1'b1 : 1'b0;
  /* b22.vhd:1188:11  */
  assign n1448_o = n1325_o == 4'b1000;
  /* b22.vhd:1193:30  */
  assign n1449_o = $signed(n1351_o) < $signed(n1379_o);
  /* b22.vhd:1193:24  */
  assign n1450_o = ~n1449_o;
  /* b22.vhd:1193:35  */
  assign n1451_o = n1450_o | n1284_b;
  /* b22.vhd:1193:21  */
  assign n1454_o = n1451_o ? 1'b1 : 1'b0;
  /* b22.vhd:1193:11  */
  assign n1456_o = n1325_o == 4'b1001;
  /* b22.vhd:1198:28  */
  assign n1457_o = n1351_o == n1379_o;
  /* b22.vhd:1198:33  */
  assign n1458_o = n1457_o | n1284_b;
  /* b22.vhd:1198:22  */
  assign n1461_o = n1458_o ? 1'b1 : 1'b0;
  /* b22.vhd:1198:11  */
  assign n1463_o = n1325_o == 4'b1010;
  /* b22.vhd:1203:31  */
  assign n1464_o = n1351_o == n1379_o;
  /* b22.vhd:1203:25  */
  assign n1465_o = ~n1464_o;
  /* b22.vhd:1203:36  */
  assign n1466_o = n1465_o | n1284_b;
  /* b22.vhd:1203:22  */
  assign n1469_o = n1466_o ? 1'b1 : 1'b0;
  /* b22.vhd:1203:11  */
  assign n1471_o = n1325_o == 4'b1011;
  /* b22.vhd:1208:31  */
  assign n1472_o = $signed(n1351_o) > $signed(n1379_o);
  /* b22.vhd:1208:25  */
  assign n1473_o = ~n1472_o;
  /* b22.vhd:1208:36  */
  assign n1474_o = n1473_o | n1284_b;
  /* b22.vhd:1208:22  */
  assign n1477_o = n1474_o ? 1'b1 : 1'b0;
  /* b22.vhd:1208:11  */
  assign n1479_o = n1325_o == 4'b1100;
  /* b22.vhd:1213:28  */
  assign n1480_o = $signed(n1351_o) > $signed(n1379_o);
  /* b22.vhd:1213:33  */
  assign n1481_o = n1480_o | n1284_b;
  /* b22.vhd:1213:22  */
  assign n1484_o = n1481_o ? 1'b1 : 1'b0;
  /* b22.vhd:1213:11  */
  assign n1486_o = n1325_o == 4'b1101;
  /* b22.vhd:1218:27  */
  assign n1488_o = $signed(n1351_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:1219:27  */
  assign n1490_o = n1351_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:1218:22  */
  assign n1491_o = n1488_o ? n1490_o : n1351_o;
  /* b22.vhd:1221:26  */
  assign n1492_o = $signed(n1491_o) < $signed(n1379_o);
  /* b22.vhd:1221:31  */
  assign n1493_o = n1492_o | n1284_b;
  /* b22.vhd:1221:20  */
  assign n1496_o = n1493_o ? 1'b1 : 1'b0;
  /* b22.vhd:1218:11  */
  assign n1498_o = n1325_o == 4'b1110;
  /* b22.vhd:1226:27  */
  assign n1500_o = $signed(n1351_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:1227:27  */
  assign n1502_o = n1351_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:1226:22  */
  assign n1503_o = n1500_o ? n1502_o : n1351_o;
  /* b22.vhd:1229:29  */
  assign n1504_o = $signed(n1503_o) < $signed(n1379_o);
  /* b22.vhd:1229:23  */
  assign n1505_o = ~n1504_o;
  /* b22.vhd:1229:34  */
  assign n1506_o = n1505_o | n1284_b;
  /* b22.vhd:1229:20  */
  assign n1509_o = n1506_o ? 1'b1 : 1'b0;
  /* b22.vhd:1226:11  */
  assign n1511_o = n1325_o == 4'b1111;
  assign n1512_o = {n1511_o, n1498_o, n1486_o, n1479_o, n1471_o, n1463_o, n1456_o, n1448_o, n1441_o, n1429_o, n1418_o, n1412_o, n1405_o, n1398_o, n1392_o, n1385_o};
  /* b22.vhd:1141:11  */
  always @*
    case (n1512_o)
      16'b1000000000000000: n1514_o = n1509_o;
      16'b0100000000000000: n1514_o = n1496_o;
      16'b0010000000000000: n1514_o = n1484_o;
      16'b0001000000000000: n1514_o = n1477_o;
      16'b0000100000000000: n1514_o = n1469_o;
      16'b0000010000000000: n1514_o = n1461_o;
      16'b0000001000000000: n1514_o = n1454_o;
      16'b0000000100000000: n1514_o = n1446_o;
      16'b0000000010000000: n1514_o = n1439_o;
      16'b0000000001000000: n1514_o = n1427_o;
      16'b0000000000100000: n1514_o = n1416_o;
      16'b0000000000010000: n1514_o = n1410_o;
      16'b0000000000001000: n1514_o = n1403_o;
      16'b0000000000000100: n1514_o = n1396_o;
      16'b0000000000000010: n1514_o = n1390_o;
      16'b0000000000000001: n1514_o = n1383_o;
      default: n1514_o = 1'bX;
    endcase
  /* b22.vhd:1128:9  */
  assign n1518_o = n1329_o == 1'b1;
  /* b22.vhd:1236:23  */
  assign n1519_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1236:23  */
  assign n1521_o = n1519_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:1236:16  */
  assign n1522_o = ~n1521_o;
  /* b22.vhd:1237:23  */
  assign n1523_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1237:23  */
  assign n1525_o = n1523_o == 32'b00000000000000000000000000000101;
  /* b22.vhd:1238:22  */
  assign n1526_o = ~n1284_b;
  /* b22.vhd:1238:19  */
  assign n1528_o = n1526_o ? 32'b00000000000000000000000000000011 : n1284_d;
  /* b22.vhd:1241:26  */
  assign n1529_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1241:26  */
  assign n1531_o = n1529_o == 32'b00000000000000000000000000000100;
  /* b22.vhd:1242:19  */
  assign n1533_o = n1284_b ? 32'b00000000000000000000000000000011 : n1284_d;
  /* b22.vhd:1245:26  */
  assign n1534_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1245:26  */
  assign n1536_o = n1534_o == 32'b00000000000000000000000000000011;
  /* b22.vhd:1247:26  */
  assign n1537_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1247:26  */
  assign n1539_o = n1537_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1248:26  */
  assign n1540_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1248:26  */
  assign n1542_o = n1540_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1249:26  */
  assign n1543_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1249:26  */
  assign n1545_o = n1543_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1249:17  */
  assign n1547_o = n1545_o ? 32'b00000000000000000000000000000000 : n1284_d;
  /* b22.vhd:1248:17  */
  assign n1549_o = n1542_o ? 32'b00000000000000000000000000000001 : n1547_o;
  /* b22.vhd:1247:17  */
  assign n1551_o = n1539_o ? 32'b00000000000000000000000000000010 : n1549_o;
  /* b22.vhd:1245:17  */
  assign n1553_o = n1536_o ? 32'b00000000000000000000000000000011 : n1551_o;
  /* b22.vhd:1241:17  */
  assign n1554_o = n1531_o ? n1533_o : n1553_o;
  /* b22.vhd:1237:17  */
  assign n1555_o = n1525_o ? n1528_o : n1554_o;
  /* b22.vhd:1254:25  */
  assign n1556_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1254:15  */
  assign n1558_o = n1317_o == 2'b00;
  /* b22.vhd:1255:15  */
  assign n1560_o = n1317_o == 2'b01;
  /* b22.vhd:1258:39  */
  assign n1561_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1258:39  */
  assign n1562_o = n1561_o + n1284_reg1;
  assign n1563_o = n1562_o[19:0];
  /* b22.vhd:1258:15  */
  assign n1566_o = n1317_o == 2'b10;
  /* b22.vhd:1261:39  */
  assign n1567_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1261:39  */
  assign n1568_o = n1567_o + n1284_reg2;
  assign n1569_o = n1568_o[19:0];
  /* b22.vhd:1261:15  */
  assign n1572_o = n1317_o == 2'b11;
  assign n1573_o = {n1572_o, n1566_o, n1560_o, n1558_o};
  /* b22.vhd:1253:15  */
  always @*
    case (n1573_o)
      4'b1000: n1575_o = n1569_o;
      4'b0100: n1575_o = n1563_o;
      4'b0010: n1575_o = n1331_o;
      4'b0001: n1575_o = n2465_q;
      default: n1575_o = 20'bX;
    endcase
  /* b22.vhd:1253:15  */
  always @*
    case (n1573_o)
      4'b1000: n1581_o = 1'b1;
      4'b0100: n1581_o = 1'b1;
      4'b0010: n1581_o = 1'b1;
      4'b0001: n1581_o = 1'b0;
      default: n1581_o = 1'bX;
    endcase
  /* b22.vhd:1253:15  */
  always @*
    case (n1573_o)
      4'b1000: n1583_o = datai;
      4'b0100: n1583_o = datai;
      4'b0010: n1583_o = datai;
      4'b0001: n1583_o = n1556_o;
      default: n1583_o = 32'bX;
    endcase
  /* b22.vhd:1267:35  */
  assign n1585_o = 32'b00000000000000000000000000000000 - n1583_o;
  /* b22.vhd:1267:15  */
  assign n1587_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1268:35  */
  assign n1589_o = 32'b00000000000000000000000000000000 - n1583_o;
  /* b22.vhd:1268:15  */
  assign n1591_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1269:35  */
  assign n1593_o = 32'b00000000000000000000000000000000 - n1583_o;
  /* b22.vhd:1269:15  */
  assign n1595_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1270:35  */
  assign n1597_o = 32'b00000000000000000000000000000000 - n1583_o;
  /* b22.vhd:1270:15  */
  assign n1599_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1600_o = {n1599_o, n1595_o, n1591_o, n1587_o};
  /* b22.vhd:1266:15  */
  always @*
    case (n1600_o)
      4'b1000: n1601_o = n1284_reg0;
      4'b0100: n1601_o = n1284_reg0;
      4'b0010: n1601_o = n1284_reg0;
      4'b0001: n1601_o = n1585_o;
      default: n1601_o = n1284_reg0;
    endcase
  /* b22.vhd:1266:15  */
  always @*
    case (n1600_o)
      4'b1000: n1602_o = n1284_reg1;
      4'b0100: n1602_o = n1284_reg1;
      4'b0010: n1602_o = n1589_o;
      4'b0001: n1602_o = n1284_reg1;
      default: n1602_o = n1284_reg1;
    endcase
  /* b22.vhd:1266:15  */
  always @*
    case (n1600_o)
      4'b1000: n1603_o = n1284_reg2;
      4'b0100: n1603_o = n1593_o;
      4'b0010: n1603_o = n1284_reg2;
      4'b0001: n1603_o = n1284_reg2;
      default: n1603_o = n1284_reg2;
    endcase
  /* b22.vhd:1266:15  */
  always @*
    case (n1600_o)
      4'b1000: n1604_o = n1597_o;
      4'b0100: n1604_o = n1336_o;
      4'b0010: n1604_o = n1336_o;
      4'b0001: n1604_o = n1336_o;
      default: n1604_o = n1336_o;
    endcase
  /* b22.vhd:1252:13  */
  assign n1606_o = n1325_o == 4'b0000;
  /* b22.vhd:1275:25  */
  assign n1607_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1275:15  */
  assign n1609_o = n1317_o == 2'b00;
  /* b22.vhd:1276:15  */
  assign n1611_o = n1317_o == 2'b01;
  /* b22.vhd:1279:39  */
  assign n1612_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1279:39  */
  assign n1613_o = n1612_o + n1284_reg1;
  assign n1614_o = n1613_o[19:0];
  /* b22.vhd:1279:15  */
  assign n1617_o = n1317_o == 2'b10;
  /* b22.vhd:1282:39  */
  assign n1618_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1282:39  */
  assign n1619_o = n1618_o + n1284_reg2;
  assign n1620_o = n1619_o[19:0];
  /* b22.vhd:1282:15  */
  assign n1623_o = n1317_o == 2'b11;
  assign n1624_o = {n1623_o, n1617_o, n1611_o, n1609_o};
  /* b22.vhd:1274:15  */
  always @*
    case (n1624_o)
      4'b1000: n1626_o = n1620_o;
      4'b0100: n1626_o = n1614_o;
      4'b0010: n1626_o = n1331_o;
      4'b0001: n1626_o = n2465_q;
      default: n1626_o = 20'bX;
    endcase
  /* b22.vhd:1274:15  */
  always @*
    case (n1624_o)
      4'b1000: n1632_o = 1'b1;
      4'b0100: n1632_o = 1'b1;
      4'b0010: n1632_o = 1'b1;
      4'b0001: n1632_o = 1'b0;
      default: n1632_o = 1'bX;
    endcase
  /* b22.vhd:1274:15  */
  always @*
    case (n1624_o)
      4'b1000: n1634_o = datai;
      4'b0100: n1634_o = datai;
      4'b0010: n1634_o = datai;
      4'b0001: n1634_o = n1607_o;
      default: n1634_o = 32'bX;
    endcase
  /* b22.vhd:1273:13  */
  assign n1636_o = n1325_o == 4'b0001;
  /* b22.vhd:1290:25  */
  assign n1637_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1290:15  */
  assign n1639_o = n1317_o == 2'b00;
  /* b22.vhd:1291:15  */
  assign n1641_o = n1317_o == 2'b01;
  /* b22.vhd:1294:39  */
  assign n1642_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1294:39  */
  assign n1643_o = n1642_o + n1284_reg1;
  assign n1644_o = n1643_o[19:0];
  /* b22.vhd:1294:15  */
  assign n1647_o = n1317_o == 2'b10;
  /* b22.vhd:1297:39  */
  assign n1648_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1297:39  */
  assign n1649_o = n1648_o + n1284_reg2;
  assign n1650_o = n1649_o[19:0];
  /* b22.vhd:1297:15  */
  assign n1653_o = n1317_o == 2'b11;
  assign n1654_o = {n1653_o, n1647_o, n1641_o, n1639_o};
  /* b22.vhd:1289:15  */
  always @*
    case (n1654_o)
      4'b1000: n1656_o = n1650_o;
      4'b0100: n1656_o = n1644_o;
      4'b0010: n1656_o = n1331_o;
      4'b0001: n1656_o = n2465_q;
      default: n1656_o = 20'bX;
    endcase
  /* b22.vhd:1289:15  */
  always @*
    case (n1654_o)
      4'b1000: n1662_o = 1'b1;
      4'b0100: n1662_o = 1'b1;
      4'b0010: n1662_o = 1'b1;
      4'b0001: n1662_o = 1'b0;
      default: n1662_o = 1'bX;
    endcase
  /* b22.vhd:1289:15  */
  always @*
    case (n1654_o)
      4'b1000: n1664_o = datai;
      4'b0100: n1664_o = datai;
      4'b0010: n1664_o = datai;
      4'b0001: n1664_o = n1637_o;
      default: n1664_o = 32'bX;
    endcase
  /* b22.vhd:1302:15  */
  assign n1666_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1303:15  */
  assign n1668_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1304:15  */
  assign n1670_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1305:15  */
  assign n1672_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1673_o = {n1672_o, n1670_o, n1668_o, n1666_o};
  /* b22.vhd:1301:15  */
  always @*
    case (n1673_o)
      4'b1000: n1674_o = n1284_reg0;
      4'b0100: n1674_o = n1284_reg0;
      4'b0010: n1674_o = n1284_reg0;
      4'b0001: n1674_o = n1664_o;
      default: n1674_o = n1284_reg0;
    endcase
  /* b22.vhd:1301:15  */
  always @*
    case (n1673_o)
      4'b1000: n1675_o = n1284_reg1;
      4'b0100: n1675_o = n1284_reg1;
      4'b0010: n1675_o = n1664_o;
      4'b0001: n1675_o = n1284_reg1;
      default: n1675_o = n1284_reg1;
    endcase
  /* b22.vhd:1301:15  */
  always @*
    case (n1673_o)
      4'b1000: n1676_o = n1284_reg2;
      4'b0100: n1676_o = n1664_o;
      4'b0010: n1676_o = n1284_reg2;
      4'b0001: n1676_o = n1284_reg2;
      default: n1676_o = n1284_reg2;
    endcase
  /* b22.vhd:1301:15  */
  always @*
    case (n1673_o)
      4'b1000: n1677_o = n1664_o;
      4'b0100: n1677_o = n1336_o;
      4'b0010: n1677_o = n1336_o;
      4'b0001: n1677_o = n1336_o;
      default: n1677_o = n1336_o;
    endcase
  /* b22.vhd:1288:13  */
  assign n1679_o = n1325_o == 4'b0010;
  /* b22.vhd:1310:25  */
  assign n1680_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1310:15  */
  assign n1682_o = n1317_o == 2'b00;
  /* b22.vhd:1311:15  */
  assign n1684_o = n1317_o == 2'b01;
  /* b22.vhd:1314:39  */
  assign n1685_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1314:39  */
  assign n1686_o = n1685_o + n1284_reg1;
  assign n1687_o = n1686_o[19:0];
  /* b22.vhd:1314:15  */
  assign n1690_o = n1317_o == 2'b10;
  /* b22.vhd:1317:39  */
  assign n1691_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1317:39  */
  assign n1692_o = n1691_o + n1284_reg2;
  assign n1693_o = n1692_o[19:0];
  /* b22.vhd:1317:15  */
  assign n1696_o = n1317_o == 2'b11;
  assign n1697_o = {n1696_o, n1690_o, n1684_o, n1682_o};
  /* b22.vhd:1309:15  */
  always @*
    case (n1697_o)
      4'b1000: n1699_o = n1693_o;
      4'b0100: n1699_o = n1687_o;
      4'b0010: n1699_o = n1331_o;
      4'b0001: n1699_o = n2465_q;
      default: n1699_o = 20'bX;
    endcase
  /* b22.vhd:1309:15  */
  always @*
    case (n1697_o)
      4'b1000: n1705_o = 1'b1;
      4'b0100: n1705_o = 1'b1;
      4'b0010: n1705_o = 1'b1;
      4'b0001: n1705_o = 1'b0;
      default: n1705_o = 1'bX;
    endcase
  /* b22.vhd:1309:15  */
  always @*
    case (n1697_o)
      4'b1000: n1707_o = datai;
      4'b0100: n1707_o = datai;
      4'b0010: n1707_o = datai;
      4'b0001: n1707_o = n1680_o;
      default: n1707_o = 32'bX;
    endcase
  /* b22.vhd:1322:15  */
  assign n1709_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1323:15  */
  assign n1711_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1324:15  */
  assign n1713_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1325:15  */
  assign n1715_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1716_o = {n1715_o, n1713_o, n1711_o, n1709_o};
  /* b22.vhd:1321:15  */
  always @*
    case (n1716_o)
      4'b1000: n1717_o = n1284_reg0;
      4'b0100: n1717_o = n1284_reg0;
      4'b0010: n1717_o = n1284_reg0;
      4'b0001: n1717_o = n1707_o;
      default: n1717_o = n1284_reg0;
    endcase
  /* b22.vhd:1321:15  */
  always @*
    case (n1716_o)
      4'b1000: n1718_o = n1284_reg1;
      4'b0100: n1718_o = n1284_reg1;
      4'b0010: n1718_o = n1707_o;
      4'b0001: n1718_o = n1284_reg1;
      default: n1718_o = n1284_reg1;
    endcase
  /* b22.vhd:1321:15  */
  always @*
    case (n1716_o)
      4'b1000: n1719_o = n1284_reg2;
      4'b0100: n1719_o = n1707_o;
      4'b0010: n1719_o = n1284_reg2;
      4'b0001: n1719_o = n1284_reg2;
      default: n1719_o = n1284_reg2;
    endcase
  /* b22.vhd:1321:15  */
  always @*
    case (n1716_o)
      4'b1000: n1720_o = n1707_o;
      4'b0100: n1720_o = n1336_o;
      4'b0010: n1720_o = n1336_o;
      4'b0001: n1720_o = n1336_o;
      default: n1720_o = n1336_o;
    endcase
  /* b22.vhd:1308:13  */
  assign n1722_o = n1325_o == 4'b0011;
  /* b22.vhd:1330:25  */
  assign n1723_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1330:15  */
  assign n1725_o = n1317_o == 2'b00;
  /* b22.vhd:1331:15  */
  assign n1727_o = n1317_o == 2'b01;
  /* b22.vhd:1334:39  */
  assign n1728_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1334:39  */
  assign n1729_o = n1728_o + n1284_reg1;
  assign n1730_o = n1729_o[19:0];
  /* b22.vhd:1334:15  */
  assign n1733_o = n1317_o == 2'b10;
  /* b22.vhd:1337:39  */
  assign n1734_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1337:39  */
  assign n1735_o = n1734_o + n1284_reg2;
  assign n1736_o = n1735_o[19:0];
  /* b22.vhd:1337:15  */
  assign n1739_o = n1317_o == 2'b11;
  assign n1740_o = {n1739_o, n1733_o, n1727_o, n1725_o};
  /* b22.vhd:1329:15  */
  always @*
    case (n1740_o)
      4'b1000: n1742_o = n1736_o;
      4'b0100: n1742_o = n1730_o;
      4'b0010: n1742_o = n1331_o;
      4'b0001: n1742_o = n2465_q;
      default: n1742_o = 20'bX;
    endcase
  /* b22.vhd:1329:15  */
  always @*
    case (n1740_o)
      4'b1000: n1748_o = 1'b1;
      4'b0100: n1748_o = 1'b1;
      4'b0010: n1748_o = 1'b1;
      4'b0001: n1748_o = 1'b0;
      default: n1748_o = 1'bX;
    endcase
  /* b22.vhd:1329:15  */
  always @*
    case (n1740_o)
      4'b1000: n1750_o = datai;
      4'b0100: n1750_o = datai;
      4'b0010: n1750_o = datai;
      4'b0001: n1750_o = n1723_o;
      default: n1750_o = 32'bX;
    endcase
  /* b22.vhd:1342:36  */
  assign n1751_o = n1351_o + n1750_o;
  assign n1752_o = n1751_o[29:0];
  /* b22.vhd:1342:41  */
  assign n1753_o = {2'b0, n1752_o};  //  uext
  /* b22.vhd:1342:15  */
  assign n1755_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1343:36  */
  assign n1756_o = n1351_o + n1750_o;
  assign n1757_o = n1756_o[29:0];
  /* b22.vhd:1343:41  */
  assign n1758_o = {2'b0, n1757_o};  //  uext
  /* b22.vhd:1343:15  */
  assign n1760_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1344:36  */
  assign n1761_o = n1351_o + n1750_o;
  assign n1762_o = n1761_o[29:0];
  /* b22.vhd:1344:41  */
  assign n1763_o = {2'b0, n1762_o};  //  uext
  /* b22.vhd:1344:15  */
  assign n1765_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1345:36  */
  assign n1766_o = n1351_o + n1750_o;
  assign n1767_o = n1766_o[29:0];
  /* b22.vhd:1345:41  */
  assign n1768_o = {2'b0, n1767_o};  //  uext
  /* b22.vhd:1345:15  */
  assign n1770_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1771_o = {n1770_o, n1765_o, n1760_o, n1755_o};
  /* b22.vhd:1341:15  */
  always @*
    case (n1771_o)
      4'b1000: n1772_o = n1284_reg0;
      4'b0100: n1772_o = n1284_reg0;
      4'b0010: n1772_o = n1284_reg0;
      4'b0001: n1772_o = n1753_o;
      default: n1772_o = n1284_reg0;
    endcase
  /* b22.vhd:1341:15  */
  always @*
    case (n1771_o)
      4'b1000: n1773_o = n1284_reg1;
      4'b0100: n1773_o = n1284_reg1;
      4'b0010: n1773_o = n1758_o;
      4'b0001: n1773_o = n1284_reg1;
      default: n1773_o = n1284_reg1;
    endcase
  /* b22.vhd:1341:15  */
  always @*
    case (n1771_o)
      4'b1000: n1774_o = n1284_reg2;
      4'b0100: n1774_o = n1763_o;
      4'b0010: n1774_o = n1284_reg2;
      4'b0001: n1774_o = n1284_reg2;
      default: n1774_o = n1284_reg2;
    endcase
  /* b22.vhd:1341:15  */
  always @*
    case (n1771_o)
      4'b1000: n1775_o = n1768_o;
      4'b0100: n1775_o = n1336_o;
      4'b0010: n1775_o = n1336_o;
      4'b0001: n1775_o = n1336_o;
      default: n1775_o = n1336_o;
    endcase
  /* b22.vhd:1328:13  */
  assign n1777_o = n1325_o == 4'b0100;
  /* b22.vhd:1350:25  */
  assign n1778_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1350:15  */
  assign n1780_o = n1317_o == 2'b00;
  /* b22.vhd:1351:15  */
  assign n1782_o = n1317_o == 2'b01;
  /* b22.vhd:1354:39  */
  assign n1783_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1354:39  */
  assign n1784_o = n1783_o + n1284_reg1;
  assign n1785_o = n1784_o[19:0];
  /* b22.vhd:1354:15  */
  assign n1788_o = n1317_o == 2'b10;
  /* b22.vhd:1357:39  */
  assign n1789_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1357:39  */
  assign n1790_o = n1789_o + n1284_reg2;
  assign n1791_o = n1790_o[19:0];
  /* b22.vhd:1357:15  */
  assign n1794_o = n1317_o == 2'b11;
  assign n1795_o = {n1794_o, n1788_o, n1782_o, n1780_o};
  /* b22.vhd:1349:15  */
  always @*
    case (n1795_o)
      4'b1000: n1797_o = n1791_o;
      4'b0100: n1797_o = n1785_o;
      4'b0010: n1797_o = n1331_o;
      4'b0001: n1797_o = n2465_q;
      default: n1797_o = 20'bX;
    endcase
  /* b22.vhd:1349:15  */
  always @*
    case (n1795_o)
      4'b1000: n1803_o = 1'b1;
      4'b0100: n1803_o = 1'b1;
      4'b0010: n1803_o = 1'b1;
      4'b0001: n1803_o = 1'b0;
      default: n1803_o = 1'bX;
    endcase
  /* b22.vhd:1349:15  */
  always @*
    case (n1795_o)
      4'b1000: n1805_o = datai;
      4'b0100: n1805_o = datai;
      4'b0010: n1805_o = datai;
      4'b0001: n1805_o = n1778_o;
      default: n1805_o = 32'bX;
    endcase
  /* b22.vhd:1362:36  */
  assign n1806_o = n1351_o + n1805_o;
  assign n1807_o = n1806_o[29:0];
  /* b22.vhd:1362:41  */
  assign n1808_o = {2'b0, n1807_o};  //  uext
  /* b22.vhd:1362:15  */
  assign n1810_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1363:36  */
  assign n1811_o = n1351_o + n1805_o;
  assign n1812_o = n1811_o[29:0];
  /* b22.vhd:1363:41  */
  assign n1813_o = {2'b0, n1812_o};  //  uext
  /* b22.vhd:1363:15  */
  assign n1815_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1364:36  */
  assign n1816_o = n1351_o + n1805_o;
  assign n1817_o = n1816_o[29:0];
  /* b22.vhd:1364:41  */
  assign n1818_o = {2'b0, n1817_o};  //  uext
  /* b22.vhd:1364:15  */
  assign n1820_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1365:36  */
  assign n1821_o = n1351_o + n1805_o;
  assign n1822_o = n1821_o[29:0];
  /* b22.vhd:1365:41  */
  assign n1823_o = {2'b0, n1822_o};  //  uext
  /* b22.vhd:1365:15  */
  assign n1825_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1826_o = {n1825_o, n1820_o, n1815_o, n1810_o};
  /* b22.vhd:1361:15  */
  always @*
    case (n1826_o)
      4'b1000: n1827_o = n1284_reg0;
      4'b0100: n1827_o = n1284_reg0;
      4'b0010: n1827_o = n1284_reg0;
      4'b0001: n1827_o = n1808_o;
      default: n1827_o = n1284_reg0;
    endcase
  /* b22.vhd:1361:15  */
  always @*
    case (n1826_o)
      4'b1000: n1828_o = n1284_reg1;
      4'b0100: n1828_o = n1284_reg1;
      4'b0010: n1828_o = n1813_o;
      4'b0001: n1828_o = n1284_reg1;
      default: n1828_o = n1284_reg1;
    endcase
  /* b22.vhd:1361:15  */
  always @*
    case (n1826_o)
      4'b1000: n1829_o = n1284_reg2;
      4'b0100: n1829_o = n1818_o;
      4'b0010: n1829_o = n1284_reg2;
      4'b0001: n1829_o = n1284_reg2;
      default: n1829_o = n1284_reg2;
    endcase
  /* b22.vhd:1361:15  */
  always @*
    case (n1826_o)
      4'b1000: n1830_o = n1823_o;
      4'b0100: n1830_o = n1336_o;
      4'b0010: n1830_o = n1336_o;
      4'b0001: n1830_o = n1336_o;
      default: n1830_o = n1336_o;
    endcase
  /* b22.vhd:1348:13  */
  assign n1832_o = n1325_o == 4'b0101;
  /* b22.vhd:1370:25  */
  assign n1833_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1370:15  */
  assign n1835_o = n1317_o == 2'b00;
  /* b22.vhd:1371:15  */
  assign n1837_o = n1317_o == 2'b01;
  /* b22.vhd:1374:39  */
  assign n1838_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1374:39  */
  assign n1839_o = n1838_o + n1284_reg1;
  assign n1840_o = n1839_o[19:0];
  /* b22.vhd:1374:15  */
  assign n1843_o = n1317_o == 2'b10;
  /* b22.vhd:1377:39  */
  assign n1844_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1377:39  */
  assign n1845_o = n1844_o + n1284_reg2;
  assign n1846_o = n1845_o[19:0];
  /* b22.vhd:1377:15  */
  assign n1849_o = n1317_o == 2'b11;
  assign n1850_o = {n1849_o, n1843_o, n1837_o, n1835_o};
  /* b22.vhd:1369:15  */
  always @*
    case (n1850_o)
      4'b1000: n1852_o = n1846_o;
      4'b0100: n1852_o = n1840_o;
      4'b0010: n1852_o = n1331_o;
      4'b0001: n1852_o = n2465_q;
      default: n1852_o = 20'bX;
    endcase
  /* b22.vhd:1369:15  */
  always @*
    case (n1850_o)
      4'b1000: n1858_o = 1'b1;
      4'b0100: n1858_o = 1'b1;
      4'b0010: n1858_o = 1'b1;
      4'b0001: n1858_o = 1'b0;
      default: n1858_o = 1'bX;
    endcase
  /* b22.vhd:1369:15  */
  always @*
    case (n1850_o)
      4'b1000: n1860_o = datai;
      4'b0100: n1860_o = datai;
      4'b0010: n1860_o = datai;
      4'b0001: n1860_o = n1833_o;
      default: n1860_o = 32'bX;
    endcase
  /* b22.vhd:1382:36  */
  assign n1861_o = n1351_o - n1860_o;
  assign n1862_o = n1861_o[29:0];
  /* b22.vhd:1382:41  */
  assign n1863_o = {2'b0, n1862_o};  //  uext
  /* b22.vhd:1382:15  */
  assign n1865_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1383:36  */
  assign n1866_o = n1351_o - n1860_o;
  assign n1867_o = n1866_o[29:0];
  /* b22.vhd:1383:41  */
  assign n1868_o = {2'b0, n1867_o};  //  uext
  /* b22.vhd:1383:15  */
  assign n1870_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1384:36  */
  assign n1871_o = n1351_o - n1860_o;
  assign n1872_o = n1871_o[29:0];
  /* b22.vhd:1384:41  */
  assign n1873_o = {2'b0, n1872_o};  //  uext
  /* b22.vhd:1384:15  */
  assign n1875_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1385:36  */
  assign n1876_o = n1351_o - n1860_o;
  assign n1877_o = n1876_o[29:0];
  /* b22.vhd:1385:41  */
  assign n1878_o = {2'b0, n1877_o};  //  uext
  /* b22.vhd:1385:15  */
  assign n1880_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1881_o = {n1880_o, n1875_o, n1870_o, n1865_o};
  /* b22.vhd:1381:15  */
  always @*
    case (n1881_o)
      4'b1000: n1882_o = n1284_reg0;
      4'b0100: n1882_o = n1284_reg0;
      4'b0010: n1882_o = n1284_reg0;
      4'b0001: n1882_o = n1863_o;
      default: n1882_o = n1284_reg0;
    endcase
  /* b22.vhd:1381:15  */
  always @*
    case (n1881_o)
      4'b1000: n1883_o = n1284_reg1;
      4'b0100: n1883_o = n1284_reg1;
      4'b0010: n1883_o = n1868_o;
      4'b0001: n1883_o = n1284_reg1;
      default: n1883_o = n1284_reg1;
    endcase
  /* b22.vhd:1381:15  */
  always @*
    case (n1881_o)
      4'b1000: n1884_o = n1284_reg2;
      4'b0100: n1884_o = n1873_o;
      4'b0010: n1884_o = n1284_reg2;
      4'b0001: n1884_o = n1284_reg2;
      default: n1884_o = n1284_reg2;
    endcase
  /* b22.vhd:1381:15  */
  always @*
    case (n1881_o)
      4'b1000: n1885_o = n1878_o;
      4'b0100: n1885_o = n1336_o;
      4'b0010: n1885_o = n1336_o;
      4'b0001: n1885_o = n1336_o;
      default: n1885_o = n1336_o;
    endcase
  /* b22.vhd:1368:13  */
  assign n1887_o = n1325_o == 4'b0110;
  /* b22.vhd:1390:25  */
  assign n1888_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1390:15  */
  assign n1890_o = n1317_o == 2'b00;
  /* b22.vhd:1391:15  */
  assign n1892_o = n1317_o == 2'b01;
  /* b22.vhd:1394:39  */
  assign n1893_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1394:39  */
  assign n1894_o = n1893_o + n1284_reg1;
  assign n1895_o = n1894_o[19:0];
  /* b22.vhd:1394:15  */
  assign n1898_o = n1317_o == 2'b10;
  /* b22.vhd:1397:39  */
  assign n1899_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1397:39  */
  assign n1900_o = n1899_o + n1284_reg2;
  assign n1901_o = n1900_o[19:0];
  /* b22.vhd:1397:15  */
  assign n1904_o = n1317_o == 2'b11;
  assign n1905_o = {n1904_o, n1898_o, n1892_o, n1890_o};
  /* b22.vhd:1389:15  */
  always @*
    case (n1905_o)
      4'b1000: n1907_o = n1901_o;
      4'b0100: n1907_o = n1895_o;
      4'b0010: n1907_o = n1331_o;
      4'b0001: n1907_o = n2465_q;
      default: n1907_o = 20'bX;
    endcase
  /* b22.vhd:1389:15  */
  always @*
    case (n1905_o)
      4'b1000: n1913_o = 1'b1;
      4'b0100: n1913_o = 1'b1;
      4'b0010: n1913_o = 1'b1;
      4'b0001: n1913_o = 1'b0;
      default: n1913_o = 1'bX;
    endcase
  /* b22.vhd:1389:15  */
  always @*
    case (n1905_o)
      4'b1000: n1915_o = datai;
      4'b0100: n1915_o = datai;
      4'b0010: n1915_o = datai;
      4'b0001: n1915_o = n1888_o;
      default: n1915_o = 32'bX;
    endcase
  /* b22.vhd:1402:36  */
  assign n1916_o = n1351_o - n1915_o;
  assign n1917_o = n1916_o[29:0];
  /* b22.vhd:1402:41  */
  assign n1918_o = {2'b0, n1917_o};  //  uext
  /* b22.vhd:1402:15  */
  assign n1920_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1403:36  */
  assign n1921_o = n1351_o - n1915_o;
  assign n1922_o = n1921_o[29:0];
  /* b22.vhd:1403:41  */
  assign n1923_o = {2'b0, n1922_o};  //  uext
  /* b22.vhd:1403:15  */
  assign n1925_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1404:36  */
  assign n1926_o = n1351_o - n1915_o;
  assign n1927_o = n1926_o[29:0];
  /* b22.vhd:1404:41  */
  assign n1928_o = {2'b0, n1927_o};  //  uext
  /* b22.vhd:1404:15  */
  assign n1930_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1405:36  */
  assign n1931_o = n1351_o - n1915_o;
  assign n1932_o = n1931_o[29:0];
  /* b22.vhd:1405:41  */
  assign n1933_o = {2'b0, n1932_o};  //  uext
  /* b22.vhd:1405:15  */
  assign n1935_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1936_o = {n1935_o, n1930_o, n1925_o, n1920_o};
  /* b22.vhd:1401:15  */
  always @*
    case (n1936_o)
      4'b1000: n1937_o = n1284_reg0;
      4'b0100: n1937_o = n1284_reg0;
      4'b0010: n1937_o = n1284_reg0;
      4'b0001: n1937_o = n1918_o;
      default: n1937_o = n1284_reg0;
    endcase
  /* b22.vhd:1401:15  */
  always @*
    case (n1936_o)
      4'b1000: n1938_o = n1284_reg1;
      4'b0100: n1938_o = n1284_reg1;
      4'b0010: n1938_o = n1923_o;
      4'b0001: n1938_o = n1284_reg1;
      default: n1938_o = n1284_reg1;
    endcase
  /* b22.vhd:1401:15  */
  always @*
    case (n1936_o)
      4'b1000: n1939_o = n1284_reg2;
      4'b0100: n1939_o = n1928_o;
      4'b0010: n1939_o = n1284_reg2;
      4'b0001: n1939_o = n1284_reg2;
      default: n1939_o = n1284_reg2;
    endcase
  /* b22.vhd:1401:15  */
  always @*
    case (n1936_o)
      4'b1000: n1940_o = n1933_o;
      4'b0100: n1940_o = n1336_o;
      4'b0010: n1940_o = n1336_o;
      4'b0001: n1940_o = n1336_o;
      default: n1940_o = n1336_o;
    endcase
  /* b22.vhd:1388:13  */
  assign n1942_o = n1325_o == 4'b0111;
  /* b22.vhd:1410:25  */
  assign n1943_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1410:15  */
  assign n1945_o = n1317_o == 2'b00;
  /* b22.vhd:1411:15  */
  assign n1947_o = n1317_o == 2'b01;
  /* b22.vhd:1414:39  */
  assign n1948_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1414:39  */
  assign n1949_o = n1948_o + n1284_reg1;
  assign n1950_o = n1949_o[19:0];
  /* b22.vhd:1414:15  */
  assign n1953_o = n1317_o == 2'b10;
  /* b22.vhd:1417:39  */
  assign n1954_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1417:39  */
  assign n1955_o = n1954_o + n1284_reg2;
  assign n1956_o = n1955_o[19:0];
  /* b22.vhd:1417:15  */
  assign n1959_o = n1317_o == 2'b11;
  assign n1960_o = {n1959_o, n1953_o, n1947_o, n1945_o};
  /* b22.vhd:1409:15  */
  always @*
    case (n1960_o)
      4'b1000: n1962_o = n1956_o;
      4'b0100: n1962_o = n1950_o;
      4'b0010: n1962_o = n1331_o;
      4'b0001: n1962_o = n2465_q;
      default: n1962_o = 20'bX;
    endcase
  /* b22.vhd:1409:15  */
  always @*
    case (n1960_o)
      4'b1000: n1968_o = 1'b1;
      4'b0100: n1968_o = 1'b1;
      4'b0010: n1968_o = 1'b1;
      4'b0001: n1968_o = 1'b0;
      default: n1968_o = 1'bX;
    endcase
  /* b22.vhd:1409:15  */
  always @*
    case (n1960_o)
      4'b1000: n1970_o = datai;
      4'b0100: n1970_o = datai;
      4'b0010: n1970_o = datai;
      4'b0001: n1970_o = n1943_o;
      default: n1970_o = 32'bX;
    endcase
  /* b22.vhd:1422:36  */
  assign n1971_o = n1351_o + n1970_o;
  assign n1972_o = n1971_o[29:0];
  /* b22.vhd:1422:41  */
  assign n1973_o = {2'b0, n1972_o};  //  uext
  /* b22.vhd:1422:15  */
  assign n1975_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1423:36  */
  assign n1976_o = n1351_o + n1970_o;
  assign n1977_o = n1976_o[29:0];
  /* b22.vhd:1423:41  */
  assign n1978_o = {2'b0, n1977_o};  //  uext
  /* b22.vhd:1423:15  */
  assign n1980_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1424:36  */
  assign n1981_o = n1351_o + n1970_o;
  assign n1982_o = n1981_o[29:0];
  /* b22.vhd:1424:41  */
  assign n1983_o = {2'b0, n1982_o};  //  uext
  /* b22.vhd:1424:15  */
  assign n1985_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1425:36  */
  assign n1986_o = n1351_o + n1970_o;
  assign n1987_o = n1986_o[29:0];
  /* b22.vhd:1425:41  */
  assign n1988_o = {2'b0, n1987_o};  //  uext
  /* b22.vhd:1425:15  */
  assign n1990_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n1991_o = {n1990_o, n1985_o, n1980_o, n1975_o};
  /* b22.vhd:1421:15  */
  always @*
    case (n1991_o)
      4'b1000: n1992_o = n1284_reg0;
      4'b0100: n1992_o = n1284_reg0;
      4'b0010: n1992_o = n1284_reg0;
      4'b0001: n1992_o = n1973_o;
      default: n1992_o = n1284_reg0;
    endcase
  /* b22.vhd:1421:15  */
  always @*
    case (n1991_o)
      4'b1000: n1993_o = n1284_reg1;
      4'b0100: n1993_o = n1284_reg1;
      4'b0010: n1993_o = n1978_o;
      4'b0001: n1993_o = n1284_reg1;
      default: n1993_o = n1284_reg1;
    endcase
  /* b22.vhd:1421:15  */
  always @*
    case (n1991_o)
      4'b1000: n1994_o = n1284_reg2;
      4'b0100: n1994_o = n1983_o;
      4'b0010: n1994_o = n1284_reg2;
      4'b0001: n1994_o = n1284_reg2;
      default: n1994_o = n1284_reg2;
    endcase
  /* b22.vhd:1421:15  */
  always @*
    case (n1991_o)
      4'b1000: n1995_o = n1988_o;
      4'b0100: n1995_o = n1336_o;
      4'b0010: n1995_o = n1336_o;
      4'b0001: n1995_o = n1336_o;
      default: n1995_o = n1336_o;
    endcase
  /* b22.vhd:1408:13  */
  assign n1997_o = n1325_o == 4'b1000;
  /* b22.vhd:1430:25  */
  assign n1998_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1430:15  */
  assign n2000_o = n1317_o == 2'b00;
  /* b22.vhd:1431:15  */
  assign n2002_o = n1317_o == 2'b01;
  /* b22.vhd:1434:39  */
  assign n2003_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1434:39  */
  assign n2004_o = n2003_o + n1284_reg1;
  assign n2005_o = n2004_o[19:0];
  /* b22.vhd:1434:15  */
  assign n2008_o = n1317_o == 2'b10;
  /* b22.vhd:1437:39  */
  assign n2009_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1437:39  */
  assign n2010_o = n2009_o + n1284_reg2;
  assign n2011_o = n2010_o[19:0];
  /* b22.vhd:1437:15  */
  assign n2014_o = n1317_o == 2'b11;
  assign n2015_o = {n2014_o, n2008_o, n2002_o, n2000_o};
  /* b22.vhd:1429:15  */
  always @*
    case (n2015_o)
      4'b1000: n2017_o = n2011_o;
      4'b0100: n2017_o = n2005_o;
      4'b0010: n2017_o = n1331_o;
      4'b0001: n2017_o = n2465_q;
      default: n2017_o = 20'bX;
    endcase
  /* b22.vhd:1429:15  */
  always @*
    case (n2015_o)
      4'b1000: n2023_o = 1'b1;
      4'b0100: n2023_o = 1'b1;
      4'b0010: n2023_o = 1'b1;
      4'b0001: n2023_o = 1'b0;
      default: n2023_o = 1'bX;
    endcase
  /* b22.vhd:1429:15  */
  always @*
    case (n2015_o)
      4'b1000: n2025_o = datai;
      4'b0100: n2025_o = datai;
      4'b0010: n2025_o = datai;
      4'b0001: n2025_o = n1998_o;
      default: n2025_o = 32'bX;
    endcase
  /* b22.vhd:1442:36  */
  assign n2026_o = n1351_o - n2025_o;
  assign n2027_o = n2026_o[29:0];
  /* b22.vhd:1442:41  */
  assign n2028_o = {2'b0, n2027_o};  //  uext
  /* b22.vhd:1442:15  */
  assign n2030_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1443:36  */
  assign n2031_o = n1351_o - n2025_o;
  assign n2032_o = n2031_o[29:0];
  /* b22.vhd:1443:41  */
  assign n2033_o = {2'b0, n2032_o};  //  uext
  /* b22.vhd:1443:15  */
  assign n2035_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1444:36  */
  assign n2036_o = n1351_o - n2025_o;
  assign n2037_o = n2036_o[29:0];
  /* b22.vhd:1444:41  */
  assign n2038_o = {2'b0, n2037_o};  //  uext
  /* b22.vhd:1444:15  */
  assign n2040_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1445:36  */
  assign n2041_o = n1351_o - n2025_o;
  assign n2042_o = n2041_o[29:0];
  /* b22.vhd:1445:41  */
  assign n2043_o = {2'b0, n2042_o};  //  uext
  /* b22.vhd:1445:15  */
  assign n2045_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n2046_o = {n2045_o, n2040_o, n2035_o, n2030_o};
  /* b22.vhd:1441:15  */
  always @*
    case (n2046_o)
      4'b1000: n2047_o = n1284_reg0;
      4'b0100: n2047_o = n1284_reg0;
      4'b0010: n2047_o = n1284_reg0;
      4'b0001: n2047_o = n2028_o;
      default: n2047_o = n1284_reg0;
    endcase
  /* b22.vhd:1441:15  */
  always @*
    case (n2046_o)
      4'b1000: n2048_o = n1284_reg1;
      4'b0100: n2048_o = n1284_reg1;
      4'b0010: n2048_o = n2033_o;
      4'b0001: n2048_o = n1284_reg1;
      default: n2048_o = n1284_reg1;
    endcase
  /* b22.vhd:1441:15  */
  always @*
    case (n2046_o)
      4'b1000: n2049_o = n1284_reg2;
      4'b0100: n2049_o = n2038_o;
      4'b0010: n2049_o = n1284_reg2;
      4'b0001: n2049_o = n1284_reg2;
      default: n2049_o = n1284_reg2;
    endcase
  /* b22.vhd:1441:15  */
  always @*
    case (n2046_o)
      4'b1000: n2050_o = n2043_o;
      4'b0100: n2050_o = n1336_o;
      4'b0010: n2050_o = n1336_o;
      4'b0001: n2050_o = n1336_o;
      default: n2050_o = n1336_o;
    endcase
  /* b22.vhd:1428:13  */
  assign n2052_o = n1325_o == 4'b1001;
  /* b22.vhd:1450:25  */
  assign n2053_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1450:15  */
  assign n2055_o = n1317_o == 2'b00;
  /* b22.vhd:1451:15  */
  assign n2057_o = n1317_o == 2'b01;
  /* b22.vhd:1454:39  */
  assign n2058_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1454:39  */
  assign n2059_o = n2058_o + n1284_reg1;
  assign n2060_o = n2059_o[19:0];
  /* b22.vhd:1454:15  */
  assign n2063_o = n1317_o == 2'b10;
  /* b22.vhd:1457:39  */
  assign n2064_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1457:39  */
  assign n2065_o = n2064_o + n1284_reg2;
  assign n2066_o = n2065_o[19:0];
  /* b22.vhd:1457:15  */
  assign n2069_o = n1317_o == 2'b11;
  assign n2070_o = {n2069_o, n2063_o, n2057_o, n2055_o};
  /* b22.vhd:1449:15  */
  always @*
    case (n2070_o)
      4'b1000: n2072_o = n2066_o;
      4'b0100: n2072_o = n2060_o;
      4'b0010: n2072_o = n1331_o;
      4'b0001: n2072_o = n2465_q;
      default: n2072_o = 20'bX;
    endcase
  /* b22.vhd:1449:15  */
  always @*
    case (n2070_o)
      4'b1000: n2078_o = 1'b1;
      4'b0100: n2078_o = 1'b1;
      4'b0010: n2078_o = 1'b1;
      4'b0001: n2078_o = 1'b0;
      default: n2078_o = 1'bX;
    endcase
  /* b22.vhd:1449:15  */
  always @*
    case (n2070_o)
      4'b1000: n2080_o = datai;
      4'b0100: n2080_o = datai;
      4'b0010: n2080_o = datai;
      4'b0001: n2080_o = n2053_o;
      default: n2080_o = 32'bX;
    endcase
  /* b22.vhd:1462:36  */
  assign n2081_o = n1351_o + n2080_o;
  assign n2082_o = n2081_o[29:0];
  /* b22.vhd:1462:41  */
  assign n2083_o = {2'b0, n2082_o};  //  uext
  /* b22.vhd:1462:15  */
  assign n2085_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1463:36  */
  assign n2086_o = n1351_o + n2080_o;
  assign n2087_o = n2086_o[29:0];
  /* b22.vhd:1463:41  */
  assign n2088_o = {2'b0, n2087_o};  //  uext
  /* b22.vhd:1463:15  */
  assign n2090_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1464:36  */
  assign n2091_o = n1351_o + n2080_o;
  assign n2092_o = n2091_o[29:0];
  /* b22.vhd:1464:41  */
  assign n2093_o = {2'b0, n2092_o};  //  uext
  /* b22.vhd:1464:15  */
  assign n2095_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1465:36  */
  assign n2096_o = n1351_o + n2080_o;
  assign n2097_o = n2096_o[29:0];
  /* b22.vhd:1465:41  */
  assign n2098_o = {2'b0, n2097_o};  //  uext
  /* b22.vhd:1465:15  */
  assign n2100_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n2101_o = {n2100_o, n2095_o, n2090_o, n2085_o};
  /* b22.vhd:1461:15  */
  always @*
    case (n2101_o)
      4'b1000: n2102_o = n1284_reg0;
      4'b0100: n2102_o = n1284_reg0;
      4'b0010: n2102_o = n1284_reg0;
      4'b0001: n2102_o = n2083_o;
      default: n2102_o = n1284_reg0;
    endcase
  /* b22.vhd:1461:15  */
  always @*
    case (n2101_o)
      4'b1000: n2103_o = n1284_reg1;
      4'b0100: n2103_o = n1284_reg1;
      4'b0010: n2103_o = n2088_o;
      4'b0001: n2103_o = n1284_reg1;
      default: n2103_o = n1284_reg1;
    endcase
  /* b22.vhd:1461:15  */
  always @*
    case (n2101_o)
      4'b1000: n2104_o = n1284_reg2;
      4'b0100: n2104_o = n2093_o;
      4'b0010: n2104_o = n1284_reg2;
      4'b0001: n2104_o = n1284_reg2;
      default: n2104_o = n1284_reg2;
    endcase
  /* b22.vhd:1461:15  */
  always @*
    case (n2101_o)
      4'b1000: n2105_o = n2098_o;
      4'b0100: n2105_o = n1336_o;
      4'b0010: n2105_o = n1336_o;
      4'b0001: n2105_o = n1336_o;
      default: n2105_o = n1336_o;
    endcase
  /* b22.vhd:1448:13  */
  assign n2107_o = n1325_o == 4'b1010;
  /* b22.vhd:1470:25  */
  assign n2108_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1470:15  */
  assign n2110_o = n1317_o == 2'b00;
  /* b22.vhd:1471:15  */
  assign n2112_o = n1317_o == 2'b01;
  /* b22.vhd:1474:39  */
  assign n2113_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1474:39  */
  assign n2114_o = n2113_o + n1284_reg1;
  assign n2115_o = n2114_o[19:0];
  /* b22.vhd:1474:15  */
  assign n2118_o = n1317_o == 2'b10;
  /* b22.vhd:1477:39  */
  assign n2119_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1477:39  */
  assign n2120_o = n2119_o + n1284_reg2;
  assign n2121_o = n2120_o[19:0];
  /* b22.vhd:1477:15  */
  assign n2124_o = n1317_o == 2'b11;
  assign n2125_o = {n2124_o, n2118_o, n2112_o, n2110_o};
  /* b22.vhd:1469:15  */
  always @*
    case (n2125_o)
      4'b1000: n2127_o = n2121_o;
      4'b0100: n2127_o = n2115_o;
      4'b0010: n2127_o = n1331_o;
      4'b0001: n2127_o = n2465_q;
      default: n2127_o = 20'bX;
    endcase
  /* b22.vhd:1469:15  */
  always @*
    case (n2125_o)
      4'b1000: n2133_o = 1'b1;
      4'b0100: n2133_o = 1'b1;
      4'b0010: n2133_o = 1'b1;
      4'b0001: n2133_o = 1'b0;
      default: n2133_o = 1'bX;
    endcase
  /* b22.vhd:1469:15  */
  always @*
    case (n2125_o)
      4'b1000: n2135_o = datai;
      4'b0100: n2135_o = datai;
      4'b0010: n2135_o = datai;
      4'b0001: n2135_o = n2108_o;
      default: n2135_o = 32'bX;
    endcase
  /* b22.vhd:1482:36  */
  assign n2136_o = n1351_o - n2135_o;
  assign n2137_o = n2136_o[29:0];
  /* b22.vhd:1482:41  */
  assign n2138_o = {2'b0, n2137_o};  //  uext
  /* b22.vhd:1482:15  */
  assign n2140_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1483:36  */
  assign n2141_o = n1351_o - n2135_o;
  assign n2142_o = n2141_o[29:0];
  /* b22.vhd:1483:41  */
  assign n2143_o = {2'b0, n2142_o};  //  uext
  /* b22.vhd:1483:15  */
  assign n2145_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1484:36  */
  assign n2146_o = n1351_o - n2135_o;
  assign n2147_o = n2146_o[29:0];
  /* b22.vhd:1484:41  */
  assign n2148_o = {2'b0, n2147_o};  //  uext
  /* b22.vhd:1484:15  */
  assign n2150_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1485:36  */
  assign n2151_o = n1351_o - n2135_o;
  assign n2152_o = n2151_o[29:0];
  /* b22.vhd:1485:41  */
  assign n2153_o = {2'b0, n2152_o};  //  uext
  /* b22.vhd:1485:15  */
  assign n2155_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n2156_o = {n2155_o, n2150_o, n2145_o, n2140_o};
  /* b22.vhd:1481:15  */
  always @*
    case (n2156_o)
      4'b1000: n2157_o = n1284_reg0;
      4'b0100: n2157_o = n1284_reg0;
      4'b0010: n2157_o = n1284_reg0;
      4'b0001: n2157_o = n2138_o;
      default: n2157_o = n1284_reg0;
    endcase
  /* b22.vhd:1481:15  */
  always @*
    case (n2156_o)
      4'b1000: n2158_o = n1284_reg1;
      4'b0100: n2158_o = n1284_reg1;
      4'b0010: n2158_o = n2143_o;
      4'b0001: n2158_o = n1284_reg1;
      default: n2158_o = n1284_reg1;
    endcase
  /* b22.vhd:1481:15  */
  always @*
    case (n2156_o)
      4'b1000: n2159_o = n1284_reg2;
      4'b0100: n2159_o = n2148_o;
      4'b0010: n2159_o = n1284_reg2;
      4'b0001: n2159_o = n1284_reg2;
      default: n2159_o = n1284_reg2;
    endcase
  /* b22.vhd:1481:15  */
  always @*
    case (n2156_o)
      4'b1000: n2160_o = n2153_o;
      4'b0100: n2160_o = n1336_o;
      4'b0010: n2160_o = n1336_o;
      4'b0001: n2160_o = n1336_o;
      default: n2160_o = n1336_o;
    endcase
  /* b22.vhd:1468:13  */
  assign n2162_o = n1325_o == 4'b1011;
  /* b22.vhd:1490:32  */
  assign n2164_o = n1351_o / 32'b00000000000000000000000000000010; // sdiv
  /* b22.vhd:1490:15  */
  assign n2166_o = n1317_o == 2'b00;
  /* b22.vhd:1491:32  */
  assign n2168_o = n1351_o / 32'b00000000000000000000000000000010; // sdiv
  assign n2169_o = n2168_o[28:0];
  /* b22.vhd:1493:26  */
  assign n2170_o = {3'b0, n2169_o};  //  uext
  /* b22.vhd:1492:17  */
  assign n2171_o = n1284_b ? n2170_o : n2168_o;
  /* b22.vhd:1491:15  */
  assign n2173_o = n1317_o == 2'b01;
  assign n2174_o = n1351_o[28:0];
  /* b22.vhd:1495:33  */
  assign n2175_o = {3'b0, n2174_o};  //  uext
  /* b22.vhd:1495:44  */
  assign n2177_o = n2175_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:1495:15  */
  assign n2179_o = n1317_o == 2'b10;
  assign n2180_o = n1351_o[28:0];
  /* b22.vhd:1496:33  */
  assign n2181_o = {3'b0, n2180_o};  //  uext
  /* b22.vhd:1496:44  */
  assign n2183_o = n2181_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:1497:22  */
  assign n2185_o = $signed(n2183_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:1497:17  */
  assign n2188_o = n2185_o ? 1'b1 : 1'b0;
  /* b22.vhd:1496:15  */
  assign n2190_o = n1317_o == 2'b11;
  assign n2191_o = {n2190_o, n2179_o, n2173_o, n2166_o};
  /* b22.vhd:1489:15  */
  always @*
    case (n2191_o)
      4'b1000: n2192_o = n2188_o;
      4'b0100: n2192_o = n1284_b;
      4'b0010: n2192_o = n1284_b;
      4'b0001: n2192_o = n1284_b;
      default: n2192_o = n1284_b;
    endcase
  /* b22.vhd:1489:15  */
  always @*
    case (n2191_o)
      4'b1000: n2193_o = n2183_o;
      4'b0100: n2193_o = n2177_o;
      4'b0010: n2193_o = n2171_o;
      4'b0001: n2193_o = n2164_o;
      default: n2193_o = n1284_t;
    endcase
  /* b22.vhd:1505:15  */
  assign n2195_o = n1555_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:1506:15  */
  assign n2197_o = n1555_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:1507:15  */
  assign n2199_o = n1555_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:1508:15  */
  assign n2201_o = n1555_o == 32'b00000000000000000000000000000011;
  assign n2202_o = {n2201_o, n2199_o, n2197_o, n2195_o};
  /* b22.vhd:1504:15  */
  always @*
    case (n2202_o)
      4'b1000: n2203_o = n1284_reg0;
      4'b0100: n2203_o = n1284_reg0;
      4'b0010: n2203_o = n1284_reg0;
      4'b0001: n2203_o = n2193_o;
      default: n2203_o = n1284_reg0;
    endcase
  /* b22.vhd:1504:15  */
  always @*
    case (n2202_o)
      4'b1000: n2204_o = n1284_reg1;
      4'b0100: n2204_o = n1284_reg1;
      4'b0010: n2204_o = n2193_o;
      4'b0001: n2204_o = n1284_reg1;
      default: n2204_o = n1284_reg1;
    endcase
  /* b22.vhd:1504:15  */
  always @*
    case (n2202_o)
      4'b1000: n2205_o = n1284_reg2;
      4'b0100: n2205_o = n2193_o;
      4'b0010: n2205_o = n1284_reg2;
      4'b0001: n2205_o = n1284_reg2;
      default: n2205_o = n1284_reg2;
    endcase
  /* b22.vhd:1504:15  */
  always @*
    case (n2202_o)
      4'b1000: n2206_o = n2193_o;
      4'b0100: n2206_o = n1336_o;
      4'b0010: n2206_o = n1336_o;
      4'b0001: n2206_o = n1336_o;
      default: n2206_o = n1336_o;
    endcase
  /* b22.vhd:1488:13  */
  assign n2208_o = n1325_o == 4'b1100;
  /* b22.vhd:1511:13  */
  assign n2210_o = n1325_o == 4'b1101;
  /* b22.vhd:1511:21  */
  assign n2212_o = n1325_o == 4'b1110;
  /* b22.vhd:1511:21  */
  assign n2213_o = n2210_o | n2212_o;
  /* b22.vhd:1511:26  */
  assign n2215_o = n1325_o == 4'b1111;
  /* b22.vhd:1511:26  */
  assign n2216_o = n2213_o | n2215_o;
  assign n2217_o = {n2216_o, n2208_o, n2162_o, n2107_o, n2052_o, n1997_o, n1942_o, n1887_o, n1832_o, n1777_o, n1722_o, n1679_o, n1636_o, n1606_o};
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2219_o = n2465_q;
      14'b01000000000000: n2219_o = n2465_q;
      14'b00100000000000: n2219_o = n2127_o;
      14'b00010000000000: n2219_o = n2072_o;
      14'b00001000000000: n2219_o = n2017_o;
      14'b00000100000000: n2219_o = n1962_o;
      14'b00000010000000: n2219_o = n1907_o;
      14'b00000001000000: n2219_o = n1852_o;
      14'b00000000100000: n2219_o = n1797_o;
      14'b00000000010000: n2219_o = n1742_o;
      14'b00000000001000: n2219_o = n1699_o;
      14'b00000000000100: n2219_o = n1656_o;
      14'b00000000000010: n2219_o = n1626_o;
      14'b00000000000001: n2219_o = n1575_o;
      default: n2219_o = 20'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2222_o = 1'b0;
      14'b01000000000000: n2222_o = 1'b0;
      14'b00100000000000: n2222_o = n2133_o;
      14'b00010000000000: n2222_o = n2078_o;
      14'b00001000000000: n2222_o = n2023_o;
      14'b00000100000000: n2222_o = n1968_o;
      14'b00000010000000: n2222_o = n1913_o;
      14'b00000001000000: n2222_o = n1858_o;
      14'b00000000100000: n2222_o = n1803_o;
      14'b00000000010000: n2222_o = n1748_o;
      14'b00000000001000: n2222_o = n1705_o;
      14'b00000000000100: n2222_o = n1662_o;
      14'b00000000000010: n2222_o = n1632_o;
      14'b00000000000001: n2222_o = n1581_o;
      default: n2222_o = 1'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2224_o = n1284_reg0;
      14'b01000000000000: n2224_o = n2203_o;
      14'b00100000000000: n2224_o = n2157_o;
      14'b00010000000000: n2224_o = n2102_o;
      14'b00001000000000: n2224_o = n2047_o;
      14'b00000100000000: n2224_o = n1992_o;
      14'b00000010000000: n2224_o = n1937_o;
      14'b00000001000000: n2224_o = n1882_o;
      14'b00000000100000: n2224_o = n1827_o;
      14'b00000000010000: n2224_o = n1772_o;
      14'b00000000001000: n2224_o = n1717_o;
      14'b00000000000100: n2224_o = n1674_o;
      14'b00000000000010: n2224_o = n1284_reg0;
      14'b00000000000001: n2224_o = n1601_o;
      default: n2224_o = 32'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2226_o = n1284_reg1;
      14'b01000000000000: n2226_o = n2204_o;
      14'b00100000000000: n2226_o = n2158_o;
      14'b00010000000000: n2226_o = n2103_o;
      14'b00001000000000: n2226_o = n2048_o;
      14'b00000100000000: n2226_o = n1993_o;
      14'b00000010000000: n2226_o = n1938_o;
      14'b00000001000000: n2226_o = n1883_o;
      14'b00000000100000: n2226_o = n1828_o;
      14'b00000000010000: n2226_o = n1773_o;
      14'b00000000001000: n2226_o = n1718_o;
      14'b00000000000100: n2226_o = n1675_o;
      14'b00000000000010: n2226_o = n1284_reg1;
      14'b00000000000001: n2226_o = n1602_o;
      default: n2226_o = 32'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2228_o = n1284_reg2;
      14'b01000000000000: n2228_o = n2205_o;
      14'b00100000000000: n2228_o = n2159_o;
      14'b00010000000000: n2228_o = n2104_o;
      14'b00001000000000: n2228_o = n2049_o;
      14'b00000100000000: n2228_o = n1994_o;
      14'b00000010000000: n2228_o = n1939_o;
      14'b00000001000000: n2228_o = n1884_o;
      14'b00000000100000: n2228_o = n1829_o;
      14'b00000000010000: n2228_o = n1774_o;
      14'b00000000001000: n2228_o = n1719_o;
      14'b00000000000100: n2228_o = n1676_o;
      14'b00000000000010: n2228_o = n1336_o;
      14'b00000000000001: n2228_o = n1603_o;
      default: n2228_o = 32'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2230_o = n1336_o;
      14'b01000000000000: n2230_o = n2206_o;
      14'b00100000000000: n2230_o = n2160_o;
      14'b00010000000000: n2230_o = n2105_o;
      14'b00001000000000: n2230_o = n2050_o;
      14'b00000100000000: n2230_o = n1995_o;
      14'b00000010000000: n2230_o = n1940_o;
      14'b00000001000000: n2230_o = n1885_o;
      14'b00000000100000: n2230_o = n1830_o;
      14'b00000000010000: n2230_o = n1775_o;
      14'b00000000001000: n2230_o = n1720_o;
      14'b00000000000100: n2230_o = n1677_o;
      14'b00000000000010: n2230_o = n1634_o;
      14'b00000000000001: n2230_o = n1604_o;
      default: n2230_o = 32'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2232_o = n1284_b;
      14'b01000000000000: n2232_o = n2192_o;
      14'b00100000000000: n2232_o = n1284_b;
      14'b00010000000000: n2232_o = n1284_b;
      14'b00001000000000: n2232_o = n1284_b;
      14'b00000100000000: n2232_o = n1284_b;
      14'b00000010000000: n2232_o = n1284_b;
      14'b00000001000000: n2232_o = n1284_b;
      14'b00000000100000: n2232_o = n1284_b;
      14'b00000000010000: n2232_o = n1284_b;
      14'b00000000001000: n2232_o = n1284_b;
      14'b00000000000100: n2232_o = n1284_b;
      14'b00000000000010: n2232_o = n1284_b;
      14'b00000000000001: n2232_o = n1284_b;
      default: n2232_o = 1'bX;
    endcase
  /* b22.vhd:1251:13  */
  always @*
    case (n2217_o)
      14'b10000000000000: n2237_o = n1284_t;
      14'b01000000000000: n2237_o = n2193_o;
      14'b00100000000000: n2237_o = n1284_t;
      14'b00010000000000: n2237_o = n1284_t;
      14'b00001000000000: n2237_o = n1284_t;
      14'b00000100000000: n2237_o = n1284_t;
      14'b00000010000000: n2237_o = n1284_t;
      14'b00000001000000: n2237_o = n1284_t;
      14'b00000000100000: n2237_o = n1284_t;
      14'b00000000010000: n2237_o = n1284_t;
      14'b00000000001000: n2237_o = n1284_t;
      14'b00000000000100: n2237_o = n1284_t;
      14'b00000000000010: n2237_o = n1284_t;
      14'b00000000000001: n2237_o = 32'b00000000000000000000000000000000;
      default: n2237_o = 32'bX;
    endcase
  /* b22.vhd:1513:20  */
  assign n2238_o = {29'b0, n1321_o};  //  uext
  /* b22.vhd:1513:20  */
  assign n2240_o = n2238_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:1515:23  */
  assign n2241_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1515:13  */
  assign n2243_o = n1317_o == 2'b00;
  /* b22.vhd:1516:23  */
  assign n2244_o = {12'b0, n1331_o};  //  uext
  /* b22.vhd:1516:13  */
  assign n2246_o = n1317_o == 2'b01;
  assign n2247_o = n1284_reg1[19:0];
  /* b22.vhd:1517:34  */
  assign n2248_o = {12'b0, n2247_o};  //  uext
  /* b22.vhd:1517:53  */
  assign n2249_o = {12'b0, n1331_o};  //  uext
  assign n2250_o = n2249_o[19:0];
  /* b22.vhd:1517:53  */
  assign n2251_o = {12'b0, n2250_o};  //  uext
  /* b22.vhd:1517:45  */
  assign n2252_o = n2248_o + n2251_o;
  /* b22.vhd:1517:13  */
  assign n2254_o = n1317_o == 2'b10;
  assign n2255_o = n1284_reg2[19:0];
  /* b22.vhd:1518:34  */
  assign n2256_o = {12'b0, n2255_o};  //  uext
  /* b22.vhd:1518:53  */
  assign n2257_o = {12'b0, n1331_o};  //  uext
  assign n2258_o = n2257_o[19:0];
  /* b22.vhd:1518:53  */
  assign n2259_o = {12'b0, n2258_o};  //  uext
  /* b22.vhd:1518:45  */
  assign n2260_o = n2256_o + n2259_o;
  /* b22.vhd:1518:13  */
  assign n2262_o = n1317_o == 2'b11;
  assign n2263_o = {n2262_o, n2254_o, n2246_o, n2243_o};
  /* b22.vhd:1514:13  */
  always @*
    case (n2263_o)
      4'b1000: n2265_o = n2260_o;
      4'b0100: n2265_o = n2252_o;
      4'b0010: n2265_o = n2244_o;
      4'b0001: n2265_o = n2241_o;
      default: n2265_o = 32'bX;
    endcase
  assign n2266_o = n2265_o[19:0];
  /* b22.vhd:1513:11  */
  assign n2268_o = n2240_o ? n2266_o : n2465_q;
  /* b22.vhd:1513:11  */
  assign n2269_o = n2240_o ? n1351_o : n2466_q;
  /* b22.vhd:1513:11  */
  assign n2272_o = n2240_o ? 1'b1 : 1'b0;
  /* b22.vhd:1236:13  */
  assign n2274_o = n1522_o ? n2219_o : n2268_o;
  /* b22.vhd:1236:13  */
  assign n2275_o = n1522_o ? n2466_q : n2269_o;
  /* b22.vhd:1236:13  */
  assign n2277_o = n1522_o ? n2222_o : 1'b0;
  /* b22.vhd:1236:13  */
  assign n2279_o = n1522_o ? 1'b0 : n2272_o;
  /* b22.vhd:1236:13  */
  assign n2280_o = n1522_o ? n2224_o : n1284_reg0;
  /* b22.vhd:1236:13  */
  assign n2281_o = n1522_o ? n2226_o : n1284_reg1;
  /* b22.vhd:1236:13  */
  assign n2282_o = n1522_o ? n2228_o : n1284_reg2;
  /* b22.vhd:1236:13  */
  assign n2283_o = n1522_o ? n2230_o : n1336_o;
  /* b22.vhd:1236:13  */
  assign n2284_o = n1522_o ? n2232_o : n1284_b;
  /* b22.vhd:1236:13  */
  assign n2286_o = n1522_o ? n2237_o : n1284_t;
  /* b22.vhd:1236:13  */
  assign n2287_o = n1522_o ? n1555_o : n1284_d;
  /* b22.vhd:1235:9  */
  assign n2289_o = n1329_o == 1'b0;
  assign n2290_o = {n2289_o, n1518_o};
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2292_o = n2274_o;
      2'b01: n2292_o = n1371_o;
      default: n2292_o = 20'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2294_o = n2275_o;
      2'b01: n2294_o = n2466_q;
      default: n2294_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2296_o = n2277_o;
      2'b01: n2296_o = n1377_o;
      default: n2296_o = 1'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2299_o = n2279_o;
      2'b01: n2299_o = 1'b0;
      default: n2299_o = 1'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2301_o = n2280_o;
      2'b01: n2301_o = n1284_reg0;
      default: n2301_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2303_o = n2281_o;
      2'b01: n2303_o = n1284_reg1;
      default: n2303_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2305_o = n2282_o;
      2'b01: n2305_o = n1284_reg2;
      default: n2305_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2307_o = n2283_o;
      2'b01: n2307_o = n1336_o;
      default: n2307_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2309_o = n2284_o;
      2'b01: n2309_o = n1514_o;
      default: n2309_o = 1'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2315_o = n2286_o;
      2'b01: n2315_o = n1284_t;
      default: n2315_o = 32'bX;
    endcase
  /* b22.vhd:1127:9  */
  always @*
    case (n2290_o)
      2'b10: n2317_o = n2287_o;
      2'b01: n2317_o = n1284_d;
      default: n2317_o = 32'bX;
    endcase
  /* b22.vhd:1106:7  */
  assign n2319_o = n1284_state == 1'b1;
  assign n2320_o = {n2319_o, n1310_o};
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2322_o = n2292_o;
      2'b01: n2322_o = n1307_o;
      default: n2322_o = 20'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2324_o = n2294_o;
      2'b01: n2324_o = n2466_q;
      default: n2324_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2327_o = n2296_o;
      2'b01: n2327_o = 1'b1;
      default: n2327_o = 1'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2331_o = n2299_o;
      2'b01: n2331_o = 1'b0;
      default: n2331_o = 1'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2334_o = n2301_o;
      2'b01: n2334_o = n1284_reg0;
      default: n2334_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2336_o = n2303_o;
      2'b01: n2336_o = n1284_reg1;
      default: n2336_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2338_o = n2305_o;
      2'b01: n2338_o = n1284_reg2;
      default: n2338_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2340_o = n2307_o;
      2'b01: n2340_o = n1284_reg3;
      default: n2340_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2342_o = n2309_o;
      2'b01: n2342_o = n1284_b;
      default: n2342_o = 1'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2358_o = n1314_o;
      2'b01: n2358_o = datai;
      default: n2358_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2362_o = 1'b0;
      2'b01: n2362_o = 1'b1;
      default: n2362_o = 1'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2368_o = n2315_o;
      2'b01: n2368_o = n1284_t;
      default: n2368_o = 32'bX;
    endcase
  /* b22.vhd:1098:7  */
  always @*
    case (n2320_o)
      2'b10: n2370_o = n2317_o;
      2'b01: n2370_o = n1284_d;
      default: n2370_o = 32'bX;
    endcase
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2444_q <= 32'b00000000000000000000000000000000;
    else
      n2444_q <= n2334_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2445_q <= 32'b00000000000000000000000000000000;
    else
      n2445_q <= n2336_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2446_q <= 32'b00000000000000000000000000000000;
    else
      n2446_q <= n2338_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2447_q <= 32'b00000000000000000000000000000000;
    else
      n2447_q <= n2340_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2448_q <= 1'b0;
    else
      n2448_q <= n2342_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2456_q <= 32'b00000000000000000000000000000000;
    else
      n2456_q <= n2358_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2457_q <= 1'b0;
    else
      n2457_q <= n2362_o;
  /* b22.vhd:1039:1  */
  assign n2460_o = ~reset;
  /* b22.vhd:1095:2  */
  assign n2461_o = n2460_o ? n2368_o : n1284_t;
  /* b22.vhd:1095:2  */
  always @(posedge clock)
    n2462_q <= n2461_o;
  initial
    n2462_q = 32'b10000000000000000000000000000000;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2463_q <= 32'b00000000000000000000000000000000;
    else
      n2463_q <= n2370_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2465_q <= 20'b00000000000000000000;
    else
      n2465_q <= n2322_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2466_q <= 32'b00000000000000000000000000000000;
    else
      n2466_q <= n2324_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2467_q <= 1'b0;
    else
      n2467_q <= n2327_o;
  /* b22.vhd:1095:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n2468_q <= 1'b0;
    else
      n2468_q <= n2331_o;
endmodule

module b14
  (input  clock,
   input  reset,
   input  [31:0] datai,
   output [19:0] addr,
   output [31:0] datao,
   output rd,
   output wr);
  reg [31:0] n92_reg0;
  reg [31:0] n92_reg1;
  reg [31:0] n92_reg2;
  reg [31:0] n92_reg3;
  reg n92_b;
  reg [31:0] n92_ir;
  reg n92_state;
  reg [31:0] n92_t;
  reg [31:0] n92_d;
  wire [19:0] n115_o;
  wire n118_o;
  wire n120_o;
  wire [31:0] n121_o;
  wire [31:0] n122_o;
  wire [31:0] n124_o;
  wire [1:0] n125_o;
  wire [31:0] n128_o;
  wire [2:0] n129_o;
  wire [31:0] n132_o;
  wire [3:0] n133_o;
  wire [31:0] n136_o;
  wire n137_o;
  wire [19:0] n139_o;
  wire [28:0] n141_o;
  wire [31:0] n142_o;
  wire [31:0] n144_o;
  wire [31:0] n146_o;
  wire [1:0] n147_o;
  wire n150_o;
  wire n152_o;
  wire n154_o;
  wire n156_o;
  wire [3:0] n157_o;
  reg [31:0] n159_o;
  wire [31:0] n160_o;
  wire n162_o;
  wire n164_o;
  wire [31:0] n165_o;
  wire [31:0] n166_o;
  wire [19:0] n167_o;
  wire n170_o;
  wire [31:0] n171_o;
  wire [31:0] n172_o;
  wire [19:0] n173_o;
  wire n176_o;
  wire [3:0] n177_o;
  reg [19:0] n179_o;
  reg n185_o;
  reg [31:0] n187_o;
  wire n188_o;
  wire n191_o;
  wire n193_o;
  wire n194_o;
  wire n195_o;
  wire n198_o;
  wire n200_o;
  wire n201_o;
  wire n204_o;
  wire n206_o;
  wire n207_o;
  wire n208_o;
  wire n211_o;
  wire n213_o;
  wire n214_o;
  wire n215_o;
  wire n218_o;
  wire n220_o;
  wire n221_o;
  wire n224_o;
  wire n226_o;
  wire n228_o;
  wire [31:0] n230_o;
  wire [31:0] n231_o;
  wire n232_o;
  wire n235_o;
  wire n237_o;
  wire n239_o;
  wire [31:0] n241_o;
  wire [31:0] n242_o;
  wire n243_o;
  wire n244_o;
  wire n247_o;
  wire n249_o;
  wire n250_o;
  wire n251_o;
  wire n254_o;
  wire n256_o;
  wire n257_o;
  wire n258_o;
  wire n259_o;
  wire n262_o;
  wire n264_o;
  wire n265_o;
  wire n266_o;
  wire n269_o;
  wire n271_o;
  wire n272_o;
  wire n273_o;
  wire n274_o;
  wire n277_o;
  wire n279_o;
  wire n280_o;
  wire n281_o;
  wire n282_o;
  wire n285_o;
  wire n287_o;
  wire n288_o;
  wire n289_o;
  wire n292_o;
  wire n294_o;
  wire n296_o;
  wire [31:0] n298_o;
  wire [31:0] n299_o;
  wire n300_o;
  wire n301_o;
  wire n304_o;
  wire n306_o;
  wire n308_o;
  wire [31:0] n310_o;
  wire [31:0] n311_o;
  wire n312_o;
  wire n313_o;
  wire n314_o;
  wire n317_o;
  wire n319_o;
  wire [15:0] n320_o;
  reg n322_o;
  wire n326_o;
  wire [31:0] n327_o;
  wire n329_o;
  wire n330_o;
  wire [31:0] n331_o;
  wire n333_o;
  wire n334_o;
  wire [31:0] n336_o;
  wire [31:0] n337_o;
  wire n339_o;
  wire [31:0] n341_o;
  wire [31:0] n342_o;
  wire n344_o;
  wire [31:0] n345_o;
  wire n347_o;
  wire [31:0] n348_o;
  wire n350_o;
  wire [31:0] n351_o;
  wire n353_o;
  wire [31:0] n355_o;
  wire [31:0] n357_o;
  wire [31:0] n359_o;
  wire [31:0] n361_o;
  wire [31:0] n362_o;
  wire [31:0] n363_o;
  wire [31:0] n364_o;
  wire n366_o;
  wire n368_o;
  wire [31:0] n369_o;
  wire [31:0] n370_o;
  wire [19:0] n371_o;
  wire n374_o;
  wire [31:0] n375_o;
  wire [31:0] n376_o;
  wire [19:0] n377_o;
  wire n380_o;
  wire [3:0] n381_o;
  reg [19:0] n383_o;
  reg n389_o;
  reg [31:0] n391_o;
  wire [31:0] n393_o;
  wire n395_o;
  wire [31:0] n397_o;
  wire n399_o;
  wire [31:0] n401_o;
  wire n403_o;
  wire [31:0] n405_o;
  wire n407_o;
  wire [3:0] n408_o;
  reg [31:0] n409_o;
  reg [31:0] n410_o;
  reg [31:0] n411_o;
  reg [31:0] n412_o;
  wire n414_o;
  wire [31:0] n415_o;
  wire n417_o;
  wire n419_o;
  wire [31:0] n420_o;
  wire [31:0] n421_o;
  wire [19:0] n422_o;
  wire n425_o;
  wire [31:0] n426_o;
  wire [31:0] n427_o;
  wire [19:0] n428_o;
  wire n431_o;
  wire [3:0] n432_o;
  reg [19:0] n434_o;
  reg n440_o;
  reg [31:0] n442_o;
  wire n444_o;
  wire [31:0] n445_o;
  wire n447_o;
  wire n449_o;
  wire [31:0] n450_o;
  wire [31:0] n451_o;
  wire [19:0] n452_o;
  wire n455_o;
  wire [31:0] n456_o;
  wire [31:0] n457_o;
  wire [19:0] n458_o;
  wire n461_o;
  wire [3:0] n462_o;
  reg [19:0] n464_o;
  reg n470_o;
  reg [31:0] n472_o;
  wire n474_o;
  wire n476_o;
  wire n478_o;
  wire n480_o;
  wire [3:0] n481_o;
  reg [31:0] n482_o;
  reg [31:0] n483_o;
  reg [31:0] n484_o;
  reg [31:0] n485_o;
  wire n487_o;
  wire [31:0] n488_o;
  wire n490_o;
  wire n492_o;
  wire [31:0] n493_o;
  wire [31:0] n494_o;
  wire [19:0] n495_o;
  wire n498_o;
  wire [31:0] n499_o;
  wire [31:0] n500_o;
  wire [19:0] n501_o;
  wire n504_o;
  wire [3:0] n505_o;
  reg [19:0] n507_o;
  reg n513_o;
  reg [31:0] n515_o;
  wire n517_o;
  wire n519_o;
  wire n521_o;
  wire n523_o;
  wire [3:0] n524_o;
  reg [31:0] n525_o;
  reg [31:0] n526_o;
  reg [31:0] n527_o;
  reg [31:0] n528_o;
  wire n530_o;
  wire [31:0] n531_o;
  wire n533_o;
  wire n535_o;
  wire [31:0] n536_o;
  wire [31:0] n537_o;
  wire [19:0] n538_o;
  wire n541_o;
  wire [31:0] n542_o;
  wire [31:0] n543_o;
  wire [19:0] n544_o;
  wire n547_o;
  wire [3:0] n548_o;
  reg [19:0] n550_o;
  reg n556_o;
  reg [31:0] n558_o;
  wire [31:0] n559_o;
  wire [29:0] n560_o;
  wire [31:0] n561_o;
  wire n563_o;
  wire [31:0] n564_o;
  wire [29:0] n565_o;
  wire [31:0] n566_o;
  wire n568_o;
  wire [31:0] n569_o;
  wire [29:0] n570_o;
  wire [31:0] n571_o;
  wire n573_o;
  wire [31:0] n574_o;
  wire [29:0] n575_o;
  wire [31:0] n576_o;
  wire n578_o;
  wire [3:0] n579_o;
  reg [31:0] n580_o;
  reg [31:0] n581_o;
  reg [31:0] n582_o;
  reg [31:0] n583_o;
  wire n585_o;
  wire [31:0] n586_o;
  wire n588_o;
  wire n590_o;
  wire [31:0] n591_o;
  wire [31:0] n592_o;
  wire [19:0] n593_o;
  wire n596_o;
  wire [31:0] n597_o;
  wire [31:0] n598_o;
  wire [19:0] n599_o;
  wire n602_o;
  wire [3:0] n603_o;
  reg [19:0] n605_o;
  reg n611_o;
  reg [31:0] n613_o;
  wire [31:0] n614_o;
  wire [29:0] n615_o;
  wire [31:0] n616_o;
  wire n618_o;
  wire [31:0] n619_o;
  wire [29:0] n620_o;
  wire [31:0] n621_o;
  wire n623_o;
  wire [31:0] n624_o;
  wire [29:0] n625_o;
  wire [31:0] n626_o;
  wire n628_o;
  wire [31:0] n629_o;
  wire [29:0] n630_o;
  wire [31:0] n631_o;
  wire n633_o;
  wire [3:0] n634_o;
  reg [31:0] n635_o;
  reg [31:0] n636_o;
  reg [31:0] n637_o;
  reg [31:0] n638_o;
  wire n640_o;
  wire [31:0] n641_o;
  wire n643_o;
  wire n645_o;
  wire [31:0] n646_o;
  wire [31:0] n647_o;
  wire [19:0] n648_o;
  wire n651_o;
  wire [31:0] n652_o;
  wire [31:0] n653_o;
  wire [19:0] n654_o;
  wire n657_o;
  wire [3:0] n658_o;
  reg [19:0] n660_o;
  reg n666_o;
  reg [31:0] n668_o;
  wire [31:0] n669_o;
  wire [29:0] n670_o;
  wire [31:0] n671_o;
  wire n673_o;
  wire [31:0] n674_o;
  wire [29:0] n675_o;
  wire [31:0] n676_o;
  wire n678_o;
  wire [31:0] n679_o;
  wire [29:0] n680_o;
  wire [31:0] n681_o;
  wire n683_o;
  wire [31:0] n684_o;
  wire [29:0] n685_o;
  wire [31:0] n686_o;
  wire n688_o;
  wire [3:0] n689_o;
  reg [31:0] n690_o;
  reg [31:0] n691_o;
  reg [31:0] n692_o;
  reg [31:0] n693_o;
  wire n695_o;
  wire [31:0] n696_o;
  wire n698_o;
  wire n700_o;
  wire [31:0] n701_o;
  wire [31:0] n702_o;
  wire [19:0] n703_o;
  wire n706_o;
  wire [31:0] n707_o;
  wire [31:0] n708_o;
  wire [19:0] n709_o;
  wire n712_o;
  wire [3:0] n713_o;
  reg [19:0] n715_o;
  reg n721_o;
  reg [31:0] n723_o;
  wire [31:0] n724_o;
  wire [29:0] n725_o;
  wire [31:0] n726_o;
  wire n728_o;
  wire [31:0] n729_o;
  wire [29:0] n730_o;
  wire [31:0] n731_o;
  wire n733_o;
  wire [31:0] n734_o;
  wire [29:0] n735_o;
  wire [31:0] n736_o;
  wire n738_o;
  wire [31:0] n739_o;
  wire [29:0] n740_o;
  wire [31:0] n741_o;
  wire n743_o;
  wire [3:0] n744_o;
  reg [31:0] n745_o;
  reg [31:0] n746_o;
  reg [31:0] n747_o;
  reg [31:0] n748_o;
  wire n750_o;
  wire [31:0] n751_o;
  wire n753_o;
  wire n755_o;
  wire [31:0] n756_o;
  wire [31:0] n757_o;
  wire [19:0] n758_o;
  wire n761_o;
  wire [31:0] n762_o;
  wire [31:0] n763_o;
  wire [19:0] n764_o;
  wire n767_o;
  wire [3:0] n768_o;
  reg [19:0] n770_o;
  reg n776_o;
  reg [31:0] n778_o;
  wire [31:0] n779_o;
  wire [29:0] n780_o;
  wire [31:0] n781_o;
  wire n783_o;
  wire [31:0] n784_o;
  wire [29:0] n785_o;
  wire [31:0] n786_o;
  wire n788_o;
  wire [31:0] n789_o;
  wire [29:0] n790_o;
  wire [31:0] n791_o;
  wire n793_o;
  wire [31:0] n794_o;
  wire [29:0] n795_o;
  wire [31:0] n796_o;
  wire n798_o;
  wire [3:0] n799_o;
  reg [31:0] n800_o;
  reg [31:0] n801_o;
  reg [31:0] n802_o;
  reg [31:0] n803_o;
  wire n805_o;
  wire [31:0] n806_o;
  wire n808_o;
  wire n810_o;
  wire [31:0] n811_o;
  wire [31:0] n812_o;
  wire [19:0] n813_o;
  wire n816_o;
  wire [31:0] n817_o;
  wire [31:0] n818_o;
  wire [19:0] n819_o;
  wire n822_o;
  wire [3:0] n823_o;
  reg [19:0] n825_o;
  reg n831_o;
  reg [31:0] n833_o;
  wire [31:0] n834_o;
  wire [29:0] n835_o;
  wire [31:0] n836_o;
  wire n838_o;
  wire [31:0] n839_o;
  wire [29:0] n840_o;
  wire [31:0] n841_o;
  wire n843_o;
  wire [31:0] n844_o;
  wire [29:0] n845_o;
  wire [31:0] n846_o;
  wire n848_o;
  wire [31:0] n849_o;
  wire [29:0] n850_o;
  wire [31:0] n851_o;
  wire n853_o;
  wire [3:0] n854_o;
  reg [31:0] n855_o;
  reg [31:0] n856_o;
  reg [31:0] n857_o;
  reg [31:0] n858_o;
  wire n860_o;
  wire [31:0] n861_o;
  wire n863_o;
  wire n865_o;
  wire [31:0] n866_o;
  wire [31:0] n867_o;
  wire [19:0] n868_o;
  wire n871_o;
  wire [31:0] n872_o;
  wire [31:0] n873_o;
  wire [19:0] n874_o;
  wire n877_o;
  wire [3:0] n878_o;
  reg [19:0] n880_o;
  reg n886_o;
  reg [31:0] n888_o;
  wire [31:0] n889_o;
  wire [29:0] n890_o;
  wire [31:0] n891_o;
  wire n893_o;
  wire [31:0] n894_o;
  wire [29:0] n895_o;
  wire [31:0] n896_o;
  wire n898_o;
  wire [31:0] n899_o;
  wire [29:0] n900_o;
  wire [31:0] n901_o;
  wire n903_o;
  wire [31:0] n904_o;
  wire [29:0] n905_o;
  wire [31:0] n906_o;
  wire n908_o;
  wire [3:0] n909_o;
  reg [31:0] n910_o;
  reg [31:0] n911_o;
  reg [31:0] n912_o;
  reg [31:0] n913_o;
  wire n915_o;
  wire [31:0] n916_o;
  wire n918_o;
  wire n920_o;
  wire [31:0] n921_o;
  wire [31:0] n922_o;
  wire [19:0] n923_o;
  wire n926_o;
  wire [31:0] n927_o;
  wire [31:0] n928_o;
  wire [19:0] n929_o;
  wire n932_o;
  wire [3:0] n933_o;
  reg [19:0] n935_o;
  reg n941_o;
  reg [31:0] n943_o;
  wire [31:0] n944_o;
  wire [29:0] n945_o;
  wire [31:0] n946_o;
  wire n948_o;
  wire [31:0] n949_o;
  wire [29:0] n950_o;
  wire [31:0] n951_o;
  wire n953_o;
  wire [31:0] n954_o;
  wire [29:0] n955_o;
  wire [31:0] n956_o;
  wire n958_o;
  wire [31:0] n959_o;
  wire [29:0] n960_o;
  wire [31:0] n961_o;
  wire n963_o;
  wire [3:0] n964_o;
  reg [31:0] n965_o;
  reg [31:0] n966_o;
  reg [31:0] n967_o;
  reg [31:0] n968_o;
  wire n970_o;
  wire [31:0] n972_o;
  wire n974_o;
  wire [31:0] n976_o;
  wire [28:0] n977_o;
  wire [31:0] n978_o;
  wire [31:0] n979_o;
  wire n981_o;
  wire [28:0] n982_o;
  wire [31:0] n983_o;
  wire [31:0] n985_o;
  wire n987_o;
  wire [28:0] n988_o;
  wire [31:0] n989_o;
  wire [31:0] n991_o;
  wire n993_o;
  wire n996_o;
  wire n998_o;
  wire [3:0] n999_o;
  reg n1000_o;
  reg [31:0] n1001_o;
  wire n1003_o;
  wire n1005_o;
  wire n1007_o;
  wire n1009_o;
  wire [3:0] n1010_o;
  reg [31:0] n1011_o;
  reg [31:0] n1012_o;
  reg [31:0] n1013_o;
  reg [31:0] n1014_o;
  wire n1016_o;
  wire n1018_o;
  wire n1020_o;
  wire n1021_o;
  wire n1023_o;
  wire n1024_o;
  wire [13:0] n1025_o;
  reg [19:0] n1027_o;
  reg n1030_o;
  reg [31:0] n1032_o;
  reg [31:0] n1034_o;
  reg [31:0] n1036_o;
  reg [31:0] n1038_o;
  reg n1040_o;
  reg [31:0] n1045_o;
  wire [31:0] n1046_o;
  wire n1048_o;
  wire [31:0] n1049_o;
  wire n1051_o;
  wire [31:0] n1052_o;
  wire n1054_o;
  wire [19:0] n1055_o;
  wire [31:0] n1056_o;
  wire [31:0] n1057_o;
  wire [19:0] n1058_o;
  wire [31:0] n1059_o;
  wire [31:0] n1060_o;
  wire n1062_o;
  wire [19:0] n1063_o;
  wire [31:0] n1064_o;
  wire [31:0] n1065_o;
  wire [19:0] n1066_o;
  wire [31:0] n1067_o;
  wire [31:0] n1068_o;
  wire n1070_o;
  wire [3:0] n1071_o;
  reg [31:0] n1073_o;
  wire n1074_o;
  wire [31:0] n1075_o;
  wire [31:0] n1077_o;
  wire [19:0] n1078_o;
  wire [19:0] n1079_o;
  wire [31:0] n1080_o;
  wire n1083_o;
  wire [19:0] n1085_o;
  wire [31:0] n1086_o;
  wire n1088_o;
  wire n1090_o;
  wire [31:0] n1091_o;
  wire [31:0] n1092_o;
  wire [31:0] n1093_o;
  wire [31:0] n1094_o;
  wire n1095_o;
  wire [31:0] n1097_o;
  wire [31:0] n1098_o;
  wire n1100_o;
  wire [1:0] n1101_o;
  reg [19:0] n1103_o;
  reg [31:0] n1105_o;
  reg n1107_o;
  reg n1110_o;
  reg [31:0] n1112_o;
  reg [31:0] n1114_o;
  reg [31:0] n1116_o;
  reg [31:0] n1118_o;
  reg n1120_o;
  reg [31:0] n1126_o;
  reg [31:0] n1128_o;
  wire n1130_o;
  wire [1:0] n1131_o;
  reg [19:0] n1133_o;
  reg [31:0] n1135_o;
  reg n1138_o;
  reg n1142_o;
  reg [31:0] n1145_o;
  reg [31:0] n1147_o;
  reg [31:0] n1149_o;
  reg [31:0] n1151_o;
  reg n1153_o;
  reg [31:0] n1169_o;
  reg n1173_o;
  reg [31:0] n1179_o;
  reg [31:0] n1181_o;
  reg [31:0] n1255_q;
  reg [31:0] n1256_q;
  reg [31:0] n1257_q;
  reg [31:0] n1258_q;
  reg n1259_q;
  reg [31:0] n1267_q;
  reg n1268_q;
  wire n1271_o;
  wire [31:0] n1272_o;
  reg [31:0] n1273_q;
  reg [31:0] n1274_q;
  reg [19:0] n1276_q;
  reg [31:0] n1277_q;
  reg n1278_q;
  reg n1279_q;
  assign addr = n1276_q;
  assign datao = n1277_q;
  assign rd = n1278_q;
  assign wr = n1279_q;
  /* b22.vhd:21:10  */
  always @*
    n92_reg0 = n1255_q; // (isignal)
  initial
    n92_reg0 = 32'b10000000000000000000000000000000;
  /* b22.vhd:22:10  */
  always @*
    n92_reg1 = n1256_q; // (isignal)
  initial
    n92_reg1 = 32'b10000000000000000000000000000000;
  /* b22.vhd:23:10  */
  always @*
    n92_reg2 = n1257_q; // (isignal)
  initial
    n92_reg2 = 32'b10000000000000000000000000000000;
  /* b22.vhd:24:10  */
  always @*
    n92_reg3 = n1258_q; // (isignal)
  initial
    n92_reg3 = 32'b10000000000000000000000000000000;
  /* b22.vhd:26:10  */
  always @*
    n92_b = n1259_q; // (isignal)
  initial
    n92_b = 1'b0;
  /* b22.vhd:37:10  */
  always @*
    n92_ir = n1267_q; // (isignal)
  initial
    n92_ir = 32'b10000000000000000000000000000000;
  /* b22.vhd:39:10  */
  always @*
    n92_state = n1268_q; // (isignal)
  initial
    n92_state = 1'b1;
  /* b22.vhd:41:14  */
  always @*
    n92_t = n1273_q; // (isignal)
  initial
    n92_t = 32'b10000000000000000000000000000000;
  /* b22.vhd:42:10  */
  always @*
    n92_d = n1274_q; // (isignal)
  initial
    n92_d = 32'b10000000000000000000000000000000;
  assign n115_o = n92_reg3[19:0];
  /* b22.vhd:79:7  */
  assign n118_o = n92_state == 1'b0;
  /* b22.vhd:87:14  */
  assign n120_o = $signed(n92_ir) < $signed(32'b00000000000000000000000000000000);
  /* b22.vhd:88:17  */
  assign n121_o = -n92_ir;
  /* b22.vhd:87:9  */
  assign n122_o = n120_o ? n121_o : n92_ir;
  /* b22.vhd:90:19  */
  assign n124_o = n122_o / 32'b00001000000000000000000000000000; // sdiv
  assign n125_o = n124_o[1:0];
  /* b22.vhd:92:19  */
  assign n128_o = n122_o / 32'b00000001000000000000000000000000; // sdiv
  assign n129_o = n128_o[2:0];
  /* b22.vhd:94:19  */
  assign n132_o = n122_o / 32'b00000000000010000000000000000000; // sdiv
  assign n133_o = n132_o[3:0];
  /* b22.vhd:96:19  */
  assign n136_o = n122_o / 32'b00000000100000000000000000000000; // sdiv
  assign n137_o = n136_o[0];
  assign n139_o = n122_o[19:0];
  assign n141_o = n92_reg3[28:0];
  /* b22.vhd:99:24  */
  assign n142_o = {3'b0, n141_o};  //  uext
  /* b22.vhd:99:34  */
  assign n144_o = n142_o + 32'b00000000000000000000000000001000;
  /* b22.vhd:100:17  */
  assign n146_o = n122_o / 32'b00100000000000000000000000000000; // sdiv
  assign n147_o = n146_o[1:0];
  /* b22.vhd:102:9  */
  assign n150_o = n147_o == 2'b00;
  /* b22.vhd:103:9  */
  assign n152_o = n147_o == 2'b01;
  /* b22.vhd:104:9  */
  assign n154_o = n147_o == 2'b10;
  /* b22.vhd:105:9  */
  assign n156_o = n147_o == 2'b11;
  assign n157_o = {n156_o, n154_o, n152_o, n150_o};
  /* b22.vhd:101:9  */
  always @*
    case (n157_o)
      4'b1000: n159_o = n144_o;
      4'b0100: n159_o = n92_reg2;
      4'b0010: n159_o = n92_reg1;
      4'b0001: n159_o = n92_reg0;
      default: n159_o = 32'bX;
    endcase
  /* b22.vhd:110:21  */
  assign n160_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:110:11  */
  assign n162_o = n125_o == 2'b00;
  /* b22.vhd:111:11  */
  assign n164_o = n125_o == 2'b01;
  /* b22.vhd:114:35  */
  assign n165_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:114:35  */
  assign n166_o = n165_o + n92_reg1;
  assign n167_o = n166_o[19:0];
  /* b22.vhd:114:11  */
  assign n170_o = n125_o == 2'b10;
  /* b22.vhd:117:35  */
  assign n171_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:117:35  */
  assign n172_o = n171_o + n92_reg2;
  assign n173_o = n172_o[19:0];
  /* b22.vhd:117:11  */
  assign n176_o = n125_o == 2'b11;
  assign n177_o = {n176_o, n170_o, n164_o, n162_o};
  /* b22.vhd:109:11  */
  always @*
    case (n177_o)
      4'b1000: n179_o = n173_o;
      4'b0100: n179_o = n167_o;
      4'b0010: n179_o = n139_o;
      4'b0001: n179_o = n1276_q;
      default: n179_o = 20'bX;
    endcase
  /* b22.vhd:109:11  */
  always @*
    case (n177_o)
      4'b1000: n185_o = 1'b1;
      4'b0100: n185_o = 1'b1;
      4'b0010: n185_o = 1'b1;
      4'b0001: n185_o = 1'b0;
      default: n185_o = 1'bX;
    endcase
  /* b22.vhd:109:11  */
  always @*
    case (n177_o)
      4'b1000: n187_o = datai;
      4'b0100: n187_o = datai;
      4'b0010: n187_o = datai;
      4'b0001: n187_o = n160_o;
      default: n187_o = 32'bX;
    endcase
  /* b22.vhd:122:26  */
  assign n188_o = $signed(n159_o) < $signed(n187_o);
  /* b22.vhd:122:21  */
  assign n191_o = n188_o ? 1'b1 : 1'b0;
  /* b22.vhd:122:11  */
  assign n193_o = n133_o == 4'b0000;
  /* b22.vhd:127:30  */
  assign n194_o = $signed(n159_o) < $signed(n187_o);
  /* b22.vhd:127:24  */
  assign n195_o = ~n194_o;
  /* b22.vhd:127:21  */
  assign n198_o = n195_o ? 1'b1 : 1'b0;
  /* b22.vhd:127:11  */
  assign n200_o = n133_o == 4'b0001;
  /* b22.vhd:132:26  */
  assign n201_o = n159_o == n187_o;
  /* b22.vhd:132:21  */
  assign n204_o = n201_o ? 1'b1 : 1'b0;
  /* b22.vhd:132:11  */
  assign n206_o = n133_o == 4'b0010;
  /* b22.vhd:137:30  */
  assign n207_o = n159_o == n187_o;
  /* b22.vhd:137:24  */
  assign n208_o = ~n207_o;
  /* b22.vhd:137:21  */
  assign n211_o = n208_o ? 1'b1 : 1'b0;
  /* b22.vhd:137:11  */
  assign n213_o = n133_o == 4'b0011;
  /* b22.vhd:142:30  */
  assign n214_o = $signed(n159_o) > $signed(n187_o);
  /* b22.vhd:142:24  */
  assign n215_o = ~n214_o;
  /* b22.vhd:142:21  */
  assign n218_o = n215_o ? 1'b1 : 1'b0;
  /* b22.vhd:142:11  */
  assign n220_o = n133_o == 4'b0100;
  /* b22.vhd:147:26  */
  assign n221_o = $signed(n159_o) > $signed(n187_o);
  /* b22.vhd:147:21  */
  assign n224_o = n221_o ? 1'b1 : 1'b0;
  /* b22.vhd:147:11  */
  assign n226_o = n133_o == 4'b0101;
  /* b22.vhd:152:26  */
  assign n228_o = $signed(n159_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:153:27  */
  assign n230_o = n159_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:152:21  */
  assign n231_o = n228_o ? n230_o : n159_o;
  /* b22.vhd:155:24  */
  assign n232_o = $signed(n231_o) < $signed(n187_o);
  /* b22.vhd:155:19  */
  assign n235_o = n232_o ? 1'b1 : 1'b0;
  /* b22.vhd:152:11  */
  assign n237_o = n133_o == 4'b0110;
  /* b22.vhd:160:26  */
  assign n239_o = $signed(n159_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:161:27  */
  assign n241_o = n159_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:160:21  */
  assign n242_o = n239_o ? n241_o : n159_o;
  /* b22.vhd:163:28  */
  assign n243_o = $signed(n242_o) < $signed(n187_o);
  /* b22.vhd:163:22  */
  assign n244_o = ~n243_o;
  /* b22.vhd:163:19  */
  assign n247_o = n244_o ? 1'b1 : 1'b0;
  /* b22.vhd:160:11  */
  assign n249_o = n133_o == 4'b0111;
  /* b22.vhd:168:27  */
  assign n250_o = $signed(n159_o) < $signed(n187_o);
  /* b22.vhd:168:32  */
  assign n251_o = n250_o | n92_b;
  /* b22.vhd:168:21  */
  assign n254_o = n251_o ? 1'b1 : 1'b0;
  /* b22.vhd:168:11  */
  assign n256_o = n133_o == 4'b1000;
  /* b22.vhd:173:30  */
  assign n257_o = $signed(n159_o) < $signed(n187_o);
  /* b22.vhd:173:24  */
  assign n258_o = ~n257_o;
  /* b22.vhd:173:35  */
  assign n259_o = n258_o | n92_b;
  /* b22.vhd:173:21  */
  assign n262_o = n259_o ? 1'b1 : 1'b0;
  /* b22.vhd:173:11  */
  assign n264_o = n133_o == 4'b1001;
  /* b22.vhd:178:28  */
  assign n265_o = n159_o == n187_o;
  /* b22.vhd:178:33  */
  assign n266_o = n265_o | n92_b;
  /* b22.vhd:178:22  */
  assign n269_o = n266_o ? 1'b1 : 1'b0;
  /* b22.vhd:178:11  */
  assign n271_o = n133_o == 4'b1010;
  /* b22.vhd:183:31  */
  assign n272_o = n159_o == n187_o;
  /* b22.vhd:183:25  */
  assign n273_o = ~n272_o;
  /* b22.vhd:183:36  */
  assign n274_o = n273_o | n92_b;
  /* b22.vhd:183:22  */
  assign n277_o = n274_o ? 1'b1 : 1'b0;
  /* b22.vhd:183:11  */
  assign n279_o = n133_o == 4'b1011;
  /* b22.vhd:188:31  */
  assign n280_o = $signed(n159_o) > $signed(n187_o);
  /* b22.vhd:188:25  */
  assign n281_o = ~n280_o;
  /* b22.vhd:188:36  */
  assign n282_o = n281_o | n92_b;
  /* b22.vhd:188:22  */
  assign n285_o = n282_o ? 1'b1 : 1'b0;
  /* b22.vhd:188:11  */
  assign n287_o = n133_o == 4'b1100;
  /* b22.vhd:193:28  */
  assign n288_o = $signed(n159_o) > $signed(n187_o);
  /* b22.vhd:193:33  */
  assign n289_o = n288_o | n92_b;
  /* b22.vhd:193:22  */
  assign n292_o = n289_o ? 1'b1 : 1'b0;
  /* b22.vhd:193:11  */
  assign n294_o = n133_o == 4'b1101;
  /* b22.vhd:198:27  */
  assign n296_o = $signed(n159_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:199:27  */
  assign n298_o = n159_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:198:22  */
  assign n299_o = n296_o ? n298_o : n159_o;
  /* b22.vhd:201:26  */
  assign n300_o = $signed(n299_o) < $signed(n187_o);
  /* b22.vhd:201:31  */
  assign n301_o = n300_o | n92_b;
  /* b22.vhd:201:20  */
  assign n304_o = n301_o ? 1'b1 : 1'b0;
  /* b22.vhd:198:11  */
  assign n306_o = n133_o == 4'b1110;
  /* b22.vhd:206:27  */
  assign n308_o = $signed(n159_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:207:27  */
  assign n310_o = n159_o - 32'b01000000000000000000000000000000;
  /* b22.vhd:206:22  */
  assign n311_o = n308_o ? n310_o : n159_o;
  /* b22.vhd:209:29  */
  assign n312_o = $signed(n311_o) < $signed(n187_o);
  /* b22.vhd:209:23  */
  assign n313_o = ~n312_o;
  /* b22.vhd:209:34  */
  assign n314_o = n313_o | n92_b;
  /* b22.vhd:209:20  */
  assign n317_o = n314_o ? 1'b1 : 1'b0;
  /* b22.vhd:206:11  */
  assign n319_o = n133_o == 4'b1111;
  assign n320_o = {n319_o, n306_o, n294_o, n287_o, n279_o, n271_o, n264_o, n256_o, n249_o, n237_o, n226_o, n220_o, n213_o, n206_o, n200_o, n193_o};
  /* b22.vhd:121:11  */
  always @*
    case (n320_o)
      16'b1000000000000000: n322_o = n317_o;
      16'b0100000000000000: n322_o = n304_o;
      16'b0010000000000000: n322_o = n292_o;
      16'b0001000000000000: n322_o = n285_o;
      16'b0000100000000000: n322_o = n277_o;
      16'b0000010000000000: n322_o = n269_o;
      16'b0000001000000000: n322_o = n262_o;
      16'b0000000100000000: n322_o = n254_o;
      16'b0000000010000000: n322_o = n247_o;
      16'b0000000001000000: n322_o = n235_o;
      16'b0000000000100000: n322_o = n224_o;
      16'b0000000000010000: n322_o = n218_o;
      16'b0000000000001000: n322_o = n211_o;
      16'b0000000000000100: n322_o = n204_o;
      16'b0000000000000010: n322_o = n198_o;
      16'b0000000000000001: n322_o = n191_o;
      default: n322_o = 1'bX;
    endcase
  /* b22.vhd:108:9  */
  assign n326_o = n137_o == 1'b1;
  /* b22.vhd:216:23  */
  assign n327_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:216:23  */
  assign n329_o = n327_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:216:16  */
  assign n330_o = ~n329_o;
  /* b22.vhd:217:23  */
  assign n331_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:217:23  */
  assign n333_o = n331_o == 32'b00000000000000000000000000000101;
  /* b22.vhd:218:22  */
  assign n334_o = ~n92_b;
  /* b22.vhd:218:19  */
  assign n336_o = n334_o ? 32'b00000000000000000000000000000011 : n92_d;
  /* b22.vhd:221:26  */
  assign n337_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:221:26  */
  assign n339_o = n337_o == 32'b00000000000000000000000000000100;
  /* b22.vhd:222:19  */
  assign n341_o = n92_b ? 32'b00000000000000000000000000000011 : n92_d;
  /* b22.vhd:225:26  */
  assign n342_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:225:26  */
  assign n344_o = n342_o == 32'b00000000000000000000000000000011;
  /* b22.vhd:227:26  */
  assign n345_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:227:26  */
  assign n347_o = n345_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:228:26  */
  assign n348_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:228:26  */
  assign n350_o = n348_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:229:26  */
  assign n351_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:229:26  */
  assign n353_o = n351_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:229:17  */
  assign n355_o = n353_o ? 32'b00000000000000000000000000000000 : n92_d;
  /* b22.vhd:228:17  */
  assign n357_o = n350_o ? 32'b00000000000000000000000000000001 : n355_o;
  /* b22.vhd:227:17  */
  assign n359_o = n347_o ? 32'b00000000000000000000000000000010 : n357_o;
  /* b22.vhd:225:17  */
  assign n361_o = n344_o ? 32'b00000000000000000000000000000011 : n359_o;
  /* b22.vhd:221:17  */
  assign n362_o = n339_o ? n341_o : n361_o;
  /* b22.vhd:217:17  */
  assign n363_o = n333_o ? n336_o : n362_o;
  /* b22.vhd:234:25  */
  assign n364_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:234:15  */
  assign n366_o = n125_o == 2'b00;
  /* b22.vhd:235:15  */
  assign n368_o = n125_o == 2'b01;
  /* b22.vhd:238:39  */
  assign n369_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:238:39  */
  assign n370_o = n369_o + n92_reg1;
  assign n371_o = n370_o[19:0];
  /* b22.vhd:238:15  */
  assign n374_o = n125_o == 2'b10;
  /* b22.vhd:241:39  */
  assign n375_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:241:39  */
  assign n376_o = n375_o + n92_reg2;
  assign n377_o = n376_o[19:0];
  /* b22.vhd:241:15  */
  assign n380_o = n125_o == 2'b11;
  assign n381_o = {n380_o, n374_o, n368_o, n366_o};
  /* b22.vhd:233:15  */
  always @*
    case (n381_o)
      4'b1000: n383_o = n377_o;
      4'b0100: n383_o = n371_o;
      4'b0010: n383_o = n139_o;
      4'b0001: n383_o = n1276_q;
      default: n383_o = 20'bX;
    endcase
  /* b22.vhd:233:15  */
  always @*
    case (n381_o)
      4'b1000: n389_o = 1'b1;
      4'b0100: n389_o = 1'b1;
      4'b0010: n389_o = 1'b1;
      4'b0001: n389_o = 1'b0;
      default: n389_o = 1'bX;
    endcase
  /* b22.vhd:233:15  */
  always @*
    case (n381_o)
      4'b1000: n391_o = datai;
      4'b0100: n391_o = datai;
      4'b0010: n391_o = datai;
      4'b0001: n391_o = n364_o;
      default: n391_o = 32'bX;
    endcase
  /* b22.vhd:247:35  */
  assign n393_o = 32'b00000000000000000000000000000000 - n391_o;
  /* b22.vhd:247:15  */
  assign n395_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:248:35  */
  assign n397_o = 32'b00000000000000000000000000000000 - n391_o;
  /* b22.vhd:248:15  */
  assign n399_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:249:35  */
  assign n401_o = 32'b00000000000000000000000000000000 - n391_o;
  /* b22.vhd:249:15  */
  assign n403_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:250:35  */
  assign n405_o = 32'b00000000000000000000000000000000 - n391_o;
  /* b22.vhd:250:15  */
  assign n407_o = n363_o == 32'b00000000000000000000000000000011;
  assign n408_o = {n407_o, n403_o, n399_o, n395_o};
  /* b22.vhd:246:15  */
  always @*
    case (n408_o)
      4'b1000: n409_o = n92_reg0;
      4'b0100: n409_o = n92_reg0;
      4'b0010: n409_o = n92_reg0;
      4'b0001: n409_o = n393_o;
      default: n409_o = n92_reg0;
    endcase
  /* b22.vhd:246:15  */
  always @*
    case (n408_o)
      4'b1000: n410_o = n92_reg1;
      4'b0100: n410_o = n92_reg1;
      4'b0010: n410_o = n397_o;
      4'b0001: n410_o = n92_reg1;
      default: n410_o = n92_reg1;
    endcase
  /* b22.vhd:246:15  */
  always @*
    case (n408_o)
      4'b1000: n411_o = n92_reg2;
      4'b0100: n411_o = n401_o;
      4'b0010: n411_o = n92_reg2;
      4'b0001: n411_o = n92_reg2;
      default: n411_o = n92_reg2;
    endcase
  /* b22.vhd:246:15  */
  always @*
    case (n408_o)
      4'b1000: n412_o = n405_o;
      4'b0100: n412_o = n144_o;
      4'b0010: n412_o = n144_o;
      4'b0001: n412_o = n144_o;
      default: n412_o = n144_o;
    endcase
  /* b22.vhd:232:13  */
  assign n414_o = n133_o == 4'b0000;
  /* b22.vhd:255:25  */
  assign n415_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:255:15  */
  assign n417_o = n125_o == 2'b00;
  /* b22.vhd:256:15  */
  assign n419_o = n125_o == 2'b01;
  /* b22.vhd:259:39  */
  assign n420_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:259:39  */
  assign n421_o = n420_o + n92_reg1;
  assign n422_o = n421_o[19:0];
  /* b22.vhd:259:15  */
  assign n425_o = n125_o == 2'b10;
  /* b22.vhd:262:39  */
  assign n426_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:262:39  */
  assign n427_o = n426_o + n92_reg2;
  assign n428_o = n427_o[19:0];
  /* b22.vhd:262:15  */
  assign n431_o = n125_o == 2'b11;
  assign n432_o = {n431_o, n425_o, n419_o, n417_o};
  /* b22.vhd:254:15  */
  always @*
    case (n432_o)
      4'b1000: n434_o = n428_o;
      4'b0100: n434_o = n422_o;
      4'b0010: n434_o = n139_o;
      4'b0001: n434_o = n1276_q;
      default: n434_o = 20'bX;
    endcase
  /* b22.vhd:254:15  */
  always @*
    case (n432_o)
      4'b1000: n440_o = 1'b1;
      4'b0100: n440_o = 1'b1;
      4'b0010: n440_o = 1'b1;
      4'b0001: n440_o = 1'b0;
      default: n440_o = 1'bX;
    endcase
  /* b22.vhd:254:15  */
  always @*
    case (n432_o)
      4'b1000: n442_o = datai;
      4'b0100: n442_o = datai;
      4'b0010: n442_o = datai;
      4'b0001: n442_o = n415_o;
      default: n442_o = 32'bX;
    endcase
  /* b22.vhd:253:13  */
  assign n444_o = n133_o == 4'b0001;
  /* b22.vhd:270:25  */
  assign n445_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:270:15  */
  assign n447_o = n125_o == 2'b00;
  /* b22.vhd:271:15  */
  assign n449_o = n125_o == 2'b01;
  /* b22.vhd:274:39  */
  assign n450_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:274:39  */
  assign n451_o = n450_o + n92_reg1;
  assign n452_o = n451_o[19:0];
  /* b22.vhd:274:15  */
  assign n455_o = n125_o == 2'b10;
  /* b22.vhd:277:39  */
  assign n456_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:277:39  */
  assign n457_o = n456_o + n92_reg2;
  assign n458_o = n457_o[19:0];
  /* b22.vhd:277:15  */
  assign n461_o = n125_o == 2'b11;
  assign n462_o = {n461_o, n455_o, n449_o, n447_o};
  /* b22.vhd:269:15  */
  always @*
    case (n462_o)
      4'b1000: n464_o = n458_o;
      4'b0100: n464_o = n452_o;
      4'b0010: n464_o = n139_o;
      4'b0001: n464_o = n1276_q;
      default: n464_o = 20'bX;
    endcase
  /* b22.vhd:269:15  */
  always @*
    case (n462_o)
      4'b1000: n470_o = 1'b1;
      4'b0100: n470_o = 1'b1;
      4'b0010: n470_o = 1'b1;
      4'b0001: n470_o = 1'b0;
      default: n470_o = 1'bX;
    endcase
  /* b22.vhd:269:15  */
  always @*
    case (n462_o)
      4'b1000: n472_o = datai;
      4'b0100: n472_o = datai;
      4'b0010: n472_o = datai;
      4'b0001: n472_o = n445_o;
      default: n472_o = 32'bX;
    endcase
  /* b22.vhd:282:15  */
  assign n474_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:283:15  */
  assign n476_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:284:15  */
  assign n478_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:285:15  */
  assign n480_o = n363_o == 32'b00000000000000000000000000000011;
  assign n481_o = {n480_o, n478_o, n476_o, n474_o};
  /* b22.vhd:281:15  */
  always @*
    case (n481_o)
      4'b1000: n482_o = n92_reg0;
      4'b0100: n482_o = n92_reg0;
      4'b0010: n482_o = n92_reg0;
      4'b0001: n482_o = n472_o;
      default: n482_o = n92_reg0;
    endcase
  /* b22.vhd:281:15  */
  always @*
    case (n481_o)
      4'b1000: n483_o = n92_reg1;
      4'b0100: n483_o = n92_reg1;
      4'b0010: n483_o = n472_o;
      4'b0001: n483_o = n92_reg1;
      default: n483_o = n92_reg1;
    endcase
  /* b22.vhd:281:15  */
  always @*
    case (n481_o)
      4'b1000: n484_o = n92_reg2;
      4'b0100: n484_o = n472_o;
      4'b0010: n484_o = n92_reg2;
      4'b0001: n484_o = n92_reg2;
      default: n484_o = n92_reg2;
    endcase
  /* b22.vhd:281:15  */
  always @*
    case (n481_o)
      4'b1000: n485_o = n472_o;
      4'b0100: n485_o = n144_o;
      4'b0010: n485_o = n144_o;
      4'b0001: n485_o = n144_o;
      default: n485_o = n144_o;
    endcase
  /* b22.vhd:268:13  */
  assign n487_o = n133_o == 4'b0010;
  /* b22.vhd:290:25  */
  assign n488_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:290:15  */
  assign n490_o = n125_o == 2'b00;
  /* b22.vhd:291:15  */
  assign n492_o = n125_o == 2'b01;
  /* b22.vhd:294:39  */
  assign n493_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:294:39  */
  assign n494_o = n493_o + n92_reg1;
  assign n495_o = n494_o[19:0];
  /* b22.vhd:294:15  */
  assign n498_o = n125_o == 2'b10;
  /* b22.vhd:297:39  */
  assign n499_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:297:39  */
  assign n500_o = n499_o + n92_reg2;
  assign n501_o = n500_o[19:0];
  /* b22.vhd:297:15  */
  assign n504_o = n125_o == 2'b11;
  assign n505_o = {n504_o, n498_o, n492_o, n490_o};
  /* b22.vhd:289:15  */
  always @*
    case (n505_o)
      4'b1000: n507_o = n501_o;
      4'b0100: n507_o = n495_o;
      4'b0010: n507_o = n139_o;
      4'b0001: n507_o = n1276_q;
      default: n507_o = 20'bX;
    endcase
  /* b22.vhd:289:15  */
  always @*
    case (n505_o)
      4'b1000: n513_o = 1'b1;
      4'b0100: n513_o = 1'b1;
      4'b0010: n513_o = 1'b1;
      4'b0001: n513_o = 1'b0;
      default: n513_o = 1'bX;
    endcase
  /* b22.vhd:289:15  */
  always @*
    case (n505_o)
      4'b1000: n515_o = datai;
      4'b0100: n515_o = datai;
      4'b0010: n515_o = datai;
      4'b0001: n515_o = n488_o;
      default: n515_o = 32'bX;
    endcase
  /* b22.vhd:302:15  */
  assign n517_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:303:15  */
  assign n519_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:304:15  */
  assign n521_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:305:15  */
  assign n523_o = n363_o == 32'b00000000000000000000000000000011;
  assign n524_o = {n523_o, n521_o, n519_o, n517_o};
  /* b22.vhd:301:15  */
  always @*
    case (n524_o)
      4'b1000: n525_o = n92_reg0;
      4'b0100: n525_o = n92_reg0;
      4'b0010: n525_o = n92_reg0;
      4'b0001: n525_o = n515_o;
      default: n525_o = n92_reg0;
    endcase
  /* b22.vhd:301:15  */
  always @*
    case (n524_o)
      4'b1000: n526_o = n92_reg1;
      4'b0100: n526_o = n92_reg1;
      4'b0010: n526_o = n515_o;
      4'b0001: n526_o = n92_reg1;
      default: n526_o = n92_reg1;
    endcase
  /* b22.vhd:301:15  */
  always @*
    case (n524_o)
      4'b1000: n527_o = n92_reg2;
      4'b0100: n527_o = n515_o;
      4'b0010: n527_o = n92_reg2;
      4'b0001: n527_o = n92_reg2;
      default: n527_o = n92_reg2;
    endcase
  /* b22.vhd:301:15  */
  always @*
    case (n524_o)
      4'b1000: n528_o = n515_o;
      4'b0100: n528_o = n144_o;
      4'b0010: n528_o = n144_o;
      4'b0001: n528_o = n144_o;
      default: n528_o = n144_o;
    endcase
  /* b22.vhd:288:13  */
  assign n530_o = n133_o == 4'b0011;
  /* b22.vhd:310:25  */
  assign n531_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:310:15  */
  assign n533_o = n125_o == 2'b00;
  /* b22.vhd:311:15  */
  assign n535_o = n125_o == 2'b01;
  /* b22.vhd:314:39  */
  assign n536_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:314:39  */
  assign n537_o = n536_o + n92_reg1;
  assign n538_o = n537_o[19:0];
  /* b22.vhd:314:15  */
  assign n541_o = n125_o == 2'b10;
  /* b22.vhd:317:39  */
  assign n542_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:317:39  */
  assign n543_o = n542_o + n92_reg2;
  assign n544_o = n543_o[19:0];
  /* b22.vhd:317:15  */
  assign n547_o = n125_o == 2'b11;
  assign n548_o = {n547_o, n541_o, n535_o, n533_o};
  /* b22.vhd:309:15  */
  always @*
    case (n548_o)
      4'b1000: n550_o = n544_o;
      4'b0100: n550_o = n538_o;
      4'b0010: n550_o = n139_o;
      4'b0001: n550_o = n1276_q;
      default: n550_o = 20'bX;
    endcase
  /* b22.vhd:309:15  */
  always @*
    case (n548_o)
      4'b1000: n556_o = 1'b1;
      4'b0100: n556_o = 1'b1;
      4'b0010: n556_o = 1'b1;
      4'b0001: n556_o = 1'b0;
      default: n556_o = 1'bX;
    endcase
  /* b22.vhd:309:15  */
  always @*
    case (n548_o)
      4'b1000: n558_o = datai;
      4'b0100: n558_o = datai;
      4'b0010: n558_o = datai;
      4'b0001: n558_o = n531_o;
      default: n558_o = 32'bX;
    endcase
  /* b22.vhd:322:36  */
  assign n559_o = n159_o + n558_o;
  assign n560_o = n559_o[29:0];
  /* b22.vhd:322:41  */
  assign n561_o = {2'b0, n560_o};  //  uext
  /* b22.vhd:322:15  */
  assign n563_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:323:36  */
  assign n564_o = n159_o + n558_o;
  assign n565_o = n564_o[29:0];
  /* b22.vhd:323:41  */
  assign n566_o = {2'b0, n565_o};  //  uext
  /* b22.vhd:323:15  */
  assign n568_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:324:36  */
  assign n569_o = n159_o + n558_o;
  assign n570_o = n569_o[29:0];
  /* b22.vhd:324:41  */
  assign n571_o = {2'b0, n570_o};  //  uext
  /* b22.vhd:324:15  */
  assign n573_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:325:36  */
  assign n574_o = n159_o + n558_o;
  assign n575_o = n574_o[29:0];
  /* b22.vhd:325:41  */
  assign n576_o = {2'b0, n575_o};  //  uext
  /* b22.vhd:325:15  */
  assign n578_o = n363_o == 32'b00000000000000000000000000000011;
  assign n579_o = {n578_o, n573_o, n568_o, n563_o};
  /* b22.vhd:321:15  */
  always @*
    case (n579_o)
      4'b1000: n580_o = n92_reg0;
      4'b0100: n580_o = n92_reg0;
      4'b0010: n580_o = n92_reg0;
      4'b0001: n580_o = n561_o;
      default: n580_o = n92_reg0;
    endcase
  /* b22.vhd:321:15  */
  always @*
    case (n579_o)
      4'b1000: n581_o = n92_reg1;
      4'b0100: n581_o = n92_reg1;
      4'b0010: n581_o = n566_o;
      4'b0001: n581_o = n92_reg1;
      default: n581_o = n92_reg1;
    endcase
  /* b22.vhd:321:15  */
  always @*
    case (n579_o)
      4'b1000: n582_o = n92_reg2;
      4'b0100: n582_o = n571_o;
      4'b0010: n582_o = n92_reg2;
      4'b0001: n582_o = n92_reg2;
      default: n582_o = n92_reg2;
    endcase
  /* b22.vhd:321:15  */
  always @*
    case (n579_o)
      4'b1000: n583_o = n576_o;
      4'b0100: n583_o = n144_o;
      4'b0010: n583_o = n144_o;
      4'b0001: n583_o = n144_o;
      default: n583_o = n144_o;
    endcase
  /* b22.vhd:308:13  */
  assign n585_o = n133_o == 4'b0100;
  /* b22.vhd:330:25  */
  assign n586_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:330:15  */
  assign n588_o = n125_o == 2'b00;
  /* b22.vhd:331:15  */
  assign n590_o = n125_o == 2'b01;
  /* b22.vhd:334:39  */
  assign n591_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:334:39  */
  assign n592_o = n591_o + n92_reg1;
  assign n593_o = n592_o[19:0];
  /* b22.vhd:334:15  */
  assign n596_o = n125_o == 2'b10;
  /* b22.vhd:337:39  */
  assign n597_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:337:39  */
  assign n598_o = n597_o + n92_reg2;
  assign n599_o = n598_o[19:0];
  /* b22.vhd:337:15  */
  assign n602_o = n125_o == 2'b11;
  assign n603_o = {n602_o, n596_o, n590_o, n588_o};
  /* b22.vhd:329:15  */
  always @*
    case (n603_o)
      4'b1000: n605_o = n599_o;
      4'b0100: n605_o = n593_o;
      4'b0010: n605_o = n139_o;
      4'b0001: n605_o = n1276_q;
      default: n605_o = 20'bX;
    endcase
  /* b22.vhd:329:15  */
  always @*
    case (n603_o)
      4'b1000: n611_o = 1'b1;
      4'b0100: n611_o = 1'b1;
      4'b0010: n611_o = 1'b1;
      4'b0001: n611_o = 1'b0;
      default: n611_o = 1'bX;
    endcase
  /* b22.vhd:329:15  */
  always @*
    case (n603_o)
      4'b1000: n613_o = datai;
      4'b0100: n613_o = datai;
      4'b0010: n613_o = datai;
      4'b0001: n613_o = n586_o;
      default: n613_o = 32'bX;
    endcase
  /* b22.vhd:342:36  */
  assign n614_o = n159_o + n613_o;
  assign n615_o = n614_o[29:0];
  /* b22.vhd:342:41  */
  assign n616_o = {2'b0, n615_o};  //  uext
  /* b22.vhd:342:15  */
  assign n618_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:343:36  */
  assign n619_o = n159_o + n613_o;
  assign n620_o = n619_o[29:0];
  /* b22.vhd:343:41  */
  assign n621_o = {2'b0, n620_o};  //  uext
  /* b22.vhd:343:15  */
  assign n623_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:344:36  */
  assign n624_o = n159_o + n613_o;
  assign n625_o = n624_o[29:0];
  /* b22.vhd:344:41  */
  assign n626_o = {2'b0, n625_o};  //  uext
  /* b22.vhd:344:15  */
  assign n628_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:345:36  */
  assign n629_o = n159_o + n613_o;
  assign n630_o = n629_o[29:0];
  /* b22.vhd:345:41  */
  assign n631_o = {2'b0, n630_o};  //  uext
  /* b22.vhd:345:15  */
  assign n633_o = n363_o == 32'b00000000000000000000000000000011;
  assign n634_o = {n633_o, n628_o, n623_o, n618_o};
  /* b22.vhd:341:15  */
  always @*
    case (n634_o)
      4'b1000: n635_o = n92_reg0;
      4'b0100: n635_o = n92_reg0;
      4'b0010: n635_o = n92_reg0;
      4'b0001: n635_o = n616_o;
      default: n635_o = n92_reg0;
    endcase
  /* b22.vhd:341:15  */
  always @*
    case (n634_o)
      4'b1000: n636_o = n92_reg1;
      4'b0100: n636_o = n92_reg1;
      4'b0010: n636_o = n621_o;
      4'b0001: n636_o = n92_reg1;
      default: n636_o = n92_reg1;
    endcase
  /* b22.vhd:341:15  */
  always @*
    case (n634_o)
      4'b1000: n637_o = n92_reg2;
      4'b0100: n637_o = n626_o;
      4'b0010: n637_o = n92_reg2;
      4'b0001: n637_o = n92_reg2;
      default: n637_o = n92_reg2;
    endcase
  /* b22.vhd:341:15  */
  always @*
    case (n634_o)
      4'b1000: n638_o = n631_o;
      4'b0100: n638_o = n144_o;
      4'b0010: n638_o = n144_o;
      4'b0001: n638_o = n144_o;
      default: n638_o = n144_o;
    endcase
  /* b22.vhd:328:13  */
  assign n640_o = n133_o == 4'b0101;
  /* b22.vhd:350:25  */
  assign n641_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:350:15  */
  assign n643_o = n125_o == 2'b00;
  /* b22.vhd:351:15  */
  assign n645_o = n125_o == 2'b01;
  /* b22.vhd:354:39  */
  assign n646_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:354:39  */
  assign n647_o = n646_o + n92_reg1;
  assign n648_o = n647_o[19:0];
  /* b22.vhd:354:15  */
  assign n651_o = n125_o == 2'b10;
  /* b22.vhd:357:39  */
  assign n652_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:357:39  */
  assign n653_o = n652_o + n92_reg2;
  assign n654_o = n653_o[19:0];
  /* b22.vhd:357:15  */
  assign n657_o = n125_o == 2'b11;
  assign n658_o = {n657_o, n651_o, n645_o, n643_o};
  /* b22.vhd:349:15  */
  always @*
    case (n658_o)
      4'b1000: n660_o = n654_o;
      4'b0100: n660_o = n648_o;
      4'b0010: n660_o = n139_o;
      4'b0001: n660_o = n1276_q;
      default: n660_o = 20'bX;
    endcase
  /* b22.vhd:349:15  */
  always @*
    case (n658_o)
      4'b1000: n666_o = 1'b1;
      4'b0100: n666_o = 1'b1;
      4'b0010: n666_o = 1'b1;
      4'b0001: n666_o = 1'b0;
      default: n666_o = 1'bX;
    endcase
  /* b22.vhd:349:15  */
  always @*
    case (n658_o)
      4'b1000: n668_o = datai;
      4'b0100: n668_o = datai;
      4'b0010: n668_o = datai;
      4'b0001: n668_o = n641_o;
      default: n668_o = 32'bX;
    endcase
  /* b22.vhd:362:36  */
  assign n669_o = n159_o - n668_o;
  assign n670_o = n669_o[29:0];
  /* b22.vhd:362:41  */
  assign n671_o = {2'b0, n670_o};  //  uext
  /* b22.vhd:362:15  */
  assign n673_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:363:36  */
  assign n674_o = n159_o - n668_o;
  assign n675_o = n674_o[29:0];
  /* b22.vhd:363:41  */
  assign n676_o = {2'b0, n675_o};  //  uext
  /* b22.vhd:363:15  */
  assign n678_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:364:36  */
  assign n679_o = n159_o - n668_o;
  assign n680_o = n679_o[29:0];
  /* b22.vhd:364:41  */
  assign n681_o = {2'b0, n680_o};  //  uext
  /* b22.vhd:364:15  */
  assign n683_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:365:36  */
  assign n684_o = n159_o - n668_o;
  assign n685_o = n684_o[29:0];
  /* b22.vhd:365:41  */
  assign n686_o = {2'b0, n685_o};  //  uext
  /* b22.vhd:365:15  */
  assign n688_o = n363_o == 32'b00000000000000000000000000000011;
  assign n689_o = {n688_o, n683_o, n678_o, n673_o};
  /* b22.vhd:361:15  */
  always @*
    case (n689_o)
      4'b1000: n690_o = n92_reg0;
      4'b0100: n690_o = n92_reg0;
      4'b0010: n690_o = n92_reg0;
      4'b0001: n690_o = n671_o;
      default: n690_o = n92_reg0;
    endcase
  /* b22.vhd:361:15  */
  always @*
    case (n689_o)
      4'b1000: n691_o = n92_reg1;
      4'b0100: n691_o = n92_reg1;
      4'b0010: n691_o = n676_o;
      4'b0001: n691_o = n92_reg1;
      default: n691_o = n92_reg1;
    endcase
  /* b22.vhd:361:15  */
  always @*
    case (n689_o)
      4'b1000: n692_o = n92_reg2;
      4'b0100: n692_o = n681_o;
      4'b0010: n692_o = n92_reg2;
      4'b0001: n692_o = n92_reg2;
      default: n692_o = n92_reg2;
    endcase
  /* b22.vhd:361:15  */
  always @*
    case (n689_o)
      4'b1000: n693_o = n686_o;
      4'b0100: n693_o = n144_o;
      4'b0010: n693_o = n144_o;
      4'b0001: n693_o = n144_o;
      default: n693_o = n144_o;
    endcase
  /* b22.vhd:348:13  */
  assign n695_o = n133_o == 4'b0110;
  /* b22.vhd:370:25  */
  assign n696_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:370:15  */
  assign n698_o = n125_o == 2'b00;
  /* b22.vhd:371:15  */
  assign n700_o = n125_o == 2'b01;
  /* b22.vhd:374:39  */
  assign n701_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:374:39  */
  assign n702_o = n701_o + n92_reg1;
  assign n703_o = n702_o[19:0];
  /* b22.vhd:374:15  */
  assign n706_o = n125_o == 2'b10;
  /* b22.vhd:377:39  */
  assign n707_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:377:39  */
  assign n708_o = n707_o + n92_reg2;
  assign n709_o = n708_o[19:0];
  /* b22.vhd:377:15  */
  assign n712_o = n125_o == 2'b11;
  assign n713_o = {n712_o, n706_o, n700_o, n698_o};
  /* b22.vhd:369:15  */
  always @*
    case (n713_o)
      4'b1000: n715_o = n709_o;
      4'b0100: n715_o = n703_o;
      4'b0010: n715_o = n139_o;
      4'b0001: n715_o = n1276_q;
      default: n715_o = 20'bX;
    endcase
  /* b22.vhd:369:15  */
  always @*
    case (n713_o)
      4'b1000: n721_o = 1'b1;
      4'b0100: n721_o = 1'b1;
      4'b0010: n721_o = 1'b1;
      4'b0001: n721_o = 1'b0;
      default: n721_o = 1'bX;
    endcase
  /* b22.vhd:369:15  */
  always @*
    case (n713_o)
      4'b1000: n723_o = datai;
      4'b0100: n723_o = datai;
      4'b0010: n723_o = datai;
      4'b0001: n723_o = n696_o;
      default: n723_o = 32'bX;
    endcase
  /* b22.vhd:382:36  */
  assign n724_o = n159_o - n723_o;
  assign n725_o = n724_o[29:0];
  /* b22.vhd:382:41  */
  assign n726_o = {2'b0, n725_o};  //  uext
  /* b22.vhd:382:15  */
  assign n728_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:383:36  */
  assign n729_o = n159_o - n723_o;
  assign n730_o = n729_o[29:0];
  /* b22.vhd:383:41  */
  assign n731_o = {2'b0, n730_o};  //  uext
  /* b22.vhd:383:15  */
  assign n733_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:384:36  */
  assign n734_o = n159_o - n723_o;
  assign n735_o = n734_o[29:0];
  /* b22.vhd:384:41  */
  assign n736_o = {2'b0, n735_o};  //  uext
  /* b22.vhd:384:15  */
  assign n738_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:385:36  */
  assign n739_o = n159_o - n723_o;
  assign n740_o = n739_o[29:0];
  /* b22.vhd:385:41  */
  assign n741_o = {2'b0, n740_o};  //  uext
  /* b22.vhd:385:15  */
  assign n743_o = n363_o == 32'b00000000000000000000000000000011;
  assign n744_o = {n743_o, n738_o, n733_o, n728_o};
  /* b22.vhd:381:15  */
  always @*
    case (n744_o)
      4'b1000: n745_o = n92_reg0;
      4'b0100: n745_o = n92_reg0;
      4'b0010: n745_o = n92_reg0;
      4'b0001: n745_o = n726_o;
      default: n745_o = n92_reg0;
    endcase
  /* b22.vhd:381:15  */
  always @*
    case (n744_o)
      4'b1000: n746_o = n92_reg1;
      4'b0100: n746_o = n92_reg1;
      4'b0010: n746_o = n731_o;
      4'b0001: n746_o = n92_reg1;
      default: n746_o = n92_reg1;
    endcase
  /* b22.vhd:381:15  */
  always @*
    case (n744_o)
      4'b1000: n747_o = n92_reg2;
      4'b0100: n747_o = n736_o;
      4'b0010: n747_o = n92_reg2;
      4'b0001: n747_o = n92_reg2;
      default: n747_o = n92_reg2;
    endcase
  /* b22.vhd:381:15  */
  always @*
    case (n744_o)
      4'b1000: n748_o = n741_o;
      4'b0100: n748_o = n144_o;
      4'b0010: n748_o = n144_o;
      4'b0001: n748_o = n144_o;
      default: n748_o = n144_o;
    endcase
  /* b22.vhd:368:13  */
  assign n750_o = n133_o == 4'b0111;
  /* b22.vhd:390:25  */
  assign n751_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:390:15  */
  assign n753_o = n125_o == 2'b00;
  /* b22.vhd:391:15  */
  assign n755_o = n125_o == 2'b01;
  /* b22.vhd:394:39  */
  assign n756_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:394:39  */
  assign n757_o = n756_o + n92_reg1;
  assign n758_o = n757_o[19:0];
  /* b22.vhd:394:15  */
  assign n761_o = n125_o == 2'b10;
  /* b22.vhd:397:39  */
  assign n762_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:397:39  */
  assign n763_o = n762_o + n92_reg2;
  assign n764_o = n763_o[19:0];
  /* b22.vhd:397:15  */
  assign n767_o = n125_o == 2'b11;
  assign n768_o = {n767_o, n761_o, n755_o, n753_o};
  /* b22.vhd:389:15  */
  always @*
    case (n768_o)
      4'b1000: n770_o = n764_o;
      4'b0100: n770_o = n758_o;
      4'b0010: n770_o = n139_o;
      4'b0001: n770_o = n1276_q;
      default: n770_o = 20'bX;
    endcase
  /* b22.vhd:389:15  */
  always @*
    case (n768_o)
      4'b1000: n776_o = 1'b1;
      4'b0100: n776_o = 1'b1;
      4'b0010: n776_o = 1'b1;
      4'b0001: n776_o = 1'b0;
      default: n776_o = 1'bX;
    endcase
  /* b22.vhd:389:15  */
  always @*
    case (n768_o)
      4'b1000: n778_o = datai;
      4'b0100: n778_o = datai;
      4'b0010: n778_o = datai;
      4'b0001: n778_o = n751_o;
      default: n778_o = 32'bX;
    endcase
  /* b22.vhd:402:36  */
  assign n779_o = n159_o + n778_o;
  assign n780_o = n779_o[29:0];
  /* b22.vhd:402:41  */
  assign n781_o = {2'b0, n780_o};  //  uext
  /* b22.vhd:402:15  */
  assign n783_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:403:36  */
  assign n784_o = n159_o + n778_o;
  assign n785_o = n784_o[29:0];
  /* b22.vhd:403:41  */
  assign n786_o = {2'b0, n785_o};  //  uext
  /* b22.vhd:403:15  */
  assign n788_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:404:36  */
  assign n789_o = n159_o + n778_o;
  assign n790_o = n789_o[29:0];
  /* b22.vhd:404:41  */
  assign n791_o = {2'b0, n790_o};  //  uext
  /* b22.vhd:404:15  */
  assign n793_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:405:36  */
  assign n794_o = n159_o + n778_o;
  assign n795_o = n794_o[29:0];
  /* b22.vhd:405:41  */
  assign n796_o = {2'b0, n795_o};  //  uext
  /* b22.vhd:405:15  */
  assign n798_o = n363_o == 32'b00000000000000000000000000000011;
  assign n799_o = {n798_o, n793_o, n788_o, n783_o};
  /* b22.vhd:401:15  */
  always @*
    case (n799_o)
      4'b1000: n800_o = n92_reg0;
      4'b0100: n800_o = n92_reg0;
      4'b0010: n800_o = n92_reg0;
      4'b0001: n800_o = n781_o;
      default: n800_o = n92_reg0;
    endcase
  /* b22.vhd:401:15  */
  always @*
    case (n799_o)
      4'b1000: n801_o = n92_reg1;
      4'b0100: n801_o = n92_reg1;
      4'b0010: n801_o = n786_o;
      4'b0001: n801_o = n92_reg1;
      default: n801_o = n92_reg1;
    endcase
  /* b22.vhd:401:15  */
  always @*
    case (n799_o)
      4'b1000: n802_o = n92_reg2;
      4'b0100: n802_o = n791_o;
      4'b0010: n802_o = n92_reg2;
      4'b0001: n802_o = n92_reg2;
      default: n802_o = n92_reg2;
    endcase
  /* b22.vhd:401:15  */
  always @*
    case (n799_o)
      4'b1000: n803_o = n796_o;
      4'b0100: n803_o = n144_o;
      4'b0010: n803_o = n144_o;
      4'b0001: n803_o = n144_o;
      default: n803_o = n144_o;
    endcase
  /* b22.vhd:388:13  */
  assign n805_o = n133_o == 4'b1000;
  /* b22.vhd:410:25  */
  assign n806_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:410:15  */
  assign n808_o = n125_o == 2'b00;
  /* b22.vhd:411:15  */
  assign n810_o = n125_o == 2'b01;
  /* b22.vhd:414:39  */
  assign n811_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:414:39  */
  assign n812_o = n811_o + n92_reg1;
  assign n813_o = n812_o[19:0];
  /* b22.vhd:414:15  */
  assign n816_o = n125_o == 2'b10;
  /* b22.vhd:417:39  */
  assign n817_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:417:39  */
  assign n818_o = n817_o + n92_reg2;
  assign n819_o = n818_o[19:0];
  /* b22.vhd:417:15  */
  assign n822_o = n125_o == 2'b11;
  assign n823_o = {n822_o, n816_o, n810_o, n808_o};
  /* b22.vhd:409:15  */
  always @*
    case (n823_o)
      4'b1000: n825_o = n819_o;
      4'b0100: n825_o = n813_o;
      4'b0010: n825_o = n139_o;
      4'b0001: n825_o = n1276_q;
      default: n825_o = 20'bX;
    endcase
  /* b22.vhd:409:15  */
  always @*
    case (n823_o)
      4'b1000: n831_o = 1'b1;
      4'b0100: n831_o = 1'b1;
      4'b0010: n831_o = 1'b1;
      4'b0001: n831_o = 1'b0;
      default: n831_o = 1'bX;
    endcase
  /* b22.vhd:409:15  */
  always @*
    case (n823_o)
      4'b1000: n833_o = datai;
      4'b0100: n833_o = datai;
      4'b0010: n833_o = datai;
      4'b0001: n833_o = n806_o;
      default: n833_o = 32'bX;
    endcase
  /* b22.vhd:422:36  */
  assign n834_o = n159_o - n833_o;
  assign n835_o = n834_o[29:0];
  /* b22.vhd:422:41  */
  assign n836_o = {2'b0, n835_o};  //  uext
  /* b22.vhd:422:15  */
  assign n838_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:423:36  */
  assign n839_o = n159_o - n833_o;
  assign n840_o = n839_o[29:0];
  /* b22.vhd:423:41  */
  assign n841_o = {2'b0, n840_o};  //  uext
  /* b22.vhd:423:15  */
  assign n843_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:424:36  */
  assign n844_o = n159_o - n833_o;
  assign n845_o = n844_o[29:0];
  /* b22.vhd:424:41  */
  assign n846_o = {2'b0, n845_o};  //  uext
  /* b22.vhd:424:15  */
  assign n848_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:425:36  */
  assign n849_o = n159_o - n833_o;
  assign n850_o = n849_o[29:0];
  /* b22.vhd:425:41  */
  assign n851_o = {2'b0, n850_o};  //  uext
  /* b22.vhd:425:15  */
  assign n853_o = n363_o == 32'b00000000000000000000000000000011;
  assign n854_o = {n853_o, n848_o, n843_o, n838_o};
  /* b22.vhd:421:15  */
  always @*
    case (n854_o)
      4'b1000: n855_o = n92_reg0;
      4'b0100: n855_o = n92_reg0;
      4'b0010: n855_o = n92_reg0;
      4'b0001: n855_o = n836_o;
      default: n855_o = n92_reg0;
    endcase
  /* b22.vhd:421:15  */
  always @*
    case (n854_o)
      4'b1000: n856_o = n92_reg1;
      4'b0100: n856_o = n92_reg1;
      4'b0010: n856_o = n841_o;
      4'b0001: n856_o = n92_reg1;
      default: n856_o = n92_reg1;
    endcase
  /* b22.vhd:421:15  */
  always @*
    case (n854_o)
      4'b1000: n857_o = n92_reg2;
      4'b0100: n857_o = n846_o;
      4'b0010: n857_o = n92_reg2;
      4'b0001: n857_o = n92_reg2;
      default: n857_o = n92_reg2;
    endcase
  /* b22.vhd:421:15  */
  always @*
    case (n854_o)
      4'b1000: n858_o = n851_o;
      4'b0100: n858_o = n144_o;
      4'b0010: n858_o = n144_o;
      4'b0001: n858_o = n144_o;
      default: n858_o = n144_o;
    endcase
  /* b22.vhd:408:13  */
  assign n860_o = n133_o == 4'b1001;
  /* b22.vhd:430:25  */
  assign n861_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:430:15  */
  assign n863_o = n125_o == 2'b00;
  /* b22.vhd:431:15  */
  assign n865_o = n125_o == 2'b01;
  /* b22.vhd:434:39  */
  assign n866_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:434:39  */
  assign n867_o = n866_o + n92_reg1;
  assign n868_o = n867_o[19:0];
  /* b22.vhd:434:15  */
  assign n871_o = n125_o == 2'b10;
  /* b22.vhd:437:39  */
  assign n872_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:437:39  */
  assign n873_o = n872_o + n92_reg2;
  assign n874_o = n873_o[19:0];
  /* b22.vhd:437:15  */
  assign n877_o = n125_o == 2'b11;
  assign n878_o = {n877_o, n871_o, n865_o, n863_o};
  /* b22.vhd:429:15  */
  always @*
    case (n878_o)
      4'b1000: n880_o = n874_o;
      4'b0100: n880_o = n868_o;
      4'b0010: n880_o = n139_o;
      4'b0001: n880_o = n1276_q;
      default: n880_o = 20'bX;
    endcase
  /* b22.vhd:429:15  */
  always @*
    case (n878_o)
      4'b1000: n886_o = 1'b1;
      4'b0100: n886_o = 1'b1;
      4'b0010: n886_o = 1'b1;
      4'b0001: n886_o = 1'b0;
      default: n886_o = 1'bX;
    endcase
  /* b22.vhd:429:15  */
  always @*
    case (n878_o)
      4'b1000: n888_o = datai;
      4'b0100: n888_o = datai;
      4'b0010: n888_o = datai;
      4'b0001: n888_o = n861_o;
      default: n888_o = 32'bX;
    endcase
  /* b22.vhd:442:36  */
  assign n889_o = n159_o + n888_o;
  assign n890_o = n889_o[29:0];
  /* b22.vhd:442:41  */
  assign n891_o = {2'b0, n890_o};  //  uext
  /* b22.vhd:442:15  */
  assign n893_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:443:36  */
  assign n894_o = n159_o + n888_o;
  assign n895_o = n894_o[29:0];
  /* b22.vhd:443:41  */
  assign n896_o = {2'b0, n895_o};  //  uext
  /* b22.vhd:443:15  */
  assign n898_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:444:36  */
  assign n899_o = n159_o + n888_o;
  assign n900_o = n899_o[29:0];
  /* b22.vhd:444:41  */
  assign n901_o = {2'b0, n900_o};  //  uext
  /* b22.vhd:444:15  */
  assign n903_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:445:36  */
  assign n904_o = n159_o + n888_o;
  assign n905_o = n904_o[29:0];
  /* b22.vhd:445:41  */
  assign n906_o = {2'b0, n905_o};  //  uext
  /* b22.vhd:445:15  */
  assign n908_o = n363_o == 32'b00000000000000000000000000000011;
  assign n909_o = {n908_o, n903_o, n898_o, n893_o};
  /* b22.vhd:441:15  */
  always @*
    case (n909_o)
      4'b1000: n910_o = n92_reg0;
      4'b0100: n910_o = n92_reg0;
      4'b0010: n910_o = n92_reg0;
      4'b0001: n910_o = n891_o;
      default: n910_o = n92_reg0;
    endcase
  /* b22.vhd:441:15  */
  always @*
    case (n909_o)
      4'b1000: n911_o = n92_reg1;
      4'b0100: n911_o = n92_reg1;
      4'b0010: n911_o = n896_o;
      4'b0001: n911_o = n92_reg1;
      default: n911_o = n92_reg1;
    endcase
  /* b22.vhd:441:15  */
  always @*
    case (n909_o)
      4'b1000: n912_o = n92_reg2;
      4'b0100: n912_o = n901_o;
      4'b0010: n912_o = n92_reg2;
      4'b0001: n912_o = n92_reg2;
      default: n912_o = n92_reg2;
    endcase
  /* b22.vhd:441:15  */
  always @*
    case (n909_o)
      4'b1000: n913_o = n906_o;
      4'b0100: n913_o = n144_o;
      4'b0010: n913_o = n144_o;
      4'b0001: n913_o = n144_o;
      default: n913_o = n144_o;
    endcase
  /* b22.vhd:428:13  */
  assign n915_o = n133_o == 4'b1010;
  /* b22.vhd:450:25  */
  assign n916_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:450:15  */
  assign n918_o = n125_o == 2'b00;
  /* b22.vhd:451:15  */
  assign n920_o = n125_o == 2'b01;
  /* b22.vhd:454:39  */
  assign n921_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:454:39  */
  assign n922_o = n921_o + n92_reg1;
  assign n923_o = n922_o[19:0];
  /* b22.vhd:454:15  */
  assign n926_o = n125_o == 2'b10;
  /* b22.vhd:457:39  */
  assign n927_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:457:39  */
  assign n928_o = n927_o + n92_reg2;
  assign n929_o = n928_o[19:0];
  /* b22.vhd:457:15  */
  assign n932_o = n125_o == 2'b11;
  assign n933_o = {n932_o, n926_o, n920_o, n918_o};
  /* b22.vhd:449:15  */
  always @*
    case (n933_o)
      4'b1000: n935_o = n929_o;
      4'b0100: n935_o = n923_o;
      4'b0010: n935_o = n139_o;
      4'b0001: n935_o = n1276_q;
      default: n935_o = 20'bX;
    endcase
  /* b22.vhd:449:15  */
  always @*
    case (n933_o)
      4'b1000: n941_o = 1'b1;
      4'b0100: n941_o = 1'b1;
      4'b0010: n941_o = 1'b1;
      4'b0001: n941_o = 1'b0;
      default: n941_o = 1'bX;
    endcase
  /* b22.vhd:449:15  */
  always @*
    case (n933_o)
      4'b1000: n943_o = datai;
      4'b0100: n943_o = datai;
      4'b0010: n943_o = datai;
      4'b0001: n943_o = n916_o;
      default: n943_o = 32'bX;
    endcase
  /* b22.vhd:462:36  */
  assign n944_o = n159_o - n943_o;
  assign n945_o = n944_o[29:0];
  /* b22.vhd:462:41  */
  assign n946_o = {2'b0, n945_o};  //  uext
  /* b22.vhd:462:15  */
  assign n948_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:463:36  */
  assign n949_o = n159_o - n943_o;
  assign n950_o = n949_o[29:0];
  /* b22.vhd:463:41  */
  assign n951_o = {2'b0, n950_o};  //  uext
  /* b22.vhd:463:15  */
  assign n953_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:464:36  */
  assign n954_o = n159_o - n943_o;
  assign n955_o = n954_o[29:0];
  /* b22.vhd:464:41  */
  assign n956_o = {2'b0, n955_o};  //  uext
  /* b22.vhd:464:15  */
  assign n958_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:465:36  */
  assign n959_o = n159_o - n943_o;
  assign n960_o = n959_o[29:0];
  /* b22.vhd:465:41  */
  assign n961_o = {2'b0, n960_o};  //  uext
  /* b22.vhd:465:15  */
  assign n963_o = n363_o == 32'b00000000000000000000000000000011;
  assign n964_o = {n963_o, n958_o, n953_o, n948_o};
  /* b22.vhd:461:15  */
  always @*
    case (n964_o)
      4'b1000: n965_o = n92_reg0;
      4'b0100: n965_o = n92_reg0;
      4'b0010: n965_o = n92_reg0;
      4'b0001: n965_o = n946_o;
      default: n965_o = n92_reg0;
    endcase
  /* b22.vhd:461:15  */
  always @*
    case (n964_o)
      4'b1000: n966_o = n92_reg1;
      4'b0100: n966_o = n92_reg1;
      4'b0010: n966_o = n951_o;
      4'b0001: n966_o = n92_reg1;
      default: n966_o = n92_reg1;
    endcase
  /* b22.vhd:461:15  */
  always @*
    case (n964_o)
      4'b1000: n967_o = n92_reg2;
      4'b0100: n967_o = n956_o;
      4'b0010: n967_o = n92_reg2;
      4'b0001: n967_o = n92_reg2;
      default: n967_o = n92_reg2;
    endcase
  /* b22.vhd:461:15  */
  always @*
    case (n964_o)
      4'b1000: n968_o = n961_o;
      4'b0100: n968_o = n144_o;
      4'b0010: n968_o = n144_o;
      4'b0001: n968_o = n144_o;
      default: n968_o = n144_o;
    endcase
  /* b22.vhd:448:13  */
  assign n970_o = n133_o == 4'b1011;
  /* b22.vhd:470:32  */
  assign n972_o = n159_o / 32'b00000000000000000000000000000010; // sdiv
  /* b22.vhd:470:15  */
  assign n974_o = n125_o == 2'b00;
  /* b22.vhd:471:32  */
  assign n976_o = n159_o / 32'b00000000000000000000000000000010; // sdiv
  assign n977_o = n976_o[28:0];
  /* b22.vhd:473:26  */
  assign n978_o = {3'b0, n977_o};  //  uext
  /* b22.vhd:472:17  */
  assign n979_o = n92_b ? n978_o : n976_o;
  /* b22.vhd:471:15  */
  assign n981_o = n125_o == 2'b01;
  assign n982_o = n159_o[28:0];
  /* b22.vhd:475:33  */
  assign n983_o = {3'b0, n982_o};  //  uext
  /* b22.vhd:475:44  */
  assign n985_o = n983_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:475:15  */
  assign n987_o = n125_o == 2'b10;
  assign n988_o = n159_o[28:0];
  /* b22.vhd:476:33  */
  assign n989_o = {3'b0, n988_o};  //  uext
  /* b22.vhd:476:44  */
  assign n991_o = n989_o * 32'b00000000000000000000000000000010; // smul
  /* b22.vhd:477:22  */
  assign n993_o = $signed(n991_o) > $signed(32'b00111111111111111111111111111111);
  /* b22.vhd:477:17  */
  assign n996_o = n993_o ? 1'b1 : 1'b0;
  /* b22.vhd:476:15  */
  assign n998_o = n125_o == 2'b11;
  assign n999_o = {n998_o, n987_o, n981_o, n974_o};
  /* b22.vhd:469:15  */
  always @*
    case (n999_o)
      4'b1000: n1000_o = n996_o;
      4'b0100: n1000_o = n92_b;
      4'b0010: n1000_o = n92_b;
      4'b0001: n1000_o = n92_b;
      default: n1000_o = n92_b;
    endcase
  /* b22.vhd:469:15  */
  always @*
    case (n999_o)
      4'b1000: n1001_o = n991_o;
      4'b0100: n1001_o = n985_o;
      4'b0010: n1001_o = n979_o;
      4'b0001: n1001_o = n972_o;
      default: n1001_o = n92_t;
    endcase
  /* b22.vhd:485:15  */
  assign n1003_o = n363_o == 32'b00000000000000000000000000000000;
  /* b22.vhd:486:15  */
  assign n1005_o = n363_o == 32'b00000000000000000000000000000001;
  /* b22.vhd:487:15  */
  assign n1007_o = n363_o == 32'b00000000000000000000000000000010;
  /* b22.vhd:488:15  */
  assign n1009_o = n363_o == 32'b00000000000000000000000000000011;
  assign n1010_o = {n1009_o, n1007_o, n1005_o, n1003_o};
  /* b22.vhd:484:15  */
  always @*
    case (n1010_o)
      4'b1000: n1011_o = n92_reg0;
      4'b0100: n1011_o = n92_reg0;
      4'b0010: n1011_o = n92_reg0;
      4'b0001: n1011_o = n1001_o;
      default: n1011_o = n92_reg0;
    endcase
  /* b22.vhd:484:15  */
  always @*
    case (n1010_o)
      4'b1000: n1012_o = n92_reg1;
      4'b0100: n1012_o = n92_reg1;
      4'b0010: n1012_o = n1001_o;
      4'b0001: n1012_o = n92_reg1;
      default: n1012_o = n92_reg1;
    endcase
  /* b22.vhd:484:15  */
  always @*
    case (n1010_o)
      4'b1000: n1013_o = n92_reg2;
      4'b0100: n1013_o = n1001_o;
      4'b0010: n1013_o = n92_reg2;
      4'b0001: n1013_o = n92_reg2;
      default: n1013_o = n92_reg2;
    endcase
  /* b22.vhd:484:15  */
  always @*
    case (n1010_o)
      4'b1000: n1014_o = n1001_o;
      4'b0100: n1014_o = n144_o;
      4'b0010: n1014_o = n144_o;
      4'b0001: n1014_o = n144_o;
      default: n1014_o = n144_o;
    endcase
  /* b22.vhd:468:13  */
  assign n1016_o = n133_o == 4'b1100;
  /* b22.vhd:491:13  */
  assign n1018_o = n133_o == 4'b1101;
  /* b22.vhd:491:21  */
  assign n1020_o = n133_o == 4'b1110;
  /* b22.vhd:491:21  */
  assign n1021_o = n1018_o | n1020_o;
  /* b22.vhd:491:26  */
  assign n1023_o = n133_o == 4'b1111;
  /* b22.vhd:491:26  */
  assign n1024_o = n1021_o | n1023_o;
  assign n1025_o = {n1024_o, n1016_o, n970_o, n915_o, n860_o, n805_o, n750_o, n695_o, n640_o, n585_o, n530_o, n487_o, n444_o, n414_o};
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1027_o = n1276_q;
      14'b01000000000000: n1027_o = n1276_q;
      14'b00100000000000: n1027_o = n935_o;
      14'b00010000000000: n1027_o = n880_o;
      14'b00001000000000: n1027_o = n825_o;
      14'b00000100000000: n1027_o = n770_o;
      14'b00000010000000: n1027_o = n715_o;
      14'b00000001000000: n1027_o = n660_o;
      14'b00000000100000: n1027_o = n605_o;
      14'b00000000010000: n1027_o = n550_o;
      14'b00000000001000: n1027_o = n507_o;
      14'b00000000000100: n1027_o = n464_o;
      14'b00000000000010: n1027_o = n434_o;
      14'b00000000000001: n1027_o = n383_o;
      default: n1027_o = 20'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1030_o = 1'b0;
      14'b01000000000000: n1030_o = 1'b0;
      14'b00100000000000: n1030_o = n941_o;
      14'b00010000000000: n1030_o = n886_o;
      14'b00001000000000: n1030_o = n831_o;
      14'b00000100000000: n1030_o = n776_o;
      14'b00000010000000: n1030_o = n721_o;
      14'b00000001000000: n1030_o = n666_o;
      14'b00000000100000: n1030_o = n611_o;
      14'b00000000010000: n1030_o = n556_o;
      14'b00000000001000: n1030_o = n513_o;
      14'b00000000000100: n1030_o = n470_o;
      14'b00000000000010: n1030_o = n440_o;
      14'b00000000000001: n1030_o = n389_o;
      default: n1030_o = 1'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1032_o = n92_reg0;
      14'b01000000000000: n1032_o = n1011_o;
      14'b00100000000000: n1032_o = n965_o;
      14'b00010000000000: n1032_o = n910_o;
      14'b00001000000000: n1032_o = n855_o;
      14'b00000100000000: n1032_o = n800_o;
      14'b00000010000000: n1032_o = n745_o;
      14'b00000001000000: n1032_o = n690_o;
      14'b00000000100000: n1032_o = n635_o;
      14'b00000000010000: n1032_o = n580_o;
      14'b00000000001000: n1032_o = n525_o;
      14'b00000000000100: n1032_o = n482_o;
      14'b00000000000010: n1032_o = n92_reg0;
      14'b00000000000001: n1032_o = n409_o;
      default: n1032_o = 32'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1034_o = n92_reg1;
      14'b01000000000000: n1034_o = n1012_o;
      14'b00100000000000: n1034_o = n966_o;
      14'b00010000000000: n1034_o = n911_o;
      14'b00001000000000: n1034_o = n856_o;
      14'b00000100000000: n1034_o = n801_o;
      14'b00000010000000: n1034_o = n746_o;
      14'b00000001000000: n1034_o = n691_o;
      14'b00000000100000: n1034_o = n636_o;
      14'b00000000010000: n1034_o = n581_o;
      14'b00000000001000: n1034_o = n526_o;
      14'b00000000000100: n1034_o = n483_o;
      14'b00000000000010: n1034_o = n92_reg1;
      14'b00000000000001: n1034_o = n410_o;
      default: n1034_o = 32'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1036_o = n92_reg2;
      14'b01000000000000: n1036_o = n1013_o;
      14'b00100000000000: n1036_o = n967_o;
      14'b00010000000000: n1036_o = n912_o;
      14'b00001000000000: n1036_o = n857_o;
      14'b00000100000000: n1036_o = n802_o;
      14'b00000010000000: n1036_o = n747_o;
      14'b00000001000000: n1036_o = n692_o;
      14'b00000000100000: n1036_o = n637_o;
      14'b00000000010000: n1036_o = n582_o;
      14'b00000000001000: n1036_o = n527_o;
      14'b00000000000100: n1036_o = n484_o;
      14'b00000000000010: n1036_o = n144_o;
      14'b00000000000001: n1036_o = n411_o;
      default: n1036_o = 32'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1038_o = n144_o;
      14'b01000000000000: n1038_o = n1014_o;
      14'b00100000000000: n1038_o = n968_o;
      14'b00010000000000: n1038_o = n913_o;
      14'b00001000000000: n1038_o = n858_o;
      14'b00000100000000: n1038_o = n803_o;
      14'b00000010000000: n1038_o = n748_o;
      14'b00000001000000: n1038_o = n693_o;
      14'b00000000100000: n1038_o = n638_o;
      14'b00000000010000: n1038_o = n583_o;
      14'b00000000001000: n1038_o = n528_o;
      14'b00000000000100: n1038_o = n485_o;
      14'b00000000000010: n1038_o = n442_o;
      14'b00000000000001: n1038_o = n412_o;
      default: n1038_o = 32'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1040_o = n92_b;
      14'b01000000000000: n1040_o = n1000_o;
      14'b00100000000000: n1040_o = n92_b;
      14'b00010000000000: n1040_o = n92_b;
      14'b00001000000000: n1040_o = n92_b;
      14'b00000100000000: n1040_o = n92_b;
      14'b00000010000000: n1040_o = n92_b;
      14'b00000001000000: n1040_o = n92_b;
      14'b00000000100000: n1040_o = n92_b;
      14'b00000000010000: n1040_o = n92_b;
      14'b00000000001000: n1040_o = n92_b;
      14'b00000000000100: n1040_o = n92_b;
      14'b00000000000010: n1040_o = n92_b;
      14'b00000000000001: n1040_o = n92_b;
      default: n1040_o = 1'bX;
    endcase
  /* b22.vhd:231:13  */
  always @*
    case (n1025_o)
      14'b10000000000000: n1045_o = n92_t;
      14'b01000000000000: n1045_o = n1001_o;
      14'b00100000000000: n1045_o = n92_t;
      14'b00010000000000: n1045_o = n92_t;
      14'b00001000000000: n1045_o = n92_t;
      14'b00000100000000: n1045_o = n92_t;
      14'b00000010000000: n1045_o = n92_t;
      14'b00000001000000: n1045_o = n92_t;
      14'b00000000100000: n1045_o = n92_t;
      14'b00000000010000: n1045_o = n92_t;
      14'b00000000001000: n1045_o = n92_t;
      14'b00000000000100: n1045_o = n92_t;
      14'b00000000000010: n1045_o = n92_t;
      14'b00000000000001: n1045_o = 32'b00000000000000000000000000000000;
      default: n1045_o = 32'bX;
    endcase
  /* b22.vhd:493:20  */
  assign n1046_o = {29'b0, n129_o};  //  uext
  /* b22.vhd:493:20  */
  assign n1048_o = n1046_o == 32'b00000000000000000000000000000111;
  /* b22.vhd:495:23  */
  assign n1049_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:495:13  */
  assign n1051_o = n125_o == 2'b00;
  /* b22.vhd:496:23  */
  assign n1052_o = {12'b0, n139_o};  //  uext
  /* b22.vhd:496:13  */
  assign n1054_o = n125_o == 2'b01;
  assign n1055_o = n92_reg1[19:0];
  /* b22.vhd:497:34  */
  assign n1056_o = {12'b0, n1055_o};  //  uext
  /* b22.vhd:497:53  */
  assign n1057_o = {12'b0, n139_o};  //  uext
  assign n1058_o = n1057_o[19:0];
  /* b22.vhd:497:53  */
  assign n1059_o = {12'b0, n1058_o};  //  uext
  /* b22.vhd:497:45  */
  assign n1060_o = n1056_o + n1059_o;
  /* b22.vhd:497:13  */
  assign n1062_o = n125_o == 2'b10;
  assign n1063_o = n92_reg2[19:0];
  /* b22.vhd:498:34  */
  assign n1064_o = {12'b0, n1063_o};  //  uext
  /* b22.vhd:498:53  */
  assign n1065_o = {12'b0, n139_o};  //  uext
  assign n1066_o = n1065_o[19:0];
  /* b22.vhd:498:53  */
  assign n1067_o = {12'b0, n1066_o};  //  uext
  /* b22.vhd:498:45  */
  assign n1068_o = n1064_o + n1067_o;
  /* b22.vhd:498:13  */
  assign n1070_o = n125_o == 2'b11;
  assign n1071_o = {n1070_o, n1062_o, n1054_o, n1051_o};
  /* b22.vhd:494:13  */
  always @*
    case (n1071_o)
      4'b1000: n1073_o = n1068_o;
      4'b0100: n1073_o = n1060_o;
      4'b0010: n1073_o = n1052_o;
      4'b0001: n1073_o = n1049_o;
      default: n1073_o = 32'bX;
    endcase
  assign n1074_o = n1073_o[0];
  /* b22.vhd:501:23  */
  assign n1075_o = {31'b0, n1074_o};  //  uext
  /* b22.vhd:501:28  */
  assign n1077_o = n1075_o * 32'b00000000000000000000000000010100; // smul
  /* b22.vhd:501:21  */
  assign n1078_o = n1077_o[19:0];  // trunc
  /* b22.vhd:493:11  */
  assign n1079_o = n1048_o ? n1078_o : n1276_q;
  /* b22.vhd:493:11  */
  assign n1080_o = n1048_o ? n159_o : n1277_q;
  /* b22.vhd:493:11  */
  assign n1083_o = n1048_o ? 1'b1 : 1'b0;
  /* b22.vhd:216:13  */
  assign n1085_o = n330_o ? n1027_o : n1079_o;
  /* b22.vhd:216:13  */
  assign n1086_o = n330_o ? n1277_q : n1080_o;
  /* b22.vhd:216:13  */
  assign n1088_o = n330_o ? n1030_o : 1'b0;
  /* b22.vhd:216:13  */
  assign n1090_o = n330_o ? 1'b0 : n1083_o;
  /* b22.vhd:216:13  */
  assign n1091_o = n330_o ? n1032_o : n92_reg0;
  /* b22.vhd:216:13  */
  assign n1092_o = n330_o ? n1034_o : n92_reg1;
  /* b22.vhd:216:13  */
  assign n1093_o = n330_o ? n1036_o : n92_reg2;
  /* b22.vhd:216:13  */
  assign n1094_o = n330_o ? n1038_o : n144_o;
  /* b22.vhd:216:13  */
  assign n1095_o = n330_o ? n1040_o : n92_b;
  /* b22.vhd:216:13  */
  assign n1097_o = n330_o ? n1045_o : n92_t;
  /* b22.vhd:216:13  */
  assign n1098_o = n330_o ? n363_o : n92_d;
  /* b22.vhd:215:9  */
  assign n1100_o = n137_o == 1'b0;
  assign n1101_o = {n1100_o, n326_o};
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1103_o = n1085_o;
      2'b01: n1103_o = n179_o;
      default: n1103_o = 20'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1105_o = n1086_o;
      2'b01: n1105_o = n1277_q;
      default: n1105_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1107_o = n1088_o;
      2'b01: n1107_o = n185_o;
      default: n1107_o = 1'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1110_o = n1090_o;
      2'b01: n1110_o = 1'b0;
      default: n1110_o = 1'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1112_o = n1091_o;
      2'b01: n1112_o = n92_reg0;
      default: n1112_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1114_o = n1092_o;
      2'b01: n1114_o = n92_reg1;
      default: n1114_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1116_o = n1093_o;
      2'b01: n1116_o = n92_reg2;
      default: n1116_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1118_o = n1094_o;
      2'b01: n1118_o = n144_o;
      default: n1118_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1120_o = n1095_o;
      2'b01: n1120_o = n322_o;
      default: n1120_o = 1'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1126_o = n1097_o;
      2'b01: n1126_o = n92_t;
      default: n1126_o = 32'bX;
    endcase
  /* b22.vhd:107:9  */
  always @*
    case (n1101_o)
      2'b10: n1128_o = n1098_o;
      2'b01: n1128_o = n92_d;
      default: n1128_o = 32'bX;
    endcase
  /* b22.vhd:86:7  */
  assign n1130_o = n92_state == 1'b1;
  assign n1131_o = {n1130_o, n118_o};
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1133_o = n1103_o;
      2'b01: n1133_o = n115_o;
      default: n1133_o = 20'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1135_o = n1105_o;
      2'b01: n1135_o = n1277_q;
      default: n1135_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1138_o = n1107_o;
      2'b01: n1138_o = 1'b1;
      default: n1138_o = 1'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1142_o = n1110_o;
      2'b01: n1142_o = 1'b0;
      default: n1142_o = 1'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1145_o = n1112_o;
      2'b01: n1145_o = n92_reg0;
      default: n1145_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1147_o = n1114_o;
      2'b01: n1147_o = n92_reg1;
      default: n1147_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1149_o = n1116_o;
      2'b01: n1149_o = n92_reg2;
      default: n1149_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1151_o = n1118_o;
      2'b01: n1151_o = n92_reg3;
      default: n1151_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1153_o = n1120_o;
      2'b01: n1153_o = n92_b;
      default: n1153_o = 1'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1169_o = n122_o;
      2'b01: n1169_o = datai;
      default: n1169_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1173_o = 1'b0;
      2'b01: n1173_o = 1'b1;
      default: n1173_o = 1'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1179_o = n1126_o;
      2'b01: n1179_o = n92_t;
      default: n1179_o = 32'bX;
    endcase
  /* b22.vhd:78:7  */
  always @*
    case (n1131_o)
      2'b10: n1181_o = n1128_o;
      2'b01: n1181_o = n92_d;
      default: n1181_o = 32'bX;
    endcase
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1255_q <= 32'b00000000000000000000000000000000;
    else
      n1255_q <= n1145_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1256_q <= 32'b00000000000000000000000000000000;
    else
      n1256_q <= n1147_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1257_q <= 32'b00000000000000000000000000000000;
    else
      n1257_q <= n1149_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1258_q <= 32'b00000000000000000000000000000000;
    else
      n1258_q <= n1151_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1259_q <= 1'b0;
    else
      n1259_q <= n1153_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1267_q <= 32'b00000000000000000000000000000000;
    else
      n1267_q <= n1169_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1268_q <= 1'b0;
    else
      n1268_q <= n1173_o;
  /* b22.vhd:19:1  */
  assign n1271_o = ~reset;
  /* b22.vhd:75:2  */
  assign n1272_o = n1271_o ? n1179_o : n92_t;
  /* b22.vhd:75:2  */
  always @(posedge clock)
    n1273_q <= n1272_o;
  initial
    n1273_q = 32'b10000000000000000000000000000000;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1274_q <= 32'b00000000000000000000000000000000;
    else
      n1274_q <= n1181_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1276_q <= 20'b00000000000000000000;
    else
      n1276_q <= n1133_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1277_q <= 32'b00000000000000000000000000000000;
    else
      n1277_q <= n1135_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1278_q <= 1'b0;
    else
      n1278_q <= n1138_o;
  /* b22.vhd:75:2  */
  always @(posedge clock or posedge reset)
    if (reset)
      n1279_q <= 1'b0;
    else
      n1279_q <= n1142_o;
endmodule

module b22
  (input  clock,
   input  reset,
   input  [31:0] si,
   output [19:0] so,
   output rd,
   output wr);
  wire [19:0] addr_1;
  wire [19:0] addr_2;
  wire [19:0] addr_3;
  wire [31:0] datai_1;
  wire [31:0] datai_2;
  wire [31:0] datai_3;
  wire [31:0] datao_1;
  wire [31:0] datao_2;
  wire rd_1;
  wire rd_2;
  wire rd_3;
  wire wr_1;
  wire wr_2;
  wire wr_3;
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
  wire [19:0] p3_n27;
  wire p3_n29;
  wire p3_n30;
  wire [19:0] p3_addr;
  wire [31:0] p3_datao;
  wire p3_rd;
  wire p3_wr;
  wire [31:0] n41_o;
  wire [31:0] n42_o;
  wire [31:0] n43_o;
  wire [31:0] n44_o;
  wire [31:0] n45_o;
  wire [19:0] n46_o;
  wire n48_o;
  wire n49_o;
  wire n50_o;
  wire n51_o;
  wire n52_o;
  wire n53_o;
  wire [31:0] n54_o;
  wire n56_o;
  wire [31:0] n57_o;
  wire n59_o;
  wire n60_o;
  wire [31:0] n61_o;
  wire n63_o;
  wire n64_o;
  wire n65_o;
  wire n66_o;
  wire [31:0] n67_o;
  wire n69_o;
  wire [31:0] n70_o;
  wire n72_o;
  wire n73_o;
  wire [31:0] n74_o;
  wire n76_o;
  wire n77_o;
  wire n78_o;
  wire n79_o;
  wire n80_o;
  wire [31:0] n81_o;
  wire [31:0] n82_o;
  wire [31:0] n83_o;
  wire [31:0] n84_o;
  wire [31:0] n85_o;
  wire [31:0] n86_o;
  assign so = n46_o;
  assign rd = n50_o;
  assign wr = n53_o;
  /* b22.vhd:1580:8  */
  assign addr_1 = p1_n3; // (signal)
  /* b22.vhd:1580:15  */
  assign addr_2 = p2_n15; // (signal)
  /* b22.vhd:1580:22  */
  assign addr_3 = p3_n27; // (signal)
  /* b22.vhd:1581:8  */
  assign datai_1 = n84_o; // (signal)
  /* b22.vhd:1581:16  */
  assign datai_2 = n85_o; // (signal)
  /* b22.vhd:1581:24  */
  assign datai_3 = n86_o; // (signal)
  /* b22.vhd:1582:8  */
  assign datao_1 = p1_n4; // (signal)
  /* b22.vhd:1582:16  */
  assign datao_2 = p2_n16; // (signal)
  /* b22.vhd:1583:8  */
  assign rd_1 = p1_n5; // (signal)
  /* b22.vhd:1583:13  */
  assign rd_2 = p2_n17; // (signal)
  /* b22.vhd:1583:18  */
  assign rd_3 = p3_n29; // (signal)
  /* b22.vhd:1583:23  */
  assign wr_1 = p1_n6; // (signal)
  /* b22.vhd:1583:28  */
  assign wr_2 = p2_n18; // (signal)
  /* b22.vhd:1583:33  */
  assign wr_3 = p3_n30; // (signal)
  /* b22.vhd:1587:32  */
  assign p1_n3 = p1_addr; // (signal)
  /* b22.vhd:1587:47  */
  assign p1_n4 = p1_datao; // (signal)
  /* b22.vhd:1587:55  */
  assign p1_n5 = p1_rd; // (signal)
  /* b22.vhd:1587:60  */
  assign p1_n6 = p1_wr; // (signal)
  /* b22.vhd:1587:1  */
  b14 p1 (
    .clock(clock),
    .reset(reset),
    .datai(datai_1),
    .addr(p1_addr),
    .datao(p1_datao),
    .rd(p1_rd),
    .wr(p1_wr));
  /* b22.vhd:1588:35  */
  assign p2_n15 = p2_addr; // (signal)
  /* b22.vhd:1588:50  */
  assign p2_n16 = p2_datao; // (signal)
  /* b22.vhd:1588:58  */
  assign p2_n17 = p2_rd; // (signal)
  /* b22.vhd:1588:63  */
  assign p2_n18 = p2_wr; // (signal)
  /* b22.vhd:1588:1  */
  b14_1 p2 (
    .clock(clock),
    .reset(reset),
    .datai(datai_2),
    .addr(p2_addr),
    .datao(p2_datao),
    .rd(p2_rd),
    .wr(p2_wr));
  /* b22.vhd:1589:35  */
  assign p3_n27 = p3_addr; // (signal)
  /* b22.vhd:1589:58  */
  assign p3_n29 = p3_rd; // (signal)
  /* b22.vhd:1589:63  */
  assign p3_n30 = p3_wr; // (signal)
  /* b22.vhd:1589:1  */
  b14rev p3 (
    .clock(clock),
    .reset(reset),
    .datai(datai_3),
    .addr(p3_addr),
    .datao(),
    .rd(p3_rd),
    .wr(p3_wr));
  /* b22.vhd:1596:19  */
  assign n41_o = {12'b0, addr_1};  //  uext
  /* b22.vhd:1596:19  */
  assign n42_o = {12'b0, addr_2};  //  uext
  /* b22.vhd:1596:19  */
  assign n43_o = n41_o + n42_o;
  /* b22.vhd:1596:28  */
  assign n44_o = {12'b0, addr_3};  //  uext
  /* b22.vhd:1596:28  */
  assign n45_o = n43_o - n44_o;
  assign n46_o = n45_o[19:0];
  /* b22.vhd:1598:21  */
  assign n48_o = ~rd_2;
  /* b22.vhd:1598:17  */
  assign n49_o = rd_1 ^ n48_o;
  /* b22.vhd:1598:31  */
  assign n50_o = n49_o | rd_3;
  /* b22.vhd:1599:21  */
  assign n51_o = ~wr_2;
  /* b22.vhd:1599:17  */
  assign n52_o = wr_1 ^ n51_o;
  /* b22.vhd:1599:31  */
  assign n53_o = n52_o | wr_3;
  /* b22.vhd:1601:16  */
  assign n54_o = {12'b0, addr_1};  //  uext
  /* b22.vhd:1601:16  */
  assign n56_o = $signed(n54_o) < $signed(32'b00000000000010000000000000000000);
  /* b22.vhd:1601:35  */
  assign n57_o = {12'b0, addr_2};  //  uext
  /* b22.vhd:1601:35  */
  assign n59_o = $signed(n57_o) < $signed(32'b00000000000010000000000000000000);
  /* b22.vhd:1601:24  */
  assign n60_o = n59_o & n56_o;
  /* b22.vhd:1601:54  */
  assign n61_o = {12'b0, addr_3};  //  uext
  /* b22.vhd:1601:54  */
  assign n63_o = $signed(n61_o) > $signed(32'b00000000000001111111111111111111);
  /* b22.vhd:1601:43  */
  assign n64_o = n63_o & n60_o;
  /* b22.vhd:1601:73  */
  assign n65_o = ~rd_1;
  /* b22.vhd:1601:64  */
  assign n66_o = n65_o & n64_o;
  /* b22.vhd:1602:17  */
  assign n67_o = {12'b0, addr_1};  //  uext
  /* b22.vhd:1602:17  */
  assign n69_o = $signed(n67_o) > $signed(32'b00000000000001111111111111111111);
  /* b22.vhd:1602:38  */
  assign n70_o = {12'b0, addr_2};  //  uext
  /* b22.vhd:1602:38  */
  assign n72_o = $signed(n70_o) > $signed(32'b00000000000001111111111111111111);
  /* b22.vhd:1602:27  */
  assign n73_o = n72_o & n69_o;
  /* b22.vhd:1602:59  */
  assign n74_o = {12'b0, addr_3};  //  uext
  /* b22.vhd:1602:59  */
  assign n76_o = $signed(n74_o) < $signed(32'b00000000000010000000000000000000);
  /* b22.vhd:1602:48  */
  assign n77_o = n76_o & n73_o;
  /* b22.vhd:1602:76  */
  assign n78_o = ~rd_2;
  /* b22.vhd:1602:67  */
  assign n79_o = n78_o & n77_o;
  /* b22.vhd:1601:80  */
  assign n80_o = n66_o | n79_o;
  /* b22.vhd:1603:28  */
  assign n81_o = datao_2 + si;
  /* b22.vhd:1605:28  */
  assign n82_o = datao_1 - datao_2;
  /* b22.vhd:1608:28  */
  assign n83_o = datao_1 + si;
  /* b22.vhd:1601:5  */
  assign n84_o = n80_o ? n81_o : datao_2;
  /* b22.vhd:1601:5  */
  assign n85_o = n80_o ? datao_1 : n83_o;
  /* b22.vhd:1601:5  */
  assign n86_o = n80_o ? n82_o : si;
endmodule

