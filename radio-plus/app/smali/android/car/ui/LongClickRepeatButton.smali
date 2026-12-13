.class public Landroid/car/ui/LongClickRepeatButton;
.super Landroid/widget/Button;
.source "LongClickRepeatButton.java"


# static fields
.field static final LONG_REPEAT_DELAY:I = 0xfa

.field static final LONG_REPEAT_FIRST_DELAY:I = 0x1f4

.field static final TAG:Ljava/lang/String; = "LongClickRepeatButton"


# instance fields
.field private mDiscardNextActionUp:Z

.field private mLongRepeatRunnable:Ljava/lang/Runnable;

.field private mPerformedLongClick:Z

.field private mRepeatDelay:I

.field private mRepeatFirstDelay:I

.field private mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Landroid/car/ui/LongClickRepeatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 40
    sget v0, Landroid/car/ui/UiHideApi$R$attr;->buttonStyle:I

    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/LongClickRepeatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Landroid/car/ui/LongClickRepeatButton;->mDiscardNextActionUp:Z

    .line 29
    iput-boolean p1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    const/16 p1, 0x1f4

    .line 30
    iput p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatFirstDelay:I

    const/16 p1, 0xfa

    .line 31
    iput p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatDelay:I

    .line 101
    new-instance p1, Landroid/car/ui/LongClickRepeatButton$1;

    invoke-direct {p1, p0}, Landroid/car/ui/LongClickRepeatButton$1;-><init>(Landroid/car/ui/LongClickRepeatButton;)V

    iput-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Landroid/car/ui/LongClickRepeatButton;)Ljava/lang/Runnable;
    .locals 0

    .line 21
    iget-object p0, p0, Landroid/car/ui/LongClickRepeatButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$100(Landroid/car/ui/LongClickRepeatButton;)I
    .locals 0

    .line 21
    iget p0, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatDelay:I

    return p0
.end method


# virtual methods
.method beforePerformLongClick()V
    .locals 1

    .line 110
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatButton;->performLongClick()Z

    const/4 v0, 0x1

    .line 111
    iput-boolean v0, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    return-void
.end method

.method public getRepeatDelay()I
    .locals 1

    .line 119
    iget v0, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatDelay:I

    return v0
.end method

.method public getRepeatFirstDelay()I
    .locals 1

    .line 115
    iget v0, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatFirstDelay:I

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_8

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/car/ui/LongClickRepeatButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 85
    invoke-virtual {p0, v1}, Landroid/car/ui/LongClickRepeatButton;->setPressed(Z)V

    .line 86
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_1

    .line 87
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchCancel(Landroid/view/View;)V

    .line 89
    :cond_1
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatButton;->mDiscardNextActionUp:Z

    if-eqz p1, :cond_2

    .line 90
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mDiscardNextActionUp:Z

    .line 91
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    return v0

    .line 94
    :cond_2
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    goto :goto_0

    .line 64
    :cond_3
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/car/ui/LongClickRepeatButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 65
    invoke-virtual {p0, v1}, Landroid/car/ui/LongClickRepeatButton;->setPressed(Z)V

    .line 66
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatButton;->mDiscardNextActionUp:Z

    if-eqz p1, :cond_5

    .line 67
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mDiscardNextActionUp:Z

    .line 68
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    .line 69
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_4

    .line 70
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchUp(Landroid/view/View;)V

    :cond_4
    return v0

    .line 74
    :cond_5
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    if-nez p1, :cond_6

    .line 75
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatButton;->performClick()Z

    .line 77
    :cond_6
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_7

    .line 78
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchUp(Landroid/view/View;)V

    .line 80
    :cond_7
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatButton;->mPerformedLongClick:Z

    goto :goto_0

    .line 54
    :cond_8
    invoke-virtual {p0, v0}, Landroid/car/ui/LongClickRepeatButton;->setPressed(Z)V

    .line 55
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatButton;->isLongClickable()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 56
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    iget v1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatFirstDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/car/ui/LongClickRepeatButton;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 58
    :cond_9
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_a

    .line 59
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchDown(Landroid/view/View;)V

    :cond_a
    :goto_0
    return v0
.end method

.method public setRepeatDelay(II)V
    .locals 0

    .line 123
    iput p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatFirstDelay:I

    .line 124
    iput p2, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatDelay:I

    return-void
.end method

.method public setRepeatListener(Landroid/car/ui/OnLongClickRepeatListener;)V
    .locals 0

    .line 128
    iput-object p1, p0, Landroid/car/ui/LongClickRepeatButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    return-void
.end method
