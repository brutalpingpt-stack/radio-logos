.class Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;
.super Ljava/lang/Object;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper$StorageHelperPx5;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MountInfo"
.end annotation


# instance fields
.field public devIndex:I

.field public devType:I

.field public partIndex:I

.field public storageId:I

.field public usbId:I

.field public usbIndexList:[I

.field public usbPosName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 395
    iput v0, p0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    return-void
.end method
