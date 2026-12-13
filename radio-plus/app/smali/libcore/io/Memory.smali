.class public final Llibcore/io/Memory;
.super Ljava/lang/Object;
.source "Memory.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native memmove(Ljava/lang/Object;ILjava/lang/Object;IJ)V
.end method

.method public static native peekByte(J)B
.end method

.method public static native peekByteArray(J[BII)V
.end method

.method public static native peekCharArray(J[CIIZ)V
.end method

.method public static native peekDoubleArray(J[DIIZ)V
.end method

.method public static native peekFloatArray(J[FIIZ)V
.end method

.method public static peekInt(JZ)I
    .locals 0

    .line 156
    invoke-static {p0, p1}, Llibcore/io/Memory;->peekIntNative(J)I

    move-result p0

    if-eqz p2, :cond_0

    .line 158
    invoke-static {p0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p0

    :cond_0
    return p0
.end method

.method public static peekInt([BILjava/nio/ByteOrder;)I
    .locals 1

    .line 46
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x1

    .line 47
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p1, v0

    aget-byte p0, p0, p2

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x0

    :goto_0
    or-int/2addr p0, p1

    return p0

    :cond_0
    add-int/lit8 p2, p1, 0x1

    .line 52
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p1, v0

    aget-byte p0, p0, p2

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    goto :goto_0
.end method

.method public static native peekIntArray(J[IIIZ)V
.end method

.method private static native peekIntNative(J)I
.end method

.method public static peekLong(JZ)J
    .locals 0

    .line 165
    invoke-static {p0, p1}, Llibcore/io/Memory;->peekLongNative(J)J

    move-result-wide p0

    if-eqz p2, :cond_0

    .line 167
    invoke-static {p0, p1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p0

    :cond_0
    return-wide p0
.end method

.method public static peekLong([BILjava/nio/ByteOrder;)J
    .locals 6

    .line 60
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const-wide v1, 0xffffffffL

    const/16 v3, 0x20

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x1

    .line 61
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p1, v0

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x0

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    .line 65
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v4, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p2, v0

    add-int/lit8 v0, v4, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr p2, v4

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x0

    or-int/2addr p0, p2

    int-to-long p1, p1

    shl-long/2addr p1, v3

    int-to-long v3, p0

    and-long/2addr v1, v3

    or-long/2addr p1, v1

    return-wide p1

    :cond_0
    add-int/lit8 p2, p1, 0x1

    .line 71
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p1, v0

    add-int/lit8 v0, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    add-int/lit8 p2, v0, 0x1

    .line 75
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x0

    add-int/lit8 v4, p2, 0x1

    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p2, v0

    add-int/lit8 v0, v4, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr p2, v4

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, p2

    int-to-long v4, p0

    shl-long v3, v4, v3

    int-to-long p0, p1

    and-long/2addr p0, v1

    or-long/2addr p0, v3

    return-wide p0
.end method

.method public static native peekLongArray(J[JIIZ)V
.end method

.method private static native peekLongNative(J)J
.end method

.method public static peekShort(JZ)S
    .locals 0

    .line 174
    invoke-static {p0, p1}, Llibcore/io/Memory;->peekShortNative(J)S

    move-result p0

    if-eqz p2, :cond_0

    .line 176
    invoke-static {p0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result p0

    :cond_0
    return p0
.end method

.method public static peekShort([BILjava/nio/ByteOrder;)S
    .locals 1

    .line 84
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p2, v0, :cond_0

    .line 85
    aget-byte p2, p0, p1

    shl-int/lit8 p2, p2, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    :goto_0
    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, p2

    int-to-short p0, p0

    return p0

    :cond_0
    add-int/lit8 p2, p1, 0x1

    .line 87
    aget-byte p2, p0, p2

    shl-int/lit8 p2, p2, 0x8

    aget-byte p0, p0, p1

    goto :goto_0
.end method

.method public static native peekShortArray(J[SIIZ)V
.end method

.method private static native peekShortNative(J)S
.end method

.method public static native pokeByte(JB)V
.end method

.method public static native pokeByteArray(J[BII)V
.end method

.method public static native pokeCharArray(J[CIIZ)V
.end method

.method public static native pokeDoubleArray(J[DIIZ)V
.end method

.method public static native pokeFloatArray(J[FIIZ)V
.end method

.method public static pokeInt(JIZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 194
    invoke-static {p2}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p2

    .line 196
    :cond_0
    invoke-static {p0, p1, p2}, Llibcore/io/Memory;->pokeIntNative(JI)V

    return-void
.end method

.method public static pokeInt([BIILjava/nio/ByteOrder;)V
    .locals 1

    .line 92
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p3, v0, :cond_0

    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 93
    aput-byte v0, p0, p1

    add-int/lit8 p1, p3, 0x1

    shr-int/lit8 v0, p2, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 94
    aput-byte v0, p0, p3

    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 95
    aput-byte v0, p0, p1

    shr-int/lit8 p1, p2, 0x0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 96
    aput-byte p1, p0, p3

    goto :goto_0

    :cond_0
    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 98
    aput-byte v0, p0, p1

    add-int/lit8 p1, p3, 0x1

    shr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 99
    aput-byte v0, p0, p3

    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 100
    aput-byte v0, p0, p1

    shr-int/lit8 p1, p2, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 101
    aput-byte p1, p0, p3

    :goto_0
    return-void
.end method

.method public static native pokeIntArray(J[IIIZ)V
.end method

.method private static native pokeIntNative(JI)V
.end method

.method public static pokeLong(JJZ)V
    .locals 0

    if-eqz p4, :cond_0

    .line 202
    invoke-static {p2, p3}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p2

    .line 204
    :cond_0
    invoke-static {p0, p1, p2, p3}, Llibcore/io/Memory;->pokeLongNative(JJ)V

    return-void
.end method

.method public static pokeLong([BIJLjava/nio/ByteOrder;)V
    .locals 3

    .line 106
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/16 v1, 0x20

    if-ne p4, v0, :cond_0

    shr-long v0, p2, v1

    long-to-int p4, v0

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p4, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 108
    aput-byte v1, p0, p1

    add-int/lit8 p1, v0, 0x1

    shr-int/lit8 v1, p4, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 109
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p4, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 110
    aput-byte v1, p0, p1

    add-int/lit8 p1, v0, 0x1

    shr-int/lit8 p4, p4, 0x0

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 111
    aput-byte p4, p0, v0

    long-to-int p3, p2

    add-int/lit8 p2, p1, 0x1

    shr-int/lit8 p4, p3, 0x18

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 113
    aput-byte p4, p0, p1

    add-int/lit8 p1, p2, 0x1

    shr-int/lit8 p4, p3, 0x10

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 114
    aput-byte p4, p0, p2

    add-int/lit8 p2, p1, 0x1

    shr-int/lit8 p4, p3, 0x8

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 115
    aput-byte p4, p0, p1

    shr-int/lit8 p1, p3, 0x0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 116
    aput-byte p1, p0, p2

    goto :goto_0

    :cond_0
    long-to-int p4, p2

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v2, p4, 0x0

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 119
    aput-byte v2, p0, p1

    add-int/lit8 p1, v0, 0x1

    shr-int/lit8 v2, p4, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 120
    aput-byte v2, p0, v0

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v2, p4, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    .line 121
    aput-byte v2, p0, p1

    add-int/lit8 p1, v0, 0x1

    shr-int/lit8 p4, p4, 0x18

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 122
    aput-byte p4, p0, v0

    shr-long/2addr p2, v1

    long-to-int p3, p2

    add-int/lit8 p2, p1, 0x1

    shr-int/lit8 p4, p3, 0x0

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 124
    aput-byte p4, p0, p1

    add-int/lit8 p1, p2, 0x1

    shr-int/lit8 p4, p3, 0x8

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 125
    aput-byte p4, p0, p2

    add-int/lit8 p2, p1, 0x1

    shr-int/lit8 p4, p3, 0x10

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    .line 126
    aput-byte p4, p0, p1

    shr-int/lit8 p1, p3, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 127
    aput-byte p1, p0, p2

    :goto_0
    return-void
.end method

.method public static native pokeLongArray(J[JIIZ)V
.end method

.method private static native pokeLongNative(JJ)V
.end method

.method public static pokeShort(JSZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 210
    invoke-static {p2}, Ljava/lang/Short;->reverseBytes(S)S

    move-result p2

    .line 212
    :cond_0
    invoke-static {p0, p1, p2}, Llibcore/io/Memory;->pokeShortNative(JS)V

    return-void
.end method

.method public static pokeShort([BISLjava/nio/ByteOrder;)V
    .locals 1

    .line 132
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p3, v0, :cond_0

    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 133
    aput-byte v0, p0, p1

    shr-int/lit8 p1, p2, 0x0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 134
    aput-byte p1, p0, p3

    goto :goto_0

    :cond_0
    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x0

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 136
    aput-byte v0, p0, p1

    shr-int/lit8 p1, p2, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 137
    aput-byte p1, p0, p3

    :goto_0
    return-void
.end method

.method public static native pokeShortArray(J[SIIZ)V
.end method

.method private static native pokeShortNative(JS)V
.end method

.method public static native unsafeBulkGet(Ljava/lang/Object;II[BIIZ)V
.end method

.method public static native unsafeBulkPut([BIILjava/lang/Object;IIZ)V
.end method
