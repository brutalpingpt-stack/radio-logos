.class public Landroid/car/define/BtDefine;
.super Ljava/lang/Object;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/BtDefine$BtFun;,
        Landroid/car/define/BtDefine$BtDTMF;,
        Landroid/car/define/BtDefine$BtPhonebookState;,
        Landroid/car/define/BtDefine$BtVoiceState;,
        Landroid/car/define/BtDefine$BtA2dpState;,
        Landroid/car/define/BtDefine$BtUserHfpState;,
        Landroid/car/define/BtDefine$BtHfpOtState;,
        Landroid/car/define/BtDefine$BtHfpState;,
        Landroid/car/define/BtDefine$BtPowerState;,
        Landroid/car/define/BtDefine$BtData;
    }
.end annotation


# static fields
.field public static final ARG_BT_FUN:Ljava/lang/String; = "bt_fun"

.field public static final ARG_CURR_STATE:Ljava/lang/String; = "curr_state"

.field public static final ARG_LAST_STATE:Ljava/lang/String; = "last_state"

.field public static final AVRCP_INFO_ALBUM:I = 0x1

.field public static final AVRCP_INFO_COUNT:I = 0x5

.field public static final AVRCP_INFO_CURR_MEDIA:I = 0x3

.field public static final AVRCP_INFO_TITLE:I = 0x0

.field public static final AVRCP_INFO_TOTAL_MEDIA:I = 0x4

.field public static final AVRCP_INFO_TOTAL_TIME:I = 0x2

.field public static final BT_A2DP_STATE:Ljava/lang/String; = "state.bt.a2dp_state"

.field public static final BT_ACTION_CONNECTED:Ljava/lang/String; = "android.car.bt.CONNECTED"

.field public static final BT_ACTION_CONNECT_STATE:Ljava/lang/String; = "android.car.action.BT_CONNECT_STATE"

.field public static final BT_ACTION_DISCONNECTED:Ljava/lang/String; = "android.car.bt.DISCONNECTED"

.field public static final BT_ACTION_ENTER_TEL:Ljava/lang/String; = "android.car.bt.ENTER_TEL"

.field public static final BT_ACTION_EXIT_TEL:Ljava/lang/String; = "android.car.bt.EXIT_TEL"

.field public static final BT_ACTION_OBD_STATE:Ljava/lang/String; = "android.car.action.OBD_STATE"

.field public static final BT_ACTION_TEL_STATE:Ljava/lang/String; = "android.car.action.BT_TEL_STATE"

.field public static final BT_ADDR_LENGTH:I = 0xc

.field public static final BT_AUTH_STATE:Ljava/lang/String; = "state.bt.auth_state"

.field public static final BT_AVRCP_INFO:Ljava/lang/String; = "state.bt.avrcp_info"

.field public static final BT_CALLLOG_DOWNLOADED:Ljava/lang/String; = "state.bt.calllog_downloaded"

.field public static final BT_CALLLOG_STATE:Ljava/lang/String; = "state.bt.calllog_state"

.field public static final BT_CALL_LOG_IN:I = 0x2

.field public static final BT_CALL_LOG_MISSED:I = 0x3

.field public static final BT_CALL_LOG_OUT:I = 0x1

.field public static final BT_CALL_LOG_UNKOWN:I = 0x0

.field public static final BT_CALL_NAME:Ljava/lang/String; = "state.bt.call_name"

.field public static final BT_CALL_NUMBER:Ljava/lang/String; = "state.bt.call_number"

.field public static final BT_CALL_OTHER_NAME:Ljava/lang/String; = "state.bt.call_other_name"

.field public static final BT_CALL_OTHER_NUMBER:Ljava/lang/String; = "state.bt.call_other_number"

.field public static final BT_CALL_TYPE_IN:I = 0x1

.field public static final BT_CALL_TYPE_OUT:I = 0x2

.field public static final BT_CALL_TYPE_UNKOWN:I = 0x0

.field public static final BT_CBK_PREFIX:Ljava/lang/String; = "callback.bt."

.field public static final BT_DATA_LOCAL_NAME:Ljava/lang/String; = "data.bt.local_name"

.field public static final BT_DATA_PREFIX:Ljava/lang/String; = "data.bt."

.field public static final BT_FIND_PHONE:Ljava/lang/String; = "state.bt.find_phone"

.field public static final BT_HFP_OT_STATE:Ljava/lang/String; = "state.bt.hfp_ot_state"

.field public static final BT_HFP_STATE:Ljava/lang/String; = "state.bt.hfp_state"

.field public static final BT_HOLD_NAME:Ljava/lang/String; = "state.bt.hold_name"

.field public static final BT_HOlD_NUMBER:Ljava/lang/String; = "state.bt.hold_number"

.field public static final BT_IS_MULTI_WINDOW_MODE:Ljava/lang/String; = "state.bt.is_in_multi_window_mode"

.field public static final BT_LOCAL_ADDR:Ljava/lang/String; = "state.bt.local_addr"

.field public static final BT_LOCAL_NAME:Ljava/lang/String; = "state.bt.local_name"

