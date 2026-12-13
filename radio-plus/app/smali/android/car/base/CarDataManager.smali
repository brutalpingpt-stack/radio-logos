.class public Landroid/car/base/CarDataManager;
.super Ljava/lang/Object;
.source "CarDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/base/CarDataManager$DataItem;,
        Landroid/car/base/CarDataManager$DataType;
    }
.end annotation


# static fields
.field public static final ARG_DATA_ITEM:Ljava/lang/String; = "data_item"

.field public static final ARG_DATA_LIST:Ljava/lang/String; = "data_list"

.field public static final DEF_DATA_FLAG:I = 0x1

.field public static final FLAG_FORCE_NOTIFY:I = 0x2

.field public static final FLAG_FORCE_NOT_NOTIFY:I = 0x4

.field public static final FLAG_FROM_CLIENT:I = 0x1


# instance fields
.field private mBaseManager:Landroid/car/base/ICarManagerInterface;


# direct methods
.method public constructor <init>(Landroid/car/base/ICarManagerInterface;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    return-void
.end method

.method static synthetic access$000(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;)Ljava/lang/Object;
    .locals 0

    .line 42
    invoke-static {p0, p1}, Landroid/car/base/CarDataManager;->readValueFromParcel(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;Ljava/lang/Object;)V
    .locals 0

    .line 42
    invoke-static {p0, p1, p2}, Landroid/car/base/CarDataManager;->writeValueToParcel(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;Ljava/lang/Object;)V

    return-void
.end method

.method public static getObjectType(Ljava/lang/Object;)Landroid/car/base/CarDataManager$DataType;
    .locals 2

    .line 500
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    if-nez p0, :cond_0

    .line 503
    sget-object p0, Landroid/car/base/CarDataManager$DataType;->NULL:Landroid/car/base/CarDataManager$DataType;

    return-object p0

    .line 505
    :cond_0
    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 506
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->INT:Landroid/car/base/CarDataManager$DataType;

    goto/16 :goto_0

    .line 507
    :cond_1
    instance-of v1, p0, Ljava/lang/Long;

    if-eqz v1, :cond_2

    .line 508
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->LONG:Landroid/car/base/CarDataManager$DataType;

    goto/16 :goto_0

    .line 509
    :cond_2
    instance-of v1, p0, Ljava/lang/Float;

    if-eqz v1, :cond_3

    .line 510
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 511
    :cond_3
    instance-of v1, p0, Ljava/lang/Double;

    if-eqz v1, :cond_4

    .line 512
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 513
    :cond_4
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 514
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 515
    :cond_5
    instance-of v1, p0, Landroid/os/Bundle;

    if-eqz v1, :cond_6

    .line 517
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->BUNDLE:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 518
    :cond_6
    instance-of v1, p0, Landroid/os/Parcelable;

    if-eqz v1, :cond_7

    .line 519
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->PARCELABLE:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 520
    :cond_7
    instance-of v1, p0, [Z

    if-eqz v1, :cond_8

    .line 521
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->BOOLEAN_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 522
    :cond_8
    instance-of v1, p0, [B

    if-eqz v1, :cond_9

    .line 523
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 524
    :cond_9
    instance-of v1, p0, [I

    if-eqz v1, :cond_a

    .line 525
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 526
    :cond_a
    instance-of v1, p0, [J

    if-eqz v1, :cond_b

    .line 527
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 528
    :cond_b
    instance-of v1, p0, [F

    if-eqz v1, :cond_c

    .line 529
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 530
    :cond_c
    instance-of v1, p0, [D

    if-eqz v1, :cond_d

    .line 531
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 532
    :cond_d
    instance-of v1, p0, [Ljava/lang/String;

    if-eqz v1, :cond_e

    .line 533
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

    goto :goto_0

    .line 534
    :cond_e
    instance-of p0, p0, [Landroid/os/Parcelable;

    if-eqz p0, :cond_f

    .line 535
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->PARCELABLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    :cond_f
    :goto_0
    return-object v0
.end method

.method private final getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 118
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "key"

    .line 119
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p1

    const-string p2, "type"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 121
    invoke-direct {p0}, Landroid/car/base/CarDataManager;->isSupportV2()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 122
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string p2, "request.dm.get_value"

    invoke-interface {p1, p2, v0}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    goto :goto_0

    .line 124
    :cond_1
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const/4 p2, 0x1

    const/16 v1, 0x64

    invoke-interface {p1, p2, v1, v0}, Landroid/car/base/ICarManagerInterface;->request(IILandroid/os/Bundle;)I

    :goto_0
    return-object v0
.end method

.method private isSupportV2()Z
    .locals 2

    .line 105
    iget-object v0, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    invoke-interface {v0}, Landroid/car/base/ICarManagerInterface;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static readValueFromParcel(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 600
    :cond_0
    sget-object v1, Landroid/car/base/CarDataManager$1;->$SwitchMap$android$car$base$CarDataManager$DataType:[I

    invoke-virtual {p1}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p1

    aget p1, v1, p1

    packed-switch p1, :pswitch_data_0

    return-object v0

    .line 634
    :pswitch_0
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->readParcelableArray(Ljava/lang/ClassLoader;)[Landroid/os/Parcelable;

    move-result-object p0

    return-object p0

    .line 632
    :pswitch_1
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 630
    :pswitch_2
    invoke-virtual {p0}, Landroid/os/Parcel;->createDoubleArray()[D

    move-result-object p0

    return-object p0

    .line 628
    :pswitch_3
    invoke-virtual {p0}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p0

    return-object p0

    .line 626
    :pswitch_4
    invoke-virtual {p0}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object p0

    return-object p0

    .line 624
    :pswitch_5
    invoke-virtual {p0}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0

    return-object p0

    .line 622
    :pswitch_6
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0

    return-object p0

    .line 620
    :pswitch_7
    invoke-virtual {p0}, Landroid/os/Parcel;->createBooleanArray()[Z

    move-result-object p0

    return-object p0

    .line 618
    :pswitch_8
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p0

    return-object p0

    .line 616
    :pswitch_9
    invoke-virtual {p0}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 614
    :pswitch_a
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 612
    :pswitch_b
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 610
    :pswitch_c
    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 608
    :pswitch_d
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 606
    :pswitch_e
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_f
    return-object v0

    .line 602
    :pswitch_10
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z
    .locals 5

    .line 273
    invoke-direct {p0}, Landroid/car/base/CarDataManager;->isSupportV2()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "arg_flag"

    const-string v3, "key"

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    .line 274
    invoke-virtual {p2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-virtual {p2, v2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 276
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string p3, "request.dm.set_value"

    invoke-interface {p1, p3, p2}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 278
    :cond_1
    invoke-virtual {p2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    invoke-virtual {p2, v2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 280
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const/16 p3, 0x67

    invoke-interface {p1, v4, p3, p2}, Landroid/car/base/ICarManagerInterface;->request(IILandroid/os/Bundle;)I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private static writeValueToParcel(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;Ljava/lang/Object;)V
    .locals 1

    .line 542
    sget-object v0, Landroid/car/base/CarDataManager$1;->$SwitchMap$android$car$base$CarDataManager$DataType:[I

    invoke-virtual {p1}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 591
    :pswitch_0
    check-cast p2, [Landroid/os/Parcelable;

    check-cast p2, [Landroid/os/Parcelable;

    invoke-virtual {p0, p2, v0}, Landroid/os/Parcel;->writeParcelableArray([Landroid/os/Parcelable;I)V

    goto/16 :goto_0

    .line 588
    :pswitch_1
    check-cast p2, [Ljava/lang/String;

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    goto/16 :goto_0

    .line 585
    :pswitch_2
    check-cast p2, [D

    check-cast p2, [D

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeDoubleArray([D)V

    goto/16 :goto_0

    .line 582
    :pswitch_3
    check-cast p2, [F

    check-cast p2, [F

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeFloatArray([F)V

    goto :goto_0

    .line 579
    :pswitch_4
    check-cast p2, [J

    check-cast p2, [J

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeLongArray([J)V

    goto :goto_0

    .line 576
    :pswitch_5
    check-cast p2, [I

    check-cast p2, [I

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    goto :goto_0

    .line 573
    :pswitch_6
    check-cast p2, [B

    check-cast p2, [B

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    goto :goto_0

    .line 570
    :pswitch_7
    check-cast p2, [Z

    check-cast p2, [Z

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    goto :goto_0

    .line 567
    :pswitch_8
    check-cast p2, Landroid/os/Parcelable;

    invoke-virtual {p0, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    goto :goto_0

    .line 564
    :pswitch_9
    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    goto :goto_0

    .line 561
    :pswitch_a
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_0

    .line 558
    :pswitch_b
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Landroid/os/Parcel;->writeDouble(D)V

    goto :goto_0

    .line 555
    :pswitch_c
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeFloat(F)V

    goto :goto_0

    .line 552
    :pswitch_d
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_0

    .line 549
    :pswitch_e
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 544
    :pswitch_f
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_0
    :pswitch_10
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_10
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final getBoolean(Ljava/lang/String;Z)Z
    .locals 0

    .line 172
    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarDataManager;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final getBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .locals 1

    .line 216
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->BUNDLE:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 217
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method

.method public final getByteArray(Ljava/lang/String;)[B
    .locals 1

    .line 196
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 197
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public final getDataItem(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/car/base/CarDataManager$DataItem;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 140
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "key"

    .line 141
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p1

    const-string p2, "type"

    invoke-virtual {v1, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 143
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string p2, "request.dm.get_data_item"

    invoke-interface {p1, p2, v1}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    :try_start_0
    const-string p1, "data_item"

    .line 145
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/car/base/CarDataManager$DataItem;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public final getDouble(Ljava/lang/String;D)D
    .locals 1

    .line 181
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 182
    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide p1

    return-wide p1
.end method

.method public final getDoubleArray(Ljava/lang/String;)[D
    .locals 1

    .line 211
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 212
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getDoubleArray(Ljava/lang/String;)[D

    move-result-object p1

    return-object p1
.end method

.method public final getFloat(Ljava/lang/String;F)F
    .locals 1

    .line 176
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 177
    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public final getFloatArray(Ljava/lang/String;)[F
    .locals 1

    .line 206
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 207
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloatArray(Ljava/lang/String;)[F

    move-result-object p1

    return-object p1
.end method

.method public final getInt(Ljava/lang/String;I)I
    .locals 1

    .line 162
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->INT:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 163
    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public final getIntArray(Ljava/lang/String;)[I
    .locals 1

    .line 191
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 192
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p1

    return-object p1
.end method

.method public final getLong(Ljava/lang/String;J)J
    .locals 1

    .line 167
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->LONG:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 168
    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final getLongArray(Ljava/lang/String;)[J
    .locals 1

    .line 201
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 202
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object p1

    return-object p1
.end method

.method public final getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 152
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 153
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 157
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 158
    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 186
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager;->getValueRawBundle(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "value"

    .line 187
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getValueByFilter([Ljava/lang/String;)[Landroid/car/base/CarDataManager$DataItem;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 247
    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_1

    .line 250
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "key_filter"

    .line 251
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 253
    invoke-direct {p0}, Landroid/car/base/CarDataManager;->isSupportV2()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 254
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string v2, "request.dm.get_value_by_filter"

    invoke-interface {p1, v2, v1}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    goto :goto_0

    .line 256
    :cond_1
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const/4 v2, 0x1

    const/16 v3, 0x66

    invoke-interface {p1, v2, v3, v1}, Landroid/car/base/ICarManagerInterface;->request(IILandroid/os/Bundle;)I

    move-result p1

    :goto_0
    if-lez p1, :cond_2

    .line 260
    :try_start_0
    const-class p1, Landroid/car/base/CarDataManager$DataItem;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "data_list"

    .line 261
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 263
    array-length v1, p1

    const-class v2, [Landroid/car/base/CarDataManager$DataItem;

    invoke-static {p1, v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/car/base/CarDataManager$DataItem;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 266
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 269
    :cond_2
    new-array p1, v0, [Landroid/car/base/CarDataManager$DataItem;

    return-object p1

    .line 248
    :cond_3
    :goto_1
    new-array p1, v0, [Landroid/car/base/CarDataManager$DataItem;

    return-object p1
.end method

.method public final getValueByPrefix(Ljava/lang/String;)[Landroid/car/base/CarDataManager$DataItem;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 221
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 224
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "arg_string"

    .line 225
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    invoke-direct {p0}, Landroid/car/base/CarDataManager;->isSupportV2()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 228
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string v2, "request.dm.get_value_by_prefix"

    invoke-interface {p1, v2, v1}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    goto :goto_0

    .line 230
    :cond_1
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const/4 v2, 0x1

    const/16 v3, 0x65

    invoke-interface {p1, v2, v3, v1}, Landroid/car/base/ICarManagerInterface;->request(IILandroid/os/Bundle;)I

    move-result p1

    :goto_0
    if-lez p1, :cond_2

    .line 234
    :try_start_0
    const-class p1, Landroid/car/base/CarDataManager$DataItem;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "data_list"

    .line 235
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 237
    array-length v1, p1

    const-class v2, [Landroid/car/base/CarDataManager$DataItem;

    invoke-static {p1, v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/car/base/CarDataManager$DataItem;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 240
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 243
    :cond_2
    new-array p1, v0, [Landroid/car/base/CarDataManager$DataItem;

    return-object p1

    .line 222
    :cond_3
    :goto_1
    new-array p1, v0, [Landroid/car/base/CarDataManager$DataItem;

    return-object p1
.end method

.method public final removeValue(Ljava/lang/String;)I
    .locals 2

    .line 458
    iget-object v0, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "key"

    .line 463
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string v1, "request.dm.remove_value"

    invoke-interface {p1, v1, v0}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final removeValueByFilter([Ljava/lang/String;)I
    .locals 2

    .line 483
    iget-object v0, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 487
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "key_filter"

    .line 488
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 490
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string v1, "request.dm.remove_value_by_filter"

    invoke-interface {p1, v1, v0}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final removeValueByPrefix(Ljava/lang/String;)I
    .locals 3

    .line 468
    iget-object v0, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 471
    :cond_0
    invoke-direct {p0}, Landroid/car/base/CarDataManager;->isSupportV2()Z

    move-result v0

    const-string v1, "arg_string"

    if-eqz v0, :cond_1

    .line 472
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 473
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const-string v1, "request.dm.remove_value_by_prefix"

    invoke-interface {p1, v1, v0}, Landroid/car/base/ICarManagerInterface;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    .line 476
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 477
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    iget-object p1, p0, Landroid/car/base/CarDataManager;->mBaseManager:Landroid/car/base/ICarManagerInterface;

    const/4 v1, 0x1

    const/16 v2, 0x65

    invoke-interface {p1, v1, v2, v0}, Landroid/car/base/ICarManagerInterface;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final setBoolean(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x1

    .line 373
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setBoolean(Ljava/lang/String;ZI)Z

    move-result p1

    return p1
.end method

.method public final setBoolean(Ljava/lang/String;ZI)Z
    .locals 0

    .line 377
    invoke-virtual {p0, p1, p2, p3}, Landroid/car/base/CarDataManager;->setInt(Ljava/lang/String;II)Z

    move-result p1

    return p1
.end method

.method public final setBooleanArray(Ljava/lang/String;[Z)Z
    .locals 1

    const/4 v0, 0x1

    .line 285
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setBooleanArray(Ljava/lang/String;[ZI)Z

    move-result p1

    return p1
.end method

.method public final setBooleanArray(Ljava/lang/String;[ZI)Z
    .locals 2

    .line 289
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 290
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V

    .line 291
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->BOOLEAN_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 292
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setBundle(Ljava/lang/String;Landroid/os/Bundle;)Z
    .locals 1

    const/4 v0, 0x1

    .line 436
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setBundle(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setBundle(Ljava/lang/String;Landroid/os/Bundle;I)Z
    .locals 2

    .line 440
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 441
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 442
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->BUNDLE:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 443
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setByteArray(Ljava/lang/String;[B)Z
    .locals 1

    const/4 v0, 0x1

    .line 296
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setByteArray(Ljava/lang/String;[BI)Z

    move-result p1

    return p1
.end method

.method public final setByteArray(Ljava/lang/String;[BI)Z
    .locals 2

    .line 300
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 301
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 302
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 303
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setDouble(Ljava/lang/String;D)Z
    .locals 1

    const/4 v0, 0x1

    .line 414
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/base/CarDataManager;->setDouble(Ljava/lang/String;DI)Z

    move-result p1

    return p1
.end method

.method public final setDouble(Ljava/lang/String;DI)Z
    .locals 2

    .line 418
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 419
    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 420
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->DOUBLE:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string p3, "type"

    invoke-virtual {v0, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 421
    invoke-direct {p0, p1, v0, p4}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setDoubleArray(Ljava/lang/String;[D)Z
    .locals 1

    const/4 v0, 0x1

    .line 340
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setDoubleArray(Ljava/lang/String;[DI)Z

    move-result p1

    return p1
.end method

.method public final setDoubleArray(Ljava/lang/String;[DI)Z
    .locals 2

    .line 344
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 345
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V

    .line 346
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 347
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setFloat(Ljava/lang/String;F)Z
    .locals 1

    const/4 v0, 0x1

    .line 403
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setFloat(Ljava/lang/String;FI)Z

    move-result p1

    return p1
.end method

.method public final setFloat(Ljava/lang/String;FI)Z
    .locals 2

    .line 407
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 408
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 409
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->FLOAT:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 410
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setFloatArray(Ljava/lang/String;[F)Z
    .locals 1

    const/4 v0, 0x1

    .line 329
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setFloatArray(Ljava/lang/String;[FI)Z

    move-result p1

    return p1
.end method

.method public final setFloatArray(Ljava/lang/String;[FI)Z
    .locals 2

    .line 333
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 334
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V

    .line 335
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 336
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setInt(Ljava/lang/String;I)Z
    .locals 1

    const/4 v0, 0x1

    .line 381
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setInt(Ljava/lang/String;II)Z

    move-result p1

    return p1
.end method

.method public final setInt(Ljava/lang/String;II)Z
    .locals 2

    .line 385
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 386
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 387
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->INT:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 388
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setIntArray(Ljava/lang/String;[I)Z
    .locals 1

    const/4 v0, 0x1

    .line 307
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setIntArray(Ljava/lang/String;[II)Z

    move-result p1

    return p1
.end method

.method public final setIntArray(Ljava/lang/String;[II)Z
    .locals 2

    .line 311
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 312
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 313
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 314
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setLong(Ljava/lang/String;J)Z
    .locals 1

    const/4 v0, 0x1

    .line 392
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/base/CarDataManager;->setLong(Ljava/lang/String;JI)Z

    move-result p1

    return p1
.end method

.method public final setLong(Ljava/lang/String;JI)Z
    .locals 2

    .line 396
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 397
    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 398
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->LONG:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string p3, "type"

    invoke-virtual {v0, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 399
    invoke-direct {p0, p1, v0, p4}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setLongArray(Ljava/lang/String;[J)Z
    .locals 1

    const/4 v0, 0x1

    .line 318
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setLongArray(Ljava/lang/String;[JI)Z

    move-result p1

    return p1
.end method

.method public final setLongArray(Ljava/lang/String;[JI)Z
    .locals 2

    .line 322
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 323
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 324
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 325
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setParcelable(Ljava/lang/String;Landroid/os/Parcelable;)Z
    .locals 1

    const/4 v0, 0x1

    .line 447
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setParcelable(Ljava/lang/String;Landroid/os/Parcelable;I)Z

    move-result p1

    return p1
.end method

.method public final setParcelable(Ljava/lang/String;Landroid/os/Parcelable;I)Z
    .locals 2

    .line 451
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 452
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 453
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)Z
    .locals 1

    const/4 v0, 0x1

    .line 362
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;I)Z

    move-result p1

    return p1
.end method

.method public final setParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;I)Z
    .locals 2

    .line 366
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 367
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 368
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->PARCELABLE:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 369
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setString(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 425
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setString(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public final setString(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 2

    .line 429
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 430
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 432
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method

.method public final setStringArray(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 351
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarDataManager;->setStringArray(Ljava/lang/String;[Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public final setStringArray(Ljava/lang/String;[Ljava/lang/String;I)Z
    .locals 2

    .line 355
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "value"

    .line 356
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 357
    sget-object p2, Landroid/car/base/CarDataManager$DataType;->STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    const-string v1, "type"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 358
    invoke-direct {p0, p1, v0, p3}, Landroid/car/base/CarDataManager;->setValueInternal(Ljava/lang/String;Landroid/os/Bundle;I)Z

    move-result p1

    return p1
.end method
