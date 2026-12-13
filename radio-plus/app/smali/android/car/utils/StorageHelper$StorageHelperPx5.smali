.class Landroid/car/utils/StorageHelper$StorageHelperPx5;
.super Landroid/car/utils/StorageHelper$HelperBase;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StorageHelperPx5"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;,
        Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;
    }
.end annotation


# static fields
.field private static final DEF_PRIMARY_STORAGE:Ljava/lang/String; = "0"

.field private static final DISC_PRIFIX:Ljava/lang/String; = "disc"

.field private static INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperPx5; = null

.field private static final MAJOR_MMC:I = 0xb3

.field private static final MAJOR_SCSI:I = 0x8

.field private static final MMC_PART_COUNT:I = 0x20

.field private static final SCSI_PART_COUNT:I = 0x10

.field private static final SD_PRIFIX:Ljava/lang/String; = "sdcard"

.field private static final STORAGE_PATH:Ljava/lang/String; = "/storage"

.field private static final TAG:Ljava/lang/String; = "StorageHelperPx5"

.field private static final USB_PRIFIX:Ljava/lang/String; = "usb"

.field static sUsbPattern:Ljava/util/regex/Pattern;


# instance fields
.field mRemapConfig:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "/([\\w\\.-]+):[\\w\\.]+/host"

    .line 588
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->sUsbPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 431
    invoke-direct/range {p0 .. p6}, Landroid/car/utils/StorageHelper$HelperBase;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->mRemapConfig:Ljava/util/ArrayList;

    .line 432
    invoke-direct {p0}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->initRemapConfig()V

    return-void
.end method

