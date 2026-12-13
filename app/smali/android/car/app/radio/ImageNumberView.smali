.class public Landroid/car/app/radio/ImageNumberView;
.super Landroid/view/View;
.source "ImageNumberView.java"


# static fields
.field private static final CENTIGRADE:I = 0xc

.field private static final DOT:I = 0xa

.field private static final FAHRENHEIT:I = 0xd

.field private static final IMG_COUNT:I = 0xe

.field private static final MAX_NUMBER_LENGTH:I = 0x14

.field private static final NEGATIVE:I = 0xb

.field private static final SPACING_BETWEEN_IMAGES:I = 0x2


# instance fields
.field protected mBitmaps:[Landroid/graphics/Bitmap;

.field protected mDrawCount:I

.field protected mDrawList:[I

.field protected mDrawPosY:I

.field protected mDrawStartX:I

.field protected mPaint:Landroid/graphics/Paint;

.field protected mShowNumber:Ljava/lang/String;

.field protected mTotalNumberHeigth:I

.field protected mTotalNumberWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    const/16 p1, 0x14

    .line 25
    new-array p1, p1, [I

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    const/16 p1, 0xe

    .line 29
    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Landroid/car/app/radio/ImageNumberView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    const/16 p1, 0x14

    .line 25
    new-array p1, p1, [I

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    const/4 p1, 0x0

    .line 26
    iput p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    const/16 p1, 0xe

    .line 29
    new-array p1, p1, [Landroid/graphics/Bitmap;

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    return-void
.end method

.method private calcDrawPos()Z
    .locals 3

    .line 172
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->getHeight()I

    move-result v0

    iget v1, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberHeigth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 173
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->getWidth()I

    move-result v1

    iget v2, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberWidth:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 174
    iget v2, p0, Landroid/car/app/radio/ImageNumberView;->mDrawStartX:I

    if-ne v1, v2, :cond_1

    iget v2, p0, Landroid/car/app/radio/ImageNumberView;->mDrawPosY:I

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    .line 175
    :cond_1
    :goto_0
    iput v1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawStartX:I

    .line 176
    iput v0, p0, Landroid/car/app/radio/ImageNumberView;->mDrawPosY:I

    .line 177
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->invalidate()V

    const/4 v0, 0x1

    return v0
.end method

.method private getCharImageIndex(C)I
    .locals 1

    const/16 v0, 0x2d

    if-eq p1, v0, :cond_3

    const/16 v0, 0x2e

    if-eq p1, v0, :cond_2

    const/16 v0, 0x43

    if-eq p1, v0, :cond_1

    const/16 v0, 0x46

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, -0x1

    return p1

    :pswitch_0
    const/16 p1, 0x9

    return p1

    :pswitch_1
    const/16 p1, 0x8

    return p1

    :pswitch_2
    const/4 p1, 0x7

    return p1

    :pswitch_3
    const/4 p1, 0x6

    return p1

    :pswitch_4
    const/4 p1, 0x5

    return p1

    :pswitch_5
    const/4 p1, 0x4

    return p1

    :pswitch_6
    const/4 p1, 0x3

    return p1

    :pswitch_7
    const/4 p1, 0x2

    return p1

    :pswitch_8
    const/4 p1, 0x1

    return p1

    :pswitch_9
    const/4 p1, 0x0

    return p1

    :cond_0
    const/16 p1, 0xd

    return p1

    :cond_1
    const/16 p1, 0xc

    return p1

    :cond_2
    const/16 p1, 0xa

    return p1

    :cond_3
    const/16 p1, 0xb

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private measureSize(II)I
    .locals 2

    .line 74
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 75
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

    .line 82
    :cond_1
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_0
    return p2
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 185
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 189
    iget-object v0, p0, Landroid/car/app/radio/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 190
    :goto_0
    iget v2, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    if-ge v1, v2, :cond_2

    .line 191
    iget-object v2, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    aget v2, v2, v1

    const/16 v3, 0xe

    if-ge v2, v3, :cond_1

    if-gez v2, :cond_0

    goto :goto_1

    .line 195
    :cond_0
    iget-object v3, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    aget-object v2, v3, v2

    if-eqz v2, :cond_1

    .line 197
    iget v3, p0, Landroid/car/app/radio/ImageNumberView;->mDrawStartX:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget v4, p0, Landroid/car/app/radio/ImageNumberView;->mDrawPosY:I

    iget v5, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberHeigth:I

    add-int/2addr v4, v5

    .line 198
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget-object v5, p0, Landroid/car/app/radio/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    .line 197
    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 199
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v0, v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 61
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 62
    invoke-direct {p0}, Landroid/car/app/radio/ImageNumberView;->calcDrawPos()Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/car/app/radio/ImageNumberView;->measureSize(II)I

    move-result p1

    .line 68
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-direct {p0, p2, v0}, Landroid/car/app/radio/ImageNumberView;->measureSize(II)I

    move-result p2

    .line 70
    invoke-virtual {p0, p1, p2}, Landroid/car/app/radio/ImageNumberView;->setMeasuredDimension(II)V

    return-void
.end method

.method setImageResList([I)V
    .locals 3

    const/4 v0, 0x0

    .line 51
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 52
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    aget v2, p1, v0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 54
    iget-object v2, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v2, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 3

    invoke-static {p0, p1}, Lpt/clovi/Ui;->mainFreq(Landroid/view/View;Ljava/lang/String;)V

    .line 98
    iget-object v0, p0, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 102
    :cond_0
    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;

    .line 104
    iget-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 105
    iput v0, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    .line 106
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->invalidate()V

    return-void

    .line 112
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    .line 114
    iget p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    iget-object v1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    array-length v1, v1

    if-le p1, v1, :cond_2

    .line 115
    new-array p1, p1, [I

    iput-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    :cond_2
    const/4 p1, -0x2

    .line 118
    iput p1, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberWidth:I

    .line 119
    iput v0, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberHeigth:I

    .line 121
    :goto_0
    iget p1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawCount:I

    if-ge v0, p1, :cond_4

    .line 122
    iget-object p1, p0, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 123
    invoke-direct {p0, p1}, Landroid/car/app/radio/ImageNumberView;->getCharImageIndex(C)I

    move-result p1

    .line 124
    iget-object v1, p0, Landroid/car/app/radio/ImageNumberView;->mDrawList:[I

    aput p1, v1, v0

    const/4 v1, -0x1

    if-eq p1, v1, :cond_3

    const/16 v1, 0xe

    if-ge p1, v1, :cond_3

    .line 125
    iget-object v1, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    aget-object v2, v1, p1

    if-eqz v2, :cond_3

    .line 126
    iget v2, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberWidth:I

    aget-object v1, v1, p1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    add-int/2addr v2, v1

    iput v2, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberWidth:I

    .line 127
    iget v1, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberHeigth:I

    iget-object v2, p0, Landroid/car/app/radio/ImageNumberView;->mBitmaps:[Landroid/graphics/Bitmap;

    aget-object p1, v2, p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Landroid/car/app/radio/ImageNumberView;->mTotalNumberHeigth:I

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 131
    :cond_4
    invoke-direct {p0}, Landroid/car/app/radio/ImageNumberView;->calcDrawPos()Z

    move-result p1

    if-nez p1, :cond_5

    .line 132
    invoke-virtual {p0}, Landroid/car/app/radio/ImageNumberView;->invalidate()V

    :cond_5
    return-void
.end method

.method test()V
    .locals 0

    return-void
.end method
