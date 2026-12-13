.class public Landroid/car/app/radio/EdgeEffect;
.super Ljava/lang/Object;
.source "EdgeEffect.java"


# static fields
.field private static final EPSILON:F = 0.001f

.field private static final HELD_EDGE_ALPHA:F = 0.7f

.field private static final HELD_EDGE_SCALE_Y:F = 0.5f

.field private static final HELD_GLOW_ALPHA:F = 0.5f

.field private static final HELD_GLOW_SCALE_Y:F = 0.5f

.field private static final MAX_ALPHA:F = 0.8f

.field private static final MAX_GLOW_HEIGHT:F = 4.0f

.field private static final MIN_VELOCITY:I = 0x64

.field private static final PULL_DECAY_TIME:I = 0x3e8

.field private static final PULL_DISTANCE_ALPHA_GLOW_FACTOR:F = 1.1f

.field private static final PULL_DISTANCE_EDGE_FACTOR:I = 0x7

.field private static final PULL_DISTANCE_GLOW_FACTOR:I = 0x7

.field private static final PULL_EDGE_BEGIN:F = 0.6f

.field private static final PULL_GLOW_BEGIN:F = 1.0f

.field private static final PULL_TIME:I = 0xa7

.field private static final RECEDE_TIME:I = 0x3e8

.field private static final STATE_ABSORB:I = 0x2

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_PULL:I = 0x1

.field private static final STATE_PULL_DECAY:I = 0x4

.field private static final STATE_RECEDE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "EdgeEffect"

.field private static final VELOCITY_EDGE_FACTOR:I = 0x8

.field private static final VELOCITY_GLOW_FACTOR:I = 0x10


# instance fields
.field private final MIN_WIDTH:I

.field private mDuration:F

.field private final mEdge:Landroid/graphics/drawable/Drawable;

.field private mEdgeAlpha:F

.field private mEdgeAlphaFinish:F

.field private mEdgeAlphaStart:F

.field private mEdgeScaleY:F

.field private mEdgeScaleYFinish:F

.field private mEdgeScaleYStart:F

.field private final mGlow:Landroid/graphics/drawable/Drawable;

.field private mGlowAlpha:F

.field private mGlowAlphaFinish:F

.field private mGlowAlphaStart:F

.field private mGlowScaleY:F

.field private mGlowScaleYFinish:F

.field private mGlowScaleYStart:F

.field private mHeight:I

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private final mMinWidth:I

.field private mPullDistance:F

.field private mStartTime:J

