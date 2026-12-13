.class public Landroid/car/ui/FloatView;
.super Ljava/lang/Object;
.source "FloatView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ui/FloatView$OnAttachListener;
    }
.end annotation


# instance fields
.field protected mContext:Landroid/content/Context;

.field private mIsAttach:Z

.field protected mLayoutParams:Landroid/view/WindowManager$LayoutParams;

.field protected mOnAttachListener:Landroid/car/ui/FloatView$OnAttachListener;

.field private mRootView:Landroid/view/View;

.field protected mWindowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Landroid/car/ui/FloatView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 29
    iput-object p1, p0, Landroid/car/ui/FloatView;->mContext:Landroid/content/Context;

    .line 30
    iget-object p1, p0, Landroid/car/ui/FloatView;->mContext:Landroid/content/Context;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Landroid/car/ui/FloatView;->mWindowManager:Landroid/view/WindowManager;

    return-void
.end method

.method private setIsAttach(Z)V
    .locals 1

    .line 72
    iget-boolean v0, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    if-eq v0, p1, :cond_0

    .line 73
    iput-boolean p1, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    .line 74
    iget-object p1, p0, Landroid/car/ui/FloatView;->mOnAttachListener:Landroid/car/ui/FloatView$OnAttachListener;

    if-eqz p1, :cond_0

    .line 75
    iget-boolean v0, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    invoke-interface {p1, p0, v0}, Landroid/car/ui/FloatView$OnAttachListener;->onAttach(Landroid/car/ui/FloatView;Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public attach()V
    .locals 4

    .line 85
    iget-object v0, p0, Landroid/car/ui/FloatView;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v2, p0, Landroid/car/ui/FloatView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_0

    .line 86
    iget-boolean v3, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    if-nez v3, :cond_0

    .line 87
    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, v0}, Landroid/car/ui/FloatView;->setIsAttach(Z)V

    :cond_0
    return-void
.end method

.method public detach()V
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-virtual {p0, v0}, Landroid/car/ui/FloatView;->detach(Z)V

    return-void
.end method

.method public detach(Z)V
    .locals 3

    .line 98
    iget-object v0, p0, Landroid/car/ui/FloatView;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 99
    iget-boolean v2, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    .line 101
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    goto :goto_0

    .line 103
    :cond_0
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :goto_0
    const/4 p1, 0x0

    .line 105
    invoke-direct {p0, p1}, Landroid/car/ui/FloatView;->setIsAttach(Z)V

    :cond_1
    return-void
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 1

    .line 128
    iget-object v0, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 34
    iget-object v0, p0, Landroid/car/ui/FloatView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 68
    iget-object v0, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public inflateLayout(I)Landroid/view/View;
    .locals 2

    .line 42
    iget-object v0, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Landroid/car/ui/FloatView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    .line 46
    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    .line 48
    invoke-virtual {p0}, Landroid/car/ui/FloatView;->onInflateFinish()V

    .line 50
    iget-object p1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    return-object p1

    .line 43
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "mRootView has been created!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isAttach()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    return v0
.end method

.method protected onInflateFinish()V
    .locals 0

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1

    .line 136
    iget-object v0, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setLayoutParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 38
    iget-object v0, p0, Landroid/car/ui/FloatView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->copyFrom(Landroid/view/WindowManager$LayoutParams;)I

    return-void
.end method

.method public setOnAttachListener(Landroid/car/ui/FloatView$OnAttachListener;)V
    .locals 0

    .line 142
    iput-object p1, p0, Landroid/car/ui/FloatView;->mOnAttachListener:Landroid/car/ui/FloatView$OnAttachListener;

    return-void
.end method

.method public setShow(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 112
    invoke-virtual {p0}, Landroid/car/ui/FloatView;->attach()V

    goto :goto_0

    .line 114
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/FloatView;->detach()V

    :goto_0
    return-void
.end method

.method public setView(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 59
    iget-object v0, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 62
    iput-object p1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    .line 63
    invoke-virtual {p0}, Landroid/car/ui/FloatView;->onInflateFinish()V

    .line 64
    iget-object p1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    return-object p1

    .line 60
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "mRootView has been created!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public updateLayout()V
    .locals 3

    .line 122
    iget-object v0, p0, Landroid/car/ui/FloatView;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Landroid/car/ui/FloatView;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-boolean v2, p0, Landroid/car/ui/FloatView;->mIsAttach:Z

    if-eqz v2, :cond_0

    .line 123
    iget-object v2, p0, Landroid/car/ui/FloatView;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
