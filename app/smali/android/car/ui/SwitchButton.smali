.class public Landroid/car/ui/SwitchButton;
.super Landroid/widget/CheckBox;
.source "SwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ui/SwitchButton$SwitchAnimation;,
        Landroid/car/ui/SwitchButton$PerformClick;
    }
.end annotation


# static fields
.field static final EMPTY_BITMAP:Landroid/graphics/Bitmap;


# instance fields
.field private final EXTENDED_OFFSET_Y:F

.field private final MAX_ALPHA:I

.field private final VELOCITY:F

.field private mAlpha:I

.field private mAnimatedVelocity:F

.field private mAnimating:Z

.field private mAnimationPosition:F

.field private mBackground:Landroid/graphics/Bitmap;

.field private mBroadcasting:Z

.field private mBtnInitPos:F

.field private mBtnNormal:Landroid/graphics/Bitmap;

.field private mBtnOffPos:F

.field private mBtnOnPos:F

.field private mBtnPos:F

.field private mBtnPressed:Landroid/graphics/Bitmap;

.field private mBtnWidth:F

.field private mChecked:Z

.field private mClickTimeout:I

.field private mCurBtnPic:Landroid/graphics/Bitmap;

.field private mExtendOffsetY:F

.field private mFirstDownX:F

.field private mFirstDownY:F

.field private mFrame:Landroid/graphics/Bitmap;

.field private mMask:Landroid/graphics/Bitmap;

.field private mMaskHeight:F

.field private mMaskWidth:F

.field private mOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private mOnCheckedChangeWidgetListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mParent:Landroid/view/ViewParent;

.field private mPerformClick:Landroid/car/ui/SwitchButton$PerformClick;

.field private mRealPos:F

.field private mSaveLayerRectF:Landroid/graphics/RectF;

.field private mTouchSlop:I

.field private mTurningOn:Z

.field private mVelocity:F