.field private mState:I

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    .line 92
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->MIN_WIDTH:I

    const/4 v0, 0x0

    .line 111
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 123
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 124
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    .line 125
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    .line 127
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x43960000    # 300.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mMinWidth:I

    .line 128
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p1, p0, Landroid/car/app/radio/EdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method private update()V
    .locals 9

    .line 340
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    .line 341
    iget-wide v2, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 343
    iget-object v2, p0, Landroid/car/app/radio/EdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-interface {v2, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v2

    .line 345
    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    iget v4, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    sub-float/2addr v4, v3

    mul-float v4, v4, v2

    add-float/2addr v3, v4

    iput v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    .line 346
    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    iget v4, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    sub-float/2addr v4, v3

    mul-float v4, v4, v2

    add-float/2addr v3, v4

    iput v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    .line 347
    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    iget v4, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    sub-float/2addr v4, v3

    mul-float v4, v4, v2

    add-float/2addr v3, v4

    iput v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    .line 348
    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    iget v4, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    sub-float v5, v4, v3

    mul-float v5, v5, v2

    add-float/2addr v3, v5

    iput v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    const v3, 0x3f7fbe77    # 0.999f

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_5

    .line 351
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    const/4 v3, 0x1

    const/high16 v5, 0x447a0000    # 1000.0f

    const/4 v6, 0x4

    const/4 v7, 0x0

    if-eq v0, v3, :cond_4

    const/4 v3, 0x2

    const/4 v8, 0x3

    if-eq v0, v3, :cond_3

    if-eq v0, v8, :cond_2

    if-eq v0, v6, :cond_0

    goto :goto_1

    :cond_0
    cmpl-float v0, v4, v7

    if-eqz v0, :cond_1

    mul-float v4, v4, v4

    div-float/2addr v1, v4

    goto :goto_0

    :cond_1
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 390
    :goto_0
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    sub-float/2addr v3, v0

    mul-float v3, v3, v2

    mul-float v3, v3, v1

    add-float/2addr v0, v3

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    .line 393
    iput v8, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 396
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    goto :goto_1

    .line 353
    :cond_3
    iput v8, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 354
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    .line 355
    iput v5, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    .line 357
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    .line 358
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    .line 359
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    .line 360
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    .line 363
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    .line 364
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    .line 365
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    .line 366
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    goto :goto_1

    .line 369
    :cond_4
    iput v6, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 370
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    .line 371
    iput v5, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    .line 373
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    .line 374
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    .line 375
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    .line 376
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    .line 379
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    .line 380
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    .line 381
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    .line 382
    iput v7, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    :cond_5
    :goto_1
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)Z
    .locals 9

    .line 300
    invoke-direct {p0}, Landroid/car/app/radio/EdgeEffect;->update()V

    .line 302
    iget-object v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    .line 303
    iget-object v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 304
    iget-object v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 305
    iget-object v2, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 307
    iget-object v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    iget v4, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float v4, v4, v7

    float-to-int v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    int-to-float v1, v1

    .line 309
    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    mul-float v3, v3, v1

    mul-float v3, v3, v1

    int-to-float v2, v2

    div-float/2addr v3, v2

    const v2, 0x3f19999a    # 0.6f

    mul-float v3, v3, v2

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v1, v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    .line 312
    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mWidth:I

    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mMinWidth:I

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    sub-int v3, v2, v3

    .line 314
    div-int/lit8 v3, v3, 0x2

    .line 315
    iget-object v8, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    sub-int/2addr v2, v3

    invoke-virtual {v8, v3, v4, v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0

    .line 318
    :cond_0
    iget-object v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v4, v4, v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 321
    :goto_0
    iget-object v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 323
    iget-object v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v2, v2, v7

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    int-to-float v0, v0

    .line 325
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 326
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mWidth:I

    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mMinWidth:I

    if-ge v1, v2, :cond_1

    sub-int v2, v1, v2

    .line 328
    div-int/lit8 v2, v2, 0x2

    .line 329
    iget-object v3, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    sub-int/2addr v1, v2

    invoke-virtual {v3, v2, v4, v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_1

    .line 332
    :cond_1
    iget-object v2, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v4, v4, v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 334
    :goto_1
    iget-object v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 336
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    if-eqz p1, :cond_2

    const/4 v4, 0x1

    :cond_2
    return v4
.end method

.method public finish()V
    .locals 1

    const/4 v0, 0x0

    .line 159
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    return-void
.end method

.method public isFinished()Z
    .locals 1

    .line 151
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAbsorb(I)V
    .locals 4

    const/4 v0, 0x2

    .line 257
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 258
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 260
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    int-to-float v0, p1

    const v1, 0x3cf5c28f    # 0.03f

    mul-float v0, v0, v1

    const v1, 0x3dcccccd    # 0.1f

    add-float/2addr v0, v1

    .line 261
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    const/4 v0, 0x0

    .line 265
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    .line 266
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    const/high16 v1, 0x3f000000    # 0.5f

    .line 269
    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    .line 270
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    mul-int/lit8 v0, p1, 0x8

    const/4 v2, 0x1

    .line 274
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 277
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 276
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    .line 283
    div-int/lit8 v0, p1, 0x64

    mul-int v0, v0, p1

    int-to-float v0, v0

    const v1, 0x391d4952    # 1.5E-4f

    mul-float v0, v0, v1

    const v1, 0x3ccccccd    # 0.025f

    add-float/2addr v0, v1

    const/high16 v1, 0x3fe00000    # 1.75f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    .line 285
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    mul-int/lit8 p1, p1, 0x10

    int-to-float p1, p1

    const v1, 0x3727c5ac    # 1.0E-5f

    mul-float p1, p1, v1

    const v1, 0x3f4ccccd    # 0.8f

    .line 286
    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 285
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    return-void
.end method

.method public onPull(F)V
    .locals 5

    .line 175
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    .line 176
    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    iget-wide v2, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    iget v3, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_0

    return-void

    .line 179
    :cond_0
    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    if-eq v2, v4, :cond_1

    .line 180
    iput v3, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    .line 182
    :cond_1
    iput v4, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 184
    iput-wide v0, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    const/high16 v0, 0x43270000    # 167.0f

    .line 185
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    .line 187
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    add-float/2addr v0, p1

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    .line 188
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3f4ccccd    # 0.8f

    .line 190
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v0, v0, v4

    .line 192
    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 191
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    .line 194
    iget v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    .line 196
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3f8ccccd    # 1.1f

    mul-float v1, v1, v3

    add-float/2addr v0, v1

    .line 194
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    .line 198
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 199
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2

    neg-float v0, v0

    .line 202
    :cond_2
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    cmpl-float p1, p1, v1

    if-nez p1, :cond_3

    .line 203
    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    :cond_3
    const/high16 p1, 0x40800000    # 4.0f

    .line 207
    iget v2, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    mul-float v0, v0, v4

    add-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    .line 210
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    .line 211
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    .line 212
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    .line 213
    iget p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    return-void
.end method

.method public onRelease()V
    .locals 3

    const/4 v0, 0x0

    .line 223
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mPullDistance:F

    .line 225
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    .line 229
    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mState:I

    .line 230
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlpha:F

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaStart:F

    .line 231
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleY:F

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYStart:F

    .line 232
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlpha:F

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaStart:F

    .line 233
    iget v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleY:F

    iput v1, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYStart:F

    .line 235
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeAlphaFinish:F

    .line 236
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mEdgeScaleYFinish:F

    .line 237
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowAlphaFinish:F

    .line 238
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mGlowScaleYFinish:F

    .line 240
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/app/radio/EdgeEffect;->mStartTime:J

    const/high16 v0, 0x447a0000    # 1000.0f

    .line 241
    iput v0, p0, Landroid/car/app/radio/EdgeEffect;->mDuration:F

    return-void
.end method

.method public setSize(II)V
    .locals 0

    .line 138
    iput p1, p0, Landroid/car/app/radio/EdgeEffect;->mWidth:I

    .line 139
    iput p2, p0, Landroid/car/app/radio/EdgeEffect;->mHeight:I

    return-void
.end method
