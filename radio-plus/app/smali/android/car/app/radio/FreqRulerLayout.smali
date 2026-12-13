.class public Landroid/car/app/radio/FreqRulerLayout;
.super Landroid/car/app/radio/FreqRulerLayoutBase;
.source "FreqRulerLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;
    }
.end annotation


# static fields
.field private static final ANIMATED_SCROLL_GAP:I = 0xfa

.field private static final DEBUG:Z = false

.field private static final INVALID_POINTER:I = -0x1

.field private static final TAG:Ljava/lang/String; = "FreqRulerLayout"


# instance fields
.field private mActivePointerId:I

.field mBmpGraduationLong:Landroid/graphics/Bitmap;

.field mBmpGraduationShort:Landroid/graphics/Bitmap;

.field mBmpIndicator:Landroid/graphics/Bitmap;

.field mCurrFreq:I

.field private mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

.field private mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

.field mFreqBegin:I

.field mFreqEnd:I

.field mFreqStep:I

.field mIsBeingDragged:Z

.field mIsFm:Z

.field mLastComputerScrolling:Z

.field mLastMotionX:F

.field mLastNotifyFreq:I

.field mLastNotifyType:I

.field private mLastScroll:J

.field private mListener:Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field mOffsetFreq:I

.field private mOverflingDistance:I

.field mPaint:Landroid/graphics/Paint;

.field mScaleStep:I

.field mScaleWidth:I

.field mScroller:Landroid/widget/OverScroller;

.field mShowValueMax:I

.field mShowValueMin:I

.field mTargetValue:I

.field mTouchDown:Z

.field mTouchDownFreq:I

.field mTouchDownPt:Landroid/graphics/Point;

.field mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 66
    invoke-direct {p0, p1}, Landroid/car/app/radio/FreqRulerLayoutBase;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x222e

    .line 28
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    const/16 v0, 0x2a30

    .line 29
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    const/16 v0, 0x32

    .line 30
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    const/16 v0, 0xa

    .line 32
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    .line 34
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    .line 36
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 37
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mOffsetFreq:I

    .line 46
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    .line 47
    iput-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    .line 48
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    iput-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownPt:Landroid/graphics/Point;

    .line 49
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownFreq:I

    const/4 v1, 0x0

    .line 50
    iput v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    .line 51
    iput-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    .line 52
    iput-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastComputerScrolling:Z

    const/4 v0, -0x1

    .line 53
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyFreq:I

    .line 54
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyType:I

    .line 61
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    .line 67
    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 71
    invoke-direct {p0, p1, p2}, Landroid/car/app/radio/FreqRulerLayoutBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x222e

    .line 28
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    const/16 p2, 0x2a30

    .line 29
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    const/16 p2, 0x32

    .line 30
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    const/4 p2, 0x1

    .line 31
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    const/16 p2, 0xa

    .line 32
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    .line 34
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    .line 36
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 37
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    const/4 p2, 0x0

    .line 38
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mOffsetFreq:I

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    .line 47
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    .line 48
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownPt:Landroid/graphics/Point;

    .line 49
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownFreq:I

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    .line 51
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    .line 52
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastComputerScrolling:Z

    const/4 p2, -0x1

    .line 53
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyFreq:I

    .line 54
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyType:I

    .line 61
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    .line 72
    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Landroid/car/app/radio/FreqRulerLayoutBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x222e

    .line 28
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    const/16 p2, 0x2a30

    .line 29
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    const/16 p2, 0x32

    .line 30
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    const/4 p2, 0x1

    .line 31
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    const/16 p2, 0xa

    .line 32
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    .line 34
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    .line 36
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 37
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    const/4 p2, 0x0

    .line 38
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mOffsetFreq:I

    .line 46
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    .line 47
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    .line 48
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    iput-object p3, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownPt:Landroid/graphics/Point;

    .line 49
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownFreq:I

    const/4 p3, 0x0

    .line 50
    iput p3, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    .line 51
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    .line 52
    iput-boolean p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastComputerScrolling:Z

    const/4 p2, -0x1

    .line 53
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyFreq:I

    .line 54
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyType:I

    .line 61
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    .line 77
    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->init(Landroid/content/Context;)V

    return-void
.end method

