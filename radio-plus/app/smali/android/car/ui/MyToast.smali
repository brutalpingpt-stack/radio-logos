.class public Landroid/car/ui/MyToast;
.super Ljava/lang/Object;
.source "MyToast.java"


# static fields
.field protected static final MSG_HIDE_TOAST:I = 0x1

.field public static final TOAST_TIME_LONG:I = 0x1388

.field public static final TOAST_TIME_SHORT:I = 0xbb8


# instance fields
.field protected mContext:Landroid/content/Context;

.field mHandler:Landroid/os/Handler;

.field protected mLayout:Landroid/view/View;

.field protected mLayoutInflater:Landroid/view/LayoutInflater;

.field protected final mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field protected mResources:Landroid/content/res/Resources;

.field protected mTextView:Landroid/widget/TextView;

.field protected mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 180
    new-instance v0, Landroid/car/ui/MyToast$1;

    invoke-direct {v0, p0}, Landroid/car/ui/MyToast$1;-><init>(Landroid/car/ui/MyToast;)V

    iput-object v0, p0, Landroid/car/ui/MyToast;->mHandler:Landroid/os/Handler;

    .line 35
    iput-object p1, p0, Landroid/car/ui/MyToast;->mContext:Landroid/content/Context;

    const-string v0, "window"

    .line 36
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Landroid/car/ui/MyToast;->mWindowManager:Landroid/view/WindowManager;

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Landroid/car/ui/MyToast;->mResources:Landroid/content/res/Resources;

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Landroid/car/ui/MyToast;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 40
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d5

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v1, -0x3

    .line 41
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/4 v1, -0x2

    .line 42
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 43
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x98

    .line 44
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 47
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    .line 48
    iget-object p1, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    sget v0, Landroid/car/ui/UiHideApi$R$style;->Animation_Toast:I

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 49
    iget-object p1, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v0, "mytoast"

    invoke-virtual {p1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p1, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v0, 0x11

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    return-void
.end method


# virtual methods
.method findTextView(Landroid/view/View;)Landroid/widget/TextView;
    .locals 3

    .line 116
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 117
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 118
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 119
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 120
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    .line 121
    invoke-virtual {p0, v1}, Landroid/car/ui/MyToast;->findTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    .line 122
    :cond_0
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 123
    check-cast v1, Landroid/widget/TextView;

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 92
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public hide()V
    .locals 2

    .line 166
    invoke-virtual {p0}, Landroid/car/ui/MyToast;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Landroid/car/ui/MyToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public isShow()Z
    .locals 1

    .line 177
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setGravity(I)V
    .locals 1

    .line 101
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    return-void
.end method

.method public setLayout(II)V
    .locals 2

    .line 61
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayoutInflater:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 62
    invoke-virtual {p0, p1, p2}, Landroid/car/ui/MyToast;->setLayout(Landroid/view/View;I)V

    return-void
.end method

.method public setLayout(Landroid/view/View;I)V
    .locals 1

    .line 72
    invoke-virtual {p0}, Landroid/car/ui/MyToast;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0}, Landroid/car/ui/MyToast;->hide()V

    :cond_0
    if-eqz p1, :cond_2

    .line 77
    iput-object p1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    if-eqz p2, :cond_1

    .line 79
    iget-object p1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroid/car/ui/MyToast;->mTextView:Landroid/widget/TextView;

    goto :goto_0

    .line 81
    :cond_1
    iget-object p1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/car/ui/MyToast;->findTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Landroid/car/ui/MyToast;->mTextView:Landroid/widget/TextView;

    :cond_2
    :goto_0
    return-void
.end method

.method public setMargin(FF)V
    .locals 1

    .line 111
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 112
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 135
    iget-object v0, p0, Landroid/car/ui/MyToast;->mTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public show(I)V
    .locals 4

    .line 146
    iget-object v0, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 150
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 151
    iget-object v0, p0, Landroid/car/ui/MyToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    iget-object v2, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 153
    :cond_0
    iget-object v0, p0, Landroid/car/ui/MyToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Landroid/car/ui/MyToast;->mLayout:Landroid/view/View;

    iget-object v2, p0, Landroid/car/ui/MyToast;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    :goto_0
    iget-object v0, p0, Landroid/car/ui/MyToast;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 158
    iget-object v0, p0, Landroid/car/ui/MyToast;->mHandler:Landroid/os/Handler;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    return-void

    .line 147
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Layout has not init!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
