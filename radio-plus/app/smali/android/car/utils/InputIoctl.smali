.class public Landroid/car/utils/InputIoctl;
.super Ljava/lang/Object;
.source "InputIoctl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/InputIoctl$AbsInfo;
    }
.end annotation


# static fields
.field public static final ABS_INFO_SIZE:I = 0x18

.field public static final ABS_MT_BLOB_ID:I = 0x38

.field public static final ABS_MT_ORIENTATION:I = 0x34

.field public static final ABS_MT_POSITION_X:I = 0x35

.field public static final ABS_MT_POSITION_Y:I = 0x36

.field public static final ABS_MT_TOOL_TYPE:I = 0x37

.field public static final ABS_MT_TOUCH_MAJOR:I = 0x30

.field public static final ABS_MT_TOUCH_MINOR:I = 0x31

.field public static final ABS_MT_TRACKING_ID:I = 0x39

.field public static final ABS_MT_WIDTH_MAJOR:I = 0x32

.field public static final ABS_MT_WIDTH_MINOR:I = 0x33

.field public static final ABS_X:I = 0x0

.field public static final ABS_Y:I = 0x1

.field public static final BTN_TOUCH:I = 0x14a

.field static final DEBUG:Z = true

.field public static final EV_ABS:I = 0x3

.field public static final EV_FF:I = 0x15

.field public static final EV_FF_STATUS:I = 0x17

.field public static final EV_KEY:I = 0x1

.field public static final EV_LED:I = 0x11

.field public static final EV_MAX:I = 0x1f

.field public static final EV_MSC:I = 0x4

.field public static final EV_PWR:I = 0x16

.field public static final EV_REL:I = 0x2

.field public static final EV_REP:I = 0x14

.field public static final EV_SND:I = 0x12

.field public static final EV_SW:I = 0x5

.field public static final EV_SYN:I = 0x0

.field public static final GT9XX_IOC_SET_MODE:I

.field static final GT9XX_PATH:Ljava/lang/String; = "/proc/gt9xx_config"

.field public static final INPUT_DIR:Ljava/lang/String; = "/dev/input/"

.field public static final SYN_MT_REPORT:I = 0x2

.field public static final SYN_REPORT:I = 0x0

.field static final TAG:Ljava/lang/String; = "InputIoctl"

.field public static final TOUCH_DOWN:I = 0x1

.field public static final TOUCH_MODE_NORMAL:I = 0x1

.field public static final TOUCH_MODE_STUDY:I = 0x2

.field public static final TOUCH_UP:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x45

    const/4 v1, 0x1

    const/4 v2, 0x4

    .line 23
    invoke-static {v0, v1, v2}, Landroid/car/utils/IoctlHelper;->IOW(III)I

    move-result v0

    sput v0, Landroid/car/utils/InputIoctl;->GT9XX_IOC_SET_MODE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final EVIOC_GABS(I)I
    .locals 3

    add-int/lit8 p0, p0, 0x40

    const/4 v0, 0x2

    const/16 v1, 0x45

    const/16 v2, 0x1e

    .line 111
    invoke-static {v0, v1, p0, v2}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final EVIOC_GBIT(II)I
    .locals 2

    add-int/lit8 p0, p0, 0x20

    const/4 v0, 0x2

    const/16 v1, 0x45

    .line 107
    invoke-static {v0, v1, p0, p1}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final EVIOC_GETNAME(I)I
    .locals 3

    const/4 v0, 0x2

    const/16 v1, 0x45

    const/4 v2, 0x6

    .line 103
    invoke-static {v0, v1, v2, p0}, Landroid/car/utils/IoctlHelper;->IOC(IIII)I

    move-result p0

    return p0
.end method

