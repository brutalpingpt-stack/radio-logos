.class Landroid/car/utils/StorageHelper$StorageHelperMtk8321;
.super Landroid/car/utils/StorageHelper$StorageHelperPx5;
.source "StorageHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/StorageHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StorageHelperMtk8321"
.end annotation


# static fields
.field private static final DEF_PRIMARY_STORAGE:Ljava/lang/String; = "0"

.field private static final DISC_PRIFIX:Ljava/lang/String; = "disc"

.field private static INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperMtk8321; = null

.field private static final SD_PRIFIX:Ljava/lang/String; = "sdcard"

.field private static final STORAGE_PATH:Ljava/lang/String; = "/storage"

.field private static final TAG:Ljava/lang/String; = "StorageHelperMtk8321"

.field private static final USB_PRIFIX:Ljava/lang/String; = "usb"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 7

    const-string v1, "StorageHelperMtk8321"

    const-string v2, "/storage"

    const-string v3, "sdcard"

    const-string v4, "usb"

    const-string v5, "disc"

    const-string v6, "0"

    move-object v0, p0

    .line 754
    invoke-direct/range {v0 .. v6}, Landroid/car/utils/StorageHelper$StorageHelperPx5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Landroid/car/utils/StorageHelper$HelperBase;
    .locals 1

    .line 758
    sget-object v0, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperMtk8321;

    if-nez v0, :cond_0

    .line 759
    new-instance v0, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;

    invoke-direct {v0}, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;-><init>()V

    sput-object v0, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperMtk8321;

    .line 761
    :cond_0
    sget-object v0, Landroid/car/utils/StorageHelper$StorageHelperMtk8321;->INSTANCE:Landroid/car/utils/StorageHelper$StorageHelperMtk8321;

    return-object v0
.end method
