.class public Landroid/car/ui/RawTouchListenRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "RawTouchListenRelativeLayout.java"

# interfaces
.implements Landroid/car/ui/RawTouchListen;


# instance fields
.field mRawTouchListener:Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 37
    iget-object v0, p0, Landroid/car/ui/RawTouchListenRelativeLayout;->mRawTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_0

    .line 38
    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 40
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setRawTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 29
    iput-object p1, p0, Landroid/car/ui/RawTouchListenRelativeLayout;->mRawTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 31
    invoke-virtual {p0, p1}, Landroid/car/ui/RawTouchListenRelativeLayout;->setClickable(Z)V

    :cond_0
    return-void
.end method