.method private calcShowFreqInfo(I)V
    .locals 4

    .line 241
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v0

    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    div-int/2addr v0, v1

    .line 243
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    mul-int v0, v0, v1

    .line 244
    div-int/lit8 v0, v0, 0x2

    sub-int v2, p1, v0

    iput v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMin:I

    .line 245
    iget v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMin:I

    rem-int v3, v2, v1

    sub-int/2addr v2, v3

    iput v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMin:I

    add-int/2addr p1, v0

    .line 246
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMax:I

    .line 247
    iget p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMax:I

    rem-int v0, p1, v1

    sub-int/2addr p1, v0

    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMax:I

    return-void
.end method

.method private flingFreqBy(I)V
    .locals 11

    .line 474
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iget v5, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iget v6, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    iget v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mOverflingDistance:I

    mul-int/lit8 v9, v2, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move v3, p1

    invoke-virtual/range {v0 .. v10}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 476
    iget-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->getFinalX()I

    move-result p1

    .line 477
    invoke-direct {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->getRoundFreq(I)I

    move-result v0

    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flingFreqBy: finalFreq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", fix="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 479
    iget-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0, p1, v0}, Landroid/car/app/radio/FreqRulerLayout;->invokeOverScrollerSetFinalX(Landroid/widget/OverScroller;I)V

    .line 480
    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->setTargetFreq(I)V

    .line 481
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    return-void
.end method

.method private getActualFreqStep()I
    .locals 1

    .line 405
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    if-eqz v0, :cond_0

    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    div-int/lit8 v0, v0, 0xa

    goto :goto_0

    :cond_0
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    :goto_0
    return v0
.end method

.method private getFreqByOffsetPoint(II)I
    .locals 0

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    .line 409
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    int-to-float p2, p2

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 410
    invoke-direct {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->getRoundFreq(I)I

    move-result p1

    return p1
.end method

.method private getFreqFromTouchPoint(II)I
    .locals 0

    .line 414
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    const/4 p2, 0x0

    .line 416
    invoke-direct {p0, p1, p2}, Landroid/car/app/radio/FreqRulerLayout;->getFreqByOffsetPoint(II)I

    move-result p1

    .line 417
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    add-int/2addr p2, p1

    return p2
.end method

.method private getFreqRange()I
    .locals 2

    .line 401
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private getRoundFreq(I)I
    .locals 3

    .line 469
    invoke-direct {p0}, Landroid/car/app/radio/FreqRulerLayout;->getActualFreqStep()I

    move-result v0

    if-eqz v0, :cond_0

    .line 470
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    sub-int/2addr p1, v1

    div-int/lit8 v2, v0, 0x2

    add-int/2addr p1, v2

    div-int/2addr p1, v0

    mul-int p1, p1, v0

    add-int/2addr p1, v1

    :cond_0
    return p1
.end method

.method private initOrResetVelocityTracker()V
    .locals 1

    .line 422
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 423
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 425
    :cond_0
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :goto_0
    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
    .locals 1

    .line 430
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 431
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private measureSize(II)I
    .locals 2

    .line 108
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 109
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move p2, p1

    goto :goto_0

    .line 116
    :cond_1
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_0
    return p2
.end method

.method private recycleVelocityTracker()V
    .locals 1

    .line 436
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 437
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 438
    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method


# virtual methods
.method public computeFreqScroll()V
    .locals 5

    .line 485
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v1, "computeFreqScroll..."

    .line 487
    invoke-virtual {p0, v1}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 488
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 489
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "computeFreqScroll: oldX="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", x="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 493
    invoke-virtual {p0, v2, v3}, Landroid/car/app/radio/FreqRulerLayout;->onFreqOverScrolled(IZ)V

    .line 494
    invoke-virtual {p0, v2}, Landroid/car/app/radio/FreqRulerLayout;->onFreqScrollChanged(I)V

    .line 496
    :cond_0
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    .line 498
    iget v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    if-ge v2, v3, :cond_1

    if-lt v1, v3, :cond_1

    .line 499
    iget-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    if-eqz v1, :cond_2

    .line 500
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/car/app/radio/EdgeEffect;->onAbsorb(I)V

    goto :goto_0

    .line 501
    :cond_1
    iget v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    if-le v2, v3, :cond_2

    if-gt v1, v3, :cond_2

    .line 502
    iget-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    if-eqz v1, :cond_2

    .line 503
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/car/app/radio/EdgeEffect;->onAbsorb(I)V

    .line 507
    :cond_2
    :goto_0
    iput-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastComputerScrolling:Z

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 518
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->computeFreqScroll()V

    .line 519
    invoke-super {p0, p1}, Landroid/car/app/radio/FreqRulerLayoutBase;->draw(Landroid/graphics/Canvas;)V

    .line 520
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    if-eqz v0, :cond_3

    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    if-eqz v0, :cond_3

    .line 522
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getPaddingTop()I

    move-result v0

    .line 523
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getPaddingBottom()I

    move-result v1

    .line 525
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v2}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v2

    if-nez v2, :cond_1

    .line 526
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 527
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getHeight()I

    move-result v3

    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    const/high16 v4, 0x43870000    # 270.0f

    .line 529
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v4, v3

    add-int/2addr v4, v0

    int-to-float v4, v4

    const/4 v5, 0x0

    .line 530
    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 531
    iget-object v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v5

    invoke-virtual {v4, v3, v5}, Landroid/car/app/radio/EdgeEffect;->setSize(II)V

    .line 532
    iget-object v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v3, p1}, Landroid/car/app/radio/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 533
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    .line 535
    :cond_0
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 537
    :cond_1
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v2}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v2

    if-nez v2, :cond_3

    .line 538
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 539
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v3

    .line 540
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getHeight()I

    move-result v4

    sub-int/2addr v4, v0

    sub-int/2addr v4, v1

    const/high16 v1, 0x42b40000    # 90.0f

    .line 542
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v1, v3

    int-to-float v1, v1

    .line 543
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 544
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0, v4, v3}, Landroid/car/app/radio/EdgeEffect;->setSize(II)V

    .line 545
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 546
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    .line 548
    :cond_2
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_3
    return-void
