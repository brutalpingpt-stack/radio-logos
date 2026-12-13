.class Landroid/car/utils/StorageHelper$DeviceSort;
.super Ljava/lang/Object;
.source "StorageHelper.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeviceSort"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/utils/StorageHelper$1;)V
    .locals 0

    .line 321
    invoke-direct {p0}, Landroid/car/utils/StorageHelper$DeviceSort;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 321
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/car/utils/StorageHelper$DeviceSort;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 324
    invoke-static {p1}, Landroid/car/utils/StorageHelper;->getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;

    move-result-object p1

    .line 325
    invoke-static {p2}, Landroid/car/utils/StorageHelper;->getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;

    move-result-object p2

    .line 326
    invoke-virtual {p1}, Landroid/car/utils/StorageHelper$StorageInfo;->getStorageId()I

    move-result v0

    invoke-virtual {p2}, Landroid/car/utils/StorageHelper$StorageInfo;->getStorageId()I

    move-result v1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    .line 328
    :cond_0
    iget p1, p1, Landroid/car/utils/StorageHelper$StorageInfo;->usbId:I

    iget p2, p2, Landroid/car/utils/StorageHelper$StorageInfo;->usbId:I

    sub-int v0, p1, p2

    :goto_0
    return v0
.end method
