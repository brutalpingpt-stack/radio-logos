.class public Landroid/car/utils/ByteArray;
.super Ljava/lang/Object;
.source "ByteArray.java"


# static fields
.field private static final DEFAULT_CAPACITY:I = 0x20

.field protected static final TAG:Ljava/lang/String; = "ByteArray"


# instance fields
.field protected array:[B

.field protected capacity:I

.field protected position:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x20

    .line 36
    invoke-direct {p0, v0}, Landroid/car/utils/ByteArray;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_1

    const/16 v0, 0x20

    if-ge p1, v0, :cond_0

    const/16 p1, 0x20

    .line 53
    :cond_0
    new-array v0, p1, [B

    iput-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    .line 54
    iput p1, p0, Landroid/car/utils/ByteArray;->capacity:I

    return-void

    .line 46
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "capacity < 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static checkOffsetAndCount(III)V
    .locals 3

    or-int v0, p1, p2

    if-ltz v0, :cond_0

    if-gt p1, p0, :cond_0

    sub-int v0, p0, p1

    if-lt v0, p2, :cond_0

    return-void

    .line 267
    :cond_0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "; regionStart="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "; regionLength="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private declared-synchronized expand(I)V
    .locals 3

    monitor-enter p0

    .line 132
    :try_start_0
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    add-int/2addr v0, p1

    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    array-length v1, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gt v0, v1, :cond_0

    .line 133
    monitor-exit p0

    return-void

    .line 136
    :cond_0
    :try_start_1
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    add-int/2addr v0, p1

    mul-int/lit8 v0, v0, 0x2

    .line 137
    new-array p1, v0, [B

    .line 138
    iput v0, p0, Landroid/car/utils/ByteArray;->capacity:I

    .line 139
    iget-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v1, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    iput-object p1, p0, Landroid/car/utils/ByteArray;->array:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 141
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private testIndex(II)Z
    .locals 1

    if-ltz p1, :cond_1

    .line 154
    iget v0, p0, Landroid/car/utils/ByteArray;->capacity:I

    sub-int/2addr v0, p2

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public array()[B
    .locals 1

    .line 63
    iget-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    return-object v0
.end method

.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .line 262
    iget-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v1, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public capacity()I
    .locals 1

    .line 72
    iget v0, p0, Landroid/car/utils/ByteArray;->capacity:I

    return v0
.end method

.method public declared-synchronized compact(I)V
    .locals 3

    monitor-enter p0

    .line 113
    :try_start_0
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    mul-int/lit8 v0, v0, 0x2

    .line 114
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x20

    .line 115
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 117
    iget v0, p0, Landroid/car/utils/ByteArray;->capacity:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt p1, v0, :cond_0

    .line 118
    monitor-exit p0

    return-void

    .line 120
    :cond_0
    :try_start_1
    new-array v0, p1, [B

    .line 121
    iput p1, p0, Landroid/car/utils/ByteArray;->capacity:I

    .line 122
    iget-object p1, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v1, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 123
    iput-object v0, p0, Landroid/car/utils/ByteArray;->array:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 124
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized erase(I)V
    .locals 4

    monitor-enter p0

    if-ltz p1, :cond_0

    .line 246
    :try_start_0
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    if-le p1, v0, :cond_1

    .line 247
    :cond_0
    iget p1, p0, Landroid/car/utils/ByteArray;->position:I

    .line 249
    :cond_1
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    sub-int/2addr v0, p1

    if-lez v0, :cond_2

    .line 251
    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    iget-object v2, p0, Landroid/car/utils/ByteArray;->array:[B

    const/4 v3, 0x0

    invoke-static {v1, p1, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 253
    :cond_2
    iput v0, p0, Landroid/car/utils/ByteArray;->position:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public position()I
    .locals 1

    .line 81
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    return v0
.end method

.method public position(I)Landroid/car/utils/ByteArray;
    .locals 3

    if-ltz p1, :cond_0

    .line 91
    iget v0, p0, Landroid/car/utils/ByteArray;->capacity:I

    if-gt p1, v0, :cond_0

    .line 95
    iput p1, p0, Landroid/car/utils/ByteArray;->position:I

    return-object p0

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad position (capacity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/utils/ByteArray;->capacity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized put(I)V
    .locals 3

    monitor-enter p0

    .line 233
    :try_start_0
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    array-length v1, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 234
    invoke-direct {p0, v0}, Landroid/car/utils/ByteArray;->expand(I)V

    .line 236
    :cond_0
    iget-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v1, p0, Landroid/car/utils/ByteArray;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/car/utils/ByteArray;->position:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized put([B)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 224
    :try_start_0
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Landroid/car/utils/ByteArray;->put([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized put([BII)V
    .locals 2

    monitor-enter p0

    .line 209
    :try_start_0
    array-length v0, p1

    invoke-static {v0, p2, p3}, Landroid/car/utils/ByteArray;->checkOffsetAndCount(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_0

    .line 211
    monitor-exit p0

    return-void

    .line 213
    :cond_0
    :try_start_1
    invoke-direct {p0, p3}, Landroid/car/utils/ByteArray;->expand(I)V

    .line 214
    iget-object v0, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v1, p0, Landroid/car/utils/ByteArray;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 215
    iget p1, p0, Landroid/car/utils/ByteArray;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Landroid/car/utils/ByteArray;->position:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized reset()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 103
    :try_start_0
    iput v0, p0, Landroid/car/utils/ByteArray;->position:I

    .line 104
    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([BB)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public testIndex(I)Z
    .locals 1

    const/4 v0, 0x1

    .line 150
    invoke-direct {p0, p1, v0}, Landroid/car/utils/ByteArray;->testIndex(II)Z

    move-result p1

    return p1
.end method

.method public testLength(I)Z
    .locals 1

    .line 167
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    invoke-direct {p0, v0, p1}, Landroid/car/utils/ByteArray;->testIndex(II)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized toByteArray()[B
    .locals 4

    monitor-enter p0

    .line 176
    :try_start_0
    iget v0, p0, Landroid/car/utils/ByteArray;->position:I

    new-array v0, v0, [B

    .line 177
    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v2, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 187
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v2, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Ljava/lang/String;-><init>([BII)V

    return-object v0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 198
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Landroid/car/utils/ByteArray;->array:[B

    iget v2, p0, Landroid/car/utils/ByteArray;->position:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0
.end method
