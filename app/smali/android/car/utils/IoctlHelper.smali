.class public Landroid/car/utils/IoctlHelper;
.super Ljava/lang/Object;
.source "IoctlHelper.java"


# static fields
.field public static final IOCTL_ERROR:I = -0x64

.field public static final IOC_DIR_BITS:I = 0x2

.field public static final IOC_DIR_SHIFT:I = 0x1e

.field public static final IOC_NONE:I = 0x0

.field public static final IOC_NR_BITS:I = 0x8

.field public static final IOC_NR_SHIFT:I = 0x0

.field public static final IOC_READ:I = 0x2

.field public static final IOC_SIZE_BITS:I = 0xe

.field public static final IOC_SIZE_SHIFT:I = 0x10

.field public static final IOC_TYPE_BITS:I = 0x8

.field public static final IOC_TYPE_SHIFT:I = 0x8

.field public static final IOC_WRITE:I = 0x1

.field public static final O_APPEND:I = 0x8

.field public static final O_CREAT:I = 0x100

.field public static final O_EXCL:I = 0x400

.field public static final O_RDONLY:I = 0x0

.field public static final O_RDWR:I = 0x2

.field public static final O_TRUNC:I = 0x200

.field public static final O_WRONLY:I = 0x1

.field static sLibInitOk:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "car_ioctl_jni"

    .line 62
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 63
    sput-boolean v0, Landroid/car/utils/IoctlHelper;->sLibInitOk:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    .line 66
    sput-boolean v0, Landroid/car/utils/IoctlHelper;->sLibInitOk:Z

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final IO(II)I
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-static {v0, p0, p1, v0}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final IOC(IIII)I
    .locals 0

    shl-int/lit8 p0, p0, 0x1e

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x0

    or-int/2addr p0, p1

    shl-int/lit8 p1, p3, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method public static final IOR(III)I
    .locals 1

    const/4 v0, 0x2

    .line 47
    invoke-static {v0, p0, p1, p2}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final IOW(III)I
    .locals 1

    const/4 v0, 0x1

    .line 51
    invoke-static {v0, p0, p1, p2}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final IOWR(III)I
    .locals 1

    const/4 v0, 0x3

    .line 55
    invoke-static {v0, p0, p1, p2}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static close(I)I
    .locals 1

    .line 78
    sget-boolean v0, Landroid/car/utils/IoctlHelper;->sLibInitOk:Z

    if-eqz v0, :cond_0

    .line 79
    invoke-static {p0}, Landroid/car/utils/IoctlHelper;->native_close(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static ioctl(II[B)I
    .locals 1

    .line 85
    sget-boolean v0, Landroid/car/utils/IoctlHelper;->sLibInitOk:Z

    if-eqz v0, :cond_0

    .line 86
    invoke-static {p0, p1, p2}, Landroid/car/utils/IoctlHelper;->native_ioctl(II[B)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method private static native native_close(I)I
.end method

.method private static native native_ioctl(II[B)I
.end method

.method private static native native_open(Ljava/lang/String;I)I
.end method

.method public static open(Ljava/lang/String;I)I
    .locals 1

    .line 71
    sget-boolean v0, Landroid/car/utils/IoctlHelper;->sLibInitOk:Z

    if-eqz v0, :cond_0

    .line 72
    invoke-static {p0, p1}, Landroid/car/utils/IoctlHelper;->native_open(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method
