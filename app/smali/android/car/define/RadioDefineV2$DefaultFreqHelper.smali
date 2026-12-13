.class public Landroid/car/define/RadioDefineV2$DefaultFreqHelper;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefineV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultFreqHelper"
.end annotation


# static fields
.field public static final AM_TYPE_1:[I

.field public static final AM_TYPE_2:[I

.field public static final AM_TYPE_3:[I

.field public static final AM_TYPE_4:[I

.field public static final AM_TYPE_5:[I

.field public static final DEFAULT_FREQ_LIST:[[I

.field public static final FM_CHINA_100K_LIST:[I

.field public static final FM_EUROPE_50K_LIST:[I

.field public static final FM_JAPAN_100K_LIST:[I

.field public static final FM_USA_200K_LIST:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x6

    .line 726
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_CHINA_100K_LIST:[I

    .line 736
    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_USA_200K_LIST:[I

    .line 746
    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_EUROPE_50K_LIST:[I

    .line 756
    new-array v1, v0, [I

    fill-array-data v1, :array_3

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_JAPAN_100K_LIST:[I

    .line 766
    new-array v1, v0, [I

    fill-array-data v1, :array_4

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_1:[I

    .line 776
    new-array v1, v0, [I

    fill-array-data v1, :array_5

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_2:[I

    .line 786
    new-array v1, v0, [I

    fill-array-data v1, :array_6

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_3:[I

    .line 796
    new-array v1, v0, [I

    fill-array-data v1, :array_7

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_4:[I

    .line 806
    new-array v1, v0, [I

    fill-array-data v1, :array_8

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_5:[I

    const/16 v1, 0x9

    .line 815
    new-array v1, v1, [[I

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_CHINA_100K_LIST:[I

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_USA_200K_LIST:[I

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_EUROPE_50K_LIST:[I

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->FM_JAPAN_100K_LIST:[I

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_1:[I

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_2:[I

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_3:[I

    aput-object v2, v1, v0

    sget-object v0, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_4:[I

    const/4 v2, 0x7

    aput-object v0, v1, v2

    sget-object v0, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->AM_TYPE_5:[I

    const/16 v2, 0x8

    aput-object v0, v1, v2

    sput-object v1, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->DEFAULT_FREQ_LIST:[[I

    return-void

    :array_0
    .array-data 4
        0xa
        0x222e
        0x2a30
        0x2328
        0x2648
        0x2968
    .end array-data

    :array_1
    .array-data 4
        0x14
        0x222e
        0x2a26
        0x2332
        0x2652
        0x2972
    .end array-data

    :array_2
    .array-data 4
        0x5
        0x222e
        0x2a30
        0x2328
        0x2648
        0x2968
    .end array-data

    :array_3
    .array-data 4
        0xa
        0x1db0
        0x2328
        0x1f0e
        0x206c
        0x21ca
    .end array-data

    :array_4
    .array-data 4
        0xa
        0x212
        0x6ae
        0x258
        0x3e8
        0x578
    .end array-data

    :array_5
    .array-data 4
        0x9
        0x20a
        0x654
        0x25b
        0x3e7
        0x57c
    .end array-data

    :array_6
    .array-data 4
        0x9
        0x213
        0x642
        0x25b
        0x3e7
        0x57c
    .end array-data

    :array_7
    .array-data 4
        0xa
        0x208
        0x654
        0x258
        0x3e8
        0x578
    .end array-data

    :array_8
    .array-data 4
        0x9
        0x20a
        0x65d
        0x318
        0x426
        0x534
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 721
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findDefaultList(III)[I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 828
    :goto_0
    sget-object v2, Landroid/car/define/RadioDefineV2$DefaultFreqHelper;->DEFAULT_FREQ_LIST:[[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 829
    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    .line 830
    array-length v3, v2

    const/4 v4, 0x2

    if-le v3, v4, :cond_0

    .line 831
    aget v3, v2, v0

    if-ne v3, p0, :cond_0

    const/4 v3, 0x1

    aget v3, v2, v3

    if-ne v3, p1, :cond_0

    aget v3, v2, v4

    if-ne v3, p2, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
