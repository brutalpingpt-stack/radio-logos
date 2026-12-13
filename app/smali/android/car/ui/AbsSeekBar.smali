.class public abstract Landroid/car/ui/AbsSeekBar;
.super Landroid/car/ui/ProgressBar;
.source "AbsSeekBar.java"


# static fields
.field private static final NO_ALPHA:I = 0xff


# instance fields
.field private mDisabledAlpha:F

.field private mIsDragging:Z

.field protected mIsHorizontal:Z

.field mIsUserSeekable:Z

.field private mKeyProgressIncrement:I

.field private mScaledTouchSlop:I

.field private mThumb:Landroid/graphics/drawable/Drawable;

.field private mThumbOffset:I

.field private mTouchDownPos:F

.field mTouchProgressOffset:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsUserSeekable:Z

    .line 50
    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    .line 58
    iput-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsUserSeekable:Z

    .line 50
    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    .line 58
    iput-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsUserSeekable:Z

    .line 50
    iput v0, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    .line 58
    iput-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    .line 71
    sget-object v1, Landroid/car/ui/R$styleable;->SeekBar:[I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 73
    sget v3, Landroid/car/ui/R$styleable;->SeekBar_isHorizontal:I

    invoke-virtual {v1, v3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    .line 74
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 76
    sget-object v0, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar:[I

    invoke-virtual {p1, p2, v0, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    .line 78
    sget v0, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar_thumb:I

    .line 79
    invoke-virtual {p3, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 80
    invoke-virtual {p0, v0}, Landroid/car/ui/AbsSeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 83
    sget v0, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar_thumbOffset:I

    .line 85
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getThumbOffset()I

    move-result v1

    .line 83
    invoke-virtual {p3, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v0

    .line 86
    invoke-virtual {p0, v0}, Landroid/car/ui/AbsSeekBar;->setThumbOffset(I)V

    .line 87
    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    .line 89
    sget-object p3, Landroid/car/ui/UiHideApi$R$styleable;->Theme:[I

    invoke-virtual {p1, p2, p3, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 91
    sget p3, Landroid/car/ui/UiHideApi$R$styleable;->Theme_disabledAlpha:I

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p3

    iput p3, p0, Landroid/car/ui/AbsSeekBar;->mDisabledAlpha:F

    .line 93
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 95
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mScaledTouchSlop:I

    return-void
.end method

.method private attemptClaimDrag()V
    .locals 2

    .line 497
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 498
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private keyAddProgress()Z
    .locals 2

    .line 563
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getProgress()I

    move-result v0

    .line 564
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getMax()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 566
    :cond_0
    iget v1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    add-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/car/ui/AbsSeekBar;->setProgress(IZ)V

    .line 567
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onKeyChange()V

    return v1
.end method

.method private keySubProgress()Z
    .locals 2

    .line 554
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getProgress()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 557
    :cond_0
    iget v1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/car/ui/AbsSeekBar;->setProgress(IZ)V

    .line 558
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onKeyChange()V

    return v1
.end method

.method private setThumbPos(ILandroid/graphics/drawable/Drawable;FI)V
    .locals 5

    .line 305
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v0

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v0

    :goto_0
    sub-int/2addr p1, v0

    .line 307
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 308
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 309
    iget-boolean v2, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    sub-int/2addr p1, v2

    .line 312
    iget v2, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr p1, v2

    .line 314
    iget-boolean v2, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v2, :cond_2

    int-to-float p1, p1

    mul-float p3, p3, p1

    float-to-int p1, p3

    goto :goto_2

    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p3

    int-to-float p1, p1

    mul-float v2, v2, p1

    float-to-int p1, v2

    :goto_2
    const/high16 p3, -0x80000000

    const/4 v2, 0x0

    if-ne p4, p3, :cond_3

    .line 319
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    .line 320
    iget p4, p3, Landroid/graphics/Rect;->left:I

    .line 321
    iget v2, p3, Landroid/graphics/Rect;->right:I

    .line 322
    iget v3, p3, Landroid/graphics/Rect;->top:I

    .line 323
    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    goto :goto_3

    .line 325
    :cond_3
    iget-boolean p3, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz p3, :cond_4

    add-int p3, p4, v1

    move v3, p4

    const/4 p4, 0x0

    goto :goto_3

    :cond_4
    add-int p3, p4, v0

    move v2, p3

    const/4 p3, 0x0

    const/4 v3, 0x0

    .line 335
    :goto_3
    iget-boolean v4, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v4, :cond_5

    add-int/2addr v0, p1

    .line 336
    invoke-virtual {p2, p1, v3, v0, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_4

    :cond_5
    add-int/2addr v1, p1

    .line 339
    invoke-virtual {p2, p4, p1, v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_4
    return-void
.end method

.method private trackTouchEvent(Landroid/view/MotionEvent;)V
    .locals 5

    .line 460
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getHeight()I

    move-result v0

    .line 461
    :goto_0
    iget-boolean v1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v1

    sub-int v1, v0, v1

    .line 462
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    sub-int v1, v0, v1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v2

    :goto_1
    sub-int/2addr v1, v2

    .line 463
    iget-boolean v2, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    :goto_2
    float-to-int p1, p1

    .line 466
    iget-boolean v2, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 467
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v2

    if-ge p1, v2, :cond_3

    :goto_3
    const/4 v3, 0x0

    goto :goto_4

    .line 469
    :cond_3
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_4

    goto :goto_4

    .line 472
    :cond_4
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    int-to-float p1, p1

    int-to-float v0, v1

    div-float v3, p1, v0

    .line 473
    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mTouchProgressOffset:F

    goto :goto_4

    .line 476
    :cond_5
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v2

    if-ge p1, v2, :cond_6

    goto :goto_4

    .line 478
    :cond_6
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_7

    goto :goto_3

    .line 481
    :cond_7
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v0

    sub-int/2addr p1, v0

    int-to-float p1, p1

    int-to-float v0, v1

    div-float/2addr p1, v0

    sub-float/2addr v3, p1

    .line 482
    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mTouchProgressOffset:F

    .line 486
    :goto_4
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getMax()I

    move-result p1

    int-to-float p1, p1

    mul-float v3, v3, p1

    add-float/2addr v4, v3

    float-to-int p1, v4

    const/4 v0, 0x1

    .line 489
    invoke-virtual {p0, p1, v0}, Landroid/car/ui/AbsSeekBar;->setProgress(IZ)V

    return-void
.end method

.method private updateThumbPos(II)V
    .locals 9

    .line 255
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 256
    iget-object v1, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    .line 257
    :cond_0
    iget-boolean v3, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v3, :cond_1

    .line 258
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 261
    :goto_0
    iget-boolean v4, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v4, :cond_2

    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mMaxHeight:I

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v5

    sub-int v5, p2, v5

    .line 262
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    .line 261
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_1

    :cond_2
    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mMaxWidth:I

    .line 262
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v5

    sub-int v5, p1, v5

    .line 263
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v6

    sub-int/2addr v5, v6

    .line 262
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 265
    :goto_1
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getMax()I

    move-result v5

    if-lez v5, :cond_3

    .line 266
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getProgress()I

    move-result v6

    int-to-float v6, v6

    int-to-float v5, v5

    div-float/2addr v6, v5

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    :goto_2
    if-le v3, v4, :cond_7

    if-eqz v1, :cond_5

    .line 270
    iget-boolean v5, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v5, :cond_4

    move v5, p1

    goto :goto_3

    :cond_4
    move v5, p2

    :goto_3
    invoke-direct {p0, v5, v1, v6, v2}, Landroid/car/ui/AbsSeekBar;->setThumbPos(ILandroid/graphics/drawable/Drawable;FI)V

    :cond_5
    sub-int/2addr v3, v4

    .line 272
    div-int/lit8 v3, v3, 0x2

    if-eqz v0, :cond_a

    .line 276
    iget-boolean v1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v1, :cond_6

    .line 277
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v1

    sub-int/2addr p1, v1

    .line 278
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    sub-int/2addr p2, v3

    .line 279
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    .line 277
    invoke-virtual {v0, v2, v3, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_5

    .line 281
    :cond_6
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v1

    sub-int/2addr p1, v1

    sub-int/2addr p1, v3

    .line 282
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v1

    sub-int/2addr p1, v1

    .line 283
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    .line 281
    invoke-virtual {v0, v3, v2, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_5

    :cond_7
    if-eqz v0, :cond_8

    .line 291
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v5

    sub-int v5, p1, v5

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v7

    sub-int/2addr v5, v7

    .line 292
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v7

    sub-int v7, p2, v7

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v8

    sub-int/2addr v7, v8

    .line 291
    invoke-virtual {v0, v2, v2, v5, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_8
    sub-int/2addr v4, v3

    .line 294
    div-int/lit8 v4, v4, 0x2

    if-eqz v1, :cond_a

    .line 296
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_9

    goto :goto_4

    :cond_9
    move p1, p2

    :goto_4
    invoke-direct {p0, p1, v1, v6, v4}, Landroid/car/ui/AbsSeekBar;->setThumbPos(ILandroid/graphics/drawable/Drawable;FI)V

    :cond_a
    :goto_5
    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 3

    .line 219
    invoke-super {p0}, Landroid/car/ui/ProgressBar;->drawableStateChanged()V

    .line 221
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 223
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xff

    goto :goto_0

    :cond_0
    const/high16 v1, 0x437f0000    # 255.0f

    iget v2, p0, Landroid/car/ui/AbsSeekBar;->mDisabledAlpha:F

    mul-float v2, v2, v1

    float-to-int v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 227
    :cond_1
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 228
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getDrawableState()[I

    move-result-object v0

    .line 229
    iget-object v1, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_2
    return-void
.end method

.method public getKeyProgressIncrement()I
    .locals 1

    .line 189
    iget v0, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    return v0
.end method

.method public getThumbOffset()I
    .locals 1

    .line 156
    iget v0, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    return v0
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 1

    .line 212
    invoke-super {p0}, Landroid/car/ui/ProgressBar;->jumpDrawablesToCurrentState()V

    .line 213
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_0
    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    monitor-enter p0

    .line 346
    :try_start_0
    invoke-super {p0, p1}, Landroid/car/ui/ProgressBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 347
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 348
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 351
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_0

    .line 354
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    iget v2, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 356
    :goto_0
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 357
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method onKeyChange()V
    .locals 0

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 525
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 543
    :pswitch_0
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    .line 544
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->keyAddProgress()Z

    move-result p1

    return p1

    .line 533
    :pswitch_1
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    .line 534
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->keySubProgress()Z

    move-result p1

    return p1

    .line 538
    :pswitch_2
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-nez v0, :cond_0

    .line 539
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->keyAddProgress()Z

    move-result p1

    return p1

    .line 528
    :pswitch_3
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-nez v0, :cond_0

    .line 529
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->keySubProgress()Z

    move-result p1

    return p1

    .line 550
    :cond_0
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/car/ui/ProgressBar;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 7

    monitor-enter p0

    .line 364
    :try_start_0
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 366
    iget-object v1, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 367
    :goto_0
    iget-object v3, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    iget-object v3, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    :goto_1
    if-eqz v0, :cond_2

    .line 372
    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mMinWidth:I

    iget v5, p0, Landroid/car/ui/AbsSeekBar;->mMaxWidth:I

    .line 373
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 374
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 375
    iget v4, p0, Landroid/car/ui/AbsSeekBar;->mMinHeight:I

    iget v5, p0, Landroid/car/ui/AbsSeekBar;->mMaxHeight:I

    .line 376
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 375
    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 377
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 379
    :goto_2
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingRight()I

    move-result v4

    add-int/2addr v1, v4

    add-int/2addr v3, v1

    .line 380
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getPaddingBottom()I

    move-result v4

    add-int/2addr v1, v4

    add-int/2addr v0, v1

    .line 382
    invoke-static {v3, p1, v2}, Landroid/car/ui/AbsSeekBar;->resolveSizeAndState(III)I

    move-result p1

    .line 383
    invoke-static {v0, p2, v2}, Landroid/car/ui/AbsSeekBar;->resolveSizeAndState(III)I

    move-result p2

    .line 382
    invoke-virtual {p0, p1, p2}, Landroid/car/ui/AbsSeekBar;->setMeasuredDimension(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method onProgressRefresh(FZ)V
    .locals 2

    .line 235
    invoke-super {p0, p1, p2}, Landroid/car/ui/ProgressBar;->onProgressRefresh(FZ)V

    .line 236
    iget-object p2, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_1

    .line 238
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getHeight()I

    move-result v0

    :goto_0
    const/high16 v1, -0x80000000

    invoke-direct {p0, v0, p2, p1, v1}, Landroid/car/ui/AbsSeekBar;->setThumbPos(ILandroid/graphics/drawable/Drawable;FI)V

    .line 245
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->invalidate()V

    :cond_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 251
    invoke-direct {p0, p1, p2}, Landroid/car/ui/AbsSeekBar;->updateThumbPos(II)V

    return-void
.end method

.method onStartTrackingTouch()V
    .locals 1

    const/4 v0, 0x1

    .line 506
    iput-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsDragging:Z

    return-void
.end method

.method onStopTrackingTouch()V
    .locals 1

    const/4 v0, 0x0

    .line 514
    iput-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsDragging:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 388
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsUserSeekable:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 392
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    if-eq v0, v2, :cond_7

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    goto/16 :goto_3

    .line 449
    :cond_1
    iget-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsDragging:Z

    if-eqz p1, :cond_2

    .line 450
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStopTrackingTouch()V

    .line 451
    invoke-virtual {p0, v1}, Landroid/car/ui/AbsSeekBar;->setPressed(Z)V

    .line 453
    :cond_2
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->invalidate()V

    goto/16 :goto_3

    .line 410
    :cond_3
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsDragging:Z

    if-eqz v0, :cond_4

    .line 411
    invoke-direct {p0, p1}, Landroid/car/ui/AbsSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    goto/16 :goto_3

    .line 413
    :cond_4
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 414
    :goto_0
    iget v1, p0, Landroid/car/ui/AbsSeekBar;->mTouchDownPos:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Landroid/car/ui/AbsSeekBar;->mScaledTouchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d

    .line 415
    invoke-virtual {p0, v2}, Landroid/car/ui/AbsSeekBar;->setPressed(Z)V

    .line 416
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_6

    .line 417
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/ui/AbsSeekBar;->invalidate(Landroid/graphics/Rect;)V

    .line 422
    :cond_6
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStartTrackingTouch()V

    .line 423
    invoke-direct {p0, p1}, Landroid/car/ui/AbsSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 424
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->attemptClaimDrag()V

    goto :goto_3

    .line 430
    :cond_7
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsDragging:Z

    if-eqz v0, :cond_8

    .line 431
    invoke-direct {p0, p1}, Landroid/car/ui/AbsSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 432
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStopTrackingTouch()V

    .line 433
    invoke-virtual {p0, v1}, Landroid/car/ui/AbsSeekBar;->setPressed(Z)V

    goto :goto_1

    .line 438
    :cond_8
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStartTrackingTouch()V

    .line 439
    invoke-direct {p0, p1}, Landroid/car/ui/AbsSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 440
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStopTrackingTouch()V

    .line 445
    :goto_1
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->invalidate()V

    goto :goto_3

    .line 394
    :cond_9
    invoke-static {p0}, Landroid/car/ui/UiHideApi;->ViewIsInScrollingContainer(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 395
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    goto :goto_2

    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    :goto_2
    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mTouchDownPos:F

    goto :goto_3

    .line 397
    :cond_b
    invoke-virtual {p0, v2}, Landroid/car/ui/AbsSeekBar;->setPressed(Z)V

    .line 398
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    .line 399
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/ui/AbsSeekBar;->invalidate(Landroid/graphics/Rect;)V

    .line 403
    :cond_c
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->onStartTrackingTouch()V

    .line 404
    invoke-direct {p0, p1}, Landroid/car/ui/AbsSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 405
    invoke-direct {p0}, Landroid/car/ui/AbsSeekBar;->attemptClaimDrag()V

    :cond_d
    :goto_3
    return v2

    :cond_e
    :goto_4
    return v1
.end method

.method public setIsHorizontal(Z)V
    .locals 1

    .line 572
    iget-boolean v0, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eq v0, p1, :cond_0

    .line 573
    iput-boolean p1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    .line 574
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setKeyProgressIncrement(I)V
    .locals 0

    if-gez p1, :cond_0

    neg-int p1, p1

    .line 177
    :cond_0
    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    return-void
.end method

.method public declared-synchronized setMax(I)V
    .locals 2

    monitor-enter p0

    .line 194
    :try_start_0
    invoke-super {p0, p1}, Landroid/car/ui/ProgressBar;->setMax(I)V

    .line 196
    iget p1, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    if-eqz p1, :cond_0

    .line 197
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getMax()I

    move-result p1

    iget v0, p0, Landroid/car/ui/AbsSeekBar;->mKeyProgressIncrement:I

    div-int/2addr p1, v0

    const/16 v0, 0x14

    if-le p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x1

    .line 201
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 200
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/ui/AbsSeekBar;->setKeyProgressIncrement(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setThumb(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    .line 112
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v1, 0x0

    .line 113
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 119
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 124
    iget-boolean v1, p0, Landroid/car/ui/AbsSeekBar;->mIsHorizontal:Z

    if-eqz v1, :cond_1

    .line 125
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    goto :goto_1

    .line 127
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    :goto_1
    if-eqz v0, :cond_3

    .line 132
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    iget-object v2, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 133
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    iget-object v2, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    .line 134
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-eq v1, v2, :cond_3

    .line 135
    :cond_2
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->requestLayout()V

    .line 138
    :cond_3
    iput-object p1, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    .line 139
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->invalidate()V

    if-eqz v0, :cond_4

    .line 141
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Landroid/car/ui/AbsSeekBar;->updateThumbPos(II)V

    .line 142
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 145
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->getDrawableState()[I

    move-result-object v0

    .line 146
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_4
    return-void
.end method

.method public setThumbOffset(I)V
    .locals 0

    .line 166
    iput p1, p0, Landroid/car/ui/AbsSeekBar;->mThumbOffset:I

    .line 167
    invoke-virtual {p0}, Landroid/car/ui/AbsSeekBar;->invalidate()V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 207
    iget-object v0, p0, Landroid/car/ui/AbsSeekBar;->mThumb:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1

    invoke-super {p0, p1}, Landroid/car/ui/ProgressBar;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
