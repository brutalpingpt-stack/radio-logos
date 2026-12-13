.class public Landroid/car/define/RadioDefineV2;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/RadioDefineV2$DefaultFreqHelper;,
        Landroid/car/define/RadioDefineV2$RadioDataV2;,
        Landroid/car/define/RadioDefineV2$BandData;,
        Landroid/car/define/RadioDefineV2$SavedList;,
        Landroid/car/define/RadioDefineV2$SavedItem;,
        Landroid/car/define/RadioDefineV2$FreqRangeInfo;
    }
.end annotation


# static fields
.field public static final ARG_BAND:Ljava/lang/String; = "band"

.field public static final ARG_FREQ:Ljava/lang/String; = "freq"

.field public static final ARG_LIST_TYPE:Ljava/lang/String; = "list_type"

.field public static final ARG_ON:Ljava/lang/String; = "on"

.field public static final ARG_POS:Ljava/lang/String; = "pos"

.field public static final BAND_OF_AM:I = 0x2

.field public static final BAND_OF_FM:I = 0x0

.field private static final BAND_OF_LW:I = 0x3

.field public static final BAND_OF_OIRT:I = 0x1

.field private static final BAND_OF_SW:I = 0x5

.field private static final BAND_OF_WB:I = 0x4

.field public static final CHANGED_TYPE_LIST_ITEM:Ljava/lang/String; = "list_item"

.field public static final LIST_TYPE_COLLECT:I = 0x1

.field public static final LIST_TYPE_COUNT:I = 0x2

.field public static final LIST_TYPE_FIND:I = 0x0

.field public static final LIST_TYPE_NONE:I = -0x1

.field public static final PTY_INDEX_OFF:I = 0x0

