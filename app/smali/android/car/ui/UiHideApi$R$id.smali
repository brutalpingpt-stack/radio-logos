.class public final Landroid/car/ui/UiHideApi$R$id;
.super Ljava/lang/Object;
.source "UiHideApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/UiHideApi$R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "id"
.end annotation


# static fields
.field public static final progress:I

.field public static final secondaryProgress:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "id"

    .line 34
    invoke-static {v0}, Landroid/car/ui/UiHideApi;->getInternalRClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "progress"

    .line 39
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/ui/UiHideApi$R$id;->progress:I

    const-string v1, "secondaryProgress"

    .line 40
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Landroid/car/ui/UiHideApi$R$id;->secondaryProgress:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
