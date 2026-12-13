.class public Landroid/car/utils/WidgetUtils;
.super Ljava/lang/Object;
.source "WidgetUtils.java"


# static fields
.field static final CUSTOM_FUN_HAS_FIX_TOP_BAR:I = 0x3

.field static final TAG:Ljava/lang/String; = "WidgetUtils"

.field private static sIWM:Landroid/car/system_patch/IWindowManagerWrapper;

.field static sStatusBarHeight:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjustStatusBarPadding(Landroid/view/View;I)V
    .locals 3

    if-eqz p0, :cond_0

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    .line 131
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    .line 130
    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    return-void
.end method

.method public static dp2px(FLandroid/util/DisplayMetrics;)F
    .locals 1

    const/4 v0, 0x1

    .line 66
    invoke-static {v0, p0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static getStatusBarHeightReflect(Landroid/content/Context;)I
    .locals 3

    :try_start_0
    const-string v0, "com.android.internal.R$dimen"

    .line 87
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "status_bar_height"

    .line 89
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 94
    sget-object v0, Landroid/car/utils/WidgetUtils;->TAG:Ljava/lang/String;

    const-string v1, "get status bar height fail"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return p0
.end method

.method public static getStatusBarPixelSize(Landroid/content/Context;)I
    .locals 1

    .line 101
    sget v0, Landroid/car/utils/WidgetUtils;->sStatusBarHeight:I

    if-gtz v0, :cond_0

    .line 102
    invoke-static {p0}, Landroid/car/utils/WidgetUtils;->getStatusBarHeightReflect(Landroid/content/Context;)I

    move-result p0

    sput p0, Landroid/car/utils/WidgetUtils;->sStatusBarHeight:I

    .line 104
    :cond_0
    sget p0, Landroid/car/utils/WidgetUtils;->sStatusBarHeight:I

    return p0
.end method

.method public static hasFixTopBar()Z
    .locals 4

    .line 112
    sget-object v0, Landroid/car/utils/WidgetUtils;->sIWM:Landroid/car/system_patch/IWindowManagerWrapper;

    if-nez v0, :cond_0

    .line 113
    invoke-static {}, Landroid/car/utils/SystemUtils;->getIWindowManager()Landroid/car/system_patch/IWindowManagerWrapper;

    move-result-object v0

    sput-object v0, Landroid/car/utils/WidgetUtils;->sIWM:Landroid/car/system_patch/IWindowManagerWrapper;

    :cond_0
    const/4 v0, 0x0

    .line 118
    :try_start_0
    sget-object v1, Landroid/car/utils/WidgetUtils;->sIWM:Landroid/car/system_patch/IWindowManagerWrapper;

    if-eqz v1, :cond_1

    .line 119
    sget-object v1, Landroid/car/utils/WidgetUtils;->sIWM:Landroid/car/system_patch/IWindowManagerWrapper;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/car/system_patch/IWindowManagerWrapper;->customFun(IIILjava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 122
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static setButtonsClickListener(Landroid/view/View;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 35
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 36
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 37
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 38
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 39
    invoke-static {v1, p1, p2}, Landroid/car/utils/WidgetUtils;->setButtonsClickListener(Landroid/view/View;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 41
    :cond_1
    instance-of v0, p0, Landroid/widget/Button;

    if-nez v0, :cond_2

    instance-of v0, p0, Landroid/widget/ImageButton;

    if-eqz v0, :cond_4

    :cond_2
    if-eqz p1, :cond_3

    .line 43
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    if-eqz p2, :cond_4

    .line 45
    invoke-virtual {p0, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_4
    return-void
.end method

.method public static setStatusBarTranslucent(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :cond_0

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 73
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0x4000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    :cond_0
    return-void
.end method

.method public static varargs setViewVisibility(I[Landroid/view/View;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 57
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    .line 59
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
