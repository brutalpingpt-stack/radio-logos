.class public Landroid/car/define/CustomDefine$ProjectDefine;
.super Ljava/lang/Object;
.source "CustomDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/CustomDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProjectDefine"
.end annotation


# static fields
.field public static final CURRENT_PROJECT_ID:Ljava/lang/String;

.field public static final PROJECT_BOX_DZ_CN:Ljava/lang/String; = "box_dz_cn"

.field public static final PROJECT_BOX_DZ_EN:Ljava/lang/String; = "box_dz_en"

.field public static final PROJECT_BOX_KXW_BIEKE:Ljava/lang/String; = "box_kxw_bieke"

.field public static final PROJECT_CBS_BIE_KE:Ljava/lang/String; = "cbs_bieke"

.field public static final PROJECT_CBS_DA_ZHONG:Ljava/lang/String; = "cbs_dazhong"

.field public static final PROJECT_DEFAULT:Ljava/lang/String; = ""

.field public static final PROJECT_LC_DUSTER:Ljava/lang/String; = "lc_duster"

.field public static final PROJECT_LC_JUKE:Ljava/lang/String; = "lc_juke"

.field public static final PROJECT_LC_QJ:Ljava/lang/String; = "lc_qijun"

.field public static final PROJECT_LH_AUDI_Q5:Ljava/lang/String; = "lh_audi_q5"

.field public static final PROJECT_LH_BAOJUN_510:Ljava/lang/String; = "lh_baojun_510"

.field public static final PROJECT_SB_VERT_9:Ljava/lang/String; = "sb_vert_9"

.field public static final PROJECT_TB_MKC:Ljava/lang/String; = "tb_mkc"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "persist.car.projectid"

    const-string v1, ""

    .line 235
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isBoxDzCN()Z
    .locals 2

    .line 259
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "box_dz_cn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isBoxDzEN()Z
    .locals 2

    .line 255
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "box_dz_en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isBoxKxwBieKe()Z
    .locals 2

    .line 263
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "box_kxw_bieke"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isCbsBieKe()Z
    .locals 2

    .line 271
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "cbs_bieke"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isCbsDaZhong()Z
    .locals 2

    .line 267
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "cbs_dazhong"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLCDuster()Z
    .locals 2

    .line 287
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_duster"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLCJuke()Z
    .locals 2

    .line 283
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_juke"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLCQiJun()Z
    .locals 2

    .line 279
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_qijun"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLCSubProject()Z
    .locals 2

    .line 275
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_qijun"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_juke"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lc_duster"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static isLhAudiQ5()Z
    .locals 2

    .line 238
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lh_audi_q5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isLhBaojun510()Z
    .locals 2

    .line 242
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "lh_baojun_510"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isSbVert9()Z
    .locals 2

    .line 247
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "sb_vert_9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isTbMkc()Z
    .locals 2

    .line 251
    sget-object v0, Landroid/car/define/CustomDefine$ProjectDefine;->CURRENT_PROJECT_ID:Ljava/lang/String;

    const-string v1, "tb_mkc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
