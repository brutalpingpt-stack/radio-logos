.class public Landroid/car/touch_key/TouchKeyConfig$TouchKey;
.super Ljava/lang/Object;
.source "TouchKeyConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/touch_key/TouchKeyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TouchKey"
.end annotation


# instance fields
.field public aliasKey:I

.field public centerX:I

.field public centerY:I

.field public height:I

.field public keyIndex:I

.field public keyPos:I

.field public longKey:I

.field public shortKey:I

.field public width:I


# direct methods
.method public constructor <init>(III)V
    .locals 10

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v7, p1

    move v8, p2

    move v9, p3

    .line 112
    invoke-direct/range {v0 .. v9}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIIIII)V

    return-void
.end method

.method public constructor <init>(IIIIIII)V
    .locals 10

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    .line 108
    invoke-direct/range {v0 .. v9}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIIIII)V

    return-void
.end method

.method public constructor <init>(IIIIIIIII)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput p1, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyPos:I

    .line 97
    iput p2, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyIndex:I

    .line 98
    iput p3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    .line 99
    iput p4, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    .line 100
    iput p5, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->width:I

    .line 101
    iput p6, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->height:I

    .line 102
    iput p7, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    .line 103
    iput p8, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->longKey:I

    .line 104
    iput p9, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->aliasKey:I

    return-void
.end method

.method private getKeyString(Z)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 162
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasAliasKey()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getAliasKeyName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 165
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getKeyName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasLongKey()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getLongKeyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static makeIndexKey(II)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 11

    .line 189
    new-instance v10, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    const/4 v1, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    move v2, p0

    move v7, p1

    invoke-direct/range {v0 .. v9}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIIIII)V

    return-object v10
.end method

.method public static makeIndexKey(III)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 11

    .line 193
    new-instance v10, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    const/4 v1, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v0, v10

    move v2, p0

    move v7, p1

    move v8, p2

    invoke-direct/range {v0 .. v9}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIIIII)V

    return-object v10
.end method

.method public static makeIndexKey(IIII)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 11

    .line 197
    new-instance v10, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    const/4 v1, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v10

    move v2, p0

    move v7, p1

    move v8, p2

    move v9, p3

    invoke-direct/range {v0 .. v9}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIIIII)V

    return-object v10
.end method

.method public static makeKey(IIIII)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 9

    .line 177
    new-instance v8, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v8

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v7}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIII)V

    return-object v8
.end method

.method public static makeKey(IIIIII)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 9

    .line 181
    new-instance v8, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    const/4 v7, 0x0

    move-object v0, v8

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIII)V

    return-object v8
.end method

.method public static makeKey(IIIIIII)Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    .locals 9

    .line 185
    new-instance v8, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    move-object v0, v8

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;-><init>(IIIIIII)V

    return-object v8
.end method


# virtual methods
.method public getAliasKeyName()Ljava/lang/String;
    .locals 1

    .line 143
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->aliasKey:I

    invoke-static {v0}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKeyName()Ljava/lang/String;
    .locals 1

    .line 135
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    invoke-static {v0}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLongKeyName()Ljava/lang/String;
    .locals 1

    .line 139
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->longKey:I

    invoke-static {v0}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getPosName()Ljava/lang/String;
    .locals 2

    .line 116
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyPos:I

    if-ltz v0, :cond_0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    .line 117
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->KEY_POS_NAME:[Ljava/lang/String;

    iget v1, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyPos:I

    aget-object v0, v0, v1

    return-object v0

    :cond_0
    const-string v0, "UNKNOWN"

    return-object v0
.end method

.method public hasAliasKey()Z
    .locals 1

    .line 123
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->aliasKey:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasLongKey()Z
    .locals 1

    .line 127
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->longKey:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isIndexKey()Z
    .locals 2

    .line 131
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyPos:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPtInKey(II)Z
    .locals 3

    .line 147
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    iget v1, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->width:I

    div-int/lit8 v2, v1, 0x2

    sub-int v2, v0, v2

    if-le p1, v2, :cond_0

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    iget p1, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->height:I

    div-int/lit8 v1, v0, 0x2

    sub-int v1, p1, v1

    if-le p2, v1, :cond_0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toAliasString()Ljava/lang/String;
    .locals 2

    .line 170
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasAliasKey()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getAliasKeyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getKeyString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 152
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->isIndexKey()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, ","

    if-eqz v0, :cond_0

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getPosName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyIndex:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-direct {p0, v1}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getKeyString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 156
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getPosName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->width:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->height:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-direct {p0, v1}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->getKeyString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
