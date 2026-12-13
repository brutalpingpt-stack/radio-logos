.class public Landroid/car/app/radio/SubFreqLayout;
.super Landroid/widget/FrameLayout;
.source "SubFreqLayout.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SubFreqLayout"


# instance fields
.field freqText:Ljava/lang/String;

.field private mFreqBtn:Landroid/widget/ImageButton;

.field mFreqText:Landroid/widget/TextView;

.field mHzText:Landroid/widget/TextView;

.field mIndexText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public getFreqButton()Landroid/widget/ImageButton;
    .locals 1

    .line 82
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqBtn:Landroid/widget/ImageButton;

    return-object v0
.end method

.method public getFreqText()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->freqText:Ljava/lang/String;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 32
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 33
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 34
    invoke-virtual {p0}, Landroid/car/app/radio/SubFreqLayout;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setId(I)V

    :cond_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    const v0, 0x7f07001b

    .line 41
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/car/app/radio/SubFreqLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqBtn:Landroid/widget/ImageButton;

    const v0, 0x7f070025

    .line 42
    invoke-virtual {p0, v0}, Landroid/car/app/radio/SubFreqLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    const v0, 0x7f07001f

    .line 43
    invoke-virtual {p0, v0}, Landroid/car/app/radio/SubFreqLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mHzText:Landroid/widget/TextView;

    const v0, 0x7f07001c

    .line 44
    invoke-virtual {p0, v0}, Landroid/car/app/radio/SubFreqLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 46
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SubFreqLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setFreqText(Ljava/lang/String;)V
    .locals 2

    .line 63
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 64
    invoke-static {p1}, Lpt/clovi/Names;->label(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iput-object p1, p0, Landroid/car/app/radio/SubFreqLayout;->freqText:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lpt/clovi/Ui;->cell(Landroid/widget/FrameLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setHzTextRes(I)V
    .locals 1

    .line 57
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mHzText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public setIndexTextRes(I)V
    .locals 1

    .line 51
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public setSelected(Z)V
    .locals 1

    .line 76
    iget-object v0, p0, Landroid/car/app/radio/SubFreqLayout;->mFreqBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_0
    return-void
.end method
