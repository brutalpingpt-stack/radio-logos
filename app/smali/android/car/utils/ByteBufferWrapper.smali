.class public Landroid/car/utils/ByteBufferWrapper;
.super Ljava/lang/Object;
.source "ByteBufferWrapper.java"


# instance fields
.field final mBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 37
    iput-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    return-void

    .line 35
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "bb is null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static allocate(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 28
    new-instance v0, Landroid/car/utils/ByteBufferWrapper;

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/car/utils/ByteBufferWrapper;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method private getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-gez p1, :cond_0

    .line 542
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    .line 544
    :cond_0
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-le p1, v0, :cond_2

    if-nez p4, :cond_1

    return-object p3

    .line 546
    :cond_1
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1

    .line 551
    :cond_2
    new-array p1, p1, [B

    .line 552
    iget-object p3, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p3, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    if-nez p2, :cond_3

    .line 553
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    :cond_3
    new-instance p3, Ljava/lang/String;

    const/4 p4, 0x0

    array-length v0, p1

    invoke-direct {p3, p1, p4, v0, p2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    move-object p2, p3

    :goto_0
    return-object p2
.end method

.method public static wrap(Ljava/nio/ByteBuffer;)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 16
    new-instance v0, Landroid/car/utils/ByteBufferWrapper;

    invoke-direct {v0, p0}, Landroid/car/utils/ByteBufferWrapper;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public static wrap([B)Landroid/car/utils/ByteBufferWrapper;
    .locals 0

    .line 20
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Landroid/car/utils/ByteBufferWrapper;->wrap(Ljava/nio/ByteBuffer;)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p0

    return-object p0
.end method

.method public static wrap([BII)Landroid/car/utils/ByteBufferWrapper;
    .locals 0

    .line 24
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Landroid/car/utils/ByteBufferWrapper;->wrap(Ljava/nio/ByteBuffer;)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 53
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public arrayOffset()I
    .locals 1

    .line 57
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    return v0
.end method

.method public byteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 45
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public clear()Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 83
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    return-object p0
.end method

.method public compact()Ljava/nio/ByteBuffer;
    .locals 1

    .line 103
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public flip()Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 98
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object p0
.end method

.method public gb()B
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 135
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getByte()B

    move-result v0

    return v0
.end method

.method public gb(B)B
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 153
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getByte(B)B

    move-result p1

    return p1
.end method

.method public gba([B)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 169
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getByteArray([B)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public gba([BII)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 187
    invoke-virtual {p0, p1, p2, p3}, Landroid/car/utils/ByteBufferWrapper;->getByteArray([BII)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public gba(I)[B
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 207
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getByteArray(I)[B

    move-result-object p1

    return-object p1
.end method

.method public gbb()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 253
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getByteAsBoolean()Z

    move-result v0

    return v0
.end method

.method public gbb(Z)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 268
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getByteAsBoolean()Z

    move-result p1

    return p1
.end method

.method public gbi()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 221
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getByteAsInt()I

    move-result v0

    return v0
.end method

.method public gbi(I)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 239
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getByteAsInt(I)I

    move-result p1

    return p1
.end method

.method public gc()C
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 282
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getChar()C

    move-result v0

    return v0
.end method

.method public gd()D
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 392
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public gd(D)D
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 410
    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteBufferWrapper;->getDouble(D)D

    move-result-wide p1

    return-wide p1
.end method

.method public getByte()B
    .locals 1

    .line 125
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    return v0
.end method

.method public getByte(B)B
    .locals 2

    .line 139
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 140
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    :cond_0
    return p1
.end method

.method public getByteArray([B)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 157
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public getByteArray([BII)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 173
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public getByteArray(I)[B
    .locals 1

    if-ltz p1, :cond_0

    .line 191
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-gt p1, v0, :cond_0

    .line 194
    new-array p1, p1, [B

    .line 195
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p1

    .line 192
    :cond_0
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1
.end method

.method public getByteAsBoolean()Z
    .locals 1

    .line 243
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getByteAsInt()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getByteAsBoolean(Z)Z
    .locals 0

    .line 257
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getByteAsInt(I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getByteAsInt()I
    .locals 1

    .line 211
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getByteAsInt(I)I
    .locals 2

    .line 225
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 226
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    :cond_0
    return p1
.end method

.method public getChar()C
    .locals 1

    .line 272
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getChar()C

    move-result v0

    return v0
.end method

.method public getDouble()D
    .locals 2

    .line 382
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public getDouble(D)D
    .locals 2

    .line 396
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 397
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide p1

    :cond_0
    return-wide p1
.end method

.method public getFloat()F
    .locals 1

    .line 414
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public getFloat(F)F
    .locals 2

    .line 428
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 429
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result p1

    :cond_0
    return p1
.end method

.method public getInt()I
    .locals 1

    .line 286
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public getInt(I)I
    .locals 2

    .line 300
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 301
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    :cond_0
    return p1
.end method

.method public getLong()J
    .locals 2

    .line 446
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong(J)J
    .locals 2

    .line 460
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 461
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p1

    :cond_0
    return-wide p1
.end method

.method public getShort()S
    .locals 1

    .line 318
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public getShort(S)S
    .locals 2

    .line 332
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 333
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    :cond_0
    return p1
.end method

.method public getShortAsInt()I
    .locals 2

    .line 350
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getShortAsInt(I)I
    .locals 2

    .line 364
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 365
    iget-object p1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    :cond_0
    return p1
.end method

.method public getString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x1

    .line 478
    invoke-direct {p0, v1, v0, v0, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 487
    invoke-direct {p0, p1, v0, v0, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 505
    invoke-direct {p0, p1, v0, p2, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(ILjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 523
    invoke-direct {p0, p1, p2, v0, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(ILjava/nio/charset/Charset;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 532
    invoke-direct {p0, p1, p2, p3, v0}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 496
    invoke-direct {p0, v0, v1, p1, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 514
    invoke-direct {p0, v0, p1, v1, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gf()F
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 424
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getFloat()F

    move-result v0

    return v0
.end method

.method public gf(F)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 442
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getFloat(F)F

    move-result p1

    return p1
.end method

.method public gi()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 296
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getInt()I

    move-result v0

    return v0
.end method

.method public gi(I)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 314
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getInt(I)I

    move-result p1

    return p1
.end method

.method public gl()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 456
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public gl(J)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 474
    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteBufferWrapper;->getLong(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public gs()S
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 328
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getShort()S

    move-result v0

    return v0
.end method

.method public gs(S)S
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 346
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getShort(S)S

    move-result p1

    return p1
.end method

.method public gsi()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 360
    invoke-virtual {p0}, Landroid/car/utils/ByteBufferWrapper;->getShortAsInt()I

    move-result v0

    return v0
.end method

.method public gsi(I)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 378
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->getShortAsInt(I)I

    move-result p1

    return p1
.end method

.method public gstr()Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x1

    .line 483
    invoke-direct {p0, v1, v0, v0, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gstr(I)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 492
    invoke-direct {p0, p1, v0, v0, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gstr(ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 510
    invoke-direct {p0, p1, v0, p2, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gstr(ILjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 528
    invoke-direct {p0, p1, p2, v0, v1}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gstr(ILjava/nio/charset/Charset;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 537
    invoke-direct {p0, p1, p2, p3, v0}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gstr(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 501
    invoke-direct {p0, v0, v1, p1, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public gstr(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 519
    invoke-direct {p0, v0, p1, v1, v2}, Landroid/car/utils/ByteBufferWrapper;->getStringImpl(ILjava/nio/charset/Charset;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public limit()I
    .locals 1

    .line 74
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    return v0
.end method

.method public limit(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 78
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public final order(Ljava/nio/ByteOrder;)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 111
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public final order()Ljava/nio/ByteOrder;
    .locals 1

    .line 107
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    return-object v0
.end method

.method public pb(B)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 583
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putByte(B)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pb(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 573
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putByte(I)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pba([B)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 593
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putByteArray([B)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pba([BII)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 603
    invoke-virtual {p0, p1, p2, p3}, Landroid/car/utils/ByteBufferWrapper;->putByteArray([BII)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pc(C)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 613
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putChar(C)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pd(D)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 653
    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteBufferWrapper;->putDouble(D)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pf(F)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 663
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putFloat(F)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pi(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 633
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putInt(I)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pl(J)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 643
    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteBufferWrapper;->putLong(J)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public position()I
    .locals 1

    .line 65
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    return v0
.end method

.method public position(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 69
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public ps(S)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 623
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putShort(S)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public pstr(Ljava/lang/String;)Landroid/car/utils/ByteBufferWrapper;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 672
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putString(Ljava/lang/String;)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public put(Landroid/car/utils/ByteBufferWrapper;)Landroid/car/utils/ByteBufferWrapper;
    .locals 0

    .line 558
    invoke-virtual {p1}, Landroid/car/utils/ByteBufferWrapper;->byteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->put(Ljava/nio/ByteBuffer;)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/nio/ByteBuffer;)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 562
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putByte(B)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 577
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putByte(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 567
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putByteArray([B)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 587
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putByteArray([BII)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 597
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putChar(C)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 607
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putChar(C)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putDouble(D)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 647
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putFloat(F)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 657
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putInt(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 627
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putLong(J)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 637
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putShort(S)Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 617
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public putString(Ljava/lang/String;)Landroid/car/utils/ByteBufferWrapper;
    .locals 0

    .line 667
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/car/utils/ByteBufferWrapper;->putByteArray([B)Landroid/car/utils/ByteBufferWrapper;

    move-result-object p1

    return-object p1
.end method

.method public remaining()I
    .locals 1

    .line 61
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    return v0
.end method

.method public reset()Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 88
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    return-object p0
.end method

.method public rewind()Landroid/car/utils/ByteBufferWrapper;
    .locals 1

    .line 93
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    return-object p0
.end method

.method public seek(I)Landroid/car/utils/ByteBufferWrapper;
    .locals 2

    .line 116
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public testLen(I)Z
    .locals 1

    .line 121
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toBytes()[B
    .locals 3

    .line 676
    iget-object v0, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v1, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    iget-object v2, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Landroid/car/utils/ByteBufferWrapper;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0
.end method
