.class public Landroid/car/define/PropDefine;
.super Ljava/lang/Object;
.source "PropDefine.java"


# static fields
.field public static final DEF_HEADLIGHT_DIM:I = 0x1e

.field public static final DEF_HIGH_TEMP_START_MIN:I = 0x14

.field public static final DEF_VOL_KEY_BEEP:Z = true

.field public static final POWER_OFF_MODE_DEF:I = 0x0

.field public static final POWER_OFF_MODE_TIME:I = 0x1

.field public static final PROP_AUTH_STATE:Ljava/lang/String; = "car.auth_state"

.field public static final PROP_AUTOPLAY:Ljava/lang/String; = "persist.car.autoplay"

.field public static final PROP_AUTO_TOUCH_CALI:Ljava/lang/String; = "persist.car.auto_touch_cali"

.field public static final PROP_BACK_EXIT_SRC:Ljava/lang/String; = "persist.car.back_exit_src"

.field public static final PROP_BOARD_CHECK_PWD:Ljava/lang/String; = "persist.car.board_check_pwd"

.field public static final PROP_BT_AND_BTM_SPLIT:Ljava/lang/String; = "car.bt_and_btm_split"

.field public static final PROP_BT_INIT_NAME:Ljava/lang/String; = "persist.car.bt_init_name"

.field public static final PROP_CAR_BOOT_COMPLETED:Ljava/lang/String; = "car.boot_completed"

.field public static final PROP_CAR_BRIGHTNESS_VALUE:Ljava/lang/String; = "car.brightness_value"

.field public static final PROP_CAR_BT_ADDR:Ljava/lang/String; = "persist.car.bt_addr"

.field public static final PROP_CAR_SWICTH_VOICE_BY_ARM:Ljava/lang/String; = "persist.car.switch_voice_by_arm"

.field public static final PROP_CAR_VOICE_CHANNEL_AUX:Ljava/lang/String; = "persist.car.voice_channel_0"

.field public static final PROP_CAR_VOICE_CHANNEL_GPS:Ljava/lang/String; = "persist.car.voice_channel_1"

.field public static final PROP_DEF_BRIGHTNESS:Ljava/lang/String; = "persist.car.def_brightness"

.field public static final PROP_DEF_DVR_APP:Ljava/lang/String; = "persist.car.def_dvr_app"

.field public static final PROP_DEF_HOME:Ljava/lang/String; = "persist.car.def_home"

.field public static final PROP_DEF_INPUTMETHOD_CN:Ljava/lang/String; = "persist.car.def_im_cn"

.field public static final PROP_DEF_POWER_ON:Ljava/lang/String; = "persist.car.def_power_on"

.field public static final PROP_DEF_TPMS_APP:Ljava/lang/String; = "persist.car.def_tpms_app"

.field public static final PROP_DISABLE_BRIGHTNESS:Ljava/lang/String; = "persist.car.disable_brightness"

.field public static final PROP_DISABLE_VOL:Ljava/lang/String; = "persist.car.disable_vol"

.field public static final PROP_DVR_CVBS_DISPLAY_PARAMS:Ljava/lang/String; = "persist.car.dvr.cvbs_display_params"

.field public static final PROP_FACTORY_PSW:Ljava/lang/String; = "persist.car.factory_psw"

.field public static final PROP_FAST_START_DATE_WIDGET:Ljava/lang/String; = "persist.car.fast_start_date_widget"

.field public static final PROP_FLOATBALL_AUTO:Ljava/lang/String; = "persist.car.floatball_auto"

.field public static final PROP_GPS_ALWAYS_ON:Ljava/lang/String; = "persist.car.gps_always_on"

.field public static final PROP_HEADLIGHT_DIM:Ljava/lang/String; = "persist.car.headlight_dim"

.field public static final PROP_HIGH_TEMP_START_MIN:Ljava/lang/String; = "persist.car.high_temp_start_min"

.field public static final PROP_INSTALLED:Ljava/lang/String; = "persist.car.installed"

.field public static final PROP_LAUN_FILTER_LIST:Ljava/lang/String; = "persist.car.laun_filter_list"

.field public static final PROP_LONG_MULTI_TOUCH_TIMEOUT:Ljava/lang/String; = "persist.car.long_mt_timeout"

.field public static final PROP_MCU_BAUDRATE:Ljava/lang/String; = "persist.car.mcu_baudrate"

.field public static final PROP_MCU_DISABLED_MODE:Ljava/lang/String; = "persist.car.mcu_disabled_mode"

.field public static final PROP_MCU_REOPEN_UART:Ljava/lang/String; = "persist.car.mcu_reopen_uart"

.field public static final PROP_MCU_UART:Ljava/lang/String; = "persist.car.mcu_uart"

.field public static final PROP_MCU_UP_CHECK:Ljava/lang/String; = "persist.car.mcu_up_check"

.field public static final PROP_NIGHT_MODE_LEVEL:Ljava/lang/String; = "persist.car.night_mode_level"

.field public static final PROP_OLD_WHEEL_SETTING:Ljava/lang/String; = "persist.car.wheel_old"

.field public static final PROP_OPEN_VOICE_CHANNEL:Ljava/lang/String; = "persist.car.open_voice_channel"

.field public static final PROP_POWER_OFF_MODE:Ljava/lang/String; = "persist.car.power_off_mode"

.field public static final PROP_STORAGE_NAME_REPLACE:Ljava/lang/String; = "persist.car.sto_name_replace"

.field public static final PROP_STORAGE_REMAP:Ljava/lang/String; = "persist.car.storage_remap"

.field public static final PROP_VIDEO_LOGO:Ljava/lang/String; = "persist.car.video_logo"

.field public static final PROP_VOICE_TIP:Ljava/lang/String; = "persist.car.voice.tip"

.field public static final PROP_VOL_KEY_BEEP:Ljava/lang/String; = "persist.car.vol_key_beep"

.field public static final PROP_WAKE_UP_OPEN_UART_DELAY:Ljava/lang/String; = "persist.car.wake_up_uart_delay"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isDisableBrightness()Z
    .locals 2

    const-string v0, "persist.car.disable_brightness"

    const/4 v1, 0x0

    .line 93
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static setPropAndSync(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "persist"

    .line 19
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 20
    invoke-static {}, Landroid/car/define/PropDefine;->syncPersistProp()V

    :cond_0
    return-void
.end method

.method public static syncPersistProp()V
    .locals 2

    const-string v0, "ctl.start"

    const-string v1, "sync_property"

    .line 13
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
