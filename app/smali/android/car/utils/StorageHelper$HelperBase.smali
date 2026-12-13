.class abstract Landroid/car/utils/StorageHelper$HelperBase;
.super Ljava/lang/Object;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "HelperBase"
.end annotation


# instance fields
.field final DISC_PRIFIX:Ljava/lang/String;

.field final PRIMARY_STORAGE:Ljava/lang/String;

.field final SD_PRIFIX:Ljava/lang/String;

.field final STORAGE_PATH:Ljava/lang/String;

.field final TAG:Ljava/lang/String;

.field final USB_PRIFIX:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    iput-object p1, p0, Landroid/car/utils/StorageHelper$HelperBase;->TAG:Ljava/lang/String;

    .line 347
    iput-object p2, p0, Landroid/car/utils/StorageHelper$HelperBase;->STORAGE_PATH:Ljava/lang/String;

    .line 348
    iput-object p3, p0, Landroid/car/utils/StorageHelper$HelperBase;->SD_PRIFIX:Ljava/lang/String;

    .line 349
    iput-object p4, p0, Landroid/car/utils/StorageHelper$HelperBase;->USB_PRIFIX:Ljava/lang/String;

    .line 350
    iput-object p5, p0, Landroid/car/utils/StorageHelper$HelperBase;->DISC_PRIFIX:Ljava/lang/String;

    .line 351
    iput-object p6, p0, Landroid/car/utils/StorageHelper$HelperBase;->PRIMARY_STORAGE:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method abstract getMediaDeviceFromPath(Ljava/lang/String;)Ljava/lang/String;
.end method

.method abstract getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;
.end method