.method private findRemapConfig(Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;
    .locals 7

    .line 503
    iget-object v0, p0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->mRemapConfig:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;

    .line 504
    iget v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcType:I

    iget v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 507
    :cond_1
    iget-object v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    array-length v2, v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 510
    :cond_2
    iget v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcType:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_3

    .line 511
    iget-object v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    aget v2, v2, v3

    iget v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    if-ne v2, v3, :cond_0

    return-object v1

    .line 514
    :cond_3
    iget v2, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcType:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 516
    iget-object v2, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    if-eqz v2, :cond_0

    iget-object v2, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    array-length v2, v2

    iget-object v5, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    array-length v5, v5

    if-eq v2, v5, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 521
    :goto_1
    iget-object v5, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    array-length v5, v5

    if-ge v2, v5, :cond_6

    .line 522
    iget-object v5, v1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    aget v5, v5, v2

    iget-object v6, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    aget v6, v6, v2

    if-eq v5, v6, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    const/4 v3, 0x1

    :goto_2
    if-eqz v3, :cond_0

    return-object v1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getInstance()Landroid/car/utils/StorageHelper$HelperBase;
    .locals 8

    .line 387
    sget-object v0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperPx5;

    if-nez v0, :cond_0

    .line 388
    new-instance v0, Landroid/car/utils/StorageHelper$StorageHelperPx5;

    const-string v2, "StorageHelperPx5"

    const-string v3, "/storage"

    const-string v4, "sdcard"

    const-string v5, "usb"

    const-string v6, "disc"

    const-string v7, "0"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/car/utils/StorageHelper$StorageHelperPx5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperPx5;

    .line 390
    :cond_0
    sget-object v0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperPx5;

    return-object v0
.end method

.method private getMountInfoFromMountDir(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;
    .locals 2

    .line 682
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 685
    :cond_0
    new-instance v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;

    invoke-direct {v0}, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;-><init>()V

    const-string v1, "0"

    .line 687
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    const/4 v1, 0x0

    .line 688
    invoke-static {p1, v1, v1}, Landroid/car/utils/StorageHelper;->access$100(III)I

    move-result p1

    iput p1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->storageId:I

    return-object v0

    .line 692
    :cond_1
    invoke-direct {p0, p1, v0}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->readMountInfoByUUID(Ljava/lang/String;Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Z

    return-object v0
.end method

.method private initRemapConfig()V
    .locals 5

    const-string v0, "persist.car.storage_remap"

    .line 437
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 438
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, ";"

    .line 441
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 442
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 443
    iget-object v4, p0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->mRemapConfig:Ljava/util/ArrayList;

    invoke-direct {p0, v4, v3}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseRemapConfigItem(Ljava/util/ArrayList;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private makeUsbPosId([I)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 631
    array-length v1, p1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 632
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    .line 633
    aget v2, p1, v0

    rsub-int/lit8 v3, v0, 0x7

    mul-int/lit8 v3, v3, 0x4

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :cond_1
    return v0
.end method

.method private static makeUsbPosName([I)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_2

    .line 609
    array-length v0, p0

    if-lez v0, :cond_2

    .line 610
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 611
    aget v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    const/4 v2, 0x1

    .line 612
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    if-ne v2, v1, :cond_0

    const-string v3, "-"

    .line 614
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    :cond_0
    aget v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 618
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private parseMountInfo(Ljava/lang/String;Ljava/lang/String;Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Z
    .locals 5

    .line 641
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 642
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    const-string v2, ","

    .line 643
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 644
    array-length v2, p1

    if-ne v2, v0, :cond_2

    .line 645
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    .line 646
    aget-object p1, p1, v3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p3, :cond_2

    const/16 v4, 0xb3

    if-ne v2, v4, :cond_0

    .line 651
    iput v3, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    .line 652
    iput v3, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    .line 653
    rem-int/lit8 p1, p1, 0x20

    iput p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->partIndex:I

    return v3

    :cond_0
    const/16 v4, 0x8

    if-ne v2, v4, :cond_2

    .line 657
    iput v0, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    .line 658
    div-int/lit8 v0, p1, 0x10

    iput v0, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    .line 659
    rem-int/lit8 p1, p1, 0x10

    iput p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->partIndex:I

    .line 661
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 662
    sget-object p1, Landroid/car/utils/StorageHelper$StorageHelperPx5;->sUsbPattern:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 663
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p2

    if-lez p2, :cond_1

    .line 664
    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 665
    invoke-static {p1}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseUsbPosIndexList(Ljava/lang/String;)[I

    move-result-object p1

    iput-object p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    .line 666
    iget-object p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    invoke-static {p1}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->makeUsbPosName([I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbPosName:Ljava/lang/String;

    .line 667
    iget-object p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    invoke-direct {p0, p1}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->makeUsbPosId([I)I

    move-result p1

    iput p1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbId:I

    .line 669
    iput v1, p3, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    :cond_1
    return v3

    :cond_2
    return v1
.end method

.method private parseRemapConfigItem(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 484
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 487
    :cond_0
    new-instance v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;

    invoke-direct {v0}, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;-><init>()V

    const/4 v1, 0x2

    const-string v2, "\\="

    .line 489
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    .line 490
    array-length v2, p2

    if-ne v2, v1, :cond_1

    const/4 v1, 0x0

    .line 491
    aget-object v2, p2, v1

    const/4 v3, 0x1

    invoke-direct {p0, v0, v3, v2}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseRemapConfigTypePos(Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;ZLjava/lang/String;)Z

    move-result v2

    .line 492
    aget-object p2, p2, v3

    invoke-direct {p0, v0, v1, p2}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseRemapConfigTypePos(Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;ZLjava/lang/String;)Z

    move-result p2

    if-eqz v2, :cond_1

    if-eqz p2, :cond_1

    .line 494
    sget-boolean p2, Landroid/car/utils/StorageHelper;->DEBUG:Z

    .line 497
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private parseRemapConfigTypePos(Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;ZLjava/lang/String;)Z
    .locals 5

    .line 448
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 451
    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    const-string v2, "USB"

    .line 455
    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    const/4 v0, 0x3

    .line 457
    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseUsbPosIndexList(Ljava/lang/String;)[I

    move-result-object p3

    if-nez p3, :cond_1

    return v1

    .line 461
    :cond_1
    array-length v0, p3

    invoke-static {p3, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v2, "SD"

    .line 462
    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 465
    :try_start_0
    invoke-virtual {p3, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    .line 466
    new-array v0, v4, [I

    aput p3, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 468
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1

    :cond_3
    const/4 v3, 0x0

    :goto_0
    if-eqz p2, :cond_4

    .line 473
    iput v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcType:I

    .line 474
    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->srcPos:[I

    goto :goto_1

    .line 476
    :cond_4
    iput v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstType:I

    .line 477
    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    :goto_1
    if-eqz v3, :cond_5

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1
.end method

.method private static parseUsbPosIndexList(Ljava/lang/String;)[I
    .locals 3

    .line 591
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/16 v0, 0x2d

    .line 593
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 595
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    .line 596
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 598
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 599
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 600
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    return-object v1
.end method

.method private patchMountInfo(Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)V
    .locals 4

    .line 536
    invoke-direct {p0, p1}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->findRemapConfig(Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 537
    iget-object v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    array-length v1, v1

    if-lez v1, :cond_1

    .line 538
    iget v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstType:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 539
    iput v2, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    .line 540
    iget-object v0, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    aget v0, v0, v3

    iput v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    .line 541
    iput v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbId:I

    const/4 v0, 0x0

    .line 542
    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbPosName:Ljava/lang/String;

    .line 543
    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    goto :goto_0

    .line 544
    :cond_0
    iget v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstType:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 545
    iput v2, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    .line 546
    iget-object v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    iget-object v0, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$RemapConfigItem;->dstPos:[I

    array-length v0, v0

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    .line 547
    iget-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    invoke-static {v0}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->makeUsbPosName([I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbPosName:Ljava/lang/String;

    .line 548
    iget-object v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbIndexList:[I

    invoke-direct {p0, v0}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->makeUsbPosId([I)I

    move-result v0

    iput v0, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbId:I

    .line 549
    iput v3, p1, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    :cond_1
    :goto_0
    return-void
.end method

.method private readMountInfoByUUID(Ljava/lang/String;Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Z
    .locals 4

    .line 556
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "/dev/mount_info/%s"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 557
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 560
    :try_start_0
    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 561
    :try_start_1
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 562
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 563
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    .line 565
    invoke-direct {p0, v0, p1, p2}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->parseMountInfo(Ljava/lang/String;Ljava/lang/String;Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)Z

    .line 568
    invoke-direct {p0, p2}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->patchMountInfo(Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;)V

    .line 570
    iget p1, p2, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devType:I

    iget v0, p2, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->devIndex:I

    iget v3, p2, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->partIndex:I

    invoke-static {p1, v0, v3}, Landroid/car/utils/StorageHelper;->access$100(III)I

    move-result p1

    iput p1, p2, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->storageId:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 576
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    nop

    goto :goto_2

    :catchall_1
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    :goto_1
    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 578
    :catch_1
    :cond_0
    throw p1

    :catch_2
    move-object v1, p1

    :goto_2
    if-eqz v1, :cond_1

    goto :goto_0

    :catch_3
    :cond_1
    :goto_3
    return v2
.end method


# virtual methods
.method getMediaDeviceFromPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 724
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 728
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_1

    return-object v0

    .line 731
    :cond_1
    sget-object v2, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 732
    sget-object p1, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    return-object p1

    :cond_2
    const-string v2, "/storage"

    .line 734
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x9

    .line 735
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    .line 737
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 738
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_4

    return-object p1

    :cond_4
    :goto_0
    return-object v0
.end method

.method getStorageInfoFromMountPoint(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageInfo;
    .locals 9

    .line 700
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 703
    :cond_0
    sget-object v0, Landroid/car/utils/StorageHelper;->EXTERNAL_PATH:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 706
    iget-object v0, p0, Landroid/car/utils/StorageHelper$StorageHelperPx5;->PRIMARY_STORAGE:Ljava/lang/String;

    goto :goto_0

    .line 708
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 709
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v5, v0

    .line 712
    invoke-direct {p0, v5}, Landroid/car/utils/StorageHelper$StorageHelperPx5;->getMountInfoFromMountDir(Ljava/lang/String;)Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;

    move-result-object v0

    .line 713
    iget v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->storageId:I

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 714
    :goto_1
    iget-object v2, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbPosName:Ljava/lang/String;

    if-eqz v1, :cond_3

    move-object v6, v5

    goto :goto_2

    .line 715
    :cond_3
    iget v1, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->storageId:I

    invoke-static {v1, v2}, Landroid/car/utils/StorageHelper;->access$200(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    .line 717
    :goto_2
    new-instance v8, Landroid/car/utils/StorageHelper$StorageInfo;

    iget v2, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->storageId:I

    iget v7, v0, Landroid/car/utils/StorageHelper$StorageHelperPx5$MountInfo;->usbId:I

    move-object v1, v8

    move-object v4, p1

    invoke-direct/range {v1 .. v7}, Landroid/car/utils/StorageHelper$StorageInfo;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v8
.end method
