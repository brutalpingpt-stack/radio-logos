.class public Landroid/car/utils/StorageHelper;
.super Ljava/lang/Object;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/StorageHelper$StorageHelperMtk8321;,
        Landroid/car/utils/StorageHelper$StorageHelperPx5;,
        Landroid/car/utils/StorageHelper$HelperBase;,
        Landroid/car/utils/StorageHelper$DeviceSort;,
        Landroid/car/utils/StorageHelper$StorageInfo;
    }
.end annotation


# static fields
.field static final DEBUG:Z

.field public static final EXTERNAL_PATH:Ljava/lang/String;

.field public static final STORAGE_DISC:I = 0x3

.field public static final STORAGE_SDCARD:I = 0x1

.field public static final STORAGE_UNKNOWN:I = 0x0

.field public static final STORAGE_USB:I = 0x2

.field static final TAG:Ljava/lang/String;

.field private static mHelperBase:Landroid/car/utils/StorageHelper$HelperBase;

.field private static mReplaceName:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sContext:Landroid/content/Context;

.field public static sDeviceSort:Landroid/car/utils/StorageHelper$DeviceSort;

.field private static sMethodGetVolumePaths:Ljava/lang/reflect/Method;

.field private static sMethodGetVolumeState:Ljava/lang/reflect/Method;

