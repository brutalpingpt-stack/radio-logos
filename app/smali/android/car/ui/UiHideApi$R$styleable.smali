.class public final Landroid/car/ui/UiHideApi$R$styleable;
.super Ljava/lang/Object;
.source "UiHideApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/UiHideApi$R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final ProgressBar:[I

.field public static final ProgressBar_animationResolution:I

.field public static final ProgressBar_indeterminate:I

.field public static final ProgressBar_indeterminateBehavior:I

.field public static final ProgressBar_indeterminateDrawable:I

.field public static final ProgressBar_indeterminateDuration:I

.field public static final ProgressBar_indeterminateOnly:I

.field public static final ProgressBar_interpolator:I

.field public static final ProgressBar_max:I

.field public static final ProgressBar_maxHeight:I

.field public static final ProgressBar_maxWidth:I

.field public static final ProgressBar_minHeight:I

.field public static final ProgressBar_minWidth:I

.field public static final ProgressBar_progress:I

.field public static final ProgressBar_progressDrawable:I

.field public static final ProgressBar_secondaryProgress:I

.field public static final SeekBar:[I

.field public static final SeekBar_thumb:I

.field public static final SeekBar_thumbOffset:I

.field public static final Theme:[I

.field public static final Theme_disabledAlpha:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    :try_start_0
    const-string v0, "styleable"

    .line 107
    invoke-static {v0}, Landroid/car/ui/UiHideApi;->getInternalRClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 109
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "ProgressBar"

    .line 112
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticFieldValue(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    check-cast v1, [I

    sput-object v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar:[I

    const-string v1, "SeekBar"

    .line 113
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticFieldValue(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    check-cast v2, [I

    sput-object v2, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar:[I

    .line 114
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticFieldValue(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    check-cast v1, [I

    sput-object v1, Landroid/car/ui/UiHideApi$R$styleable;->Theme:[I

    const-string v1, "ProgressBar_progressDrawable"

    .line 116
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_progressDrawable:I

    const-string v1, "ProgressBar_indeterminateDuration"

    .line 117
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateDuration:I

    const-string v1, "ProgressBar_minWidth"

    .line 118
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_minWidth:I

    const-string v1, "ProgressBar_maxWidth"

    .line 119
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_maxWidth:I

    const-string v1, "ProgressBar_minHeight"

    .line 120
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_minHeight:I

    const-string v1, "ProgressBar_maxHeight"

    .line 121
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_maxHeight:I

    const-string v1, "ProgressBar_indeterminateBehavior"

    .line 122
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateBehavior:I

    const-string v1, "ProgressBar_interpolator"

    .line 123
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_interpolator:I

    const-string v1, "ProgressBar_max"

    .line 124
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_max:I

    const-string v1, "ProgressBar_progress"

    .line 125
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_progress:I

    const-string v1, "ProgressBar_secondaryProgress"

    .line 126
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_secondaryProgress:I

    const-string v1, "ProgressBar_indeterminateDrawable"

    .line 127
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateDrawable:I

    const-string v1, "ProgressBar_indeterminateOnly"

    .line 128
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminateOnly:I

    const-string v1, "ProgressBar_indeterminate"

    .line 129
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_indeterminate:I

    const-string v1, "ProgressBar_animationResolution"

    .line 130
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->ProgressBar_animationResolution:I

    const-string v1, "SeekBar_thumb"

    .line 131
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar_thumb:I

    const-string v1, "SeekBar_thumbOffset"

    .line 132
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$styleable;->SeekBar_thumbOffset:I

    const-string v1, "Theme_disabledAlpha"

    .line 133
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Landroid/car/ui/UiHideApi$R$styleable;->Theme_disabledAlpha:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
