.class public Landroid/car/system_patch/IntentPatch;
.super Ljava/lang/Object;
.source "IntentPatch.java"


# static fields
.field public static final ACTION_ACC_EVENT:Ljava/lang/String; = "android.intent.action.ACC_EVENT"

.field public static final ACTION_REQUEST_SHUTDOWN:Ljava/lang/String; = "android.intent.action.ACTION_REQUEST_SHUTDOWN"

.field public static final ACTION_REQUEST_SHUTDOWN_ANDROID_O:Ljava/lang/String; = "com.android.internal.intent.action.REQUEST_SHUTDOWN"

.field public static final ACTION_SHOW_BRIGHTNESS_DIALOG:Ljava/lang/String;

.field public static final EXTRA_ACC_STATE:Ljava/lang/String; = "android.intent.extra.ACC_STATE"

.field public static final EXTRA_ACC_STATE_OFF:I = 0x0

.field public static final EXTRA_ACC_STATE_ON:I = 0x1

.field public static final EXTRA_KEY_CONFIRM:Ljava/lang/String; = "android.intent.extra.KEY_CONFIRM"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-le v0, v1, :cond_0

    const-string v0, "com.android.intent.action.SHOW_BRIGHTNESS_DIALOG"

    goto :goto_0

    :cond_0
    const-string v0, "android.intent.action.SHOW_BRIGHTNESS_DIALOG"

    :goto_0
    sput-object v0, Landroid/car/system_patch/IntentPatch;->ACTION_SHOW_BRIGHTNESS_DIALOG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getShutdownAction()Ljava/lang/String;
    .locals 2

    .line 22
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const-string v0, "com.android.internal.intent.action.REQUEST_SHUTDOWN"

    goto :goto_0

    :cond_0
    const-string v0, "android.intent.action.ACTION_REQUEST_SHUTDOWN"

    :goto_0
    return-object v0
.end method
