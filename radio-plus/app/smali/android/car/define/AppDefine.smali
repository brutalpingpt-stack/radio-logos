.class public Landroid/car/define/AppDefine;
.super Ljava/lang/Object;
.source "AppDefine.java"


# static fields
.field public static final APP_ID_AUX:I = 0x1000d

.field public static final APP_ID_AudioSetting:I = 0x20003

.field public static final APP_ID_BT:I = 0x10001

.field public static final APP_ID_BT_Phone:I = 0x20006

.field public static final APP_ID_BackCar:I = 0x8000a

.field public static final APP_ID_BackView:I = 0x8000b

.field public static final APP_ID_BtTalking:I = 0x8000d

.field public static final APP_ID_CMMB:I = 0x10010

.field public static final APP_ID_Calibration:I = 0x80001

.field public static final APP_ID_CarOriginal:I = 0x10016

.field public static final APP_ID_CarUsb:I = 0x10014

.field public static final APP_ID_DVBT:I = 0x1000f

.field public static final APP_ID_DVD:I = 0x1000a

.field public static final APP_ID_DVR:I = 0x10018

.field public static final APP_ID_EmptySource:I = 0x10003

.field public static final APP_ID_FrontView:I = 0x8000c

.field public static final APP_ID_GPS:I = 0x40000

.field public static final APP_ID_GpsLoader:I = 0x40001

.field public static final APP_ID_Home:I = 0x20000

.field public static final APP_ID_MP4:I = 0x10015

.field public static final APP_ID_None:I = 0x0

.field public static final APP_ID_OnStar:I = 0x10017

.field public static final APP_ID_Other:I = 0x20001

.field public static final APP_ID_PowerOff:I = 0x2

.field public static final APP_ID_Radio:I = 0x10000

.field public static final APP_ID_SD:I = 0x1000c

.field public static final APP_ID_SYNC_BEGIN:I = 0x10032

.field public static final APP_ID_SYNC_EC_ANDROID:I = 0x10035

.field public static final APP_ID_SYNC_END:I = 0x1003b

.field public static final APP_ID_SYNC_WELINK:I = 0x10037

.field public static final APP_ID_Setting:I = 0x20002

.field public static final APP_ID_SystemShutdown:I = 0x20005

.field public static final APP_ID_THIRD_SOURCE_BEGIN:I = 0x100c8

.field public static final APP_ID_THIRD_SOURCE_END:I = 0x1012c

.field public static final APP_ID_TV:I = 0x1000e

.field public static final APP_ID_Third_Dab:I = 0x100c9

.field public static final APP_ID_USB:I = 0x1000b

.field public static final APP_ID_Unknown:I = -0x1

.field public static final APP_ID_Update:I = 0x20004

.field public static final APP_ID_VirtualDisc:I = 0x10013

.field public static final APP_ID_Virtual_Aux:I = 0x1001a

.field public static final APP_ID_Virtual_Dvd:I = 0x2000a

.field public static final APP_ID_Virtual_Eq:I = 0x20008

.field public static final APP_ID_Virtual_Rgb:I = 0x20009

.field public static final APP_ID_Virtual_Wheel:I = 0x20007

.field public static final APP_ID_Wheel:I = 0x80002

.field public static final APP_TYPE_GPS:I = 0x40000

.field public static final APP_TYPE_MASK:I = -0x10000

.field public static final APP_TYPE_NONE:I = 0x0

.field public static final APP_TYPE_NORMAL:I = 0x20000

.field public static final APP_TYPE_SOURCE:I = 0x10000

.field public static final APP_TYPE_SPECIAL:I = 0x80000

.field public static final ENTER_SELF:Ljava/lang/String; = "self"

.field public static final SYNC_AUDIO_CHANNEL_ARM:I = 0x2

.field public static final SYNC_AUDIO_CHANNEL_ARM_BT:I = 0x1

.field public static final SYNC_AUDIO_CHANNEL_BT:I = 0x0

.field static final _APP_ID_PREFIX:Ljava/lang/String; = "APP_ID_"

