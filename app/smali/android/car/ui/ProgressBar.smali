.class public Landroid/car/ui/ProgressBar;
.super Landroid/view/View;
.source "ProgressBar.java"


# annotations
.annotation runtime Landroid/widget/RemoteViews$RemoteView;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ui/ProgressBar$AccessibilityEventSender;,
        Landroid/car/ui/ProgressBar$SavedState;,
        Landroid/car/ui/ProgressBar$RefreshProgressRunnable;
    }
.end annotation


# static fields
.field private static final ANIMATION_RESOLUTION:I = 0xc8

.field private static final MAX_LEVEL:I = 0x2710

.field private static final TIMEOUT_SEND_ACCESSIBILITY_EVENT:I = 0xc8


# instance fields
.field private mAccessibilityEventSender:Landroid/car/ui/ProgressBar$AccessibilityEventSender;

.field private mAnimation:Landroid/view/animation/AlphaAnimation;

.field private mAnimationResolution:I

.field private mBehavior:I

.field private mCurrentDrawable:Landroid/graphics/drawable/Drawable;

.field private mDuration:I

.field private mInDrawing:Z

.field private mIndeterminate:Z

.field private mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLastDrawTime:J

.field private mMax:I

.field mMaxHeight:I

.field mMaxWidth:I

.field mMinHeight:I

.field mMinWidth:I

.field private mNoInvalidate:Z

.field private mOnlyIndeterminate:Z

.field private mProgress:I

.field private mProgressDrawable:Landroid/graphics/drawable/Drawable;

.field private mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

.field mSampleTile:Landroid/graphics/Bitmap;

.field private mSecondaryProgress:I

.field private mShouldStartAnimationDrawable:Z

.field private mTransformation:Landroid/view/animation/Transformation;

