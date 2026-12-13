.class public Landroid/car/define/CarKeyDefine$CarKeyEvent;
.super Ljava/lang/Object;
.source "CarKeyDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/CarKeyDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CarKeyEvent"
.end annotation


# instance fields
.field private mAction:I

.field private mFlags:I

.field private mKeyCode:I

.field private mRepeatCount:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 411
    iput v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mKeyCode:I

    .line 412
    iput v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mAction:I

    .line 413
    iput v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mRepeatCount:I

    .line 414
    iput v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mFlags:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    iput p1, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mKeyCode:I

    .line 419
    iput p2, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mAction:I

    .line 420
    iput p3, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mRepeatCount:I

    .line 421
    iput p4, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mFlags:I

    return-void
.end method


# virtual methods
.method public final getAction()I
    .locals 1

    .line 429
    iget v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mAction:I

    return v0
.end method

.method public final getFlags()I
    .locals 1

    .line 437
    iget v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mFlags:I

    return v0
.end method

.method public final getKeyCode()I
    .locals 1

    .line 425
    iget v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mKeyCode:I

    return v0
.end method

.method public final getRepeatCount()I
    .locals 1

    .line 433
    iget v0, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mRepeatCount:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarKeyEvent{mKeyCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mKeyCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mAction:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRepeatCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mRepeatCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFlags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$CarKeyEvent;->mFlags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