.end method

.method public getCurrentFreq()I
    .locals 1

    .line 216
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    return v0
.end method

.method getFreqShowX(II)F
    .locals 0

    sub-int/2addr p2, p1

    int-to-float p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    .line 131
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mScaleWidth:I

    int-to-float p2, p2

    mul-float p1, p1, p2

    return p1
.end method

.method public getIsFm()Z
    .locals 1

    .line 262
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    return v0
.end method

.method public getOnFreqChangedListener()Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;
    .locals 1

    .line 443
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mListener:Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;

    return-object v0
.end method

.method public getTargetFreq()I
    .locals 1

    .line 228
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    return v0
.end method

.method protected init(Landroid/content/Context;)V
    .locals 1

    .line 81
    new-instance v0, Landroid/widget/OverScroller;

    invoke-direct {v0, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    .line 82
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 83
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchSlop:I

    .line 84
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mMinimumVelocity:I

    .line 85
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mMaximumVelocity:I

    .line 86
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I

    move-result p1

    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mOverflingDistance:I

    return-void
.end method

.method public initGlowEdgeEffect(II)V
    .locals 2

    .line 90
    new-instance v0, Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Landroid/car/app/radio/EdgeEffect;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    .line 91
    new-instance v0, Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Landroid/car/app/radio/EdgeEffect;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    return-void
.end method

.method public isDrag()Z
    .locals 1

    .line 274
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    return v0
.end method

.method logd(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected notifyListenerFreq(II)V
    .locals 2

    .line 570
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyFreq:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyType:I

    if-eq v0, p2, :cond_1

    .line 571
    :cond_0
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyFreq:I

    .line 572
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastNotifyType:I

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyListenerFreq: freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 574
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mListener:Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;

    if-eqz v0, :cond_1

    .line 576
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;->onFreqChanged(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 578
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 137
    invoke-super/range {p0 .. p1}, Landroid/car/app/radio/FreqRulerLayoutBase;->onDraw(Landroid/graphics/Canvas;)V

    .line 141
    iget-object v2, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationLong:Landroid/graphics/Bitmap;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v2, :cond_7

    iget-object v2, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationShort:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_7

    .line 142
    iget v2, v0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iget v5, v0, Landroid/car/app/radio/FreqRulerLayout;->mOffsetFreq:I

    add-int/2addr v2, v5

    .line 143
    invoke-direct {v0, v2}, Landroid/car/app/radio/FreqRulerLayout;->calcShowFreqInfo(I)V

    .line 145
    invoke-virtual/range {p0 .. p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v3

    div-float/2addr v5, v4

    .line 147
    iget-object v6, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationLong:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    .line 148
    iget-object v6, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationLong:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 149
    invoke-virtual/range {p0 .. p0}, Landroid/car/app/radio/FreqRulerLayout;->getHeight()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v6

    div-float/2addr v7, v4

    .line 155
    iget v6, v0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMin:I

    :goto_0
    iget v8, v0, Landroid/car/app/radio/FreqRulerLayout;->mShowValueMax:I

    if-ge v6, v8, :cond_7

    .line 156
    invoke-virtual {v0, v2, v6}, Landroid/car/app/radio/FreqRulerLayout;->getFreqShowX(II)F

    move-result v8

    .line 160
    rem-int/lit8 v9, v6, 0x64

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v9, :cond_0

    const/4 v12, 0x1

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    :goto_1
    if-eqz v12, :cond_1

    .line 162
    iget-object v13, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationLong:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_1
    iget-object v13, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationShort:Landroid/graphics/Bitmap;

    .line 164
    :goto_2
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float v14, v14, v3

    div-float/2addr v14, v4

    add-float/2addr v8, v5

    sub-float v14, v8, v14

    .line 165
    iget-object v15, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v7, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 167
    iget v14, v0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    rem-int/lit8 v15, v14, 0x64

    if-nez v15, :cond_2

    goto :goto_3

    :cond_2
    div-int/lit8 v14, v14, 0x64

    mul-int/lit8 v14, v14, 0x64

    .line 168
    :goto_3
    iget v15, v0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    rem-int/lit8 v16, v15, 0x64

    if-nez v16, :cond_3

    goto :goto_4

    :cond_3
    div-int/lit8 v15, v15, 0x64

    add-int/2addr v15, v11

    mul-int/lit8 v15, v15, 0x64

    :goto_4
    if-eqz v12, :cond_6

    const/4 v12, 0x2

    if-lt v6, v14, :cond_5

    if-gt v6, v15, :cond_5

    .line 173
    iget-boolean v14, v0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    if-eqz v14, :cond_4

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v15, v12, [Ljava/lang/Object;

    div-int/lit8 v16, v6, 0x64

    .line 174
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v15, v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v15, v11

    const-string v9, "%d.%02d"

    invoke-static {v14, v9, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    :cond_4
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v14, v11, [Ljava/lang/Object;

    .line 175
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v14, v10

    const-string v10, "%d"

    invoke-static {v9, v10, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    :cond_5
    const-string v9, "-"

    .line 181
    :goto_5
    iget-object v10, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 182
    iget-object v10, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 183
    iget-object v10, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    const/high16 v14, 0x3f000000    # 0.5f

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 184
    iget-object v10, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    iget-object v10, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 186
    invoke-virtual/range {p0 .. p0}, Landroid/car/app/radio/FreqRulerLayout;->getHeight()I

    move-result v10

    div-int/2addr v10, v12

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    add-int/2addr v10, v11

    int-to-float v10, v10

    iget-object v11, v0, Landroid/car/app/radio/FreqRulerLayout;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v8, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 155
    :cond_6
    iget v8, v0, Landroid/car/app/radio/FreqRulerLayout;->mScaleStep:I

    add-int/2addr v6, v8

    goto/16 :goto_0

    .line 191
    :cond_7
    iget-object v2, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpIndicator:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_8

    .line 192
    invoke-virtual/range {p0 .. p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v3

    iget-object v5, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpIndicator:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    div-float/2addr v2, v4

    .line 193
    invoke-virtual/range {p0 .. p0}, Landroid/car/app/radio/FreqRulerLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v3

    iget-object v3, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpIndicator:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v5, v3

    div-float/2addr v5, v4

    .line 194
    iget-object v3, v0, Landroid/car/app/radio/FreqRulerLayout;->mBmpIndicator:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_8
    return-void
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 96
    invoke-super {p0}, Landroid/car/app/radio/FreqRulerLayoutBase;->onFinishInflate()V

    return-void
.end method

.method protected onFreqOverScrolled(IZ)V
    .locals 8

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFreqOverScrolled: freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clamped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 555
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 556
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 557
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    if-eqz p2, :cond_1

    .line 559
    iget-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    iget v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    const/4 v3, 0x0

    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iget v5, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    goto :goto_0

    .line 562
    :cond_0
    iget p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    if-eq p2, p1, :cond_1

    .line 563
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 564
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onFreqScrollChanged(I)V
    .locals 2

    .line 511
    invoke-direct {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->getRoundFreq(I)I

    move-result v0

    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    if-ne p1, v1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {p0, v0, p1}, Landroid/car/app/radio/FreqRulerLayout;->notifyListenerFreq(II)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 101
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/car/app/radio/FreqRulerLayout;->measureSize(II)I

    move-result p1

    .line 102
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-direct {p0, p2, v0}, Landroid/car/app/radio/FreqRulerLayout;->measureSize(II)I

    move-result p2

    .line 104
    invoke-virtual {p0, p1, p2}, Landroid/car/app/radio/FreqRulerLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 279
    invoke-direct {p0}, Landroid/car/app/radio/FreqRulerLayout;->initVelocityTrackerIfNotExists()V

    .line 280
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 282
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    const/4 v3, -0x1

    if-eq v0, v1, :cond_a

    const/4 v4, 0x2

    if-eq v0, v4, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_e

    goto/16 :goto_4

    .line 332
    :cond_0
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    if-eqz v0, :cond_11

    .line 333
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    if-ne v0, v3, :cond_1

    goto/16 :goto_4

    .line 339
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    .line 340
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 341
    iget v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    sub-float/2addr v3, v0

    float-to-int v3, v3

    .line 342
    iget-object v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownPt:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    sub-float v4, v0, v4

    float-to-int v4, v4

    .line 343
    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    .line 345
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v5, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchSlop:I

    if-le v0, v5, :cond_2

    .line 346
    iput-boolean v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    .line 349
    :cond_2
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    if-eqz v0, :cond_11

    neg-int v0, v4

    .line 350
    invoke-direct {p0, v0, v2}, Landroid/car/app/radio/FreqRulerLayout;->getFreqByOffsetPoint(II)I

    move-result v0

    if-eqz v0, :cond_11

    .line 352
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "xDiff="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", freqOffset="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 353
    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownFreq:I

    add-int/2addr v4, v0

    .line 356
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    if-eqz v0, :cond_6

    iget-object v5, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    if-eqz v5, :cond_6

    .line 357
    iget v6, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    const/high16 v7, 0x40a00000    # 5.0f

    if-ge v4, v6, :cond_3

    int-to-float v3, v3

    mul-float v3, v3, v7

    .line 358
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    invoke-virtual {v0, v3}, Landroid/car/app/radio/EdgeEffect;->onPull(F)V

    .line 359
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_4

    .line 360
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->onRelease()V

    goto :goto_0

    .line 362
    :cond_3
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    if-le v4, v0, :cond_4

    int-to-float v0, v3

    mul-float v0, v0, v7

    .line 363
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    invoke-virtual {v5, v0}, Landroid/car/app/radio/EdgeEffect;->onPull(F)V

    .line 364
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_4

    .line 365
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->onRelease()V

    .line 368
    :cond_4
    :goto_0
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_6

    .line 369
    :cond_5
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    .line 374
    :cond_6
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    .line 375
    iget v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    if-gt v4, v0, :cond_7

    const/4 v2, 0x1

    goto :goto_1

    :cond_7
    move v0, v4

    :goto_1
    if-lt v0, v3, :cond_8

    move v0, v3

    goto :goto_2

    :cond_8
    move v1, v2

    :goto_2
    if-eqz v1, :cond_9

    .line 385
    iget-object v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->clear()V

    .line 387
    :cond_9
    invoke-virtual {p0, v0, v1}, Landroid/car/app/radio/FreqRulerLayout;->onFreqOverScrolled(IZ)V

    .line 388
    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->onFreqScrollChanged(I)V

    goto/16 :goto_4

    .line 294
    :cond_a
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    if-eqz v0, :cond_e

    .line 295
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 297
    iget-boolean v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    if-eqz v1, :cond_d

    .line 298
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    .line 299
    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mMaximumVelocity:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 300
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v0, v0

    .line 302
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mMinimumVelocity:I

    if-le v1, v4, :cond_b

    neg-int v0, v0

    .line 303
    invoke-direct {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->flingFreqBy(I)V

    goto :goto_3

    .line 305
    :cond_b
    iget-object v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    iget v5, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    const/4 v6, 0x0

    iget v7, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    iget v8, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 306
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    .line 308
    :cond_c
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->setTargetFreq(I)V

    .line 309
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->onFreqScrollChanged(I)V

    goto :goto_3

    .line 312
    :cond_d
    invoke-direct {p0, v0, v2}, Landroid/car/app/radio/FreqRulerLayout;->getFreqFromTouchPoint(II)I

    move-result v0

    .line 313
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 314
    iget v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 315
    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->scrollFreqTo(I)V

    .line 320
    :cond_e
    :goto_3
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowLeft:Landroid/car/app/radio/EdgeEffect;

    if-eqz v0, :cond_f

    iget-object v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    if-eqz v1, :cond_f

    .line 321
    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->onRelease()V

    .line 322
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mEdgeGlowRight:Landroid/car/app/radio/EdgeEffect;

    invoke-virtual {v0}, Landroid/car/app/radio/EdgeEffect;->onRelease()V

    .line 324
    :cond_f
    iput-boolean v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    .line 325
    iput-boolean v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsBeingDragged:Z

    .line 326
    iput v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mOffsetFreq:I

    .line 327
    iput v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    .line 328
    invoke-direct {p0}, Landroid/car/app/radio/FreqRulerLayout;->recycleVelocityTracker()V

    .line 329
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    goto :goto_4

    .line 284
    :cond_10
    iput-boolean v1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDown:Z

    .line 285
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownPt:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Point;->set(II)V

    .line 286
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTouchDownFreq:I

    .line 287
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mActivePointerId:I

    .line 288
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastMotionX:F

    .line 289
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_11

    .line 290
    iget-object v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 397
    :cond_11
    :goto_4
    invoke-super {p0, p1}, Landroid/car/app/radio/FreqRulerLayoutBase;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public scrollFreqTo(I)V
    .locals 9

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "scrollFreqTo:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 452
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastScroll:J

    sub-long/2addr v0, v2

    .line 453
    iget v2, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    sub-int v6, p1, v2

    .line 454
    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->setTargetFreq(I)V

    const-wide/16 v2, 0xfa

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    .line 456
    iget-object v3, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    iget v4, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1f4

    invoke-virtual/range {v3 .. v8}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    .line 457
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    goto :goto_0

    .line 459
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_1

    .line 460
    iget-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 462
    :cond_1
    iget p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->setCurrentFreq(I)V

    .line 463
    iget p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    invoke-virtual {p0, p1}, Landroid/car/app/radio/FreqRulerLayout;->onFreqScrollChanged(I)V

    .line 465
    :goto_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mLastScroll:J

    return-void
.end method

.method public setCurrentFreq(I)V
    .locals 2

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCurrentFreq:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 221
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    if-eq v0, p1, :cond_0

    .line 222
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mCurrFreq:I

    .line 223
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setFraqRange(III)V
    .locals 2

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFraqRange: min="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", max="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", step="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 253
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    if-eq v0, p3, :cond_1

    .line 254
    :cond_0
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqBegin:I

    .line 255
    iput p2, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqEnd:I

    .line 256
    iput p3, p0, Landroid/car/app/radio/FreqRulerLayout;->mFreqStep:I

    .line 257
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    :cond_1
    return-void
.end method

.method public setGraduationImage(II)V
    .locals 1

    .line 200
    :try_start_0
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    .line 201
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationLong:Landroid/graphics/Bitmap;

    .line 202
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    .line 203
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mBmpGraduationShort:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setIndicatorImage(I)V
    .locals 1

    .line 210
    :try_start_0
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mBmpIndicator:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public setIsFm(Z)V
    .locals 2

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setIsFm:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/car/app/radio/FreqRulerLayout;->logd(Ljava/lang/String;)V

    .line 268
    iget-boolean v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    if-eq v0, p1, :cond_0

    .line 269
    iput-boolean p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mIsFm:Z

    :cond_0
    return-void
.end method

.method public setOnFreqChangedListener(Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;)V
    .locals 0

    .line 447
    iput-object p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mListener:Landroid/car/app/radio/FreqRulerLayout$OnFreqChangeListener;

    return-void
.end method

.method public setTargetFreq(I)V
    .locals 1

    .line 232
    iget v0, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    if-eq v0, p1, :cond_0

    .line 233
    iput p1, p0, Landroid/car/app/radio/FreqRulerLayout;->mTargetValue:I

    .line 234
    invoke-virtual {p0}, Landroid/car/app/radio/FreqRulerLayout;->postInvalidate()V

    :cond_0
    return-void
.end method
