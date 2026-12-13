.class public final Landroid/car/ui/UiHideApi$R$attr;
.super Ljava/lang/Object;
.source "UiHideApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/UiHideApi$R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "attr"
.end annotation


# static fields
.field public static final buttonStyle:I

.field public static final imageButtonStyle:I

.field public static final progressBarStyle:I

.field public static final seekBarStyle:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "attr"

    .line 53
    invoke-static {v0}, Landroid/car/ui/UiHideApi;->getInternalRClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 55
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "progressBarStyle"

    .line 58
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$attr;->progressBarStyle:I

    const-string v1, "seekBarStyle"

    .line 59
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$attr;->seekBarStyle:I

    const-string v1, "buttonStyle"

    .line 60
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$attr;->buttonStyle:I

    const-string v1, "imageButtonStyle"

    .line 61
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Landroid/car/ui/UiHideApi$R$attr;->imageButtonStyle:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
