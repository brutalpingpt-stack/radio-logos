.class final Landroid/car/utils/ByteArrayBuffer;
.super Ljava/lang/Object;
.source "ByteArrayBuffer.java"


# instance fields
.field final arrayOffset:I

.field final backingArray:[B

.field capacity:I

.field private final isReadOnly:Z

.field limit:I

.field order:Ljava/nio/ByteOrder;

.field position:I


# direct methods
.method private constructor <init>(I[BIZ)V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    .line 50
    iput p1, p0, Landroid/car/utils/ByteArrayBuffer;->capacity:I

    .line 51
    iput-object p2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    .line 52
    iput p3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    .line 53
    iput-boolean p4, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    add-int p4, p3, p1

    .line 54
    array-length v0, p2

    if-gt p4, v0, :cond_0

    return-void

    .line 55
    :cond_0
    new-instance p4, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "backingArray.length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", capacity="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", arrayOffset="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p4
.end method

.method constructor <init>([B)V
    .locals 2

    .line 46
    array-length v0, p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v1}, Landroid/car/utils/ByteArrayBuffer;-><init>(I[BIZ)V

    return-void
.end method

.method private static copy(Landroid/car/utils/ByteArrayBuffer;Z)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 61
    new-instance v0, Landroid/car/utils/ByteArrayBuffer;

    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->capacity()I

    move-result v1

    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/car/utils/ByteArrayBuffer;-><init>(I[BIZ)V

    .line 62
    iget p1, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    iput p1, v0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    .line 63
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->position()I

    move-result p0

    iput p0, v0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object v0
.end method


# virtual methods
.method public asReadOnlyBuffer()Landroid/car/utils/ByteArrayBuffer;
    .locals 1

    const/4 v0, 0x1

    .line 96
    invoke-static {p0, v0}, Landroid/car/utils/ByteArrayBuffer;->copy(Landroid/car/utils/ByteArrayBuffer;Z)Landroid/car/utils/ByteArrayBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final capacity()I
    .locals 1

    .line 73
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->capacity:I

    return v0
.end method

.method checkGetBounds(IIII)I
    .locals 2

    mul-int p1, p1, p4

    or-int v0, p3, p4

    if-ltz v0, :cond_1

    if-gt p3, p2, :cond_1

    sub-int v0, p2, p3

    if-lt v0, p4, :cond_1

    .line 503
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result p2

    if-gt p1, p2, :cond_0

    return p1

    .line 504
    :cond_0
    new-instance p1, Ljava/nio/BufferUnderflowException;

    invoke-direct {p1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw p1

    .line 500
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", count="

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", length="

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method checkIndex(I)V
    .locals 3

    if-ltz p1, :cond_0

    .line 482
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-ge p1, v0, :cond_0

    return-void

    .line 483
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", limit="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method checkIndex(II)V
    .locals 3

    if-ltz p1, :cond_0

    .line 491
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    sub-int/2addr v0, p2

    if-gt p1, v0, :cond_0

    return-void

    .line 492
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", limit="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", size of type="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method checkPutBounds(IIII)I
    .locals 2

    mul-int p1, p1, p4

    or-int v0, p3, p4

    if-ltz v0, :cond_2

    if-gt p3, p2, :cond_2

    sub-int v0, p2, p3

    if-lt v0, p4, :cond_2

    .line 515
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result p2

    if-gt p1, p2, :cond_1

    .line 518
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->isReadOnly()Z

    move-result p2

    if-nez p2, :cond_0

    return p1

    .line 519
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1

    .line 516
    :cond_1
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 512
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", count="

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", length="

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method checkStartEndRemaining(II)V
    .locals 3

    if-lt p2, p1, :cond_0

    if-ltz p1, :cond_0

    .line 525
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result v0

    if-gt p2, v0, :cond_0

    return-void

    .line 526
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", end="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", remaining()="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 527
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public compact()Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 100
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    .line 103
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result v3

    invoke-static {v0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 104
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    sub-int/2addr v0, v1

    iput v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    .line 105
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->capacity:I

    iput v0, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    return-object p0

    .line 101
    :cond_0
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0
.end method

.method public duplicate()Landroid/car/utils/ByteArrayBuffer;
    .locals 1

    .line 111
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    invoke-static {p0, v0}, Landroid/car/utils/ByteArrayBuffer;->copy(Landroid/car/utils/ByteArrayBuffer;Z)Landroid/car/utils/ByteArrayBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final get()B
    .locals 4

    .line 194
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-eq v0, v1, :cond_0

    .line 197
    iget-object v1, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr v2, v0

    aget-byte v0, v1, v2

    return v0

    .line 195
    :cond_0
    new-instance v0, Ljava/nio/BufferUnderflowException;

    invoke-direct {v0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v0
.end method

.method public final get(I)B
    .locals 2

    .line 202
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(I)V

    .line 203
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    return p1
.end method

.method public final get([BII)Landroid/car/utils/ByteArrayBuffer;
    .locals 3

    .line 150
    array-length v0, p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0, p2, p3}, Landroid/car/utils/ByteArrayBuffer;->checkGetBounds(IIII)I

    .line 151
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr v1, v2

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 152
    iget p1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0
.end method

.method public final getChar()C
    .locals 4

    .line 208
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x2

    .line 209
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 212
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, v0}, Llibcore/io/Memory;->peekShort([BILjava/nio/ByteOrder;)S

    move-result v0

    int-to-char v0, v0

    .line 213
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return v0

    .line 210
    :cond_0
    new-instance v0, Ljava/nio/BufferUnderflowException;

    invoke-direct {v0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v0
.end method

.method public final getChar(I)C
    .locals 2

    const/4 v0, 0x2

    .line 219
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 220
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p1}, Llibcore/io/Memory;->peekShort([BILjava/nio/ByteOrder;)S

    move-result p1

    int-to-char p1, p1

    return p1
.end method

.method public final getDouble()D
    .locals 2

    .line 225
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public final getDouble(I)D
    .locals 2

    .line 230
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteArrayBuffer;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public final getFloat()F
    .locals 1

    .line 235
    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public final getFloat(I)F
    .locals 0

    .line 240
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteArrayBuffer;->getInt(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method

.method public final getInt()I
    .locals 4

    .line 245
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x4

    .line 246
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 249
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, v0}, Llibcore/io/Memory;->peekInt([BILjava/nio/ByteOrder;)I

    move-result v0

    .line 250
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return v0

    .line 247
    :cond_0
    new-instance v0, Ljava/nio/BufferUnderflowException;

    invoke-direct {v0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v0
.end method

.method public final getInt(I)I
    .locals 2

    const/4 v0, 0x4

    .line 256
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 257
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p1}, Llibcore/io/Memory;->peekInt([BILjava/nio/ByteOrder;)I

    move-result p1

    return p1
.end method

.method public final getLong()J
    .locals 4

    .line 262
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x8

    .line 263
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 266
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, v0}, Llibcore/io/Memory;->peekLong([BILjava/nio/ByteOrder;)J

    move-result-wide v2

    .line 267
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-wide v2

    .line 264
    :cond_0
    new-instance v0, Ljava/nio/BufferUnderflowException;

    invoke-direct {v0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v0
.end method

.method public final getLong(I)J
    .locals 2

    const/16 v0, 0x8

    .line 273
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 274
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p1}, Llibcore/io/Memory;->peekLong([BILjava/nio/ByteOrder;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getShort()S
    .locals 4

    .line 279
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x2

    .line 280
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 283
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, v0}, Llibcore/io/Memory;->peekShort([BILjava/nio/ByteOrder;)S

    move-result v0

    .line 284
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return v0

    .line 281
    :cond_0
    new-instance v0, Ljava/nio/BufferUnderflowException;

    invoke-direct {v0}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v0
.end method

.method public final getShort(I)S
    .locals 2

    const/4 v0, 0x2

    .line 290
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 291
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p1}, Llibcore/io/Memory;->peekShort([BILjava/nio/ByteOrder;)S

    move-result p1

    return p1
.end method

.method public isReadOnly()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    return v0
.end method

.method public final position()I
    .locals 1

    .line 92
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return v0
.end method

.method protectedArray()[B
    .locals 1

    .line 126
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    .line 129
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    return-object v0

    .line 127
    :cond_0
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0
.end method

.method protectedArrayOffset()I
    .locals 1

    .line 134
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    .line 137
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    return v0

    .line 135
    :cond_0
    new-instance v0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {v0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw v0
.end method

.method protectedHasArray()Z
    .locals 1

    .line 142
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public put(B)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 295
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_1

    .line 298
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-eq v0, v1, :cond_0

    .line 301
    iget-object v1, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr v2, v0

    aput-byte p1, v1, v2

    return-object p0

    .line 299
    :cond_0
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 296
    :cond_1
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public put(IB)Landroid/car/utils/ByteArrayBuffer;
    .locals 2

    .line 307
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    .line 310
    invoke-virtual {p0, p1}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(I)V

    .line 311
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    aput-byte p2, v0, v1

    return-object p0

    .line 308
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public put([BII)Landroid/car/utils/ByteArrayBuffer;
    .locals 3

    .line 317
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 320
    array-length v1, p1

    invoke-virtual {p0, v0, v1, p2, p3}, Landroid/car/utils/ByteArrayBuffer;->checkPutBounds(IIII)I

    .line 321
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr v1, v2

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 322
    iget p1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0

    .line 318
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putChar(C)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 374
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_1

    .line 377
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x2

    .line 378
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 381
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    int-to-short p1, p1

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, p1, v0}, Llibcore/io/Memory;->pokeShort([BISLjava/nio/ByteOrder;)V

    .line 382
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0

    .line 379
    :cond_0
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 375
    :cond_1
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putChar(IC)Landroid/car/utils/ByteArrayBuffer;
    .locals 2

    .line 364
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x2

    .line 367
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 368
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    int-to-short p1, p2

    iget-object p2, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p1, p2}, Llibcore/io/Memory;->pokeShort([BISLjava/nio/ByteOrder;)V

    return-object p0

    .line 365
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putDouble(D)Landroid/car/utils/ByteArrayBuffer;
    .locals 0

    .line 388
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteArrayBuffer;->putLong(J)Landroid/car/utils/ByteArrayBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putDouble(ID)Landroid/car/utils/ByteArrayBuffer;
    .locals 0

    .line 393
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Landroid/car/utils/ByteArrayBuffer;->putLong(IJ)Landroid/car/utils/ByteArrayBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putFloat(F)Landroid/car/utils/ByteArrayBuffer;
    .locals 0

    .line 398
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/utils/ByteArrayBuffer;->putInt(I)Landroid/car/utils/ByteArrayBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putFloat(IF)Landroid/car/utils/ByteArrayBuffer;
    .locals 0

    .line 403
    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/car/utils/ByteArrayBuffer;->putInt(II)Landroid/car/utils/ByteArrayBuffer;

    move-result-object p1

    return-object p1
.end method

.method public putInt(I)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 408
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_1

    .line 411
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x4

    .line 412
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 415
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, p1, v0}, Llibcore/io/Memory;->pokeInt([BIILjava/nio/ByteOrder;)V

    .line 416
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0

    .line 413
    :cond_0
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 409
    :cond_1
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putInt(II)Landroid/car/utils/ByteArrayBuffer;
    .locals 2

    .line 422
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x4

    .line 425
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 426
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p2, p1}, Llibcore/io/Memory;->pokeInt([BIILjava/nio/ByteOrder;)V

    return-object p0

    .line 423
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putLong(IJ)Landroid/car/utils/ByteArrayBuffer;
    .locals 2

    .line 432
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    const/16 v0, 0x8

    .line 435
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 436
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p2, p3, p1}, Llibcore/io/Memory;->pokeLong([BIJLjava/nio/ByteOrder;)V

    return-object p0

    .line 433
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putLong(J)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 442
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_1

    .line 445
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x8

    .line 446
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 449
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, p1, p2, v0}, Llibcore/io/Memory;->pokeLong([BIJLjava/nio/ByteOrder;)V

    .line 450
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0

    .line 447
    :cond_0
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 443
    :cond_1
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putShort(IS)Landroid/car/utils/ByteArrayBuffer;
    .locals 2

    .line 456
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x2

    .line 459
    invoke-virtual {p0, p1, v0}, Landroid/car/utils/ByteArrayBuffer;->checkIndex(II)V

    .line 460
    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v1, p1

    iget-object p1, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v0, v1, p2, p1}, Llibcore/io/Memory;->pokeShort([BISLjava/nio/ByteOrder;)V

    return-object p0

    .line 457
    :cond_0
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public putShort(S)Landroid/car/utils/ByteArrayBuffer;
    .locals 4

    .line 466
    iget-boolean v0, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    if-nez v0, :cond_1

    .line 469
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/lit8 v1, v0, 0x2

    .line 470
    iget v2, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    if-gt v1, v2, :cond_0

    .line 473
    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    add-int/2addr v3, v0

    iget-object v0, p0, Landroid/car/utils/ByteArrayBuffer;->order:Ljava/nio/ByteOrder;

    invoke-static {v2, v3, p1, v0}, Llibcore/io/Memory;->pokeShort([BISLjava/nio/ByteOrder;)V

    .line 474
    iput v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    return-object p0

    .line 471
    :cond_0
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw p1

    .line 467
    :cond_1
    new-instance p1, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p1}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p1
.end method

.method public final remaining()I
    .locals 2

    .line 83
    iget v0, p0, Landroid/car/utils/ByteArrayBuffer;->limit:I

    iget v1, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public slice()Landroid/car/utils/ByteArrayBuffer;
    .locals 5

    .line 116
    new-instance v0, Landroid/car/utils/ByteArrayBuffer;

    invoke-virtual {p0}, Landroid/car/utils/ByteArrayBuffer;->remaining()I

    move-result v1

    iget-object v2, p0, Landroid/car/utils/ByteArrayBuffer;->backingArray:[B

    iget v3, p0, Landroid/car/utils/ByteArrayBuffer;->arrayOffset:I

    iget v4, p0, Landroid/car/utils/ByteArrayBuffer;->position:I

    add-int/2addr v3, v4

    iget-boolean v4, p0, Landroid/car/utils/ByteArrayBuffer;->isReadOnly:Z

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/car/utils/ByteArrayBuffer;-><init>(I[BIZ)V

    return-object v0
.end method