.field private mXfermode:Landroid/graphics/PorterDuffXfermode;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x1

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Landroid/car/ui/SwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const v0, 0x101006c

    .line 67
    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/SwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0xff

    .line 45
    iput p3, p0, Landroid/car/ui/SwitchButton;->MAX_ALPHA:I

    .line 46
    iput p3, p0, Landroid/car/ui/SwitchButton;->mAlpha:I

    const/4 p3, 0x0

    .line 47
    iput-boolean p3, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    const/high16 p3, 0x43af0000    # 350.0f

    .line 56
    iput p3, p0, Landroid/car/ui/SwitchButton;->VELOCITY:F

    const/4 p3, 0x0

    .line 58
    iput p3, p0, Landroid/car/ui/SwitchButton;->EXTENDED_OFFSET_Y:F

    .line 76
    invoke-direct {p0, p1, p2}, Landroid/car/ui/SwitchButton;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$200(Landroid/car/ui/SwitchButton;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Landroid/car/ui/SwitchButton;->mAnimating:Z

    return p0
.end method

.method static synthetic access$300(Landroid/car/ui/SwitchButton;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/car/ui/SwitchButton;->doAnimation()V

    return-void
.end method

.method private attemptClaimDrag()V
    .locals 2

    .line 293
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iput-object v0, p0, Landroid/car/ui/SwitchButton;->mParent:Landroid/view/ViewParent;

    .line 294
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mParent:Landroid/view/ViewParent;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 295
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private doAnimation()V
    .locals 3

    .line 369
    iget v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    iget v1, p0, Landroid/car/ui/SwitchButton;->mAnimatedVelocity:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    .line 371
    iget v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    iget v1, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    .line 372
    invoke-direct {p0}, Landroid/car/ui/SwitchButton;->stopAnimation()V

    .line 373
    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    iput v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    const/4 v0, 0x1

    .line 374
    invoke-direct {p0, v0}, Landroid/car/ui/SwitchButton;->setCheckedDelayed(Z)V

    goto :goto_0

    .line 375
    :cond_0
    iget v1, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    .line 376
    invoke-direct {p0}, Landroid/car/ui/SwitchButton;->stopAnimation()V

    .line 377
    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    iput v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    const/4 v0, 0x0

    .line 378
    invoke-direct {p0, v0}, Landroid/car/ui/SwitchButton;->setCheckedDelayed(Z)V

    .line 380
    :cond_1
    :goto_0
    iget v0, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    invoke-direct {p0, v0}, Landroid/car/ui/SwitchButton;->moveView(F)V

    return-void
.end method

.method private getRealPos(F)F
    .locals 2

    .line 306
    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    return p1
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 80
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    .line 81
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v0

    .line 85
    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/car/ui/SwitchButton;->mClickTimeout:I

    .line 86
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Landroid/car/ui/SwitchButton;->mTouchSlop:I

    .line 89
    sget-object v0, Landroid/car/ui/R$styleable;->SwitchButton:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 93
    :try_start_0
    sget p2, Landroid/car/ui/R$styleable;->SwitchButton_switchBackground:I

    .line 94
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    .line 95
    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBackground:Landroid/graphics/Bitmap;

    .line 96
    sget p2, Landroid/car/ui/R$styleable;->SwitchButton_btnPressed:I

    .line 97
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    .line 98
    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnPressed:Landroid/graphics/Bitmap;

    .line 99
    sget p2, Landroid/car/ui/R$styleable;->SwitchButton_btnNormal:I

    .line 100
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    .line 101
    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnNormal:Landroid/graphics/Bitmap;

    .line 102
    sget p2, Landroid/car/ui/R$styleable;->SwitchButton_switchFrame:I

    .line 103
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mFrame:Landroid/graphics/Bitmap;

    .line 104
    sget p2, Landroid/car/ui/R$styleable;->SwitchButton_switchMask:I

    .line 105
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :catch_0
    iget-object p2, p0, Landroid/car/ui/SwitchButton;->mBackground:Landroid/graphics/Bitmap;

    if-nez p2, :cond_0

    .line 111
    sget-object p2, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBackground:Landroid/graphics/Bitmap;

    .line 112
    :cond_0
    iget-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnPressed:Landroid/graphics/Bitmap;

    if-nez p2, :cond_1

    .line 113
    sget-object p2, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnPressed:Landroid/graphics/Bitmap;

    .line 114
    :cond_1
    iget-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnNormal:Landroid/graphics/Bitmap;

    if-nez p2, :cond_2

    .line 115
    sget-object p2, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mBtnNormal:Landroid/graphics/Bitmap;

    .line 116
    :cond_2
    iget-object p2, p0, Landroid/car/ui/SwitchButton;->mFrame:Landroid/graphics/Bitmap;

    if-nez p2, :cond_3

    .line 117
    sget-object p2, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mFrame:Landroid/graphics/Bitmap;

    .line 118
    :cond_3
    iget-object p2, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    if-nez p2, :cond_4

    .line 119
    sget-object p2, Landroid/car/ui/SwitchButton;->EMPTY_BITMAP:Landroid/graphics/Bitmap;

    iput-object p2, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    .line 121
    :cond_4
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 123
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mBtnNormal:Landroid/graphics/Bitmap;

    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mCurBtnPic:Landroid/graphics/Bitmap;

    .line 125
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mBtnPressed:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mBtnWidth:F

    .line 126
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mMaskWidth:F

    .line 127
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mMaskHeight:F

    .line 129
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnWidth:F

    const/high16 p2, 0x40000000    # 2.0f

    div-float v0, p1, p2

    iput v0, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    .line 130
    iget v0, p0, Landroid/car/ui/SwitchButton;->mMaskWidth:F

    div-float/2addr p1, p2

    sub-float/2addr v0, p1

    iput v0, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    .line 132
    iget-boolean p1, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    if-eqz p1, :cond_5

    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    goto :goto_0

    :cond_5
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    :goto_0
    iput p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 133
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton;->getRealPos(F)F

    move-result p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    .line 135
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x43af0000    # 350.0f

    mul-float p2, p2, p1

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p2, v0

    float-to-int p2, p2

    int-to-float p2, p2

    .line 136
    iput p2, p0, Landroid/car/ui/SwitchButton;->mVelocity:F

    const/4 p2, 0x0

    mul-float p1, p1, p2

    add-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p1, p1

    .line 137
    iput p1, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    .line 139
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    iget-object v1, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    .line 140
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    add-float/2addr v2, v3

    invoke-direct {p1, p2, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mSaveLayerRectF:Landroid/graphics/RectF;

    .line 141
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mXfermode:Landroid/graphics/PorterDuffXfermode;

    return-void
.end method

.method private moveView(F)V
    .locals 0

    .line 384
    iput p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 385
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton;->getRealPos(F)F

    move-result p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    .line 386
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->invalidate()V

    return-void
.end method

.method private setCheckedDelayed(Z)V
    .locals 3

    .line 164
    new-instance v0, Landroid/car/ui/SwitchButton$1;

    invoke-direct {v0, p0, p1}, Landroid/car/ui/SwitchButton$1;-><init>(Landroid/car/ui/SwitchButton;Z)V

    const-wide/16 v1, 0xa

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/ui/SwitchButton;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startAnimation(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 345
    iput-boolean v0, p0, Landroid/car/ui/SwitchButton;->mAnimating:Z

    if-eqz p1, :cond_0

    .line 346
    iget p1, p0, Landroid/car/ui/SwitchButton;->mVelocity:F

    neg-float p1, p1

    goto :goto_0

    :cond_0
    iget p1, p0, Landroid/car/ui/SwitchButton;->mVelocity:F

    :goto_0
    iput p1, p0, Landroid/car/ui/SwitchButton;->mAnimatedVelocity:F

    .line 347
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    iput p1, p0, Landroid/car/ui/SwitchButton;->mAnimationPosition:F

    .line 349
    new-instance p1, Landroid/car/ui/SwitchButton$SwitchAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroid/car/ui/SwitchButton$SwitchAnimation;-><init>(Landroid/car/ui/SwitchButton;Landroid/car/ui/SwitchButton$1;)V

    invoke-virtual {p1}, Landroid/car/ui/SwitchButton$SwitchAnimation;->run()V

    return-void
.end method

.method private stopAnimation()V
    .locals 1

    const/4 v0, 0x0

    .line 353
    iput-boolean v0, p0, Landroid/car/ui/SwitchButton;->mAnimating:Z

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 311
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mSaveLayerRectF:Landroid/graphics/RectF;

    iget v1, p0, Landroid/car/ui/SwitchButton;->mAlpha:I

    const/16 v2, 0x1f

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;II)I

    .line 319
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mMask:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    iget-object v2, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 320
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Landroid/car/ui/SwitchButton;->mXfermode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 326
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mBackground:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    iget v2, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    iget-object v4, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 327
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 330
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mFrame:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    iget-object v2, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 333
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mCurBtnPic:Landroid/graphics/Bitmap;

    iget v1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    iget v2, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    iget-object v3, p0, Landroid/car/ui/SwitchButton;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 335
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 340
    iget p1, p0, Landroid/car/ui/SwitchButton;->mMaskWidth:F

    float-to-int p1, p1

    iget p2, p0, Landroid/car/ui/SwitchButton;->mMaskHeight:F

    iget v0, p0, Landroid/car/ui/SwitchButton;->mExtendOffsetY:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    add-float/2addr p2, v0

    float-to-int p2, p2

    invoke-virtual {p0, p1, p2}, Landroid/car/ui/SwitchButton;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 229
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 230
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 231
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 232
    iget v3, p0, Landroid/car/ui/SwitchButton;->mFirstDownX:F

    sub-float v3, v1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 233
    iget v4, p0, Landroid/car/ui/SwitchButton;->mFirstDownY:F

    sub-float v4, v2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    .line 243
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 244
    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnInitPos:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    add-float/2addr v0, p1

    iget p1, p0, Landroid/car/ui/SwitchButton;->mFirstDownX:F

    sub-float/2addr v0, p1

    iput v0, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 245
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    .line 246
    iput v0, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 248
    :cond_1
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_2

    .line 249
    iput v0, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 251
    :cond_2
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    iget v0, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    iget v2, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    sub-float/2addr v0, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Landroid/car/ui/SwitchButton;->mTurningOn:Z

    .line 253
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton;->getRealPos(F)F

    move-result p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    goto :goto_2

    .line 256
    :cond_4
    iget-object v0, p0, Landroid/car/ui/SwitchButton;->mBtnNormal:Landroid/graphics/Bitmap;

    iput-object v0, p0, Landroid/car/ui/SwitchButton;->mCurBtnPic:Landroid/graphics/Bitmap;

    .line 257
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-float p1, v5

    .line 258
    iget v0, p0, Landroid/car/ui/SwitchButton;->mTouchSlop:I

    int-to-float v2, v0

    cmpg-float v2, v4, v2

    if-gez v2, :cond_6

    int-to-float v0, v0

    cmpg-float v0, v3, v0

    if-gez v0, :cond_6

    iget v0, p0, Landroid/car/ui/SwitchButton;->mClickTimeout:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_6

    .line 260
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mPerformClick:Landroid/car/ui/SwitchButton$PerformClick;

    if-nez p1, :cond_5

    .line 261
    new-instance p1, Landroid/car/ui/SwitchButton$PerformClick;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroid/car/ui/SwitchButton$PerformClick;-><init>(Landroid/car/ui/SwitchButton;Landroid/car/ui/SwitchButton$1;)V

    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mPerformClick:Landroid/car/ui/SwitchButton$PerformClick;

    .line 263
    :cond_5
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mPerformClick:Landroid/car/ui/SwitchButton$PerformClick;

    invoke-virtual {p0, p1}, Landroid/car/ui/SwitchButton;->post(Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_9

    .line 264
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->performClick()Z

    goto :goto_2

    .line 267
    :cond_6
    iget-boolean p1, p0, Landroid/car/ui/SwitchButton;->mTurningOn:Z

    xor-int/2addr p1, v1

    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton;->startAnimation(Z)V

    goto :goto_2

    .line 236
    :cond_7
    invoke-direct {p0}, Landroid/car/ui/SwitchButton;->attemptClaimDrag()V

    .line 237
    iput v1, p0, Landroid/car/ui/SwitchButton;->mFirstDownX:F

    .line 238
    iput v2, p0, Landroid/car/ui/SwitchButton;->mFirstDownY:F

    .line 239
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mBtnPressed:Landroid/graphics/Bitmap;

    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mCurBtnPic:Landroid/graphics/Bitmap;

    .line 240
    iget-boolean p1, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    if-eqz p1, :cond_8

    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    goto :goto_1

    :cond_8
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    :goto_1
    iput p1, p0, Landroid/car/ui/SwitchButton;->mBtnInitPos:F

    .line 272
    :cond_9
    :goto_2
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->invalidate()V

    .line 273
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->isEnabled()Z

    move-result p1

    return p1
.end method

.method public performClick()Z
    .locals 2

    .line 284
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-direct {p0, v0}, Landroid/car/ui/SwitchButton;->startAnimation(Z)V

    return v1
.end method

.method public setChecked(Z)V
    .locals 1

    .line 182
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    if-eq v0, p1, :cond_4

    .line 183
    iput-boolean p1, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    if-eqz p1, :cond_0

    .line 185
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOnPos:F

    goto :goto_0

    :cond_0
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnOffPos:F

    :goto_0
    iput p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    .line 186
    iget p1, p0, Landroid/car/ui/SwitchButton;->mBtnPos:F

    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton;->getRealPos(F)F

    move-result p1

    iput p1, p0, Landroid/car/ui/SwitchButton;->mRealPos:F

    .line 187
    invoke-virtual {p0}, Landroid/car/ui/SwitchButton;->invalidate()V

    .line 191
    iget-boolean p1, p0, Landroid/car/ui/SwitchButton;->mBroadcasting:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x1

    .line 195
    iput-boolean p1, p0, Landroid/car/ui/SwitchButton;->mBroadcasting:Z

    .line 196
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    if-eqz p1, :cond_2

    .line 197
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    invoke-interface {p1, p0, v0}, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V

    .line 199
    :cond_2
    iget-object p1, p0, Landroid/car/ui/SwitchButton;->mOnCheckedChangeWidgetListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    if-eqz p1, :cond_3

    .line 200
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    invoke-interface {p1, p0, v0}, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V

    :cond_3
    const/4 p1, 0x0

    .line 203
    iput-boolean p1, p0, Landroid/car/ui/SwitchButton;->mBroadcasting:Z

    :cond_4
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/16 v0, 0xff

    goto :goto_0

    :cond_0
    const/16 v0, 0x7f

    .line 146
    :goto_0
    iput v0, p0, Landroid/car/ui/SwitchButton;->mAlpha:I

    .line 147
    invoke-super {p0, p1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    return-void
.end method

.method public setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 0

    .line 214
    iput-object p1, p0, Landroid/car/ui/SwitchButton;->mOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-void
.end method

.method public toggle()V
    .locals 1

    .line 155
    iget-boolean v0, p0, Landroid/car/ui/SwitchButton;->mChecked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/car/ui/SwitchButton;->setChecked(Z)V

    return-void
.end method
