.class public Landroid/car/utils/BootConfig;
.super Ljava/lang/Object;
.source "BootConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/BootConfig$CfgItem;
    }
.end annotation


# static fields
.field public static final CFG_AHD_DEF_FMT:Ljava/lang/String; = "ahd_def_fmt"

.field public static final CFG_BACK_MIRROR:Ljava/lang/String; = "back_mirror"

.field public static final CFG_BACK_REV:Ljava/lang/String; = "back_rev"

.field public static final CFG_BACK_SYS:Ljava/lang/String; = "back_sys"

.field public static final CFG_CH7026_CRYSTAL:Ljava/lang/String; = "ch7026_crystal"

.field public static final CFG_CH7026_RGB_ORDER:Ljava/lang/String; = "ch7026_rgb_order"

.field public static final CFG_CPU_BOOT_DELAY:Ljava/lang/String; = "cpu_boot_delay"

.field public static final CFG_DEINTERLACE:Ljava/lang/String; = "deinterlace"

.field public static final CFG_DISABLE_7180_NTSC_CROP:Ljava/lang/String; = "disable_7180_ntsc_crop"

.field public static final CFG_EXT_ADC:Ljava/lang/String; = "ext_adc"

.field public static final CFG_EXT_SIM:Ljava/lang/String; = "ext_sim"

.field public static final CFG_FAN_CONTROL:Ljava/lang/String; = "fan_control"

.field public static final CFG_FLAG:Ljava/lang/String; = "flag"

.field public static final CFG_FRONT_MIRROR:Ljava/lang/String; = "front_mirror"

.field public static final CFG_FRONT_SYS:Ljava/lang/String; = "front_sys"

.field public static final CFG_LCD_BRI:Ljava/lang/String; = "lcd_bri"

.field public static final CFG_LCD_CON:Ljava/lang/String; = "lcd_con"

.field public static final CFG_LCD_HUE_COS:Ljava/lang/String; = "lcd_hue_cos"

.field public static final CFG_LCD_HUE_SIN:Ljava/lang/String; = "lcd_hue_sin"

.field public static final CFG_LCD_OUT:Ljava/lang/String; = "lcd_out"

.field public static final CFG_LCD_SAT:Ljava/lang/String; = "lcd_sat"

.field public static final CFG_LCD_TYPE:Ljava/lang/String; = "lcd_type"

.field public static final CFG_MINI_CPU_BOOT:Ljava/lang/String; = "mini_cpu_boot"

.field public static final CFG_MIN_BACK_LIGHT:Ljava/lang/String; = "min_backlight"

.field public static final CFG_OTG_MODE:Ljava/lang/String; = "otg_mode"

.field public static final CFG_PWM_REV:Ljava/lang/String; = "pwm_rev"

.field public static final CFG_SD0_1BIT:Ljava/lang/String; = "sd0_1bit"

.field public static final CFG_SD1_1BIT:Ljava/lang/String; = "sd1_1bit"

.field public static final CFG_SPLIT_SCREEN:Ljava/lang/String; = "split_screen"

.field public static final CFG_TP2825_COLOR_LOCK:Ljava/lang/String; = "tp2825_color_lock"

.field public static final CFG_TVOUT_LEFT:Ljava/lang/String; = "tvout_left"

.field public static final CFG_TVOUT_TOP:Ljava/lang/String; = "tvout_top"

.field public static final CFG_USB_HOST_11:Ljava/lang/String; = "usb_host_11"

.field public static final CFG_USB_OTG_11:Ljava/lang/String; = "usb_otg_11"

.field public static final CFG_USE_LUT:Ljava/lang/String; = "use_lut"

.field public static final CFG_USE_UART2:Ljava/lang/String; = "use_uart2"

.field public static final CFG_VIDEO_AD_CHIP:Ljava/lang/String; = "video_ad_chip"

.field public static final CFG_VIDEO_BRI:Ljava/lang/String; = "video_bri"

.field public static final CFG_VIDEO_CON:Ljava/lang/String; = "video_con"

.field public static final CFG_VIDEO_H:Ljava/lang/String; = "video_h"

.field public static final CFG_VIDEO_ROT:Ljava/lang/String; = "video_rot"

