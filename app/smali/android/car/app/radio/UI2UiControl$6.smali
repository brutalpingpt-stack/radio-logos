.class Landroid/car/app/radio/UI2UiControl$6;
.super Ljava/lang/Object;
.source "UI2UiControl.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/app/radio/UI2UiControl;->initUI()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/UI2UiControl;


# direct methods
.method constructor <init>(Landroid/car/app/radio/UI2UiControl;)V
    .locals 0

    .line 315
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    if-eqz p3, :cond_1

    .line 321
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-static {p1}, Landroid/car/app/radio/UI2UiControl;->access$000(Landroid/car/app/radio/UI2UiControl;)Z

    move-result p1

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 322
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget p1, p1, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int/lit8 v1, v1, 0xa

    div-int v1, p2, v1

    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v2, v2, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int/lit8 v2, v2, 0xa

    mul-int v1, v1, v2

    add-int/2addr p1, v1

    .line 324
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    div-int/lit8 v3, p1, 0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, p3

    rem-int/lit8 p3, p1, 0x64

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v2, v0

    const-string p3, "%d.%02d"

    invoke-static {v1, p3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 325
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-static {v0}, Landroid/car/app/radio/UI2UiControl;->access$100(Landroid/car/app/radio/UI2UiControl;)Landroid/car/app/radio/ImageNumberView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/car/app/radio/ImageNumberView;->setNumber(Ljava/lang/String;)V

    goto :goto_0

    .line 328
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget p1, p1, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int v1, p2, v1

    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v2, v2, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    mul-int v1, v1, v2

    add-int/2addr p1, v1

    .line 329
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, p3

    const-string p3, "%d"

    invoke-static {v1, p3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 330
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-static {v0}, Landroid/car/app/radio/UI2UiControl;->access$100(Landroid/car/app/radio/UI2UiControl;)Landroid/car/app/radio/ImageNumberView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/car/app/radio/ImageNumberView;->setNumber(Ljava/lang/String;)V

    .line 333
    :goto_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iput-object p3, v0, Landroid/car/app/radio/UI2UiControl;->mSubFreqNumber:Ljava/lang/String;

    .line 336
    invoke-static {v0}, Landroid/car/app/radio/UI2UiControl;->access$200(Landroid/car/app/radio/UI2UiControl;)Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    sub-int v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 352
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr v1, p2

    invoke-static {v0, v1}, Landroid/car/app/radio/UI2UiControl;->access$302(Landroid/car/app/radio/UI2UiControl;I)I

    .line 354
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-static {v0}, Landroid/car/app/radio/UI2UiControl;->access$100(Landroid/car/app/radio/UI2UiControl;)Landroid/car/app/radio/ImageNumberView;

    move-result-object v1

    iget-object v1, v1, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/car/app/radio/UI2UiControl;->setSelectFreqNumber(Ljava/lang/String;)V

    .line 357
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProgressChanged   mFreqMin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v2, v2, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProgressChanged   0progress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v2, v2, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr p2, v2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    sget-object p2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProgressChanged   mFreqStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    sget-object p2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onProgressChanged   freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onProgressChanged   mManFreqView="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 363
    :cond_1
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget p3, p1, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr p3, p2

    invoke-static {p1, p3}, Landroid/car/app/radio/UI2UiControl;->access$402(Landroid/car/app/radio/UI2UiControl;I)I

    .line 364
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onProgressChanged   1progress="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr p2, v0

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 376
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    .line 377
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-static {v0}, Landroid/car/app/radio/UI2UiControl;->access$000(Landroid/car/app/radio/UI2UiControl;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 378
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int/lit8 v0, v0, 0xa

    div-int/2addr p1, v0

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int/lit8 v0, v0, 0xa

    goto :goto_0

    .line 380
    :cond_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    div-int/2addr p1, v0

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    :goto_0
    mul-int p1, p1, v0

    .line 383
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object v0, v0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/car/app/radio/RadioMain;->setRadioFreq(I)V

    .line 387
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRadioFreq    ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl$6;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v2, v2, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    add-int/2addr v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
