.class public Landroid/car/ui/ShadowTextView;
.super Landroid/widget/TextView;
.source "ShadowTextView.java"


# static fields
.field static final TAG:Ljava/lang/String; = "ShadowTextView"


# instance fields
.field mBlurType:Landroid/graphics/BlurMaskFilter$Blur;

.field mCurTextColorField:Ljava/lang/reflect/Field;

.field mEnableFilter:Z

.field mMaskFilter:Landroid/graphics/BlurMaskFilter;

.field mShadowColor:I

.field mShadowColorList:Landroid/content/res/ColorStateList;

.field mShadowSize:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Landroid/car/ui/ShadowTextView;->mEnableFilter:Z

    .line 23
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowColor:I

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowSize:F

    .line 31
    invoke-direct {p0}, Landroid/car/ui/ShadowTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Landroid/car/ui/ShadowTextView;->mEnableFilter:Z

    .line 23
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowColor:I

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowSize:F

    .line 36
    invoke-direct {p0}, Landroid/car/ui/ShadowTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Landroid/car/ui/ShadowTextView;->mEnableFilter:Z

    .line 23
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowColor:I

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowSize:F

    .line 41
    invoke-direct {p0}, Landroid/car/ui/ShadowTextView;->init()V

    return-void
.end method

.method private static getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 1

    .line 66
    :try_start_0
    const-class v0, Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 69
    invoke-virtual {p0}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private init()V
    .locals 2

    const-string v0, "mCurTextColor"

    .line 45
    invoke-static {v0}, Landroid/car/ui/ShadowTextView;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Landroid/car/ui/ShadowTextView;->mCurTextColorField:Ljava/lang/reflect/Field;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 46
    invoke-virtual {p0, v0, v1}, Landroid/car/ui/ShadowTextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 47
    iget-object v1, p0, Landroid/car/ui/ShadowTextView;->mCurTextColorField:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_0

    .line 48
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 88
    iget-boolean v0, p0, Landroid/car/ui/ShadowTextView;->mEnableFilter:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/car/ui/ShadowTextView;->mMaskFilter:Landroid/graphics/BlurMaskFilter;

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {p0}, Landroid/car/ui/ShadowTextView;->getCurrentTextColor()I

    move-result v0

    .line 90
    iget v1, p0, Landroid/car/ui/ShadowTextView;->mShadowColor:I

    invoke-virtual {p0, v1}, Landroid/car/ui/ShadowTextView;->setCurrColor(I)V

    .line 91
    invoke-virtual {p0}, Landroid/car/ui/ShadowTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    .line 92
    iget-object v2, p0, Landroid/car/ui/ShadowTextView;->mMaskFilter:Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 93
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v2, 0x0

    .line 94
    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 95
    invoke-virtual {p0, v0}, Landroid/car/ui/ShadowTextView;->setCurrColor(I)V

    .line 97
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method setCurrColor(I)V
    .locals 1

    .line 75
    iget-object v0, p0, Landroid/car/ui/ShadowTextView;->mCurTextColorField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    .line 77
    :try_start_0
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 81
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 79
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setEnableShadow(Z)V
    .locals 0

    .line 53
    iput-boolean p1, p0, Landroid/car/ui/ShadowTextView;->mEnableFilter:Z

    return-void
.end method

.method public setShadow(IFLandroid/graphics/BlurMaskFilter$Blur;)V
    .locals 0

    .line 57
    iput p1, p0, Landroid/car/ui/ShadowTextView;->mShadowColor:I

    .line 58
    iput p2, p0, Landroid/car/ui/ShadowTextView;->mShadowSize:F

    .line 59
    iput-object p3, p0, Landroid/car/ui/ShadowTextView;->mBlurType:Landroid/graphics/BlurMaskFilter$Blur;

    .line 61
    new-instance p1, Landroid/graphics/BlurMaskFilter;

    iget p2, p0, Landroid/car/ui/ShadowTextView;->mShadowSize:F

    iget-object p3, p0, Landroid/car/ui/ShadowTextView;->mBlurType:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p1, p2, p3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    iput-object p1, p0, Landroid/car/ui/ShadowTextView;->mMaskFilter:Landroid/graphics/BlurMaskFilter;

    return-void
.end method