.field public static final CFG_VIDEO_SAT:Ljava/lang/String; = "video_sat"

.field public static final CFG_VIDEO_SAT_CB:Ljava/lang/String; = "video_sat_cb"

.field public static final CFG_VIDEO_SAT_CR:Ljava/lang/String; = "video_sat_cr"

.field public static final CFG_VIDEO_W:Ljava/lang/String; = "video_w"

.field public static final CFG_VIDEO_WAVE:Ljava/lang/String; = "video_wave"

.field public static final CFG_VIDEO_X:Ljava/lang/String; = "video_x"

.field public static final CFG_VIDEO_Y:Ljava/lang/String; = "video_y"

.field public static final CFG_WAVE_ARM_OK:Ljava/lang/String; = "wave_arm_ok"

.field public static final CFG_WIFI_BT_ANTENNA_TYPE:Ljava/lang/String; = "wifi_bt_antenna_type"

.field public static final CFG_ZIQI_DEBUG_FLAG:Ljava/lang/String; = "ziqi_debug_flag"

.field private static final DEV_CONFIG:Ljava/lang/String;

.field private static final MAX_CFG_SIZE:I = 0x400

.field private static final TAG:Ljava/lang/String; = "BootConfig"

.field private static final TYPE_BYTE:I = 0x0

.field private static final TYPE_CHAR:I = 0x1

.field private static final TYPE_INT:I = 0x4

.field private static final TYPE_SHORT:I = 0x2

.field private static final TYPE_STR:I = 0x6

.field private static final TYPE_UINT:I = 0x5

.field private static final TYPE_UNKNOWN:I = -0x1

.field private static final TYPE_USHORT:I = 0x3

.field private static sCfgList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/utils/BootConfig$CfgItem;",
            ">;"
        }
    .end annotation
.end field

.field private static sCfgMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/car/utils/BootConfig$CfgItem;",
            ">;"
        }
    .end annotation
.end field

