.class public Landroid/car/utils/NumberUtils;
.super Ljava/lang/Object;
.source "NumberUtils.java"


# static fields
.field static final BINARY_STRING_TABLE:[Ljava/lang/String;

.field static final BITS_MASK:[I

.field static final HEX_LOWER_CHAR_TABLE:[C

.field static final HEX_UPPER_CHAR_TABLE:[C


# direct methods
.method static constructor <clinit>()V
    .locals 17

    const/16 v0, 0x10

    .line 123
    new-array v1, v0, [C

    fill-array-data v1, :array_0

    sput-object v1, Landroid/car/utils/NumberUtils;->HEX_UPPER_CHAR_TABLE:[C

    .line 126
    new-array v0, v0, [C

    fill-array-data v0, :array_1

    sput-object v0, Landroid/car/utils/NumberUtils;->HEX_LOWER_CHAR_TABLE:[C

    const-string v1, "0000"

    const-string v2, "0001"

    const-string v3, "0010"

    const-string v4, "0011"

    const-string v5, "0100"

    const-string v6, "0101"

    const-string v7, "0110"

    const-string v8, "0111"

    const-string v9, "1000"

    const-string v10, "1001"

    const-string v11, "1010"

    const-string v12, "1011"

    const-string v13, "1100"

    const-string v14, "1101"

    const-string v15, "1110"

    const-string v16, "1111"

    .line 162
    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/utils/NumberUtils;->BINARY_STRING_TABLE:[Ljava/lang/String;

    const/16 v0, 0x21

    .line 351
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Landroid/car/utils/NumberUtils;->BITS_MASK:[I

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data

    :array_1
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x1
        0x3
        0x7
        0xf
        0x1f
        0x3f
        0x7f
        0xff
        0x1ff
        0x3ff
        0x7ff
        0xfff
        0x1fff
        0x3fff
        0x7fff
        0xffff
        0x1ffff
        0x3ffff
        0x7ffff
        0xfffff
        0x1fffff
        0x3fffff
        0x7fffff
        0xffffff
        0x1ffffff
        0x3ffffff
        0x7ffffff
        0xfffffff
        0x1fffffff
        0x3fffffff    # 1.9999999f
        0x7fffffff
        -0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byteArrayCompare([BI[BII)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p4, :cond_1

    add-int v2, p1, v1

    .line 92
    aget-byte v2, p0, v2

    add-int v3, p3, v1

    aget-byte v3, p2, v3

    sub-int/2addr v2, v3

    if-eqz v2, :cond_0

    return v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static byteArrayFind([BIIB)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p0, :cond_2

    if-ltz p1, :cond_2

    if-lez p2, :cond_2

    .line 64
    array-length v0, p0

    if-lt v0, p2, :cond_2

    :goto_0
    if-ge p1, p2, :cond_1

    .line 70
    aget-byte v0, p0, p1

    if-ne v0, p3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_1
    return p1

    .line 65
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ByteArrayFind: array arg error !!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static byteArrayFind([BII[BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p1, :cond_4

    if-ltz p4, :cond_4

    if-ltz p2, :cond_4

    if-ltz p5, :cond_4

    .line 32
    array-length v0, p0

    if-lt v0, p2, :cond_3

    array-length v0, p3

    if-lt v0, p5, :cond_3

    sub-int/2addr p5, p4

    if-nez p5, :cond_0

    return p1

    :cond_0
    :goto_0
    sub-int v0, p2, p5

    add-int/lit8 v0, v0, 0x1

    if-ge p1, v0, :cond_2

    .line 42
    invoke-static {p0, p1, p3, p4, p5}, Landroid/car/utils/NumberUtils;->byteArrayCompare([BI[BII)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_1
    return p1

    .line 33
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ByteArrayFind: array size out of range!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 29
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ByteArrayFind: array size or offset < 0 !!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static byteArrayToBinaryString([BIILjava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

    if-ltz p1, :cond_2

    if-ltz p2, :cond_2

    add-int v0, p1, p2

    .line 189
    array-length v1, p0

    if-gt v0, v1, :cond_2

    if-nez p2, :cond_0

    const-string p0, ""

    return-object p0

    .line 197
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 198
    aget-byte v1, p0, v1

    invoke-static {v1}, Landroid/car/utils/NumberUtils;->byteToBinaryString(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p2, :cond_1

    .line 200
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int v2, p1, v1

    .line 201
    aget-byte v2, p0, v2

    invoke-static {v2}, Landroid/car/utils/NumberUtils;->byteToBinaryString(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 204
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ByteArrayToHexString arg error!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static byteArrayToBinaryString([BLjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 208
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1}, Landroid/car/utils/NumberUtils;->byteArrayToBinaryString([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static byteArrayToHexString([BIILjava/lang/String;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_2

    if-ltz p1, :cond_2

    if-ltz p2, :cond_2

    add-int v0, p1, p2

    .line 140
    array-length v1, p0

    if-gt v0, v1, :cond_2

    if-nez p2, :cond_0

    const-string p0, ""

    return-object p0

    .line 148
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 149
    aget-byte v1, p0, v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/car/utils/NumberUtils;->byteToHexString(BZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p2, :cond_1

    .line 151
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int v3, p1, v1

    .line 152
    aget-byte v3, p0, v3

    invoke-static {v3, v2}, Landroid/car/utils/NumberUtils;->byteToHexString(BZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 155
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 141
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ByteArrayToHexString arg error!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static byteArrayToHexString([BLjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 159
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1}, Landroid/car/utils/NumberUtils;->byteArrayToHexString([BIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static byteToBinaryString(B)Ljava/lang/String;
    .locals 3

    shr-int/lit8 v0, p0, 0x4

    and-int/lit8 v0, v0, 0xf

    and-int/lit8 p0, p0, 0xf

    .line 176
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/car/utils/NumberUtils;->BINARY_STRING_TABLE:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/car/utils/NumberUtils;->BINARY_STRING_TABLE:[Ljava/lang/String;

    aget-object p0, v0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static byteToHexString(BZ)Ljava/lang/String;
    .locals 4

    shr-int/lit8 v0, p0, 0x4

    and-int/lit8 v0, v0, 0xf

    and-int/lit8 p0, p0, 0xf

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz p1, :cond_0

    .line 111
    new-array p1, v3, [C

    sget-object v3, Landroid/car/utils/NumberUtils;->HEX_UPPER_CHAR_TABLE:[C

    aget-char v0, v3, v0

    aput-char v0, p1, v2

    aget-char p0, v3, p0

    aput-char p0, p1, v1

    .line 114
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([C)V

    return-object p0

    .line 116
    :cond_0
    new-array p1, v3, [C

    sget-object v3, Landroid/car/utils/NumberUtils;->HEX_LOWER_CHAR_TABLE:[C

    aget-char v0, v3, v0

    aput-char v0, p1, v2

    aget-char p0, v3, p0

    aput-char p0, p1, v1

    .line 119
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static clearBit(II)I
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p0, p1

    return p0
.end method

.method public static fixRange(BBB)B
    .locals 1

    if-le p1, p2, :cond_0

    move v0, p2

    move p2, p1

    move p1, v0

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    if-le p0, p2, :cond_2

    return p2

    :cond_2
    return p0
.end method

.method public static fixRange(CCC)C
    .locals 1

    if-le p1, p2, :cond_0

    move v0, p2

    move p2, p1

    move p1, v0

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    if-le p0, p2, :cond_2

    return p2

    :cond_2
    return p0
.end method

.method public static fixRange(DDD)D
    .locals 3

    cmpl-double v0, p2, p4

    if-lez v0, :cond_0

    move-wide v1, p2

    move-wide p2, p4

    move-wide p4, v1

    :cond_0
    cmpg-double v0, p0, p2

    if-gez v0, :cond_1

    return-wide p2

    :cond_1
    cmpl-double p2, p0, p4

    if-lez p2, :cond_2

    return-wide p4

    :cond_2
    return-wide p0
.end method

.method public static fixRange(FFF)F
    .locals 2

    cmpl-float v0, p1, p2

    if-lez v0, :cond_0

    move v1, p2

    move p2, p1

    move p1, v1

    :cond_0
    cmpg-float v0, p0, p1

    if-gez v0, :cond_1

    return p1

    :cond_1
    cmpl-float p1, p0, p2

    if-lez p1, :cond_2

    return p2

    :cond_2
    return p0
.end method

.method public static fixRange(III)I
    .locals 1

    if-le p1, p2, :cond_0

    move v0, p2

    move p2, p1

    move p1, v0

    :cond_0
    if-ge p0, p1, :cond_1

    return p1

    :cond_1
    if-le p0, p2, :cond_2

    return p2

    :cond_2
    return p0
.end method

.method public static fixRange(JJJ)J
    .locals 3

    cmp-long v0, p2, p4

    if-lez v0, :cond_0

    move-wide v1, p2

    move-wide p2, p4

    move-wide p4, v1

    :cond_0
    cmp-long v0, p0, p2

    if-gez v0, :cond_1

    return-wide p2

    :cond_1
    cmp-long p2, p0, p4

    if-lez p2, :cond_2

    return-wide p4

    :cond_2
    return-wide p0
.end method

.method public static getBitsValue(BII)I
    .locals 2

    if-ltz p2, :cond_0

    .line 376
    sget-object v0, Landroid/car/utils/NumberUtils;->BITS_MASK:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    shr-int/2addr p0, p1

    .line 377
    aget p1, v0, p2

    and-int/2addr p0, p1

    return p0

    .line 379
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "count must be 0~32"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getBitsValue(III)I
    .locals 2

    if-ltz p2, :cond_0

    .line 369
    sget-object v0, Landroid/car/utils/NumberUtils;->BITS_MASK:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    shr-int/2addr p0, p1

    .line 370
    aget p1, v0, p2

    and-int/2addr p0, p1

    return p0

    .line 372
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "count must be 0~32"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getByteValue(II)I
    .locals 0

    mul-int/lit8 p1, p1, 0x8

    shr-int/2addr p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static getByteValue(JI)I
    .locals 2

    mul-int/lit8 p2, p2, 0x8

    shr-long/2addr p0, p2

    const-wide/16 v0, 0xff

    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static getHighInt(J)I
    .locals 2

    const/16 v0, 0x20

    shr-long/2addr p0, v0

    const-wide/16 v0, -0x1

    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static getHighShort(I)I
    .locals 1

    shr-int/lit8 p0, p0, 0x10

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static getHighWord(I)I
    .locals 1

    shr-int/lit8 p0, p0, 0x10

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static getLowInt(J)I
    .locals 2

    const-wide/16 v0, -0x1

    and-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static getLowShort(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static getLowWord(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static intArrayToByteArray([I)[B
    .locals 3

    .line 218
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 219
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 220
    aget v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static intWriteToByteArray(I[BI)V
    .locals 2

    and-int/lit16 v0, p0, 0xff

    int-to-byte v0, v0

    .line 233
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 234
    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 235
    aput-byte v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    .line 236
    aput-byte p0, p1, p2

    return-void
.end method

.method public static integerDecode(Ljava/lang/String;I)I
    .locals 1

    .line 647
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 649
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p1
.end method

.method public static isInRange(BBB)Z
    .locals 0

    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isInRange(CCC)Z
    .locals 0

    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isInRange(FFF)Z
    .locals 0

    cmpl-float p1, p0, p1

    if-ltz p1, :cond_0

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isInRange(III)Z
    .locals 0

    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isInRange(JJJ)Z
    .locals 1

    cmp-long v0, p0, p2

    if-ltz v0, :cond_0

    cmp-long p2, p0, p4

    if-gtz p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static makeIntByByte(BBBB)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit16 p1, p3, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static makeIntByByte(IIII)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit16 p1, p3, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static makeIntByShort(II)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    shl-int/lit8 p0, p0, 0x10

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static makeIntByShort(SS)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    shl-int/lit8 p0, p0, 0x10

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static makeLongByByte(BBBBBBBB)J
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x38

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x30

    or-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    shl-int/lit8 p1, p1, 0x28

    or-int/2addr p0, p1

    and-int/lit16 p1, p3, 0xff

    shl-int/lit8 p1, p1, 0x20

    or-int/2addr p0, p1

    and-int/lit16 p1, p4, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    and-int/lit16 p1, p5, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int/lit16 p1, p6, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit16 p1, p7, 0xff

    or-int/2addr p0, p1

    int-to-long p0, p0

    return-wide p0
.end method

.method public static makeLongByInt(II)J
    .locals 0

    and-int/lit8 p0, p0, -0x1

    shl-int/lit8 p0, p0, 0x20

    and-int/lit8 p1, p1, -0x1

    or-int/2addr p0, p1

    int-to-long p0, p0

    return-wide p0
.end method

.method public static makeLongByShort(SSSS)J
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    shl-int/lit8 p0, p0, 0x18

    and-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int p1, p2, v0

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int p1, p3, v0

    or-int/2addr p0, p1

    int-to-long p0, p0

    return-wide p0
.end method

.method public static makeShort(BB)S
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    int-to-short p0, p0

    return p0
.end method

.method public static makeShort(II)S
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    int-to-short p0, p0

    return p0
.end method

.method public static parseBoolean(Ljava/lang/String;Z)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_5

    .line 584
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 585
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v2, 0x30

    if-eq p0, v2, :cond_3

    const/16 v2, 0x6e

    if-eq p0, v2, :cond_3

    const/16 v2, 0x4e

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x31

    if-eq p0, v0, :cond_4

    const/16 v0, 0x79

    if-eq p0, v0, :cond_4

    const/16 v0, 0x59

    if-ne p0, v0, :cond_5

    goto :goto_1

    .line 590
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_5

    const-string v2, "yes"

    .line 591
    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "true"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "on"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "no"

    .line 593
    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "false"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "off"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_3
    :goto_0
    const/4 p1, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p1, 0x1

    :cond_5
    :goto_2
    return p1
.end method

.method public static parseInt(Ljava/lang/String;I)I
    .locals 1

    .line 610
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 612
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p1
.end method

.method public static parseInt(Ljava/lang/String;II)I
    .locals 1

    .line 629
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 631
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p2
.end method

.method public static parseIntList(Ljava/lang/String;Ljava/lang/String;)[I
    .locals 3

    .line 664
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 668
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 669
    array-length p1, p0

    new-array p1, p1, [I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 670
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 671
    aget-object v2, p0, v1

    invoke-static {v2, v0}, Landroid/car/utils/NumberUtils;->integerDecode(Ljava/lang/String;I)I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static setBit(II)I
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    or-int/2addr p0, p1

    return p0
.end method

.method public static setBitsValue(IIII)I
    .locals 2

    if-ltz p2, :cond_0

    .line 392
    sget-object v0, Landroid/car/utils/NumberUtils;->BITS_MASK:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    .line 393
    aget v1, v0, p2

    shl-int/2addr v1, p1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p0, v1

    aget p2, v0, p2

    and-int/2addr p2, p3

    shl-int p1, p2, p1

    or-int/2addr p0, p1

    return p0

    .line 395
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "count must be 0~32"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static testBit(BI)Z
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static testBit(II)Z
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static testBit(JI)Z
    .locals 3

    const/4 v0, 0x1

    shl-int p2, v0, p2

    int-to-long v1, p2

    and-long/2addr p0, v1

    cmp-long p2, p0, v1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static testBit(SI)Z
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