.field public static final BT_PAIR_DEVICE:Ljava/lang/String; = "state.bt.pair_device"

.field public static final BT_PAIR_FAIL:Ljava/lang/String; = "request.bt.pair_fail"

.field public static final BT_PAIR_LIST:Ljava/lang/String; = "state.bt.pair_list"

.field public static final BT_PAIR_SUCCESS:Ljava/lang/String; = "request.bt.pair_success"

.field public static final BT_PB_CURR_COUNT:Ljava/lang/String; = "state.bt.pb_current_count"

.field public static final BT_PHONEBOOK_COLLECT_LIST:Ljava/lang/String; = "state.bt.phonebook_collect_list"

.field public static final BT_PHONEBOOK_COMM_LIST:Ljava/lang/String; = "state.bt.phonebook_comm_list"

.field public static final BT_PHONEBOOK_CURR_COUNT:Ljava/lang/String; = "state.bt.phonebook_curr_count"

.field public static final BT_PHONEBOOK_SOS_LIST:Ljava/lang/String; = "state.bt.phonebook_sos_list"

.field public static final BT_PHONEBOOK_STATE:Ljava/lang/String; = "state.bt.phonebook_state"

.field public static final BT_PIN:Ljava/lang/String; = "state.bt.pin"

.field public static final BT_POWER_STATE:Ljava/lang/String; = "state.bt.power_state"

.field public static final BT_REMOTE_ADDR:Ljava/lang/String; = "state.bt.remote_addr"

.field public static final BT_REMOTE_NAME:Ljava/lang/String; = "state.bt.remote_name"

.field public static final BT_REQ_A2DP_NEXT:Ljava/lang/String; = "request.bt.bt_a2dp_next"

.field public static final BT_REQ_A2DP_PLAY_PAUSE:Ljava/lang/String; = "request.bt.bt_a2dp_play_pause"

.field public static final BT_REQ_A2DP_PREV:Ljava/lang/String; = "request.bt.bt_a2dp_prev"

.field public static final BT_REQ_ANSWER:Ljava/lang/String; = "request.bt.bt_answer"

.field public static final BT_REQ_AUTH_STATE_INFO:Ljava/lang/String; = "request.bt.auth_state"

.field public static final BT_REQ_CALL:Ljava/lang/String; = "request.bt.bt_call"

.field public static final BT_REQ_CHANGE_AUTO_ANSWER:Ljava/lang/String; = "request.bt.change_auto_answer"

.field public static final BT_REQ_CHANGE_AUTO_CONNECT:Ljava/lang/String; = "request.bt.change_auto_connect"

.field public static final BT_REQ_CONNECT:Ljava/lang/String; = "request.bt.bt_connect"

.field public static final BT_REQ_DISCONNECT:Ljava/lang/String; = "request.bt.bt_disconnect"

.field public static final BT_REQ_DTMF:Ljava/lang/String; = "request.bt.bt_dtmf"

.field public static final BT_REQ_FIND_PHONE:Ljava/lang/String; = "request.bt.find_phone"

.field public static final BT_REQ_GET_CALL_LOG:Ljava/lang/String; = "request.bt.get_call_log"

.field public static final BT_REQ_GET_PAIR_LIST:Ljava/lang/String; = "request.bt.get_pair_list"

.field public static final BT_REQ_HANGUP:Ljava/lang/String; = "request.bt.bt_hangup"

.field public static final BT_REQ_PHONEBOOK_START:Ljava/lang/String; = "request.bt.bt_phonebook_start"

.field public static final BT_REQ_PHONEBOOK_STATE_RESET:Ljava/lang/String; = "request.bt.bt_phonebook_state_reset"

.field public static final BT_REQ_PHONEBOOK_STOP:Ljava/lang/String; = "request.bt.bt_phonebook_stop"

.field public static final BT_REQ_PREFIX:Ljava/lang/String; = "request.bt."

.field public static final BT_REQ_QUERY_HFP:Ljava/lang/String; = "request.bt.bt_query_hfp"

.field public static final BT_REQ_REDIAL:Ljava/lang/String; = "request.bt.bt_redial"

.field public static final BT_REQ_REJECT:Ljava/lang/String; = "request.bt.bt_reject"

.field public static final BT_REQ_REJECT_OR_HANGUP:Ljava/lang/String; = "request.bt.bt_reject_or_hangup"

.field public static final BT_REQ_REMOVE_PAIR_LIST:Ljava/lang/String; = "request.bt.remove_pair_list"

.field public static final BT_REQ_RESET:Ljava/lang/String; = "request.bt.bt_reset"

.field public static final BT_REQ_SET_NAME:Ljava/lang/String; = "request.bt.set_name"

.field public static final BT_REQ_SET_PIN:Ljava/lang/String; = "request.bt.set_pin"

.field public static final BT_REQ_STOP_FIND_PHONE:Ljava/lang/String; = "request.bt.stop_find_phone"

.field public static final BT_REQ_UPDATE_FIRMWARE:Ljava/lang/String; = "request.bt.update_firmware"

