.class public Landroid/car/touch_key/TouchKeyConfig$SlideKey;
.super Ljava/lang/Object;
.source "TouchKeyConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/touch_key/TouchKeyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SlideKey"
.end annotation


# instance fields
.field public backwardAliasKey:I

.field public backwardKey:I

.field public dir:I

.field public forwardAliasKey:I

.field public forwardKey:I

.field public maxX:I

.field public maxY:I

.field public minX:I

.field public minY:I

.field public range:I

.field public step:I


# direct methods
.method public constructor <init>(IIIIIIIIIII)V
    .locals 0

    .line 215
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    iput p1, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->dir:I

    .line 217
    iput p2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->minX:I

    .line 218
    iput p3, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->minY:I

    .line 219
    iput p4, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->maxX:I

    .line 220
    iput p5, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->maxY:I

    .line 221
    iput p6, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->range:I

    .line 222
    iput p7, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->step:I

    .line 223
    iput p8, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->forwardAliasKey:I

    .line 224
    iput p9, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->backwardAliasKey:I

    .line 225
    iput p10, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->forwardKey:I

    .line 226
    iput p11, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->backwardKey:I

    return-void
.end method

.method public static make(IIIIIIIIIII)Landroid/car/touch_key/TouchKeyConfig$SlideKey;
    .locals 13

    .line 238
    new-instance v12, Landroid/car/touch_key/TouchKeyConfig$SlideKey;

    move-object v0, v12

    move v1, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Landroid/car/touch_key/TouchKeyConfig$SlideKey;-><init>(IIIIIIIIIII)V

    return-object v12
.end method


# virtual methods
.method public getDirName()Ljava/lang/String;
    .locals 2

    .line 230
    iget v0, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->dir:I

    if-ltz v0, :cond_0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    .line 231
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->KEY_POS_NAME:[Ljava/lang/String;

    iget v1, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->dir:I

    aget-object v0, v0, v1

    return-object v0

    :cond_0
    const-string v0, "UNKNOWN"

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->getDirName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->minX:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->minY:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->maxX:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->maxY:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->range:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->step:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->forwardAliasKey:I

    .line 247
    invoke-static {v2}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->backwardAliasKey:I

    invoke-static {v2}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->forwardKey:I

    .line 248
    invoke-static {v2}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->backwardKey:I

    invoke-static {v1}, Landroid/car/touch_key/TouchKeyConfig;->getKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
