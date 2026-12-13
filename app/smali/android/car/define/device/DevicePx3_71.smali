.class public Landroid/car/define/device/DevicePx3_71;
.super Landroid/car/define/device/DeviceBase;
.source "DevicePx3_71.java"


# static fields
.field private static final DEV_BOOTLOGO:Ljava/lang/String; = "/dev/block/platform/emmc/by-name/logo"

.field private static final DEV_BOOT_CONFIG:Ljava/lang/String; = "/dev/block/platform/emmc/by-name/config"

.field private static final DEV_MISC:Ljava/lang/String; = "/dev/block/platform/emmc/by-name/misc"

.field private static final DEV_MMC:Ljava/lang/String; = "/dev/block/mmcblk0"

.field private static INSTANCE:Landroid/car/define/device/DevicePx3_71;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/car/define/device/DeviceBase;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/car/define/device/DeviceBase;
    .locals 1

    .line 11
    sget-object v0, Landroid/car/define/device/DevicePx3_71;->INSTANCE:Landroid/car/define/device/DevicePx3_71;

    if-nez v0, :cond_0

    .line 12
    new-instance v0, Landroid/car/define/device/DevicePx3_71;

    invoke-direct {v0}, Landroid/car/define/device/DevicePx3_71;-><init>()V

    sput-object v0, Landroid/car/define/device/DevicePx3_71;->INSTANCE:Landroid/car/define/device/DevicePx3_71;

    .line 14
    :cond_0
    sget-object v0, Landroid/car/define/device/DevicePx3_71;->INSTANCE:Landroid/car/define/device/DevicePx3_71;

    return-object v0
.end method


# virtual methods
.method public getBootConfigDevicePath()Ljava/lang/String;
    .locals 1

    const-string v0, "/dev/block/platform/emmc/by-name/config"

    return-object v0
.end method

.method public getBootLogoDevicePath()Ljava/lang/String;
    .locals 1

    const-string v0, "/dev/block/platform/emmc/by-name/logo"

    return-object v0
.end method

.method public getMiscDevicePath()Ljava/lang/String;
    .locals 1

    const-string v0, "/dev/block/platform/emmc/by-name/misc"

    return-object v0
.end method

.method public loadBootLogo(Landroid/content/Context;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 1

    const-string v0, "/dev/block/platform/emmc/by-name/logo"

    .line 32
    invoke-static {p1, v0}, Landroid/car/define/DeviceDefine;->loadBitmapFromRawDev(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    return-object p1
.end method