.field static sScratch:[B


# instance fields
.field private mBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    invoke-static {}, Landroid/car/define/DeviceDefine;->getDevice()Landroid/car/define/device/DeviceBase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/car/define/device/DeviceBase;->getBootConfigDevicePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroid/car/utils/BootConfig;->sCfgList:Ljava/util/ArrayList;

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    .line 288
    invoke-static {}, Landroid/car/utils/BootConfig;->loadBootCfgDefine()Z

    .line 289
    invoke-static {}, Landroid/car/utils/BootConfig;->initBootCfgDefineCompatible()V

    const/16 v0, 0x8

    .line 513
    new-array v0, v0, [B

    sput-object v0, Landroid/car/utils/BootConfig;->sScratch:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 295
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x400

    .line 293
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private static addCfgItem(Ljava/lang/String;III)V
    .locals 1

    .line 154
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 155
    new-instance v0, Landroid/car/utils/BootConfig$CfgItem;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/car/utils/BootConfig$CfgItem;-><init>(Ljava/lang/String;III)V

    .line 156
    sget-object p1, Landroid/car/utils/BootConfig;->sCfgList:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    sget-object p1, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static initBootCfgDefineCompatible()V
    .locals 6

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "flag"

    .line 233
    invoke-static {v3, v1, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "lcd_type"

    .line 234
    invoke-static {v3, v0, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "lcd_out"

    const/4 v4, 0x5

    .line 235
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "back_mirror"

    const/4 v4, 0x6

    .line 236
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "back_sys"

    const/4 v4, 0x7

    .line 237
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "front_mirror"

    const/16 v4, 0x8

    .line 238
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "front_sys"

    const/16 v4, 0x9

    .line 239
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "pwm_rev"

    const/16 v4, 0xa

    .line 240
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "back_rev"

    const/16 v4, 0xb

    .line 241
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "split_screen"

    const/16 v4, 0xc

    .line 242
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_x"

    const/16 v4, 0xd

    .line 243
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_y"

    const/16 v4, 0x11

    .line 244
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_w"

    const/16 v4, 0x15

    .line 245
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_h"

    const/16 v4, 0x19

    .line 246
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_rot"

    const/16 v4, 0x1d

    .line 247
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_wave"

    const/16 v4, 0x21

    .line 248
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ext_adc"

    const/16 v4, 0x22

    .line 249
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_bri"

    const/16 v4, 0x23

    .line 250
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_con"

    const/16 v4, 0x24

    .line 251
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_sat"

    const/16 v4, 0x25

    .line 252
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "use_lut"

    const/16 v4, 0x26

    .line 253
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "usb_host_11"

    const/16 v4, 0x27

    .line 254
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "usb_otg_11"

    const/16 v4, 0x28

    .line 255
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "deinterlace"

    const/16 v4, 0x29

    .line 256
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "sd0_1bit"

    const/16 v4, 0x2a

    .line 257
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "sd1_1bit"

    const/16 v4, 0x2b

    .line 258
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "use_uart2"

    const/16 v4, 0x2c

    .line 259
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_sat_cb"

    const/16 v4, 0x2d

    .line 260
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_sat_cr"

    const/16 v4, 0x2e

    .line 261
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const/4 v3, 0x2

    const-string v4, "lcd_bri"

    const/16 v5, 0x2f

    .line 262
    invoke-static {v4, v5, v2, v3}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v4, "lcd_con"

    const/16 v5, 0x31

    .line 263
    invoke-static {v4, v5, v2, v3}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v4, "lcd_sat"

    const/16 v5, 0x33

    .line 264
    invoke-static {v4, v5, v2, v3}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v4, "lcd_hue_sin"

    const/16 v5, 0x35

    .line 265
    invoke-static {v4, v5, v2, v3}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v4, "lcd_hue_cos"

    const/16 v5, 0x37

    .line 266
    invoke-static {v4, v5, v2, v3}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "disable_7180_ntsc_crop"

    const/16 v4, 0x39

    .line 267
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "wave_arm_ok"

    const/16 v4, 0x3a

    .line 268
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "video_ad_chip"

    const/16 v4, 0x3b

    .line 269
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "tvout_left"

    const/16 v4, 0x3c

    .line 270
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "tvout_top"

    const/16 v4, 0x40

    .line 271
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "otg_mode"

    const/16 v4, 0x44

    .line 272
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "min_backlight"

    const/16 v4, 0x45

    .line 273
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "wifi_bt_antenna_type"

    const/16 v4, 0x46

    .line 274
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ch7026_rgb_order"

    const/16 v4, 0x47

    .line 275
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "fan_control"

    const/16 v4, 0x48

    .line 276
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "mini_cpu_boot"

    const/16 v4, 0x49

    .line 277
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "cpu_boot_delay"

    const/16 v4, 0x4a

    .line 278
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ext_sim"

    const/16 v4, 0x4b

    .line 279
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ahd_def_fmt"

    const/16 v4, 0x4c

    .line 280
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ch7026_crystal"

    const/16 v4, 0x4d

    .line 281
    invoke-static {v3, v4, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v3, "ziqi_debug_flag"

    const/16 v4, 0x4f

    .line 282
    invoke-static {v3, v4, v2, v0}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    const-string v0, "tp2825_color_lock"

    const/16 v3, 0x53

    .line 283
    invoke-static {v0, v3, v2, v1}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V

    return-void
.end method

.method private static loadBootCfgDefine()Z
    .locals 8

    .line 212
    new-instance v0, Ljava/io/File;

    const-string v1, "/bootcfg_def"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 214
    :try_start_0
    invoke-static {v0, v2, v1}, Landroid/car/utils/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "\n"

    .line 216
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 217
    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 218
    invoke-static {v4}, Landroid/car/utils/BootConfig;->parseDefineItem(Ljava/lang/String;)Landroid/car/utils/BootConfig$CfgItem;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 220
    iget-object v5, v4, Landroid/car/utils/BootConfig$CfgItem;->name:Ljava/lang/String;

    iget v6, v4, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    iget v7, v4, Landroid/car/utils/BootConfig$CfgItem;->size:I

    iget v4, v4, Landroid/car/utils/BootConfig$CfgItem;->type:I

    invoke-static {v5, v6, v7, v4}, Landroid/car/utils/BootConfig;->addCfgItem(Ljava/lang/String;III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 226
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return v2
.end method

.method private parseCfgBuff([B)V
    .locals 6

    if-eqz p1, :cond_4

    .line 335
    array-length v0, p1

    const/16 v1, 0x400

    if-lt v0, v1, :cond_4

    .line 336
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 337
    sget-object v1, Landroid/car/utils/BootConfig;->sCfgList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/utils/BootConfig$CfgItem;

    .line 338
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->type:I

    const-string v4, "parseCfg pos error! pos="

    packed-switch v3, :pswitch_data_0

    goto :goto_0

    .line 364
    :pswitch_0
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    if-ltz v3, :cond_0

    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    array-length v4, p1

    iget v5, v2, Landroid/car/utils/BootConfig$CfgItem;->size:I

    sub-int/2addr v4, v5

    if-ge v3, v4, :cond_0

    .line 365
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->size:I

    new-array v3, v3, [B

    .line 366
    iget v4, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 367
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 368
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    iput-object v4, v2, Landroid/car/utils/BootConfig$CfgItem;->strValue:Ljava/lang/String;

    goto :goto_0

    .line 357
    :pswitch_1
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    if-ltz v3, :cond_1

    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    array-length v5, p1

    add-int/lit8 v5, v5, -0x4

    if-ge v3, v5, :cond_1

    .line 358
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    iput v3, v2, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    goto :goto_0

    .line 360
    :cond_1
    sget-object v3, Landroid/car/utils/BootConfig;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 349
    :pswitch_2
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    if-ltz v3, :cond_2

    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    array-length v5, p1

    add-int/lit8 v5, v5, -0x2

    if-ge v3, v5, :cond_2

    .line 350
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v3

    iput v3, v2, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    goto :goto_0

    .line 352
    :cond_2
    sget-object v3, Landroid/car/utils/BootConfig;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 341
    :pswitch_3
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    if-ltz v3, :cond_3

    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    array-length v5, p1

    if-ge v3, v5, :cond_3

    .line 342
    iget v3, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    aget-byte v3, p1, v3

    iput v3, v2, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    goto/16 :goto_0

    .line 344
    :cond_3
    sget-object v3, Landroid/car/utils/BootConfig;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseDefineItem(Ljava/lang/String;)Landroid/car/utils/BootConfig$CfgItem;
    .locals 8

    .line 188
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "#"

    .line 189
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const-string v0, ","

    .line 192
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 193
    array-length v0, p0

    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x0

    .line 197
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    .line 198
    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x2

    .line 199
    aget-object v5, p0, v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/car/utils/BootConfig;->parseDefineType(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x4

    if-nez v4, :cond_2

    const/4 v3, 0x4

    .line 202
    :cond_2
    array-length v7, p0

    if-lt v7, v6, :cond_3

    .line 203
    aget-object p0, p0, v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 206
    :cond_3
    new-instance p0, Landroid/car/utils/BootConfig$CfgItem;

    invoke-direct {p0, v1, v4, v3, v5}, Landroid/car/utils/BootConfig$CfgItem;-><init>(Ljava/lang/String;III)V

    return-object p0
.end method

.method private static parseDefineType(Ljava/lang/String;)I
    .locals 8

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 166
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x6

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "TYPE_USHORT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v1, "TYPE_SHORT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v1, "TYPE_STR"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v1, "TYPE_INT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v1, "TYPE_UINT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_5
    const-string v1, "TYPE_CHAR"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_6
    const-string v1, "TYPE_BYTE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    return v0

    :pswitch_0
    return v7

    :pswitch_1
    return v2

    :pswitch_2
    return v3

    :pswitch_3
    return v4

    :pswitch_4
    return v7

    :pswitch_5
    return v5

    :pswitch_6
    return v6

    :sswitch_data_0
    .sparse-switch
        -0x39380113 -> :sswitch_6
        -0x3937cec5 -> :sswitch_5
        -0x392f9ac1 -> :sswitch_4
        0x669a54a -> :sswitch_3
        0x669cb8c -> :sswitch_2
        0x131fa317 -> :sswitch_1
        0x54d639cc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static writeFileInt(Ljava/lang/String;II)Z
    .locals 4

    .line 516
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    if-gez p1, :cond_0

    goto :goto_4

    :cond_0
    const/4 v0, 0x0

    .line 521
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    int-to-long p0, p1

    .line 522
    :try_start_1
    invoke-virtual {v2, p0, p1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 523
    sget-object p0, Landroid/car/utils/BootConfig;->sScratch:[B

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p0, v1, p2, p1}, Llibcore/io/Memory;->pokeInt([BIILjava/nio/ByteOrder;)V

    .line 524
    sget-object p0, Landroid/car/utils/BootConfig;->sScratch:[B

    const/4 p1, 0x4

    invoke-virtual {v2, p0, v1, p1}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 525
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 531
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    move-object v2, v0

    goto :goto_2

    :catch_1
    move-exception p0

    .line 527
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_1

    .line 531
    :try_start_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 533
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return v1

    :goto_2
    if-eqz v2, :cond_2

    .line 531
    :try_start_5
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 533
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 534
    :cond_2
    :goto_3
    throw p0

    :cond_3
    :goto_4
    return v1
.end method

.method private static writeFileOneByte(Ljava/lang/String;II)Z
    .locals 4

    .line 488
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    if-gez p1, :cond_0

    goto :goto_4

    :cond_0
    const/4 v0, 0x0

    .line 494
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    int-to-long p0, p1

    .line 495
    :try_start_1
    invoke-virtual {v2, p0, p1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 496
    invoke-virtual {v2, p2}, Ljava/io/RandomAccessFile;->write(I)V

    .line 497
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 503
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v0, v2

    goto :goto_2

    :catch_0
    move-exception p0

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    .line 499
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_1

    .line 503
    :try_start_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 505
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return v1

    :goto_2
    if-eqz v0, :cond_2

    .line 503
    :try_start_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 505
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 506
    :cond_2
    :goto_3
    throw p0

    :cond_3
    :goto_4
    return v1
.end method

.method private static writeFileShort(Ljava/lang/String;IS)Z
    .locals 4

    .line 542
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    if-gez p1, :cond_0

    goto :goto_4

    :cond_0
    const/4 v0, 0x0

    .line 547
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    int-to-long p0, p1

    .line 548
    :try_start_1
    invoke-virtual {v2, p0, p1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 549
    sget-object p0, Landroid/car/utils/BootConfig;->sScratch:[B

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p0, v1, p2, p1}, Llibcore/io/Memory;->pokeShort([BISLjava/nio/ByteOrder;)V

    .line 550
    sget-object p0, Landroid/car/utils/BootConfig;->sScratch:[B

    const/4 p1, 0x2

    invoke-virtual {v2, p0, v1, p1}, Ljava/io/RandomAccessFile;->write([BII)V

    .line 551
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 557
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    move-object v2, v0

    goto :goto_2

    :catch_1
    move-exception p0

    .line 553
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_1

    .line 557
    :try_start_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 559
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return v1

    :goto_2
    if-eqz v2, :cond_2

    .line 557
    :try_start_5
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 559
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 560
    :cond_2
    :goto_3
    throw p0

    :cond_3
    :goto_4
    return v1
.end method


# virtual methods
.method public dump()V
    .locals 1

    .line 377
    sget-object v0, Landroid/car/utils/BootConfig;->TAG:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/car/utils/BootConfig;->dump(Ljava/lang/String;)V

    return-void
.end method

.method public dump(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_0

    .line 382
    sget-object p1, Landroid/car/utils/BootConfig;->TAG:Ljava/lang/String;

    .line 384
    :cond_0
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/utils/BootConfig$CfgItem;

    .line 385
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dump:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/car/utils/BootConfig$CfgItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .locals 0

    .line 428
    invoke-virtual {p0, p1}, Landroid/car/utils/BootConfig;->getByte(Ljava/lang/String;)B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getByte(Ljava/lang/String;)B
    .locals 0

    .line 424
    invoke-virtual {p0, p1}, Landroid/car/utils/BootConfig;->getInt(Ljava/lang/String;)I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    return p1
.end method

.method public getInt(Ljava/lang/String;)I
    .locals 1

    .line 408
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BootConfig$CfgItem;

    if-eqz p1, :cond_0

    .line 410
    iget p1, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 416
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BootConfig$CfgItem;

    if-eqz p1, :cond_0

    .line 418
    iget-object p1, p1, Landroid/car/utils/BootConfig$CfgItem;->strValue:Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isValid()Z
    .locals 6

    .line 390
    iget-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/4 v1, 0x0

    .line 391
    aget-byte v2, v0, v1

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    const/16 v4, 0x69

    if-ne v3, v4, :cond_0

    const/4 v3, 0x2

    aget-byte v3, v0, v3

    const/16 v5, 0x51

    if-ne v3, v5, :cond_0

    const/4 v3, 0x3

    aget-byte v0, v0, v3

    if-ne v0, v4, :cond_0

    return v2

    :cond_0
    return v1
.end method

.method public loadAll()Z
    .locals 1

    .line 301
    sget-object v0, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/car/utils/BootConfig;->loadFromFile(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public loadFromFile(Ljava/lang/String;)Z
    .locals 3

    .line 305
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 p1, 0x0

    .line 306
    :try_start_1
    iget-object v1, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v1

    const/16 v2, 0x400

    if-ne v1, v2, :cond_0

    .line 308
    iget-object v1, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/car/utils/BootConfig;->parseCfgBuff([B)V

    .line 310
    :cond_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x1

    .line 312
    :try_start_2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    return p1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 305
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_1

    .line 312
    :try_start_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 313
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public reset()V
    .locals 4

    .line 398
    iget-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    .line 399
    iget-object v1, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    const/16 v1, 0x5a

    .line 400
    aput-byte v1, v0, v2

    const/16 v1, 0x69

    const/4 v2, 0x1

    .line 401
    aput-byte v1, v0, v2

    const/4 v2, 0x2

    const/16 v3, 0x51

    .line 402
    aput-byte v3, v0, v2

    const/4 v2, 0x3

    .line 403
    aput-byte v1, v0, v2

    return-void
.end method

.method public saveAll()Z
    .locals 1

    .line 319
    sget-object v0, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/car/utils/BootConfig;->saveToFile(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public saveToFile(Ljava/lang/String;)Z
    .locals 2

    .line 323
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 p1, 0x0

    .line 324
    :try_start_1
    iget-object v1, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 325
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 326
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x1

    .line 328
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    return p1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 323
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_0

    .line 328
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 329
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public setBoolean(Ljava/lang/String;ZZ)Z
    .locals 0

    int-to-byte p2, p2

    .line 471
    invoke-virtual {p0, p1, p2, p3}, Landroid/car/utils/BootConfig;->setByte(Ljava/lang/String;BZ)Z

    move-result p1

    return p1
.end method

.method public setByte(Ljava/lang/String;BZ)Z
    .locals 2

    .line 458
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BootConfig$CfgItem;

    if-eqz p1, :cond_1

    .line 460
    iput p2, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    .line 461
    iget-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    iget v1, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v0, v1, p2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_0

    .line 463
    sget-object p2, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    iget p3, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    iget p1, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    invoke-static {p2, p3, p1}, Landroid/car/utils/BootConfig;->writeFileOneByte(Ljava/lang/String;II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public setInt(Ljava/lang/String;IZ)Z
    .locals 2

    .line 432
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BootConfig$CfgItem;

    if-eqz p1, :cond_1

    .line 434
    iput p2, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    .line 435
    iget-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    iget v1, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-virtual {v0, v1, p2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_0

    .line 437
    sget-object p2, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    iget p3, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    iget p1, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    invoke-static {p2, p3, p1}, Landroid/car/utils/BootConfig;->writeFileInt(Ljava/lang/String;II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public setShort(Ljava/lang/String;IZ)Z
    .locals 2

    .line 445
    sget-object v0, Landroid/car/utils/BootConfig;->sCfgMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BootConfig$CfgItem;

    if-eqz p1, :cond_1

    .line 447
    iput p2, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    .line 448
    iget-object v0, p0, Landroid/car/utils/BootConfig;->mBuffer:Ljava/nio/ByteBuffer;

    iget v1, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    int-to-short p2, p2

    invoke-virtual {v0, v1, p2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_0

    .line 450
    sget-object p2, Landroid/car/utils/BootConfig;->DEV_CONFIG:Ljava/lang/String;

    iget p3, p1, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    iget p1, p1, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    int-to-short p1, p1

    invoke-static {p2, p3, p1}, Landroid/car/utils/BootConfig;->writeFileShort(Ljava/lang/String;IS)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
