.class public Landroid/car/define/RadioDefineV2$FreqRangeInfo;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefineV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FreqRangeInfo"
.end annotation


# static fields
.field static final KYE_BAND:Ljava/lang/String; = "band"

.field static final KYE_FREQ_MAX:Ljava/lang/String; = "freqMax"

.field static final KYE_FREQ_MIN:Ljava/lang/String; = "freqMin"

.field static final KYE_STEP:Ljava/lang/String; = "step"


# instance fields
.field public band:I

.field public freqMax:I

.field public freqMin:I

.field public step:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 342
    iput p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    .line 343
    iput p2, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    .line 344
    iput p3, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    .line 345
    iput p4, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    return-void
.end method


# virtual methods
.method public copyFrom(Landroid/car/define/RadioDefineV2$FreqRangeInfo;)V
    .locals 1

    .line 374
    iget v0, p1, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    .line 375
    iget v0, p1, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    .line 376
    iget v0, p1, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    .line 377
    iget p1, p1, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    iput p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    return-void
.end method

.method public getFreqForStepIndex(I)I
    .locals 2

    .line 407
    invoke-virtual {p0}, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->getStepCount()I

    move-result v0

    if-gez p1, :cond_0

    .line 409
    iget p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    return p1

    :cond_0
    if-le p1, v0, :cond_1

    .line 412
    iget p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    return p1

    .line 414
    :cond_1
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    mul-int p1, p1, v1

    add-int/2addr v0, p1

    return v0
.end method

.method public getRange()I
    .locals 2

    .line 396
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getStepCount()I
    .locals 3

    .line 400
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    if-eqz v0, :cond_0

    .line 401
    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    iget v2, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    sub-int/2addr v1, v2

    div-int/2addr v1, v0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 392
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public loadFromBundle(Landroid/os/Bundle;)V
    .locals 1

    if-eqz p1, :cond_0

    const-string v0, "band"

    .line 366
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    const-string v0, "step"

    .line 367
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    const-string v0, "freqMin"

    .line 368
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    const-string v0, "freqMax"

    .line 369
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    :cond_0
    return-void
.end method

.method public saveToBundle(Landroid/os/Bundle;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 357
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    const-string v1, "band"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 358
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    const-string v1, "step"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 359
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    const-string v1, "freqMin"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 360
    iget v0, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    const-string v1, "freqMax"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public set(IIII)V
    .locals 0

    .line 349
    iput p1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    .line 350
    iput p2, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    .line 351
    iput p3, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    .line 352
    iput p4, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FreqRangeInfo{band="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->band:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->step:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", freqMin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", freqMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;->freqMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
