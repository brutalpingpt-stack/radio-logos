.class public Landroid/car/define/device/DevicePx5_90;
.super Landroid/car/define/device/DeviceBase;
.source "DevicePx5_90.java"


# static fields
.field private static INSTANCE:Landroid/car/define/device/DevicePx5_90;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/car/define/device/DeviceBase;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/car/define/device/DeviceBase;
    .locals 1

    .line 7
    sget-object v0, Landroid/car/define/device/DevicePx5_90;->INSTANCE:Landroid/car/define/device/DevicePx5_90;

    if-nez v0, :cond_0

    .line 8
    new-instance v0, Landroid/car/define/device/DevicePx5_90;

    invoke-direct {v0}, Landroid/car/define/device/DevicePx5_90;-><init>()V

    sput-object v0, Landroid/car/define/device/DevicePx5_90;->INSTANCE:Landroid/car/define/device/DevicePx5_90;

    .line 10
    :cond_0
    sget-object v0, Landroid/car/define/device/DevicePx5_90;->INSTANCE:Landroid/car/define/device/DevicePx5_90;

    return-object v0
.end method
