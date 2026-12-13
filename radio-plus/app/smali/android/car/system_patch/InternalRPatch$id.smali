.class public final Landroid/car/system_patch/InternalRPatch$id;
.super Ljava/lang/Object;
.source "InternalRPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/system_patch/InternalRPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "id"
.end annotation


# static fields
.field public static final icon:I

.field public static final list:I

.field public static final message:I

.field public static final status_bar_latest_event_content:I

.field public static final summary:I

.field public static final title:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "com.android.internal.R$id"

    .line 28
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 30
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const-string v1, "icon"

    .line 33
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$id;->icon:I

    const-string v1, "title"

    .line 34
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$id;->title:I

    const-string v1, "summary"

    .line 35
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$id;->summary:I

    const-string v1, "status_bar_latest_event_content"

    .line 36
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$id;->status_bar_latest_event_content:I

    const-string v1, "message"

    .line 37
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v1

    sput v1, Landroid/car/system_patch/InternalRPatch$id;->message:I

    const-string v1, "list"

    .line 38
    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->getStaticIntFieldValue(Ljava/lang/Class;Ljava/lang/String;)I

    move-result v0

    sput v0, Landroid/car/system_patch/InternalRPatch$id;->list:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
