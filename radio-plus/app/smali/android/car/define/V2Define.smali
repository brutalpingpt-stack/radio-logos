.class public Landroid/car/define/V2Define;
.super Ljava/lang/Object;
.source "V2Define.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/V2Define$Global;,
        Landroid/car/define/V2Define$App;,
        Landroid/car/define/V2Define$Passthrough;,
        Landroid/car/define/V2Define$Main;,
        Landroid/car/define/V2Define$DataManager;
    }
.end annotation


# static fields
.field public static final BROADCAST_PREFIX:Ljava/lang/String; = "broadcast."

.field public static final CALLBACK_PREFIX:Ljava/lang/String; = "callback."

.field public static final CAR_ACTION_REQUEST_TO_CAR_SERVICE:Ljava/lang/String; = "android.car.action.REQUEST_TO_CAR_SERVICE"

.field public static final CAR_ACTION_REQUEST_TO_CAR_SERVICE_FROM_SYSTEM:Ljava/lang/String; = "android.car.action.REQUEST_TO_CAR_SERVICE_FROM_SYSTEM"

.field public static final CAR_PROTOCOL_VERSION_1:I = 0x0

.field public static final CAR_PROTOCOL_VERSION_2:I = 0x1

.field public static final CAR_PROTOCOL_VERSION_3:I = 0x2

.field public static final DATA_PREFIX:Ljava/lang/String; = "data."

.field public static final EXTRA_REQUEST_WHAT:Ljava/lang/String; = "__what"

.field public static final INFO_PREFIX:Ljava/lang/String; = "info."

.field public static final REQUEST_PREFIX:Ljava/lang/String; = "request."

.field public static final STATE_PREFIX:Ljava/lang/String; = "state."


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
