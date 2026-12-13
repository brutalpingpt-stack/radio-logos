.class public Landroid/car/define/CustomDefine;
.super Ljava/lang/Object;
.source "CustomDefine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/define/CustomDefine$ProjectDefine;
    }
.end annotation


# static fields
.field public static final CURRENT_CUSTOM_ID:Ljava/lang/String;

.field public static final CUSTOM_AI_YING:Ljava/lang/String; = "ai_ying"

.field public static final CUSTOM_AN_SHENG:Ljava/lang/String; = "an_sheng"

.field public static final CUSTOM_CHANG_HE:Ljava/lang/String; = "changhe"

.field public static final CUSTOM_CHANG_HE_VERT:Ljava/lang/String; = "ch_vert"

.field public static final CUSTOM_CHE_BO_SHI_:Ljava/lang/String; = "che_bo_shi"

.field public static final CUSTOM_CUSP:Ljava/lang/String; = "cusp"

.field public static final CUSTOM_DEFAULT:Ljava/lang/String; = ""

.field public static final CUSTOM_DE_ZHONG:Ljava/lang/String; = "de_zhong"

.field public static final CUSTOM_DONG_CHENG:Ljava/lang/String; = "dongcheng"

.field public static final CUSTOM_GUAN_XING:Ljava/lang/String; = "guanxing"

.field public static final CUSTOM_HAO_GU:Ljava/lang/String; = "hao_gu"

.field public static final CUSTOM_HDSC:Ljava/lang/String; = "hdsc"

.field public static final CUSTOM_HTS:Ljava/lang/String; = "hts"

.field public static final CUSTOM_HUA_YANG:Ljava/lang/String; = "huayang"

.field public static final CUSTOM_KAI_GE_LE:Ljava/lang/String; = "kai_ge_le"

.field public static final CUSTOM_KAI_TUO:Ljava/lang/String; = "kai_tuo"

.field public static final CUSTOM_KAI_YUE:Ljava/lang/String; = "kaiyue"

.field public static final CUSTOM_KE_XIN_TE:Ljava/lang/String; = "ke_xin_te"

.field public static final CUSTOM_KSD:Ljava/lang/String; = "ksd"

.field public static final CUSTOM_KXW:Ljava/lang/String; = "kaixinwei"

.field public static final CUSTOM_LAN_BAO:Ljava/lang/String; = "lanbao"

.field public static final CUSTOM_LAN_YUE_LIANG:Ljava/lang/String; = "lan_yue_liang"

.field public static final CUSTOM_LU_BO_TE:Ljava/lang/String; = "lubote"

.field public static final CUSTOM_LU_CHANG:Ljava/lang/String; = "luchang"

.field public static final CUSTOM_MAI_SI_NUO:Ljava/lang/String; = "mai_si_nuo"

.field public static final CUSTOM_MING_DAO:Ljava/lang/String; = "mingdao"

.field public static final CUSTOM_PU_CHENG:Ljava/lang/String; = "pucheng"

.field public static final CUSTOM_RUI_HANG:Ljava/lang/String; = "rui_hang"

.field public static final CUSTOM_RUI_XIN:Ljava/lang/String; = "rui_xin"

.field public static final CUSTOM_SIBO:Ljava/lang/String; = "sibo"

.field public static final CUSTOM_SYCH:Ljava/lang/String; = "sych"

.field public static final CUSTOM_TUO_BU:Ljava/lang/String; = "tuobu"

.field public static final CUSTOM_TU_YUE:Ljava/lang/String; = "tu_yue"

.field public static final CUSTOM_XING_HANG:Ljava/lang/String; = "xinghang"

.field public static final CUSTOM_XIN_JU_RONG:Ljava/lang/String; = "xin_ju_rong"

.field public static final CUSTOM_XIN_RUI_CHANG:Ljava/lang/String; = "xin_rui_chang"

.field public static final CUSTOM_YI_ZHAN:Ljava/lang/String; = "yi_zhan"

.field public static final CUSTOM_ZHONG_YI_XIN:Ljava/lang/String; = "zhong_yi_xin"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "ro.car.customid"

    const-string v1, ""

    .line 52
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAiYing()Z
    .locals 2

    .line 172
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "ai_ying"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isAnSheng()Z
    .locals 2

    .line 184
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "an_sheng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isChVert()Z
    .locals 2

    .line 80
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "ch_vert"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isChangeHe()Z
    .locals 2

    .line 85
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "changhe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isCheBoShi()Z
    .locals 2

    .line 148
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "che_bo_shi"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isCusp()Z
    .locals 2

    .line 204
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "cusp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isDeZhong()Z
    .locals 2

    .line 144
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "de_zhong"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isDefault()Z
    .locals 2

    .line 55
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isDongCheng()Z
    .locals 2

    .line 164
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "dongcheng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isGuanXing()Z
    .locals 2

    .line 94
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "guanxing"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isHaoGu()Z
    .locals 2

    .line 200
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "hao_gu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isHdsc()Z
    .locals 2

    .line 89
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "hdsc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isHts()Z
    .locals 2

    .line 59
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "hts"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isHuaYang()Z
    .locals 2

    .line 114
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "huayang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKXW()Z
    .locals 2

    .line 122
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "kaixinwei"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKaiGeLe()Z
    .locals 2

    .line 136
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "kai_ge_le"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKaiTuo()Z
    .locals 2

    .line 75
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "kai_tuo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKaiYue()Z
    .locals 2

    .line 102
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "kaiyue"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKeXinTe()Z
    .locals 2

    .line 132
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "ke_xin_te"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isKsd()Z
    .locals 2

    .line 63
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "ksd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLanBao()Z
    .locals 2

    .line 67
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "lanbao"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLanYueLiang()Z
    .locals 2

    .line 180
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "lan_yue_liang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLuBoTe()Z
    .locals 2

    .line 127
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "lubote"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLuChang()Z
    .locals 2

    .line 110
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "luchang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isMaiSiNuo()Z
    .locals 2

    .line 156
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "mai_si_nuo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isMingDao()Z
    .locals 2

    .line 106
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "mingdao"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isPuCheng()Z
    .locals 2

    .line 168
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "pucheng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isRuiHang()Z
    .locals 2

    .line 192
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "rui_hang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isRuiXin()Z
    .locals 2

    .line 71
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "rui_xin"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isSYCH()Z
    .locals 2

    .line 176
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "sych"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isSiBo()Z
    .locals 2

    .line 118
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "sibo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isTuYue()Z
    .locals 2

    .line 188
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "tu_yue"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isTuoBu()Z
    .locals 2

    .line 98
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "tuobu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isXinJuRong()Z
    .locals 2

    .line 160
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "xin_ju_rong"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isXinRuiChang()Z
    .locals 2

    .line 208
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "xin_rui_chang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isXingHang()Z
    .locals 2

    .line 152
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "xinghang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isYiZhan()Z
    .locals 2

    .line 196
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "yi_zhan"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isZhongYiXin()Z
    .locals 2

    .line 140
    sget-object v0, Landroid/car/define/CustomDefine;->CURRENT_CUSTOM_ID:Ljava/lang/String;

    const-string v1, "zhong_yi_xin"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
