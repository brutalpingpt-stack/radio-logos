.class public Landroid/car/define/CarKeyDefine$ComboKey;
.super Ljava/lang/Object;
.source "CarKeyDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/CarKeyDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ComboKey"
.end annotation


# instance fields
.field public final longKey:I

.field public final shortKey:I


# direct methods
.method private constructor <init>(II)V
    .locals 0

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    iput p1, p0, Landroid/car/define/CarKeyDefine$ComboKey;->shortKey:I

    .line 348
    iput p2, p0, Landroid/car/define/CarKeyDefine$ComboKey;->longKey:I

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/CarKeyDefine$ComboKey;
    .locals 2

    .line 361
    invoke-static {p0}, Landroid/car/utils/NumberUtils;->getLowWord(I)I

    move-result v0

    .line 362
    invoke-static {p0}, Landroid/car/utils/NumberUtils;->getHighWord(I)I

    move-result p0

    .line 363
    new-instance v1, Landroid/car/define/CarKeyDefine$ComboKey;

    invoke-direct {v1, v0, p0}, Landroid/car/define/CarKeyDefine$ComboKey;-><init>(II)V

    return-object v1
.end method

.method public static make(II)Landroid/car/define/CarKeyDefine$ComboKey;
    .locals 1

    .line 385
    new-instance v0, Landroid/car/define/CarKeyDefine$ComboKey;

    invoke-direct {v0, p0, p1}, Landroid/car/define/CarKeyDefine$ComboKey;-><init>(II)V

    return-object v0
.end method

.method public static makeComboKeyValue(II)I
    .locals 0

    .line 374
    invoke-static {p1, p0}, Landroid/car/utils/NumberUtils;->makeIntByShort(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final getComboValue()I
    .locals 2

    .line 357
    iget v0, p0, Landroid/car/define/CarKeyDefine$ComboKey;->shortKey:I

    iget v1, p0, Landroid/car/define/CarKeyDefine$ComboKey;->longKey:I

    invoke-static {v0, v1}, Landroid/car/define/CarKeyDefine$ComboKey;->makeComboKeyValue(II)I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 389
    iget v0, p0, Landroid/car/define/CarKeyDefine$ComboKey;->shortKey:I

    if-nez v0, :cond_0

    iget v0, p0, Landroid/car/define/CarKeyDefine$ComboKey;->longKey:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ComboKey{short="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$ComboKey;->shortKey:I

    .line 395
    invoke-static {v1}, Landroid/car/define/CarKeyDefine;->getCarKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", long="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/CarKeyDefine$ComboKey;->longKey:I

    .line 396
    invoke-static {v1}, Landroid/car/define/CarKeyDefine;->getCarKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
