.class public Landroid/car/ui/LongClickRepeatImageButton;
.super Landroid/widget/ImageButton;
.source "LongClickRepeatImageButton.java"


# static fields
.field static final LONG_REPEAT_DELAY:I = 0xfa

.field static final LONG_REPEAT_FIRST_DELAY:I = 0x1f4

.field static final TAG:Ljava/lang/String; = "LongClickRepeatImageButton"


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

    .line 31
    invoke-direct {p0, p1, v0}, Landroid/car/ui/LongClickRepeatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 35
    sget v0, Landroid/car/ui/UiHideApi$R$attr;->imageButtonStyle:I

    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/LongClickRepeatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 23
    iput-boolean p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mDiscardNextActionUp:Z

    .line 24
    iput-boolean p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    const/16 p1, 0x1f4

    .line 25
    iput p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatFirstDelay:I

    const/16 p1, 0xfa

    .line 26
    iput p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatDelay:I

    .line 96
    new-instance p1, Landroid/car/ui/LongClickRepeatImageButton$1;

    invoke-direct {p1, p0}, Landroid/car/ui/LongClickRepeatImageButton$1;-><init>(Landroid/car/ui/LongClickRepeatImageButton;)V

    iput-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Landroid/car/ui/LongClickRepeatImageButton;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/car/ui/LongClickRepeatImageButton;->beforePerformLongClick()V

    return-void
.end method

.method static synthetic access$100(Landroid/car/ui/LongClickRepeatImageButton;)Ljava/lang/Runnable;
    .locals 0

    .line 16
    iget-object p0, p0, Landroid/car/ui/LongClickRepeatImageButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(Landroid/car/ui/LongClickRepeatImageButton;)I
    .locals 0

    .line 16
    iget p0, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatDelay:I

    return p0
.end method

.method private beforePerformLongClick()V
    .locals 1

    .line 105
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatImageButton;->performLongClick()Z

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    return-void
.end method


# virtual methods
.method public getRepeatDelay()I
    .locals 1

    .line 114
    iget v0, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatDelay:I

    return v0
.end method

.method public getRepeatFirstDelay()I
    .locals 1

    .line 110
    iget v0, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatFirstDelay:I

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 45
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_8

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/car/ui/LongClickRepeatImageButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 80
    invoke-virtual {p0, v1}, Landroid/car/ui/LongClickRepeatImageButton;->setPressed(Z)V

    .line 81
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_1

    .line 82
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchCancel(Landroid/view/View;)V

    .line 84
    :cond_1
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mDiscardNextActionUp:Z

    if-eqz p1, :cond_2

    .line 85
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mDiscardNextActionUp:Z

    .line 86
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    return v0

    .line 89
    :cond_2
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    goto :goto_0

    .line 59
    :cond_3
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/car/ui/LongClickRepeatImageButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 60
    invoke-virtual {p0, v1}, Landroid/car/ui/LongClickRepeatImageButton;->setPressed(Z)V

    .line 61
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mDiscardNextActionUp:Z

    if-eqz p1, :cond_5

    .line 62
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mDiscardNextActionUp:Z

    .line 63
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    .line 64
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_4

    .line 65
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchUp(Landroid/view/View;)V

    :cond_4
    return v0

    .line 69
    :cond_5
    iget-boolean p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    if-nez p1, :cond_6

    .line 70
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatImageButton;->performClick()Z

    .line 72
    :cond_6
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_7

    .line 73
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchUp(Landroid/view/View;)V

    .line 75
    :cond_7
    iput-boolean v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mPerformedLongClick:Z

    goto :goto_0

    .line 49
    :cond_8
    invoke-virtual {p0, v0}, Landroid/car/ui/LongClickRepeatImageButton;->setPressed(Z)V

    .line 50
    invoke-virtual {p0}, Landroid/car/ui/LongClickRepeatImageButton;->isLongClickable()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 51
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mLongRepeatRunnable:Ljava/lang/Runnable;

    iget v1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatFirstDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, p1, v1, v2}, Landroid/car/ui/LongClickRepeatImageButton;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    :cond_9
    iget-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    if-eqz p1, :cond_a

    .line 54
    invoke-interface {p1, p0}, Landroid/car/ui/OnLongClickRepeatListener;->onTouchDown(Landroid/view/View;)V

    :cond_a
    :goto_0
    return v0
.end method

.method public setRepeatDelay(II)V
    .locals 0

    .line 118
    iput p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatFirstDelay:I

    .line 119
    iput p2, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatDelay:I

    return-void
.end method

.method public setRepeatListener(Landroid/car/ui/OnLongClickRepeatListener;)V
    .locals 0

    .line 123
    iput-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton;->mRepeatListener:Landroid/car/ui/OnLongClickRepeatListener;

    return-void
.end method
