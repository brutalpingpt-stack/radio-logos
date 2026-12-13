.class public Landroid/car/ui/ButtonGroup;
.super Landroid/widget/FrameLayout;
.source "ButtonGroup.java"


# instance fields
.field mIsInit:Z

.field mSelectedIndex:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 12
    iput p1, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    .line 13
    iput-boolean p1, p0, Landroid/car/ui/ButtonGroup;->mIsInit:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/ButtonGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    .line 13
    iput-boolean v0, p0, Landroid/car/ui/ButtonGroup;->mIsInit:Z

    .line 26
    sget-object v1, Landroid/car/ui/R$styleable;->ButtonGroup:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 28
    sget p2, Landroid/car/ui/R$styleable;->ButtonGroup_selectedIndex:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    .line 29
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 1

    .line 34
    iget v0, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    invoke-virtual {p0, v0}, Landroid/car/ui/ButtonGroup;->setSelectedIndex(I)V

    .line 35
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Landroid/car/ui/ButtonGroup;->mIsInit:Z

    return-void
.end method

.method public setSelectedIndex(I)V
    .locals 5

    .line 40
    iget-boolean v0, p0, Landroid/car/ui/ButtonGroup;->mIsInit:Z

    if-eqz v0, :cond_0

    iget v0, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    if-eq p1, v0, :cond_2

    .line 41
    :cond_0
    iput p1, p0, Landroid/car/ui/ButtonGroup;->mSelectedIndex:I

    .line 42
    invoke-virtual {p0}, Landroid/car/ui/ButtonGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 44
    invoke-virtual {p0, v2}, Landroid/car/ui/ButtonGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-ne v2, p1, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    const/4 v4, 0x4

    .line 45
    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