.field private mUiThreadId:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, v0}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 109
    sget v0, Landroid/car/ui/UiHideApi$R$attr;->progressBarStyle:I

    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, p3, v0}, Landroid/car/ui/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 123
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 124
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/ui/ProgressBar;->mUiThreadId:J

    .line 125
    invoke-direct {p0}, Landroid/car/ui/ProgressBar;->initProgressBar()V

    .line 127
    sget-object v0, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar:[I

    .line 128
    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 p3, 0x1

    .line 130
    iput-boolean p3, p0, Landroid/car/ui/ProgressBar;->mNoInvalidate:Z

    .line 132
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_progressDrawable:I

    invoke-virtual {p2, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 134
    invoke-direct {p0, p4, v0}, Landroid/car/ui/ProgressBar;->tileify(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    .line 138
    invoke-virtual {p0, p4}, Landroid/car/ui/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 141
    :cond_0
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateDuration:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mDuration:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mDuration:I

    .line 143
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_minWidth:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mMinWidth:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mMinWidth:I

    .line 144
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_maxWidth:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mMaxWidth:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mMaxWidth:I

    .line 145
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_minHeight:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mMinHeight:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mMinHeight:I

    .line 146
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_maxHeight:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    .line 148
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateBehavior:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mBehavior:I

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p4

    iput p4, p0, Landroid/car/ui/ProgressBar;->mBehavior:I

    .line 150
    sget p4, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_interpolator:I

    const v1, 0x10a000b

    invoke-virtual {p2, p4, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p4

    if-lez p4, :cond_1

    .line 155
    invoke-virtual {p0, p1, p4}, Landroid/car/ui/ProgressBar;->setInterpolator(Landroid/content/Context;I)V

    .line 158
    :cond_1
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_max:I

    iget p4, p0, Landroid/car/ui/ProgressBar;->mMax:I

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setMax(I)V

    .line 160
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_progress:I

    iget p4, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setProgress(I)V

    .line 162
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_secondaryProgress:I

    iget p4, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    .line 163
    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 162
    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setSecondaryProgress(I)V

    .line 165
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateDrawable:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 167
    invoke-direct {p0, p1}, Landroid/car/ui/ProgressBar;->tileifyIndeterminate(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 168
    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 171
    :cond_2
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateOnly:I

    iget-boolean p4, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    .line 174
    iput-boolean v0, p0, Landroid/car/ui/ProgressBar;->mNoInvalidate:Z

    .line 176
    iget-boolean p1, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    if-nez p1, :cond_4

    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminate:I

    iget-boolean p4, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    invoke-virtual {p2, p1, p4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p3, 0x0

    :cond_4
    :goto_0
    invoke-virtual {p0, p3}, Landroid/car/ui/ProgressBar;->setIndeterminate(Z)V

    .line 179
    sget p1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_animationResolution:I

    const/16 p3, 0xc8

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Landroid/car/ui/ProgressBar;->mAnimationResolution:I

    .line 182
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Landroid/car/ui/ProgressBar;IIZZ)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/car/ui/ProgressBar;->doRefreshProgress(IIZZ)V

    return-void
.end method

.method static synthetic access$102(Landroid/car/ui/ProgressBar;Landroid/car/ui/ProgressBar$RefreshProgressRunnable;)Landroid/car/ui/ProgressBar$RefreshProgressRunnable;
    .locals 0

    .line 62
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    return-object p1
.end method

.method private declared-synchronized doRefreshProgress(IIZZ)V
    .locals 3

    monitor-enter p0

    .line 477
    :try_start_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mMax:I

    if-lez v0, :cond_0

    int-to-float p2, p2

    iget v0, p0, Landroid/car/ui/ProgressBar;->mMax:I

    int-to-float v0, v0

    div-float/2addr p2, v0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 478
    :goto_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    .line 482
    instance-of v2, v0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v2, :cond_1

    .line 483
    move-object v1, v0

    check-cast v1, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_1
    const v2, 0x461c4000    # 10000.0f

    mul-float v2, v2, p2

    float-to-int v2, v2

    if-eqz v1, :cond_2

    move-object v0, v1

    .line 487
    :cond_2
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_1

    .line 489
    :cond_3
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->invalidate()V

    :goto_1
    if-eqz p4, :cond_4

    .line 492
    sget p4, Landroid/car/ui/UiHideApi$R$id;->progress:I

    if-ne p1, p4, :cond_4

    .line 493
    invoke-virtual {p0, p2, p3}, Landroid/car/ui/ProgressBar;->onProgressRefresh(FZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 495
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private initProgressBar()V
    .locals 2

    const/16 v0, 0x64

    .line 281
    iput v0, p0, Landroid/car/ui/ProgressBar;->mMax:I

    const/4 v0, 0x0

    .line 282
    iput v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    .line 283
    iput v0, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    .line 284
    iput-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    .line 285
    iput-boolean v0, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    const/16 v0, 0xfa0

    .line 286
    iput v0, p0, Landroid/car/ui/ProgressBar;->mDuration:I

    const/4 v0, 0x1

    .line 287
    iput v0, p0, Landroid/car/ui/ProgressBar;->mBehavior:I

    const/16 v0, 0x18

    .line 288
    iput v0, p0, Landroid/car/ui/ProgressBar;->mMinWidth:I

    const/16 v1, 0x30

    .line 289
    iput v1, p0, Landroid/car/ui/ProgressBar;->mMaxWidth:I

    .line 290
    iput v0, p0, Landroid/car/ui/ProgressBar;->mMinHeight:I

    .line 291
    iput v1, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    return-void
.end method

.method private declared-synchronized refreshProgress(IIZ)V
    .locals 5

    monitor-enter p0

    .line 504
    :try_start_0
    iget-wide v0, p0, Landroid/car/ui/ProgressBar;->mUiThreadId:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    .line 505
    invoke-direct {p0, p1, p2, p3, v0}, Landroid/car/ui/ProgressBar;->doRefreshProgress(IIZZ)V

    goto :goto_1

    .line 508
    :cond_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    if-eqz v0, :cond_1

    .line 510
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    const/4 v1, 0x0

    .line 512
    iput-object v1, p0, Landroid/car/ui/ProgressBar;->mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    .line 513
    invoke-virtual {v0, p1, p2, p3}, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->setup(IIZ)V

    goto :goto_0

    .line 516
    :cond_1
    new-instance v0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;-><init>(Landroid/car/ui/ProgressBar;IIZ)V

    .line 518
    :goto_0
    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 520
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private scheduleAccessibilityEventSender()V
    .locals 3

    .line 1028
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAccessibilityEventSender:Landroid/car/ui/ProgressBar$AccessibilityEventSender;

    if-nez v0, :cond_0

    .line 1029
    new-instance v0, Landroid/car/ui/ProgressBar$AccessibilityEventSender;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/ui/ProgressBar$AccessibilityEventSender;-><init>(Landroid/car/ui/ProgressBar;Landroid/car/ui/ProgressBar$1;)V

    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mAccessibilityEventSender:Landroid/car/ui/ProgressBar$AccessibilityEventSender;

    goto :goto_0

    .line 1031
    :cond_0
    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1033
    :goto_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAccessibilityEventSender:Landroid/car/ui/ProgressBar$AccessibilityEventSender;

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/ui/ProgressBar;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private tileify(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 191
    instance-of v0, p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 192
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    .line 193
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result p2

    .line 194
    new-array v0, p2, [Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_2

    .line 197
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/LayerDrawable;->getId(I)I

    move-result v4

    .line 198
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    sget v6, Landroid/car/ui/UiHideApi$R$id;->progress:I

    if-eq v4, v6, :cond_1

    sget v6, Landroid/car/ui/UiHideApi$R$id;->secondaryProgress:I

    if-ne v4, v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v4, 0x1

    :goto_2
    invoke-direct {p0, v5, v4}, Landroid/car/ui/ProgressBar;->tileify(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 202
    :cond_2
    new-instance v2, Landroid/graphics/drawable/LayerDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    :goto_3
    if-ge v1, p2, :cond_3

    .line 205
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->getId(I)I

    move-result v0

    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    return-object v2

    .line 210
    :cond_4
    instance-of v0, p1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v0, :cond_6

    .line 211
    check-cast p1, Landroid/graphics/drawable/StateListDrawable;

    .line 212
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 213
    invoke-static {p1}, Landroid/car/ui/UiHideApi;->StateListDrawableGetStateCount(Landroid/graphics/drawable/StateListDrawable;)I

    move-result v2

    :goto_4
    if-ge v1, v2, :cond_5

    .line 215
    invoke-static {p1, v1}, Landroid/car/ui/UiHideApi;->StateListDrawableGetStateSet(Landroid/graphics/drawable/StateListDrawable;I)[I

    move-result-object v3

    invoke-static {p1, v1}, Landroid/car/ui/UiHideApi;->StateListDrawableGetStateDrawable(Landroid/graphics/drawable/StateListDrawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-direct {p0, v4, p2}, Landroid/car/ui/ProgressBar;->tileify(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    return-object v0

    .line 219
    :cond_6
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_9

    .line 220
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 221
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mSampleTile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_7

    .line 222
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mSampleTile:Landroid/graphics/Bitmap;

    .line 225
    :cond_7
    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getDrawableShape()Landroid/graphics/drawable/shapes/Shape;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    .line 227
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, p1, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 229
    invoke-virtual {v0}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz p2, :cond_8

    .line 231
    new-instance p1, Landroid/graphics/drawable/ClipDrawable;

    const/4 p2, 0x3

    invoke-direct {p1, v0, p2, v2}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    goto :goto_5

    :cond_8
    move-object p1, v0

    :cond_9
    :goto_5
    return-object p1
.end method

.method private tileifyIndeterminate(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 251
    instance-of v0, p1, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_1

    .line 252
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 253
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v0

    .line 254
    new-instance v1, Landroid/graphics/drawable/AnimationDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/AnimationDrawable;-><init>()V

    .line 255
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isOneShot()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x2710

    if-ge v2, v0, :cond_0

    .line 258
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Landroid/car/ui/ProgressBar;->tileify(Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 259
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 260
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/AnimationDrawable;->getDuration(I)I

    move-result v3

    invoke-virtual {v1, v4, v3}, Landroid/graphics/drawable/AnimationDrawable;->addFrame(Landroid/graphics/drawable/Drawable;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 262
    :cond_0
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/AnimationDrawable;->setLevel(I)Z

    move-object p1, v1

    :cond_1
    return-object p1
.end method

.method private updateDrawableBounds(II)V
    .locals 8

    .line 822
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingRight()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    .line 823
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingBottom()I

    move-result v1

    sub-int v1, p2, v1

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    .line 827
    iget-object v2, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 829
    iget-boolean v4, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    if-eqz v4, :cond_1

    instance-of v4, v2, Landroid/graphics/drawable/AnimationDrawable;

    if-nez v4, :cond_1

    .line 832
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 833
    iget-object v4, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    int-to-float v2, v2

    int-to-float v4, v4

    div-float/2addr v2, v4

    int-to-float v4, p1

    int-to-float v5, p2

    div-float v6, v4, v5

    cmpl-float v7, v2, v6

    if-eqz v7, :cond_1

    cmpl-float v6, v6, v2

    if-lez v6, :cond_0

    mul-float v5, v5, v2

    float-to-int p2, v5

    sub-int/2addr p1, p2

    .line 840
    div-int/lit8 p1, p1, 0x2

    add-int/2addr p2, p1

    move v0, p2

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    div-float/2addr p1, v2

    mul-float v4, v4, p1

    float-to-int p1, v4

    sub-int/2addr p2, p1

    .line 845
    div-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    move v1, p1

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const/4 p2, 0x0

    .line 850
    :goto_1
    iget-object v2, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1, p2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 853
    :cond_2
    iget-object p1, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_3

    .line 854
    invoke-virtual {p1, v3, v3, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_3
    return-void
.end method

.method private updateDrawableState()V
    .locals 2

    .line 918
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getDrawableState()[I

    move-result-object v0

    .line 920
    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 921
    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 924
    :cond_0
    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 925
    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_1
    return-void
.end method


# virtual methods
.method protected drawableStateChanged()V
    .locals 0

    .line 913
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 914
    invoke-direct {p0}, Landroid/car/ui/ProgressBar;->updateDrawableState()V

    return-void
.end method

.method getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 424
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method getDrawableShape()Landroid/graphics/drawable/shapes/Shape;
    .locals 3

    const/16 v0, 0x8

    .line 239
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    .line 242
    new-instance v1, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    return-object v1

    :array_0
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
    .end array-data
.end method

.method public getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 342
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getInterpolator()Landroid/view/animation/Interpolator;
    .locals 1

    .line 760
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public declared-synchronized getMax()I
    .locals 1
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "progress"
    .end annotation

    monitor-enter p0

    .line 637
    :try_start_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mMax:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getProgress()I
    .locals 1
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "progress"
    .end annotation

    monitor-enter p0

    .line 604
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getProgressDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 375
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public declared-synchronized getSecondaryProgress()I
    .locals 1
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "progress"
    .end annotation

    monitor-enter p0

    .line 622
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized incrementProgressBy(I)V
    .locals 1

    monitor-enter p0

    .line 674
    :try_start_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 675
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized incrementSecondaryProgressBy(I)V
    .locals 1

    monitor-enter p0

    .line 686
    :try_start_0
    iget v0, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->setSecondaryProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 687
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 5

    .line 795
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mInDrawing:Z

    if-nez v0, :cond_1

    .line 796
    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 797
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 798
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 799
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getScrollY()I

    move-result v1

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 801
    iget v2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v1

    iget v4, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v1

    invoke-virtual {p0, v2, v3, v4, p1}, Landroid/car/ui/ProgressBar;->invalidate(IIII)V

    goto :goto_0

    .line 804
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized isIndeterminate()Z
    .locals 1
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "progress"
    .end annotation

    monitor-enter p0

    .line 303
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 1

    .line 435
    invoke-super {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    .line 436
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 437
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    .line 438
    :cond_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 439
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_1
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 990
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 991
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_0

    .line 992
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->startAnimation()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 998
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_0

    .line 999
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->stopAnimation()V

    .line 1001
    :cond_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mRefreshProgressRunnable:Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    if-eqz v0, :cond_1

    .line 1002
    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1004
    :cond_1
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAccessibilityEventSender:Landroid/car/ui/ProgressBar$AccessibilityEventSender;

    if-eqz v0, :cond_2

    .line 1005
    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1011
    :cond_2
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    monitor-enter p0

    .line 860
    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 862
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 867
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 868
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 869
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getDrawingTime()J

    move-result-wide v1

    .line 870
    iget-object v3, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 871
    iget-object v3, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    iget-object v5, p0, Landroid/car/ui/ProgressBar;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v3, v1, v2, v5}, Landroid/view/animation/AlphaAnimation;->getTransformation(JLandroid/view/animation/Transformation;)Z

    .line 872
    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v1}, Landroid/view/animation/Transformation;->getAlpha()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x1

    .line 874
    :try_start_1
    iput-boolean v2, p0, Landroid/car/ui/ProgressBar;->mInDrawing:Z

    const v2, 0x461c4000    # 10000.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 875
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 877
    :try_start_2
    iput-boolean v4, p0, Landroid/car/ui/ProgressBar;->mInDrawing:Z

    .line 879
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v5, p0, Landroid/car/ui/ProgressBar;->mLastDrawTime:J

    sub-long/2addr v1, v5

    iget v3, p0, Landroid/car/ui/ProgressBar;->mAnimationResolution:I

    int-to-long v5, v3

    cmp-long v3, v1, v5

    if-ltz v3, :cond_0

    .line 880
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/car/ui/ProgressBar;->mLastDrawTime:J

    .line 881
    iget v1, p0, Landroid/car/ui/ProgressBar;->mAnimationResolution:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Landroid/car/ui/ProgressBar;->postInvalidateDelayed(J)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 877
    iput-boolean v4, p0, Landroid/car/ui/ProgressBar;->mInDrawing:Z

    throw p1

    .line 884
    :cond_0
    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 885
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 886
    iget-boolean p1, p0, Landroid/car/ui/ProgressBar;->mShouldStartAnimationDrawable:Z

    if-eqz p1, :cond_1

    instance-of p1, v0, Landroid/graphics/drawable/Animatable;

    if-eqz p1, :cond_1

    .line 887
    check-cast v0, Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->start()V

    .line 888
    iput-boolean v4, p0, Landroid/car/ui/ProgressBar;->mShouldStartAnimationDrawable:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 891
    :cond_1
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1016
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1017
    iget v0, p0, Landroid/car/ui/ProgressBar;->mMax:I

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setItemCount(I)V

    .line 1018
    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setCurrentItemIndex(I)V

    return-void
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 5

    monitor-enter p0

    .line 895
    :try_start_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 900
    iget v2, p0, Landroid/car/ui/ProgressBar;->mMinWidth:I

    iget v3, p0, Landroid/car/ui/ProgressBar;->mMaxWidth:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 901
    iget v3, p0, Landroid/car/ui/ProgressBar;->mMinHeight:I

    iget v4, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 903
    :goto_0
    invoke-direct {p0}, Landroid/car/ui/ProgressBar;->updateDrawableState()V

    .line 904
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingRight()I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 905
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getPaddingBottom()I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v0, v3

    .line 907
    invoke-static {v2, p1, v1}, Landroid/car/ui/ProgressBar;->resolveSizeAndState(III)I

    move-result p1

    .line 908
    invoke-static {v0, p2, v1}, Landroid/car/ui/ProgressBar;->resolveSizeAndState(III)I

    move-result p2

    .line 907
    invoke-virtual {p0, p1, p2}, Landroid/car/ui/ProgressBar;->setMeasuredDimension(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 909
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method onProgressRefresh(FZ)V
    .locals 0

    .line 498
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/car/ui/UiHideApi;->AccessibilityManagerGetInstance(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 499
    invoke-direct {p0}, Landroid/car/ui/ProgressBar;->scheduleAccessibilityEventSender()V

    :cond_0
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 981
    check-cast p1, Landroid/car/ui/ProgressBar$SavedState;

    .line 982
    invoke-virtual {p1}, Landroid/car/ui/ProgressBar$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 984
    iget v0, p1, Landroid/car/ui/ProgressBar$SavedState;->progress:I

    invoke-virtual {p0, v0}, Landroid/car/ui/ProgressBar;->setProgress(I)V

    .line 985
    iget p1, p1, Landroid/car/ui/ProgressBar$SavedState;->secondaryProgress:I

    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setSecondaryProgress(I)V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 970
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 971
    new-instance v1, Landroid/car/ui/ProgressBar$SavedState;

    invoke-direct {v1, v0}, Landroid/car/ui/ProgressBar$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 973
    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    iput v0, v1, Landroid/car/ui/ProgressBar$SavedState;->progress:I

    .line 974
    iget v0, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    iput v0, v1, Landroid/car/ui/ProgressBar$SavedState;->secondaryProgress:I

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 817
    invoke-direct {p0, p1, p2}, Landroid/car/ui/ProgressBar;->updateDrawableBounds(II)V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 781
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 783
    iget-boolean p1, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz p1, :cond_2

    const/16 p1, 0x8

    if-eq p2, p1, :cond_1

    const/4 p1, 0x4

    if-ne p2, p1, :cond_0

    goto :goto_0

    .line 788
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->startAnimation()V

    goto :goto_1

    .line 786
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->stopAnimation()V

    :cond_2
    :goto_1
    return-void
.end method

.method public postInvalidate()V
    .locals 1

    .line 444
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mNoInvalidate:Z

    if-nez v0, :cond_0

    .line 445
    invoke-super {p0}, Landroid/view/View;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public declared-synchronized setIndeterminate(Z)V
    .locals 1

    monitor-enter p0

    .line 318
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mOnlyIndeterminate:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-nez v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eq p1, v0, :cond_2

    .line 319
    iput-boolean p1, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz p1, :cond_1

    .line 323
    iget-object p1, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    .line 324
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->startAnimation()V

    goto :goto_0

    .line 326
    :cond_1
    iget-object p1, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    .line 327
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->stopAnimation()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 356
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 358
    :cond_0
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    .line 359
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_1

    .line 360
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    .line 361
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->postInvalidate()V

    :cond_1
    return-void
.end method

.method public setInterpolator(Landroid/content/Context;I)V
    .locals 0

    .line 741
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/car/ui/ProgressBar;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 751
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public declared-synchronized setMax(I)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 654
    :cond_0
    :try_start_0
    iget v1, p0, Landroid/car/ui/ProgressBar;->mMax:I

    if-eq p1, v1, :cond_2

    .line 655
    iput p1, p0, Landroid/car/ui/ProgressBar;->mMax:I

    .line 656
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->postInvalidate()V

    .line 658
    iget v1, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    if-le v1, p1, :cond_1

    .line 659
    iput p1, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    .line 661
    :cond_1
    sget p1, Landroid/car/ui/UiHideApi$R$id;->progress:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    invoke-direct {p0, p1, v1, v0}, Landroid/car/ui/ProgressBar;->refreshProgress(IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 663
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setProgress(I)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 535
    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/car/ui/ProgressBar;->setProgress(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 536
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setProgress(IZ)V
    .locals 1

    monitor-enter p0

    .line 539
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 540
    monitor-exit p0

    return-void

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    .line 547
    :cond_1
    :try_start_1
    iget v0, p0, Landroid/car/ui/ProgressBar;->mMax:I

    if-le p1, v0, :cond_2

    .line 548
    iget p1, p0, Landroid/car/ui/ProgressBar;->mMax:I

    .line 551
    :cond_2
    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    if-eq p1, v0, :cond_3

    .line 552
    iput p1, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    .line 553
    sget p1, Landroid/car/ui/UiHideApi$R$id;->progress:I

    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    invoke-direct {p0, p1, v0, p2}, Landroid/car/ui/ProgressBar;->refreshProgress(IIZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 555
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 4

    .line 389
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v2, 0x0

    .line 390
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 397
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 400
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v2

    .line 401
    iget v3, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    if-ge v3, v2, :cond_1

    .line 402
    iput v2, p0, Landroid/car/ui/ProgressBar;->mMaxHeight:I

    .line 403
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->requestLayout()V

    .line 406
    :cond_1
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    .line 407
    iget-boolean v2, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-nez v2, :cond_2

    .line 408
    iput-object p1, p0, Landroid/car/ui/ProgressBar;->mCurrentDrawable:Landroid/graphics/drawable/Drawable;

    .line 409
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->postInvalidate()V

    :cond_2
    if-eqz v0, :cond_3

    .line 413
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getHeight()I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/car/ui/ProgressBar;->updateDrawableBounds(II)V

    .line 414
    invoke-direct {p0}, Landroid/car/ui/ProgressBar;->updateDrawableState()V

    .line 415
    sget p1, Landroid/car/ui/UiHideApi$R$id;->progress:I

    iget v0, p0, Landroid/car/ui/ProgressBar;->mProgress:I

    invoke-direct {p0, p1, v0, v1, v1}, Landroid/car/ui/ProgressBar;->doRefreshProgress(IIZZ)V

    .line 416
    sget p1, Landroid/car/ui/UiHideApi$R$id;->secondaryProgress:I

    iget v0, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    invoke-direct {p0, p1, v0, v1, v1}, Landroid/car/ui/ProgressBar;->doRefreshProgress(IIZZ)V

    :cond_3
    return-void
.end method

.method public declared-synchronized setSecondaryProgress(I)V
    .locals 2

    monitor-enter p0

    .line 571
    :try_start_0
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 572
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-gez p1, :cond_1

    const/4 p1, 0x0

    .line 579
    :cond_1
    :try_start_1
    iget v1, p0, Landroid/car/ui/ProgressBar;->mMax:I

    if-le p1, v1, :cond_2

    .line 580
    iget p1, p0, Landroid/car/ui/ProgressBar;->mMax:I

    .line 583
    :cond_2
    iget v1, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    if-eq p1, v1, :cond_3

    .line 584
    iput p1, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    .line 585
    sget p1, Landroid/car/ui/UiHideApi$R$id;->secondaryProgress:I

    iget v1, p0, Landroid/car/ui/ProgressBar;->mSecondaryProgress:I

    invoke-direct {p0, p1, v1, v0}, Landroid/car/ui/ProgressBar;->refreshProgress(IIZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 587
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setVisibility(I)V
    .locals 1

    .line 765
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getVisibility()I

    move-result v0

    if-eq v0, p1, :cond_2

    .line 766
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 768
    iget-boolean v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminate:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 773
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->startAnimation()V

    goto :goto_1

    .line 771
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->stopAnimation()V

    :cond_2
    :goto_1
    return-void
.end method

.method startAnimation()V
    .locals 3

    .line 695
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 699
    :cond_0
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Landroid/graphics/drawable/Animatable;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 700
    iput-boolean v0, p0, Landroid/car/ui/ProgressBar;->mShouldStartAnimationDrawable:Z

    const/4 v0, 0x0

    .line 701
    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    goto :goto_0

    .line 703
    :cond_1
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mInterpolator:Landroid/view/animation/Interpolator;

    if-nez v0, :cond_2

    .line 704
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 707
    :cond_2
    new-instance v0, Landroid/view/animation/Transformation;

    invoke-direct {v0}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mTransformation:Landroid/view/animation/Transformation;

    .line 708
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    .line 709
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    iget v1, p0, Landroid/car/ui/ProgressBar;->mBehavior:I

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setRepeatMode(I)V

    .line 710
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    .line 711
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    iget v1, p0, Landroid/car/ui/ProgressBar;->mDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 712
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    iget-object v1, p0, Landroid/car/ui/ProgressBar;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 713
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setStartTime(J)V

    .line 715
    :goto_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->postInvalidate()V

    return-void
.end method

.method stopAnimation()V
    .locals 2

    const/4 v0, 0x0

    .line 724
    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mAnimation:Landroid/view/animation/AlphaAnimation;

    .line 725
    iput-object v0, p0, Landroid/car/ui/ProgressBar;->mTransformation:Landroid/view/animation/Transformation;

    .line 726
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    instance-of v1, v0, Landroid/graphics/drawable/Animatable;

    if-eqz v1, :cond_0

    .line 727
    check-cast v0, Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->stop()V

    const/4 v0, 0x0

    .line 728
    iput-boolean v0, p0, Landroid/car/ui/ProgressBar;->mShouldStartAnimationDrawable:Z

    .line 730
    :cond_0
    invoke-virtual {p0}, Landroid/car/ui/ProgressBar;->postInvalidate()V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 429
    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mProgressDrawable:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Landroid/car/ui/ProgressBar;->mIndeterminateDrawable:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1

    .line 430
    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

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
