.class public Landroid/car/define/device/DeviceMtk8321_90;
.super Landroid/car/define/device/DeviceBase;
.source "DeviceMtk8321_90.java"


# static fields
.field private static final DEV_MISC:Ljava/lang/String;

.field private static INSTANCE:Landroid/car/define/device/DeviceMtk8321_90;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "para"

    .line 13
    invoke-static {v0}, Landroid/car/define/device/DeviceMtk8321_90;->makeBlockPathByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/device/DeviceMtk8321_90;->DEV_MISC:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/car/define/device/DeviceBase;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/car/define/device/DeviceBase;
    .locals 1

    .line 7
    sget-object v0, Landroid/car/define/device/DeviceMtk8321_90;->INSTANCE:Landroid/car/define/device/DeviceMtk8321_90;

    if-nez v0, :cond_0

    .line 8
    new-instance v0, Landroid/car/define/device/DeviceMtk8321_90;

    invoke-direct {v0}, Landroid/car/define/device/DeviceMtk8321_90;-><init>()V

    sput-object v0, Landroid/car/define/device/DeviceMtk8321_90;->INSTANCE:Landroid/car/define/device/DeviceMtk8321_90;

    .line 10
    :cond_0
    sget-object v0, Landroid/car/define/device/DeviceMtk8321_90;->INSTANCE:Landroid/car/define/device/DeviceMtk8321_90;

    return-object v0
.end method


# virtual methods
.method public getMiscDevicePath()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Landroid/car/define/device/DeviceMtk8321_90;->DEV_MISC:Ljava/lang/String;

    return-object v0
.end method
