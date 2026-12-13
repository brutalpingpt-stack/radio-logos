.class public Landroid/car/define/RadioDefine;
.super Ljava/lang/Object;
.source "RadioDefine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/RadioDefine$RadioData;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final BAND_AM1:I = 0x4

.field public static final BAND_AM2:I = 0x5

.field public static final BAND_AM3:I = 0x6

.field public static final BAND_FM1:I = 0x0

.field public static final BAND_FM2:I = 0x1

.field public static final BAND_FM3:I = 0x2

.field public static final BAND_LW1:I = 0x7

.field public static final BAND_LW2:I = 0x8

.field public static final BAND_OIRT:I = 0x3

.field public static final BAND_SW1:I = 0xa

.field public static final BAND_SW2:I = 0xb

.field public static final BAND_SW3:I = 0xc

.field public static final BAND_SW4:I = 0xd

.field public static final BAND_SW5:I = 0xe

.field public static final BAND_SW6:I = 0xf

.field public static final BAND_SW7:I = 0x10

.field public static final BAND_SW8:I = 0x11

.field public static final BAND_SW9:I = 0x12

.field public static final BAND_TYPE_STRING_LIST:[Ljava/lang/String;

.field public static final BAND_WB:I = 0x9

.field public static final CBK_RADIO_BaseInfo:I = 0x10001

.field public static final CBK_RADIO_FreqInfo:I = 0x10002

.field public static final CBK_RADIO_FreqRange:I = 0x10003

.field public static final CBK_RADIO_PtyCurIndex:I = 0x6

.field public static final CBK_RADIO_PtySelIndex:I = 0x7

.field public static final CBK_RADIO_RdsFlag:I = 0x4

.field public static final CBK_RADIO_RdsString:I = 0x5

.field public static final PRO_FLAG_RADIODATA:I = 0x10000

.field public static final PTY_NAME_LIST:[Ljava/lang/String;

.field public static final REQ_RADIO_GetData:I = 0x1

.field public static final REQ_RADIO_SetFreq:I = 0x2

.field public static final REQ_RADIO_SetPtyIndex:I = 0x3

.field public static final SEEK_AF:I = 0x2

.field public static final SEEK_AMS:I = 0x6

.field public static final SEEK_AUTO:I = 0x1

.field public static final SEEK_IDLE:I = 0x0

.field public static final SEEK_PI:I = 0x5

.field public static final SEEK_PS:I = 0x7

.field public static final SEEK_PS_STOP_5S:I = 0x8

.field public static final SEEK_PTY:I = 0x4

.field public static final SEEK_SCAN:I = 0x9

.field public static final SEEK_SCAN_STOP_5S:I = 0xa

.field public static final SEEK_STATE_TEXT_ARRAY:[Ljava/lang/String;

.field public static final SEEK_TA:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 33

    const-string v0, ""

    const-string v1, "AUTO"

    const-string v2, "AF SEEK"

    const-string v3, "TA SEEK"

    const-string v4, "PTY SEEK"

    const-string v5, "PI SEEK"

    const-string v6, "AMS"

    const-string v7, "PS"

    const-string v8, "PS"

    const-string v9, "SCAN"

    const-string v10, "SCAN"

    .line 55
    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/RadioDefine;->SEEK_STATE_TEXT_ARRAY:[Ljava/lang/String;

    const-string v1, "FM1"

    const-string v2, "FM2"

    const-string v3, "FM3"

    const-string v4, "ORIT"

    const-string v5, "AM1"

    const-string v6, "AM2"

    const-string v7, "AM3"

    const-string v8, "LW1"

    const-string v9, "LW2"

    const-string v10, "WB"

    const-string v11, "SW1"

    const-string v12, "SW2"

    const-string v13, "SW3"

    const-string v14, "SW4"

    const-string v15, "SW5"

    const-string v16, "SW6"

    const-string v17, "SW7"

    const-string v18, "SW8"

    const-string v19, "SW9"

    .line 71
    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/RadioDefine;->BAND_TYPE_STRING_LIST:[Ljava/lang/String;

    const-string v1, "NO PTY"

    const-string v2, "NEWS"

    const-string v3, "AFFAIRS"

    const-string v4, "INFO"

    const-string v5, "SPORT"

    const-string v6, "EDUCATION"

    const-string v7, "DRAMA"

    const-string v8, "CULTURE"

    const-string v9, "SCIENCE"

    const-string v10, "VARIED"

    const-string v11, "POP M"

    const-string v12, "ROCK M"

    const-string v13, "EASY M"

    const-string v14, "LIGHT M"

    const-string v15, "CLASSICS"

    const-string v16, "OTHER M"

    const-string v17, "WEATHER"

    const-string v18, "FINANCE"

    const-string v19, "CHILDREN"

    const-string v20, "SOCIAL"

    const-string v21, "RELIGION"

    const-string v22, "PHONE IN"

    const-string v23, "TRAVEL"

    const-string v24, "LEISURE"

    const-string v25, "JAZZ"

    const-string v26, "COUNTRY"

    const-string v27, "NATION M"

    const-string v28, "OLDIES"

    const-string v29, "FOLK M"

    const-string v30, "DOCUMENT"

    const-string v31, "TEST"

    const-string v32, "ALARM"

    .line 92
    filled-new-array/range {v1 .. v32}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isFmBand(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/16 v1, 0x9

    if-eq p0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0
.end method