.field private static sAppIdStringToIdTable:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sAppNameTable:Landroid/util/SparseArray; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sAppNameToIdTable:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sNameMapInit:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 250
    new-instance v0, Landroid/util/SparseArray;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Landroid/car/define/AppDefine;->sAppNameTable:Landroid/util/SparseArray;

    .line 251
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Landroid/car/define/AppDefine;->sAppNameToIdTable:Ljava/util/HashMap;

    .line 252
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Landroid/car/define/AppDefine;->sAppIdStringToIdTable:Ljava/util/HashMap;

    .line 284
    invoke-static {}, Landroid/car/define/AppDefine;->initAppIdNameMap()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppName(I)Ljava/lang/String;
    .locals 2

    .line 128
    sget-object v0, Landroid/car/define/AppDefine;->sAppNameTable:Landroid/util/SparseArray;

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static getAppType(I)I
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    return p0
.end method

.method public static getTypeName(I)Ljava/lang/String;
    .locals 1

    const/high16 v0, 0x10000

    if-eq p0, v0, :cond_3

    const/high16 v0, 0x20000

    if-eq p0, v0, :cond_2

    const/high16 v0, 0x40000

    if-eq p0, v0, :cond_1

    const/high16 v0, 0x80000

    if-eq p0, v0, :cond_0

    const-string p0, "None"

    return-object p0

    :cond_0
    const-string p0, "Special"

    return-object p0

    :cond_1
    const-string p0, "GPS"

    return-object p0

    :cond_2
    const-string p0, "Normal"

    return-object p0

    :cond_3
    const-string p0, "Source"

    return-object p0
.end method

.method public static idStringToId(Ljava/lang/String;)I
    .locals 1

    .line 241
    sget-object v0, Landroid/car/define/AppDefine;->sAppIdStringToIdTable:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 245
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static initAppIdNameMap()V
    .locals 8

    .line 257
    sget-boolean v0, Landroid/car/define/AppDefine;->sNameMapInit:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 259
    sput-boolean v0, Landroid/car/define/AppDefine;->sNameMapInit:Z

    .line 260
    const-class v0, Landroid/car/define/AppDefine;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 264
    :cond_1
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 265
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "APP_ID_"

    .line 266
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 267
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    .line 268
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_2

    const/4 v5, 0x0

    .line 270
    :try_start_0
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    const/4 v5, 0x7

    .line 271
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 272
    sget-object v6, Landroid/car/define/AppDefine;->sAppNameTable:Landroid/util/SparseArray;

    invoke-virtual {v6, v3, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 273
    sget-object v6, Landroid/car/define/AppDefine;->sAppNameToIdTable:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    sget-object v5, Landroid/car/define/AppDefine;->sAppIdStringToIdTable:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 276
    invoke-virtual {v3}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static isGps(I)Z
    .locals 1

    .line 189
    invoke-static {p0}, Landroid/car/define/AppDefine;->getAppType(I)I

    move-result p0

    const/high16 v0, 0x40000

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isNone(I)Z
    .locals 0

    .line 149
    invoke-static {p0}, Landroid/car/define/AppDefine;->getAppType(I)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isNormal(I)Z
    .locals 1

    .line 179
    invoke-static {p0}, Landroid/car/define/AppDefine;->getAppType(I)I

    move-result p0

    const/high16 v0, 0x20000

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSource(I)Z
    .locals 1

    .line 159
    invoke-static {p0}, Landroid/car/define/AppDefine;->getAppType(I)I

    move-result p0

    const/high16 v0, 0x10000

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSpecial(I)Z
    .locals 1

    .line 199
    invoke-static {p0}, Landroid/car/define/AppDefine;->getAppType(I)I

    move-result p0

    const/high16 v0, 0x80000

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isSyncApp(I)Z
    .locals 1

    const v0, 0x10032

    if-lt p0, v0, :cond_0

    const v0, 0x1003b

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isThirdSource(I)Z
    .locals 1

    const v0, 0x100c8

    if-lt p0, v0, :cond_0

    const v0, 0x1012c

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
