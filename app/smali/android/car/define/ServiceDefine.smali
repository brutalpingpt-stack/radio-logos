.class public Landroid/car/define/ServiceDefine;
.super Ljava/lang/Object;
.source "ServiceDefine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/ServiceDefine$ServerDataBase;
    }
.end annotation


# static fields
.field public static final ARG_ADDR:Ljava/lang/String; = "addr"

.field public static final ARG_ANSWER:Ljava/lang/String; = "answer"

.field public static final ARG_APP_FROM:Ljava/lang/String; = "app_from"

.field public static final ARG_APP_ID:Ljava/lang/String; = "app_id"

.field public static final ARG_APP_TO:Ljava/lang/String; = "app_to"

.field public static final ARG_BOOLEAN:Ljava/lang/String; = "arg_boolean"

.field public static final ARG_BT_AVRCP_INFO:Ljava/lang/String; = "bt_music_info"

.field public static final ARG_BT_UPDATE_PATH:Ljava/lang/String; = "bt_update_path"

.field public static final ARG_BT_UPDATE_PROGRESS:Ljava/lang/String; = "bt_update_progress"

.field public static final ARG_BUNDLE:Ljava/lang/String; = "bundle"

.field public static final ARG_BYTE_ARRAY:Ljava/lang/String; = "arg_byte_array"

.field public static final ARG_CALLLOG_STATE:Ljava/lang/String; = "calllog_state"

.field public static final ARG_CBK_SET:Ljava/lang/String; = "cbk_set"

.field public static final ARG_CONNECT:Ljava/lang/String; = "connect"

.field public static final ARG_COUNT:Ljava/lang/String; = "count"

.field public static final ARG_DATA_REASON:Ljava/lang/String; = "_data_reason"

.field public static final ARG_ENABLE:Ljava/lang/String; = "enable"

.field public static final ARG_FLAG:Ljava/lang/String; = "arg_flag"

.field public static final ARG_FLAGS:Ljava/lang/String; = "flags"

.field public static final ARG_FLOAT:Ljava/lang/String; = "arg_float"

.field public static final ARG_INDEX:Ljava/lang/String; = "index"

.field public static final ARG_INDEX1:Ljava/lang/String; = "index1"

.field public static final ARG_INDEX2:Ljava/lang/String; = "index2"

.field public static final ARG_INT:Ljava/lang/String; = "arg_int"

.field public static final ARG_INT1:Ljava/lang/String; = "arg_int1"

.field public static final ARG_INT2:Ljava/lang/String; = "arg_int2"

.field public static final ARG_INT3:Ljava/lang/String; = "arg_int3"

.field public static final ARG_INT_ARRAY:Ljava/lang/String; = "arg_int_array"

.field public static final ARG_KEY:Ljava/lang/String; = "key"

.field public static final ARG_KEY_FILTER:Ljava/lang/String; = "key_filter"

.field public static final ARG_LICENSE_STATE:Ljava/lang/String; = "license_state"

.field public static final ARG_NAME:Ljava/lang/String; = "name"

.field public static final ARG_NUMBER:Ljava/lang/String; = "number"

.field public static final ARG_PACKAGE_NAME:Ljava/lang/String; = "package_name"

.field public static final ARG_PASSWORD:Ljava/lang/String; = "password"

.field public static final ARG_PIN:Ljava/lang/String; = "pin"

.field public static final ARG_POINT_X:Ljava/lang/String; = "point_x"

.field public static final ARG_POINT_Y:Ljava/lang/String; = "point_y"

.field public static final ARG_REASON:Ljava/lang/String; = "reason"

.field public static final ARG_REPEAT_COUNT:Ljava/lang/String; = "repeat_count"

.field public static final ARG_SHOWUI:Ljava/lang/String; = "showui"

.field public static final ARG_STRING:Ljava/lang/String; = "arg_string"

.field public static final ARG_TYPE:Ljava/lang/String; = "type"

.field public static final ARG_VALUE:Ljava/lang/String; = "value"

.field public static final ARG_VERSION:Ljava/lang/String; = "version"

.field public static final ARG_VOL:Ljava/lang/String; = "vol"

.field public static final CAR_SERVICE_NAME:Ljava/lang/String; = "car"

.field public static final CAR_SOCKET_SERVER_NAME:Ljava/lang/String; = "car_socket_server"

.field public static final CBK_CANBUS_Data:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_CANBUS_ModToArm:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_CANBUS_UPDATE_Data:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_CarKey:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_ClientRequest:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_DataChange:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_EnterApp:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_ExitApp:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_McuKey:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_McuRequest:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_SourceChange:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_MAIN_SystemStateChange:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CBK_UPDATE_Data:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FALSE:I = 0x0

.field public static final PRO_TYPE_BT:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_CanBusCmd:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_CanbusUpdateCmd:I = 0x100
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_Main:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_McuRawCmd:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_Radio:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_Setting:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_UpdateCmd:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PRO_TYPE_Video:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_CANBUS_Data:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_CANBUS_ModToMcu:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_CANBUS_UPDATE_Data:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_CarKey:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_ClientRequest:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_EnterApp:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_ExitApp:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetCurrentSource:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetSpecialAppState:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetValue:I = 0x64
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetValueByFilter:I = 0x66
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetValueByPrefix:I = 0x65
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_GetVersion:I = 0x0

.field public static final REQ_MAIN_GetVol:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_McuKey:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_MAIN_SetValue:I = 0x67
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQ_UPDATE_Data:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TRUE:I = 0x1

.field static sProTypeNameTable:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 267
    new-instance v0, Landroid/util/SparseArray;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    .line 274
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/4 v1, 0x1

    const-string v2, "Main"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 275
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/4 v1, 0x2

    const-string v2, "Radio"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 276
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/4 v1, 0x4

    const-string v2, "BT"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 277
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x8

    const-string v2, "Video"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 278
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x10

    const-string v2, "Setting"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 279
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x20

    const-string v2, "McuRawCmd"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 280
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x40

    const-string v2, "CanBusCmd"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 281
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x80

    const-string v2, "UpdateCmd"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 282
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const/16 v1, 0x100

    const-string v2, "CanbusUpdateCmd"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getProTypeName(I)Ljava/lang/String;
    .locals 2

    .line 270
    sget-object v0, Landroid/car/define/ServiceDefine;->sProTypeNameTable:Landroid/util/SparseArray;

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