.field public static final BT_REQ_VOICE_SWITCH:Ljava/lang/String; = "request.bt.bt_voice_switch"

.field public static final BT_REQ_VOICE_TO_BT:Ljava/lang/String; = "request.bt.bt_voice_to_bt"

.field public static final BT_REQ_VOICE_TO_PHONE:Ljava/lang/String; = "request.bt.bt_voice_to_phone"

.field public static final BT_SEARCH_STATE:Ljava/lang/String; = "state.bt.search_state"

.field public static final BT_SETING:Ljava/lang/String; = "state.bt.setting"

.field public static final BT_STATE_PREFIX:Ljava/lang/String; = "state.bt."

.field public static final BT_TALKING_BEGIN_MILLIS:Ljava/lang/String; = "state.bt.talking_begin_millis"

.field public static final BT_TALKING_BEGIN_TIME:Ljava/lang/String; = "state.bt.talking_begin_time"

.field public static final BT_TALKING_HOLD_DURATION:Ljava/lang/String; = "state.bt.talking_hold_duration"

.field public static final BT_TYPE_BC5_HCT:I = 0x8

.field public static final BT_TYPE_BC5_SDK:I = 0x7

.field public static final BT_TYPE_BC6:I = 0x1

.field public static final BT_TYPE_BC6_ECAR:I = 0x3

.field public static final BT_TYPE_BC8:I = 0x2

.field public static final BT_TYPE_BLINK_2161:I = 0xc

.field public static final BT_TYPE_BLINK_BT:I = 0x4

.field public static final BT_TYPE_BLINK_BT_NO_HFP:I = 0x5

.field public static final BT_TYPE_DEF:I = 0x0

.field public static final BT_TYPE_IVT_I145:I = 0xa

.field public static final BT_TYPE_NONE:I = -0x1

.field public static final BT_TYPE_SD835:I = 0x9

.field public static final BT_TYPE_SD968:I = 0x6

.field public static final BT_TYPE_WQ_RF210:I = 0xb

.field public static final BT_UPDATE_PROGRESS:Ljava/lang/String; = "state.bt.bt_update"

.field public static final BT_VERSION_INFO:Ljava/lang/String; = "state.bt.version_info"

.field public static final BT_VOICE_STATE:Ljava/lang/String; = "state.bt.voice_state"

.field public static final CBK_BT_A2dpState:I = 0x10003

.field public static final CBK_BT_HfpOtState:I = 0x1000a

.field public static final CBK_BT_HfpState:I = 0x10002

.field public static final CBK_BT_PhonebookItem:I = 0x9

.field public static final CBK_BT_PhonebookState:I = 0x10008

.field public static final CBK_BT_PowerState:I = 0x10001

.field public static final CBK_BT_VoiceState:I = 0x10004

.field public static final CBK_FLAG_BT_STATE:I = 0x10000

.field public static final EXTRA_ADDR:Ljava/lang/String; = "addr"

.field public static final EXTRA_BT_CONNECTED:Ljava/lang/String; = "bt_connected"

.field public static final EXTRA_BT_ENABLED:Ljava/lang/String; = "bt_enabled"

.field public static final EXTRA_INDEX:Ljava/lang/String; = "index"

.field public static final EXTRA_NAME:Ljava/lang/String; = "name"

.field public static final EXTRA_OBD_STATE:Ljava/lang/String; = "obd_state"

.field public static final MSG_IND_PAIRED_DEVICE:I = 0xca

.field public static final MSG_IND_PAIR_STATE:I = 0xce

.field public static final MSG_IND_SEARCHED_DEVICE:I = 0xc9

.field public static final MSG_IND_SEARCH_START:I = 0xcb

.field public static final MSG_IND_SEARCH_STOP:I = 0xcc

.field public static final MSG_IND_SPP_STATE:I = 0xcd

.field public static final MSG_IND_STATE_CHANGED:I = 0xc8

.field public static final MSG_REQ_GET_ALL_STATE:I = 0x64

.field public static final MSG_REQ_GET_PAIRED_DEVICE:I = 0x67

.field public static final MSG_REQ_PAIR_DEVICE:I = 0x68

.field public static final MSG_REQ_REGISTER_CLIENT:I = 0xa

.field public static final MSG_REQ_REMOVE_PAIR_DEVICE:I = 0x69

.field public static final MSG_REQ_SPP_CONNECT:I = 0x6a

.field public static final MSG_REQ_SPP_DISCONNECT:I = 0x6b

.field public static final MSG_REQ_START_SEARCH:I = 0x65

.field public static final MSG_REQ_STOP_SEARCH:I = 0x66

.field public static final MSG_REQ_UNREGISTER_CLIENT:I = 0xb

.field public static final OBD_STATE_CONNECTED:I = 0x2

.field public static final OBD_STATE_NONE:I = 0x0

.field public static final OBD_STATE_PAIRED:I = 0x1

.field public static final REQ_BT_Fun:I = 0x2

.field public static final REQ_BT_GetData:I = 0x1

.field public static final VOICE_IN_CAR:I = 0x0

.field public static final VOICE_IN_PHONE:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
