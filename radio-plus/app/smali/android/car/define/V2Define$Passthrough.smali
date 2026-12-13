.class public Landroid/car/define/V2Define$Passthrough;
.super Ljava/lang/Object;
.source "V2Define.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/V2Define;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Passthrough"
.end annotation


# static fields
.field public static final PT_CBK_CANBUS_CMD:Ljava/lang/String; = "callback.pt.canbus_cmd"

.field public static final PT_CBK_CANBUS_UPDATE_CMD:Ljava/lang/String; = "callback.pt.canbus_update_cmd"

.field public static final PT_CBK_DSP_CMD:Ljava/lang/String; = "callback.pt.dsp_cmd"

.field public static final PT_CBK_PREFIX:Ljava/lang/String; = "callback.pt."

.field public static final PT_CBK_TPMS_CMD:Ljava/lang/String; = "callback.pt.tpms_cmd"

.field public static final PT_CBK_UPDATE_CMD:Ljava/lang/String; = "callback.pt.update_cmd"

.field public static final PT_REQ_CANBUS_CMD:Ljava/lang/String; = "request.pt.canbus_cmd"

.field public static final PT_REQ_CANBUS_UPDATE_CMD:Ljava/lang/String; = "request.pt.canbus_update_cmd"

.field public static final PT_REQ_DSP_CMD:Ljava/lang/String; = "request.pt.dsp_cmd"

.field public static final PT_REQ_IR_CMD:Ljava/lang/String; = "request.pt.ir_cmd"

.field public static final PT_REQ_PREFIX:Ljava/lang/String; = "request.pt."

.field public static final PT_REQ_TPMS_CMD:Ljava/lang/String; = "request.pt.tpms_cmd"

.field public static final PT_REQ_UPDATE_CMD:Ljava/lang/String; = "request.pt.update_cmd"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