.field private static sStorageInfoCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/car/utils/StorageHelper$StorageInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static sStorageManager:Landroid/os/storage/StorageManager;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 37
    invoke-static {}, Landroid/car/utils/StorageHelper;->getHelper()Landroid/car/utils/StorageHelper$HelperBase;

    move-result-object v0

    sput-object v0, Landroid/car/utils/StorageHelper;->mHelperBase:Landroid/car/utils/StorageHelper$HelperBase;

    .line 40
    invoke-static {}, Landroid/car/utils/StorageHelper;->getTAG()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/utils/StorageHelper;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "persist.car.dbg_storage_helper"

    .line 41
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/car/utils/StorageHelper;->DEBUG:Z

    .line 48
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    const/4 v1, 0x0

    .line 51
    sput-object v1, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    .line 54
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    sput-object v2, Landroid/car/utils/StorageHelper;->mReplaceName:Ljava/util/Map;

    const-string v2, "persist.car.sto_name_replace"

    .line 57
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 58
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, ";"

    .line 59
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 61
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 62
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x2

    const-string v7, "\\="

    .line 65
    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 66
    array-length v7, v5

    if-ne v7, v6, :cond_1

    .line 67
    sget-object v6, Landroid/car/utils/StorageHelper;->mReplaceName:Ljava/util/Map;

    aget-object v7, v5, v0

    const/4 v8, 0x1

    aget-object v5, v5, v8

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 253
    :cond_2
    new-instance v0, Ljava/util/HashMap;

    const/16 v2, 0xa

    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Landroid/car/utils/StorageHelper;->sStorageInfoCache:Ljava/util/HashMap;

    .line 332
    new-instance v0, Landroid/car/utils/StorageHelper$DeviceSort;

    invoke-direct {v0, v1}, Landroid/car/utils/StorageHelper$DeviceSort;-><init>(Landroid/car/utils/StorageHelper$1;)V

    sput-object v0, Landroid/car/utils/StorageHelper;->sDeviceSort:Landroid/car/utils/StorageHelper$DeviceSort;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(III)I
    .locals 0

    .line 31
    invoke-static {p0, p1, p2}, Landroid/car/utils/StorageHelper;->makeStorageId(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    invoke-static {p0, p1}, Landroid/car/utils/StorageHelper;->getStorageShowName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExternalStorageState()Ljava/lang/String;
    .locals 1

    .line 99
    sget-object v0, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    invoke-static {v0}, Landroid/car/utils/StorageHelper;->getVolumeState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getHelper()Landroid/car/utils/StorageHelper$HelperBase;
    .locals 2

    .line 371
    sget v0, Landroid/car/define/DeviceDefine;->DEVICE:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    .line 375
    invoke-static {}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->getInstance()Landroid/car/utils/StorageHelper$HelperBase;

    move-result-object v0

    return-object v0

    .line 373
    :cond_0
    invoke-static {}, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;->getInstance()Landroid/car/utils/StorageHelper$HelperBase;

    move-result-object v0

    return-object v0
.end method

.method public static getMediaDeviceFromPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 161
    sget-object v0, Landroid/car/utils/StorageHelper;->mHelperBase:Landroid/car/utils/StorageHelper$HelperBase;

    invoke-virtual {v0, p0}, Landroid/car/utils/StorageHelper$HelperBase;->getMediaDeviceFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMountedVolume()[Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 138
    :try_start_0
    invoke-static {}, Landroid/car/utils/StorageHelper;->getVolumeList()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 141
    :cond_0
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 143
    :goto_0
    array-length v5, v1

    if-ge v3, v5, :cond_2

    .line 144
    aget-object v5, v1, v3

    invoke-static {v5}, Landroid/car/utils/StorageHelper;->getVolumeState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "mounted"

    .line 146
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v5, v4, 0x1

    .line 147
    aget-object v6, v1, v3

    aput-object v6, v2, v4

    move v4, v5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 150
    :cond_2
    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 152
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method private static getStorageDevIdx(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static getStorageIdByPath(Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 169
    :cond_0
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 170
    invoke-virtual {p0}, Landroid/car/utils/StorageHelper$StorageInfo;->isValid()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 174
    :cond_1
    invoke-virtual {p0}, Landroid/car/utils/StorageHelper$StorageInfo;->getStorageId()I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;
    .locals 1

    .line 256
    sget-object v0, Landroid/car/utils/StorageHelper;->mHelperBase:Landroid/car/utils/StorageHelper$HelperBase;

    invoke-virtual {v0, p0}, Landroid/car/utils/StorageHelper$HelperBase;->getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;

    move-result-object p0

    return-object p0
.end method

.method private static getStorageManager()Landroid/os/storage/StorageManager;
    .locals 5

    .line 78
    sget-object v0, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    if-nez v0, :cond_0

    .line 80
    :try_start_0
    sget-object v0, Landroid/car/utils/StorageHelper;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 81
    sget-object v0, Landroid/car/utils/StorageHelper;->sContext:Landroid/content/Context;

    const-string v1, "storage"

    .line 82
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    sput-object v0, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    .line 84
    sget-object v0, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getVolumeState"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/utils/StorageHelper;->sMethodGetVolumeState:Ljava/lang/reflect/Method;

    .line 85
    sget-object v0, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getVolumePaths"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/utils/StorageHelper;->sMethodGetVolumePaths:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 88
    sget-object v1, Landroid/car/utils/StorageHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getStorageManager fail! msg="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    :cond_0
    :goto_0
    sget-object v0, Landroid/car/utils/StorageHelper;->sStorageManager:Landroid/os/storage/StorageManager;

    return-object v0
.end method

.method private static getStoragePartIdx(I)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static getStorageShowName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 260
    invoke-static {p0, v0}, Landroid/car/utils/StorageHelper;->getStorageShowName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getStorageShowName(ILjava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 264
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->getStorageType(I)I

    move-result v0

    .line 265
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->getStorageDevIdx(I)I

    move-result v1

    .line 266
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->getStoragePartIdx(I)I

    move-result p0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_0

    const-string v0, "Unknown"

    goto :goto_0

    :cond_0
    const-string v0, "DISC"

    goto :goto_0

    :cond_1
    const-string v0, "USB"

    goto :goto_0

    :cond_2
    const-string v0, "SD"

    :goto_0
    const/4 v5, 0x0

    if-eqz p0, :cond_5

    if-ne p0, v4, :cond_3

    goto :goto_1

    .line 290
    :cond_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 291
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    aput-object p1, v2, v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v3

    const-string p0, "%s%sp%d"

    invoke-static {v1, p0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 293
    :cond_4
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v3

    const-string p0, "%s%dp%d"

    invoke-static {p1, p0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 284
    :cond_5
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 285
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v5

    aput-object p1, v1, v4

    const-string p1, "%s%s"

    invoke-static {p0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 287
    :cond_6
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array p1, v3, [Ljava/lang/Object;

    aput-object v0, p1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, v4

    const-string v0, "%s%d"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 296
    :goto_2
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->replaceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getStorageType(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static getTAG()Ljava/lang/String;
    .locals 1

    .line 779
    sget-object v0, Landroid/car/utils/StorageHelper;->mHelperBase:Landroid/car/utils/StorageHelper$HelperBase;

    iget-object v0, v0, Landroid/car/utils/StorageHelper$HelperBase;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static getVolumeList()[Ljava/lang/String;
    .locals 3

    .line 121
    :try_start_0
    invoke-static {}, Landroid/car/utils/StorageHelper;->getStorageManager()Landroid/os/storage/StorageManager;

    move-result-object v0

    .line 122
    sget-object v1, Landroid/car/utils/StorageHelper;->sMethodGetVolumePaths:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_0

    .line 124
    :try_start_1
    sget-object v1, Landroid/car/utils/StorageHelper;->sMethodGetVolumePaths:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 127
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 131
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getVolumeState(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 103
    invoke-static {}, Landroid/car/utils/StorageHelper;->getStorageManager()Landroid/os/storage/StorageManager;

    move-result-object v0

    .line 104
    sget-object v1, Landroid/car/utils/StorageHelper;->sMethodGetVolumeState:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 106
    :try_start_0
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 109
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isExternalStorageMounted()Z
    .locals 1

    .line 95
    sget-object v0, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    invoke-static {v0}, Landroid/car/utils/StorageHelper;->isStorageMounted(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isStorageMounted(Ljava/lang/String;)Z
    .locals 1

    .line 116
    invoke-static {p0}, Landroid/car/utils/StorageHelper;->getVolumeState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "mounted"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static makeStorageId(III)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x10

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method private static replaceName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 301
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 302
    sget-object v0, Landroid/car/utils/StorageHelper;->mReplaceName:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 303
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v1, p0

    .line 305
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 306
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 307
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "SD"

    .line 308
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 309
    sget-object v3, Landroid/car/utils/StorageHelper;->mReplaceName:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v3, "USB"

    .line 310
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 311
    invoke-static {p0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "p"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 312
    :cond_2
    sget-object v3, Landroid/car/utils/StorageHelper;->mReplaceName:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object p0, v1

    :cond_4
    return-object p0
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    .line 74
    sput-object p0, Landroid/car/utils/StorageHelper;->sContext:Landroid/content/Context;

    return-void
.end method
