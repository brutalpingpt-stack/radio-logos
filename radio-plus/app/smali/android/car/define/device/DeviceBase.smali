.class public Landroid/car/define/device/DeviceBase;
.super Ljava/lang/Object;
.source "DeviceBase.java"


# static fields
.field private static final DEV_BOOTLOGO:Ljava/lang/String;

.field private static final DEV_BOOT_CONFIG:Ljava/lang/String;

.field private static final DEV_MISC:Ljava/lang/String;

.field private static INSTANCE:Landroid/car/define/device/DeviceBase;

.field private static final PART_BY_NAME_PATH:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "car.part_by_name_path"

    const-string v1, "/dev/block/by-name"

    .line 24
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/device/DeviceBase;->PART_BY_NAME_PATH:Ljava/lang/String;

    const-string v0, "misc"

    .line 30
    invoke-static {v0}, Landroid/car/define/device/DeviceBase;->makeBlockPathByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/device/DeviceBase;->DEV_MISC:Ljava/lang/String;

    const-string v0, "logo"

    .line 31
    invoke-static {v0}, Landroid/car/define/device/DeviceBase;->makeBlockPathByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/device/DeviceBase;->DEV_BOOTLOGO:Ljava/lang/String;

    const-string v0, "config"

    .line 32
    invoke-static {v0}, Landroid/car/define/device/DeviceBase;->makeBlockPathByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/device/DeviceBase;->DEV_BOOT_CONFIG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/car/define/device/DeviceBase;
    .locals 1

    .line 17
    sget-object v0, Landroid/car/define/device/DeviceBase;->INSTANCE:Landroid/car/define/device/DeviceBase;

    if-nez v0, :cond_0

    .line 18
    new-instance v0, Landroid/car/define/device/DeviceBase;

    invoke-direct {v0}, Landroid/car/define/device/DeviceBase;-><init>()V

    sput-object v0, Landroid/car/define/device/DeviceBase;->INSTANCE:Landroid/car/define/device/DeviceBase;

    .line 20
    :cond_0
    sget-object v0, Landroid/car/define/device/DeviceBase;->INSTANCE:Landroid/car/define/device/DeviceBase;

    return-object v0
.end method

.method public static makeBlockPathByName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 27
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/car/define/device/DeviceBase;->PART_BY_NAME_PATH:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBootConfigDevicePath()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Landroid/car/define/device/DeviceBase;->DEV_BOOT_CONFIG:Ljava/lang/String;

    return-object v0
.end method

.method public getBootLogoDevicePath()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Landroid/car/define/device/DeviceBase;->DEV_BOOTLOGO:Ljava/lang/String;

    return-object v0
.end method

.method public getMiscDevicePath()Ljava/lang/String;
    .locals 1

    .line 47
    sget-object v0, Landroid/car/define/device/DeviceBase;->DEV_MISC:Ljava/lang/String;

    return-object v0
.end method

.method public loadBootLogo(Landroid/content/Context;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 1

    .line 43
    sget-object v0, Landroid/car/define/device/DeviceBase;->DEV_BOOTLOGO:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/car/define/DeviceDefine;->loadBitmapFromRawDev(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    return-object p1
.end method
