.class public Landroid/car/define/TvDefine;
.super Ljava/lang/Object;
.source "TvDefine.java"


# static fields
.field public static final CDTMTV_VSTD_BG:I = 0xb

.field public static final CDTMTV_VSTD_BG_X:I = 0xc

.field public static final CDTMTV_VSTD_DK:I = 0xf

.field public static final CDTMTV_VSTD_DK_X:I = 0x10

.field public static final CDTMTV_VSTD_I:I = 0xd

.field public static final CDTMTV_VSTD_I_X:I = 0xe

.field public static final CDTMTV_VSTD_M:I = 0x7

.field public static final CDTMTV_VSTD_M_X:I = 0x8

.field public static final CDTMTV_VSTD_N:I = 0x9

.field public static final CDTMTV_VSTD_N_X:I = 0xa

.field public static final TV_EXIT_SEARCH:Ljava/lang/String; = "request.tv.request.exit_search"

.field public static final TV_REQUEST_HAS_SIGNAL:Ljava/lang/String; = "request.tv.request.has_signal"

.field public static final TV_REQUEST_PREFIX:Ljava/lang/String; = "request.tv."

.field public static final TV_SEARCH_ASM:I = 0x2

.field public static final TV_SEARCH_IDLE:I = 0x0

.field public static final TV_SEARCH_SEEK:I = 0x1

.field public static final TV_STATE_CHANNEL:Ljava/lang/String; = "state.tv.channel"

.field public static final TV_STATE_CURR_FREQ:Ljava/lang/String; = "state.tv.curr_freq"

.field public static final TV_STATE_FREQ_RANGE:Ljava/lang/String; = "state.tv.freq_range"

.field public static final TV_STATE_PREFIX:Ljava/lang/String; = "state.tv."

.field public static final TV_STATE_SEARCH:Ljava/lang/String; = "state.tv.search"

.field public static final TV_STATE_SYSTEM:Ljava/lang/String; = "state.tv.system"

.field public static final TV_SYSTEM_BG_MODE:I = 0x0

.field public static final TV_SYSTEM_DK_MODE:I = 0x2

.field public static final TV_SYSTEM_I_MODE:I = 0x1

.field public static final TV_SYSTEM_MN_MODE:I = 0x5

.field public static final TV_SYSTEM_NAME:[Ljava/lang/String;

.field public static final TV_SYSTEM_PAL_M:I = 0x6

.field public static final TV_SYSTEM_SEACAM_BG_MODE:I = 0x3

.field public static final TV_SYSTEM_SEACAM_DK_MODE:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 22

    const-string v0, "PAL-BG"

    const-string v1, "PAL-I"

    const-string v2, "PAL-DK"

    const-string v3, "SECAM-BG"

    const-string v4, "SECAM-DK"

    const-string v5, "NTSC"

    const-string v6, "PAL-M"

    const-string v7, "PAL-N"

    const-string v8, "M"

    const-string v9, "M-X"

    const-string v10, "N"

    const-string v11, "N-X"

    const-string v12, "BG"

    const-string v13, "BG-X"

    const-string v14, "I"

    const-string v15, "I-X"

    const-string v16, "DK"

    const-string v17, "DK-X"

    const-string v18, "SECAM-L"

    const-string v19, "SECAM-LL"

    const-string v20, "PAL-B"

    const-string v21, "PAL-GH"

    .line 23
    filled-new-array/range {v0 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/TvDefine;->TV_SYSTEM_NAME:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
