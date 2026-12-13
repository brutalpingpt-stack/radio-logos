.class public Landroid/car/ui/ImageNumberView;
.super Landroid/view/View;
.source "ImageNumberView.java"


# instance fields
.field protected mBitmapsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field mCharImageMap:Landroid/util/SparseIntArray;

.field mDrawList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mDrawPosY:I

.field protected mDrawStartX:I

.field protected mPaint:Landroid/graphics/Paint;

.field protected mScale:F

.field protected mShowNumber:Ljava/lang/String;

.field protected mTotalNumberHeigth:I

.field protected mTotalNumberWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    .line 25
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    .line 27
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mCharImageMap:Landroid/util/SparseIntArray;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 35
    iput p1, p0, Landroid/car/ui/ImageNumberView;->mScale:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/ImageNumberView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    .line 25
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    .line 27
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mCharImageMap:Landroid/util/SparseIntArray;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 35
    iput p1, p0, Landroid/car/ui/ImageNumberView;->mScale:F

    return-void
.end method

.method private calcDrawPos()Z
    .locals 3

    .line 149
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->getHeight()I

    move-result v0

    iget v1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberHeigth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 150
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->getWidth()I

    move-result v1

    iget v2, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberWidth:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 151
    iget v2, p0, Landroid/car/ui/ImageNumberView;->mDrawStartX:I

    if-ne v1, v2, :cond_1

    iget v2, p0, Landroid/car/ui/ImageNumberView;->mDrawPosY:I

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    .line 152
    :cond_1
    :goto_0
    iput v1, p0, Landroid/car/ui/ImageNumberView;->mDrawStartX:I

    .line 153
    iput v0, p0, Landroid/car/ui/ImageNumberView;->mDrawPosY:I

    .line 154
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->invalidate()V

    const/4 v0, 0x1

    return v0
.end method

.method private getCharImageIndex(C)I
    .locals 2

    .line 145
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mCharImageMap:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    return p1
.end method

.method private measureSize(II)I
    .locals 2

    .line 86
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 87
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    move p1, p2

    :cond_0
    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 162
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 166
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 167
    :goto_0
    iget-object v2, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 168
    iget-object v2, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 169
    iget-object v3, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 172
    :cond_0
    iget-object v3, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 174
    iget v3, p0, Landroid/car/ui/ImageNumberView;->mDrawStartX:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget v4, p0, Landroid/car/ui/ImageNumberView;->mDrawPosY:I

    iget v5, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberHeigth:I

    add-int/2addr v4, v5

    .line 175
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget-object v5, p0, Landroid/car/ui/ImageNumberView;->mPaint:Landroid/graphics/Paint;

    .line 174
    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 176
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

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

    .line 72
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 73
    invoke-direct {p0}, Landroid/car/ui/ImageNumberView;->calcDrawPos()Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 78
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/car/ui/ImageNumberView;->measureSize(II)I

    move-result p1

    .line 79
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-direct {p0, p2, v0}, Landroid/car/ui/ImageNumberView;->measureSize(II)I

    move-result p2

    .line 81
    invoke-virtual {p0, p1, p2}, Landroid/car/ui/ImageNumberView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setCharList([C)V
    .locals 3

    .line 50
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mCharImageMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    const/4 v0, 0x0

    .line 51
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 52
    iget-object v1, p0, Landroid/car/ui/ImageNumberView;->mCharImageMap:Landroid/util/SparseIntArray;

    aget-char v2, p1, v0

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setImageResList([I)V
    .locals 3

    .line 57
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 59
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 60
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    aget v2, p1, v0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 62
    iget-object v2, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 64
    :cond_0
    iget-object v1, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 3

    .line 106
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mShowNumber:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 110
    :cond_0
    iput-object p1, p0, Landroid/car/ui/ImageNumberView;->mShowNumber:Ljava/lang/String;

    .line 112
    iget-object p1, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 114
    iget-object p1, p0, Landroid/car/ui/ImageNumberView;->mShowNumber:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 115
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->invalidate()V

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 122
    iput p1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberWidth:I

    .line 123
    iput p1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberHeigth:I

    .line 125
    :goto_0
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mShowNumber:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 126
    iget-object v0, p0, Landroid/car/ui/ImageNumberView;->mShowNumber:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 127
    invoke-direct {p0, v0}, Landroid/car/ui/ImageNumberView;->getCharImageIndex(C)I

    move-result v0

    .line 128
    iget-object v1, p0, Landroid/car/ui/ImageNumberView;->mDrawList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 129
    iget-object v1, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 130
    iget-object v1, p0, Landroid/car/ui/ImageNumberView;->mBitmapsList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 132
    iget v1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberWidth:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberWidth:I

    .line 133
    iget v1, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberHeigth:I

    .line 134
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 133
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Landroid/car/ui/ImageNumberView;->mTotalNumberHeigth:I

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 139
    :cond_3
    invoke-direct {p0}, Landroid/car/ui/ImageNumberView;->calcDrawPos()Z

    move-result p1

    if-nez p1, :cond_4

    .line 140
    invoke-virtual {p0}, Landroid/car/ui/ImageNumberView;->invalidate()V

    :cond_4
    return-void
.end method

.method test()V
    .locals 0

    return-void
.end method