.method public static final getAbsInfo(II)Landroid/car/utils/InputIoctl$AbsInfo;
    .locals 4

    const/16 v0, 0x18

    .line 186
    new-array v0, v0, [B

    .line 187
    invoke-static {p1}, Landroid/car/utils/InputIoctl;->EVIOC_GABS(I)I

    move-result v1

    invoke-static {p0, v1, v0}, Landroid/car/utils/IoctlHelper;->ioctl(II[B)I

    move-result p0

    if-ltz p0, :cond_0

    .line 190
    sget-object v1, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAbsInfo: id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "(0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "), ret="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    new-instance p0, Landroid/car/utils/InputIoctl$AbsInfo;

    invoke-direct {p0}, Landroid/car/utils/InputIoctl$AbsInfo;-><init>()V

    .line 193
    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->id:I

    const/4 p1, 0x0

    .line 195
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->value:I

    const/4 p1, 0x4

    .line 197
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->min:I

    const/16 p1, 0x8

    .line 199
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->max:I

    const/16 p1, 0xc

    .line 201
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->fuzz:I

    const/16 p1, 0x10

    .line 203
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->flat:I

    const/16 p1, 0x14

    .line 205
    invoke-static {v0, p1}, Landroid/car/utils/InputIoctl;->getIntFromBuff_BE([BI)I

    move-result p1

    iput p1, p0, Landroid/car/utils/InputIoctl$AbsInfo;->resolution:I

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final getBits(II)I
    .locals 9

    const/16 v0, 0x10

    .line 146
    :goto_0
    new-array v1, v0, [B

    .line 147
    invoke-static {p1, v0}, Landroid/car/utils/InputIoctl;->EVIOC_GBIT(II)I

    move-result v2

    .line 148
    invoke-static {p0, v2, v1}, Landroid/car/utils/IoctlHelper;->ioctl(II[B)I

    move-result v2

    if-ge v2, v0, :cond_3

    .line 157
    sget-object v0, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getBits res="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", bits="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-static {v1, v4}, Landroid/car/utils/NumberUtils;->byteArrayToHexString([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    const/4 v4, 0x0

    :goto_2
    const/16 v5, 0x8

    if-ge v4, v5, :cond_1

    .line 162
    aget-byte v5, v1, v3

    const/4 v6, 0x1

    shl-int/2addr v6, v4

    and-int/2addr v5, v6

    if-eqz v5, :cond_0

    const/4 v5, 0x3

    if-ne p1, v5, :cond_0

    mul-int/lit8 v5, v3, 0x8

    add-int/2addr v5, v4

    .line 164
    invoke-static {p0, v5}, Landroid/car/utils/InputIoctl;->getAbsInfo(II)Landroid/car/utils/InputIoctl$AbsInfo;

    move-result-object v5

    .line 169
    sget-object v6, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Abs:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return v0

    :cond_3
    add-int/lit8 v0, v0, 0x10

    goto :goto_0
.end method

.method public static final getDeviceName(I)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x50

    .line 116
    new-array v0, v0, [B

    .line 117
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1}, Landroid/car/utils/InputIoctl;->EVIOC_GETNAME(I)I

    move-result v1

    invoke-static {p0, v1, v0}, Landroid/car/utils/IoctlHelper;->ioctl(II[B)I

    move-result p0

    if-lez p0, :cond_0

    .line 119
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    add-int/lit8 p0, p0, -0x1

    invoke-direct {v1, v0, v2, p0}, Ljava/lang/String;-><init>([BII)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public static final getDeviceName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 127
    :try_start_0
    invoke-static {p0, v0}, Landroid/car/utils/IoctlHelper;->open(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_1

    .line 129
    invoke-static {v1}, Landroid/car/utils/InputIoctl;->getDeviceName(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v1, :cond_0

    .line 135
    invoke-static {v1}, Landroid/car/utils/IoctlHelper;->close(I)I

    :cond_0
    return-object p0

    :cond_1
    if-ltz v1, :cond_3

    goto :goto_0

    :catchall_0
    move-exception p0

    if-ltz v1, :cond_2

    invoke-static {v1}, Landroid/car/utils/IoctlHelper;->close(I)I

    :cond_2
    throw p0

    :catch_0
    if-ltz v1, :cond_3

    :goto_0
    invoke-static {v1}, Landroid/car/utils/IoctlHelper;->close(I)I

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final getIntFromBuff_BE([BI)I
    .locals 3

    add-int/lit8 v0, p1, 0x3

    .line 182
    aget-byte v0, p0, v0

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    aget-byte p0, p0, p1

    invoke-static {v0, v1, v2, p0}, Landroid/car/utils/NumberUtils;->makeIntByByte(BBBB)I

    move-result p0

    return p0
.end method

.method public static final getIntFromBuff_LE([BI)I
    .locals 3

    .line 178
    aget-byte v0, p0, p1

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    invoke-static {v0, v1, v2, p0}, Landroid/car/utils/NumberUtils;->makeIntByByte(BBBB)I

    move-result p0

    return p0
.end method

.method public static getTouchInputDevicePath()Ljava/lang/String;
    .locals 8

    .line 252
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/dev/input/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 253
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 254
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 255
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/car/utils/InputIoctl;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 256
    sget-object v5, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDeviceName:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "goodix-ts"

    .line 257
    invoke-static {v5, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 258
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 262
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getTouchStudyDevicePath()Ljava/lang/String;
    .locals 8

    .line 235
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/dev/input/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 237
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 238
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/car/utils/InputIoctl;->getDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 239
    sget-object v5, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDeviceName:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "touch_study"

    .line 240
    invoke-static {v5, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 241
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 245
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static setTouchMode(I)Z
    .locals 4

    const-string v0, "/proc/gt9xx_config"

    const/4 v1, 0x2

    .line 216
    invoke-static {v0, v1}, Landroid/car/utils/IoctlHelper;->open(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    const/4 v2, 0x4

    .line 219
    invoke-static {v2}, Landroid/car/utils/ByteBufferWrapper;->allocate(I)Landroid/car/utils/ByteBufferWrapper;

    move-result-object v2

    .line 220
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Landroid/car/utils/ByteBufferWrapper;->order(Ljava/nio/ByteOrder;)Landroid/car/utils/ByteBufferWrapper;

    .line 221
    invoke-virtual {v2, p0}, Landroid/car/utils/ByteBufferWrapper;->putInt(I)Landroid/car/utils/ByteBufferWrapper;

    .line 222
    invoke-virtual {v2}, Landroid/car/utils/ByteBufferWrapper;->flip()Landroid/car/utils/ByteBufferWrapper;

    .line 223
    sget p0, Landroid/car/utils/InputIoctl;->GT9XX_IOC_SET_MODE:I

    invoke-virtual {v2}, Landroid/car/utils/ByteBufferWrapper;->toBytes()[B

    move-result-object v2

    invoke-static {v0, p0, v2}, Landroid/car/utils/IoctlHelper;->ioctl(II[B)I

    move-result p0

    .line 224
    invoke-static {v0}, Landroid/car/utils/IoctlHelper;->close(I)I

    goto :goto_0

    .line 226
    :cond_0
    sget-object p0, Landroid/car/utils/InputIoctl;->TAG:Ljava/lang/String;

    const-string v0, "setTouchMode fail! open device error!!!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method
