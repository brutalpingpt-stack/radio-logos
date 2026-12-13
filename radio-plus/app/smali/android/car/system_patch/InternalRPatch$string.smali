.class public final Landroid/car/system_patch/InternalRPatch$string;
.super Ljava/lang/Object;
.source "InternalRPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/system_patch/InternalRPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "string"
.end annotation


# static fields
.field public static final cancel:I

.field public static final no:I

.field public static final ok:I

.field public static final yes:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "com.android.internal.R$string"

    .line 98
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "yes"

    .line 103
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$string;->yes:I

    const-string v1, "no"

    .line 104
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$string;->no:I

    const-string v1, "cancel"

    .line 105
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$string;->cancel:I

    const-string v1, "ok"

    .line 106
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Landroid/car/system_patch/InternalRPatch$string;->ok:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
