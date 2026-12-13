.class public Landroid/car/utils/StorageHelper$StorageInfo;
.super Ljava/lang/Object;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StorageInfo"
.end annotation


# instance fields
.field public final mountPoint:Ljava/lang/String;

.field public final primary:Z

.field public final showName:Ljava/lang/String;

.field public final storageId:I

.field public final storageName:Ljava/lang/String;

.field public final usbId:I


# direct methods
.method public constructor <init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 187
    invoke-direct/range {v0 .. v6}, Landroid/car/utils/StorageHelper$StorageInfo;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    iput p1, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageId:I

    .line 193
    iput-boolean p2, p0, Landroid/car/utils/StorageHelper$StorageInfo;->primary:Z

    .line 194
    iput-object p3, p0, Landroid/car/utils/StorageHelper$StorageInfo;->mountPoint:Ljava/lang/String;

    .line 195
    iput-object p4, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageName:Ljava/lang/String;

    .line 196
    iput-object p5, p0, Landroid/car/utils/StorageHelper$StorageInfo;->showName:Ljava/lang/String;

    .line 197
    iput p6, p0, Landroid/car/utils/StorageHelper$StorageInfo;->usbId:I

    return-void
.end method


# virtual methods
.method public getDevIdx()I
    .locals 1

    .line 209
    iget v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageId:I

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getMountPoint()Ljava/lang/String;
    .locals 1

    .line 225
    iget-object v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->mountPoint:Ljava/lang/String;

    return-object v0
.end method

.method public getPartIdx()I
    .locals 1

    .line 213
    iget v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageId:I

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getShowName()Ljava/lang/String;
    .locals 1

    .line 233
    iget-object v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->showName:Ljava/lang/String;

    return-object v0
.end method

.method public getStorageId()I
    .locals 1

    .line 201
    iget v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageId:I

    return v0
.end method

.method public getStorageName()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageName:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 205
    iget v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->storageId:I

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public isPrimary()Z
    .locals 1

    .line 221
    iget-boolean v0, p0, Landroid/car/utils/StorageHelper$StorageInfo;->primary:Z

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 217
    invoke-virtual {p0}, Landroid/car/utils/StorageHelper$StorageInfo;->getType()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
