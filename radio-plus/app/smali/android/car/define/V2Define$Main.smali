.class public Landroid/car/define/V2Define$Main;
.super Ljava/lang/Object;
.source "V2Define.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/V2Define;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Main"
.end annotation


# static fields
.field public static final HEADLIGHT_STATE:Ljava/lang/String; = "state.main.headlight_state"

.field public static final MAIN_CBK_ON_CAR_KEY:Ljava/lang/String; = "callback.main.on_car_key"

.field public static final MAIN_CBK_ON_CLIENT_REQUEST:Ljava/lang/String; = "callback.main.on_client_request"

.field public static final MAIN_CBK_ON_ENTER_APP:Ljava/lang/String; = "callback.main.on_enter_app"

.field public static final MAIN_CBK_ON_EXIT_APP:Ljava/lang/String; = "callback.main.on_exit_app"

.field public static final MAIN_CBK_ON_MCU_KEY:Ljava/lang/String; = "callback.main.on_mcu_key"

.field public static final MAIN_CBK_ON_MCU_REQUEST:Ljava/lang/String; = "callback.main.on_mcu_request"

.field public static final MAIN_CBK_ON_SOURCE_CHANGED:Ljava/lang/String; = "callback.main.on_source_changed"

.field public static final MAIN_CBK_ON_SYSTEM_STATE_CHANGED:Ljava/lang/String; = "callback.main.on_system_state_changed"

.field public static final MAIN_CBK_PREFIX:Ljava/lang/String; = "callback.main."

.field public static final MAIN_DATA_PREFIX:Ljava/lang/String; = "data.main."

.field public static final MAIN_INFO_PREFIX:Ljava/lang/String; = "info.main."

.field public static final MAIN_REQ_CLIENT_REQUEST:Ljava/lang/String; = "request.main.client_request"

.field public static final MAIN_REQ_EXIT_SCREEN_SAVER:Ljava/lang/String; = "request.main.exit_screen_saver"

.field public static final MAIN_REQ_GET_VERSION:Ljava/lang/String; = "request.main.get_version"

.field public static final MAIN_REQ_MCU_TEMP_MUTE:Ljava/lang/String; = "request.main.temp_mute"

.field public static final MAIN_REQ_MEDIA_SWITCH_RESULT:Ljava/lang/String; = "request.main.media_switch_result"

.field public static final MAIN_REQ_PREFIX:Ljava/lang/String; = "request.main."

.field public static final MAIN_REQ_SEND_CAR_KEY:Ljava/lang/String; = "request.main.send_car_key"

.field public static final MAIN_REQ_SEND_MCU_KEY:Ljava/lang/String; = "request.main.send_mcu_key"

.field public static final MAIN_REQ_SET_MCU_WORK_MODE:Ljava/lang/String; = "request.main.set_mcu_work_mode"

.field public static final MAIN_REQ_VOICE_ACTION:Ljava/lang/String; = "request.main.voice_action"

.field public static final MAIN_STATE_PREFIX:Ljava/lang/String; = "state.main."

.field public static final MCU_PROTOCOL_VERSION:Ljava/lang/String; = "mcu_protocol_version"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