.field public static final PTY_NAME_LIST:[Ljava/lang/String;

.field public static final RADIO_CBK_BAND_CHANGE:Ljava/lang/String; = "callback.radio.band_change"

.field public static final RADIO_CBK_ITEM_CHANGED:Ljava/lang/String; = "callback.radio.item_changed"

.field public static final RADIO_CBK_PREFIX:Ljava/lang/String; = "callback.radio."

.field public static final RADIO_CBK_SEARCH_SAVE_ITEM:Ljava/lang/String; = "callback.radio.search_save_item"

.field public static final RADIO_DATA_AF_ON:Ljava/lang/String; = "data.radio.af_on"

.field public static final RADIO_DATA_CURR_BAND:Ljava/lang/String; = "data.radio.curr_band"

.field public static final RADIO_DATA_CURR_LIST_TYPE:Ljava/lang/String; = "data.radio.curr_list_type"

.field public static final RADIO_DATA_LIST_AM_COLLECT:Ljava/lang/String; = "data.radio.list_2_1"

.field public static final RADIO_DATA_LIST_AM_FIND:Ljava/lang/String; = "data.radio.list_2_0"

.field public static final RADIO_DATA_LIST_FM_COLLECT:Ljava/lang/String; = "data.radio.list_0_1"

.field public static final RADIO_DATA_LIST_FM_FIND:Ljava/lang/String; = "data.radio.list_0_0"

.field public static final RADIO_DATA_LIST_OIRT_COLLECT:Ljava/lang/String; = "data.radio.list_1_1"

.field public static final RADIO_DATA_LIST_OIRT_FIND:Ljava/lang/String; = "data.radio.list_1_0"

.field public static final RADIO_DATA_LIST_PREFIX:Ljava/lang/String; = "data.radio.list_"

.field public static final RADIO_DATA_LIST_SELECTED_AM_COLLECT:Ljava/lang/String; = "data.radio.list_select_2_1"

.field public static final RADIO_DATA_LIST_SELECTED_AM_FIND:Ljava/lang/String; = "data.radio.list_select_2_0"

.field public static final RADIO_DATA_LIST_SELECTED_FM_COLLECT:Ljava/lang/String; = "data.radio.list_select_0_1"

.field public static final RADIO_DATA_LIST_SELECTED_FM_FIND:Ljava/lang/String; = "data.radio.list_select_0_0"

.field public static final RADIO_DATA_LIST_SELECTED_OIRT_COLLECT:Ljava/lang/String; = "data.radio.list_select_1_1"

.field public static final RADIO_DATA_LIST_SELECTED_OIRT_FIND:Ljava/lang/String; = "data.radio.list_select_1_0"

.field public static final RADIO_DATA_LIST_SELECTED_PREFIX:Ljava/lang/String; = "data.radio.list_select_"

.field public static final RADIO_DATA_LOC_ON:Ljava/lang/String; = "data.radio.loc_on"

.field public static final RADIO_DATA_MAIN_FREQ_AM:Ljava/lang/String; = "data.radio.main_freq_2"

.field public static final RADIO_DATA_MAIN_FREQ_FM:Ljava/lang/String; = "data.radio.main_freq_0"

.field public static final RADIO_DATA_MAIN_FREQ_OIRT:Ljava/lang/String; = "data.radio.main_freq_1"

.field public static final RADIO_DATA_MAIN_FREQ_PREFIX:Ljava/lang/String; = "data.radio.main_freq_"

.field public static final RADIO_DATA_PREFIX:Ljava/lang/String; = "data.radio."

.field public static final RADIO_DATA_PTY_ON:Ljava/lang/String; = "data.radio.pty_on"

.field public static final RADIO_DATA_PTY_SEL_INDEX:Ljava/lang/String; = "data.radio.pty_sel_index"

.field public static final RADIO_DATA_RANGE_INFO_AM:Ljava/lang/String; = "data.radio.range_info_2"

.field public static final RADIO_DATA_RANGE_INFO_FM:Ljava/lang/String; = "data.radio.range_info_0"

.field public static final RADIO_DATA_RANGE_INFO_OIRT:Ljava/lang/String; = "data.radio.range_info_1"

.field public static final RADIO_DATA_RANGE_INFO_PREFIX:Ljava/lang/String; = "data.radio.range_info_"

.field public static final RADIO_DATA_RDS_PS_TEXT:Ljava/lang/String; = "data.radio.rds_ps_text"

.field public static final RADIO_DATA_ST_ON:Ljava/lang/String; = "data.radio.st_on"

.field public static final RADIO_DATA_TA_ON:Ljava/lang/String; = "data.radio.ta_on"

.field public static final RADIO_REQ_AF_ON:Ljava/lang/String; = "request.radio.af_on"

.field public static final RADIO_REQ_BROWSE_BEGIN:Ljava/lang/String; = "request.radio.browse_begin"

.field public static final RADIO_REQ_BROWSE_STOP:Ljava/lang/String; = "request.radio.browse_stop"

.field public static final RADIO_REQ_LOC_ON:Ljava/lang/String; = "request.radio.loc_on"

.field public static final RADIO_REQ_PREFIX:Ljava/lang/String; = "request.radio."

.field public static final RADIO_REQ_PS_CMD:Ljava/lang/String; = "request.radio.ps_cmd"

.field public static final RADIO_REQ_PTY_ON:Ljava/lang/String; = "request.radio.pty_on"

.field public static final RADIO_REQ_PTY_SEL_INDEX:Ljava/lang/String; = "request.radio.pty_sel_index"

.field public static final RADIO_REQ_SCAN_BEGIN:Ljava/lang/String; = "request.radio.scan_begin"

.field public static final RADIO_REQ_SCAN_STOP:Ljava/lang/String; = "request.radio.scan_stop"

.field public static final RADIO_REQ_SEARCH_BEGIN:Ljava/lang/String; = "request.radio.search_begin"

.field public static final RADIO_REQ_SEARCH_STOP:Ljava/lang/String; = "request.radio.search_stop"

.field public static final RADIO_REQ_SEEK_NEXT:Ljava/lang/String; = "request.radio.seek_next"

.field public static final RADIO_REQ_SEEK_PREV:Ljava/lang/String; = "request.radio.seek_prev"

.field public static final RADIO_REQ_SEEK_STOP:Ljava/lang/String; = "request.radio.seek_stop"

.field public static final RADIO_REQ_SET_CURR_LIST_TYPE:Ljava/lang/String; = "request.radio.set_curr_list_type"

.field public static final RADIO_REQ_SET_LIST:Ljava/lang/String; = "request.radio.set_list"

.field public static final RADIO_REQ_SET_LIST_ITEM:Ljava/lang/String; = "request.radio.set_list_item"

.field public static final RADIO_REQ_SET_LIST_SELECTED:Ljava/lang/String; = "request.radio.set_list_selected"

.field public static final RADIO_REQ_SET_MAIN_FREQ:Ljava/lang/String; = "request.radio.set_main_freq"

.field public static final RADIO_REQ_STEP_NEXT:Ljava/lang/String; = "request.radio.step_next"

.field public static final RADIO_REQ_STEP_PREV:Ljava/lang/String; = "request.radio.step_prev"

.field public static final RADIO_REQ_ST_ON:Ljava/lang/String; = "request.radio.st_on"

.field public static final RADIO_REQ_SWITCH_BAND:Ljava/lang/String; = "request.radio.switch_band"

.field public static final RADIO_REQ_SWITCH_TO_BAND:Ljava/lang/String; = "request.radio.switch_to_band"

.field public static final RADIO_REQ_TA_ON:Ljava/lang/String; = "request.radio.ta_on"

.field public static final RADIO_STATE_AF_SIGNAL:Ljava/lang/String; = "state.radio.af_signal"

.field public static final RADIO_STATE_PREFIX:Ljava/lang/String; = "state.radio."

.field public static final RADIO_STATE_PTY_RECV_INDEX:Ljava/lang/String; = "state.radio.pty_recv_index"

.field public static final RADIO_STATE_PTY_SIGNAL:Ljava/lang/String; = "state.radio.pty_signal"

.field public static final RADIO_STATE_SEEK_STATE:Ljava/lang/String; = "state.radio.seek_state"

.field public static final RADIO_STATE_ST_SIGNAL:Ljava/lang/String; = "state.radio.st_signal"

.field public static final RADIO_STATE_TA_SIGNAL:Ljava/lang/String; = "state.radio.ta_signal"

.field public static final RADIO_STATE_TP_SIGNAL:Ljava/lang/String; = "state.radio.tp_signal"

.field public static final SEEK_AF:I = 0x2

.field public static final SEEK_AMS:I = 0x6

.field public static final SEEK_AUTO:I = 0x1

.field public static final SEEK_IDLE:I = 0x0

.field public static final SEEK_OP_NEXT:I = 0x1

.field public static final SEEK_OP_PREV:I = 0x2

.field public static final SEEK_OP_STOP:I = 0x0

.field public static final SEEK_PI:I = 0x5

.field public static final SEEK_PS:I = 0x7

.field public static final SEEK_PS_5S:I = 0x8

.field public static final SEEK_PTY:I = 0x4

.field public static final SEEK_SCAN:I = 0x9

.field public static final SEEK_SCAN_5S:I = 0xa

.field public static final SEEK_STATE_TEXT_ARRAY:[Ljava/lang/String;

.field public static final SEEK_TA:I = 0x3

.field public static final SELECTED_NONE:I = -0x1

.field public static final USED_BAND_COUNT:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 32

    const-string v0, "NO PTY"

    const-string v1, "NEWS"

    const-string v2, "AFFAIRS"

    const-string v3, "INFO"

    const-string v4, "SPORT"

    const-string v5, "EDUCATION"

    const-string v6, "DRAMA"

    const-string v7, "CULTURE"

    const-string v8, "SCIENCE"

    const-string v9, "VARIED"

    const-string v10, "POP M"

    const-string v11, "ROCK M"

    const-string v12, "EASY M"

    const-string v13, "LIGHT M"

    const-string v14, "CLASSICS"

    const-string v15, "OTHER M"

    const-string v16, "WEATHER"

    const-string v17, "FINANCE"

    const-string v18, "CHILDREN"

    const-string v19, "SOCIAL"

    const-string v20, "RELIGION"

    const-string v21, "PHONE IN"

    const-string v22, "TRAVEL"

    const-string v23, "LEISURE"

    const-string v24, "JAZZ"

    const-string v25, "COUNTRY"

    const-string v26, "NATION M"

    const-string v27, "OLDIES"

    const-string v28, "FOLK M"

    const-string v29, "DOCUMENT"

    const-string v30, "TEST"

    const-string v31, "ALARM"

    .line 271
    filled-new-array/range {v0 .. v31}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/RadioDefineV2;->PTY_NAME_LIST:[Ljava/lang/String;

    const-string v1, ""

    const-string v2, "AUTO"

    const-string v3, "AF SEEK"

    const-string v4, "TA SEEK"

    const-string v5, "PTY SEEK"

    const-string v6, "PI SEEK"

    const-string v7, "AMS"

    const-string v8, "PS"

    const-string v9, "PS"

    const-string v10, "SCAN"

    const-string v11, "SCAN"

    .line 306
    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/RadioDefineV2;->SEEK_STATE_TEXT_ARRAY:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkBandValid(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0
.end method

.method public static getBandDefFreq(I)I
    .locals 2

    const/16 v0, 0x222e

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-eq p0, v1, :cond_1

    return v0

    :cond_0
    const/16 p0, 0x20a

    return p0

    :cond_1
    return v0
.end method

.method public static getBandKey(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getListKey(II)Ljava/lang/String;
    .locals 2

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data.radio.list_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getSelectKey(II)Ljava/lang/String;
    .locals 2

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data.radio.list_select_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isAmBand(I)Z
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isFmBand(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method
