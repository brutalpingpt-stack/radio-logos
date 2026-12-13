.class public Landroid/car/base/CarDataManager$DataItem;
.super Ljava/lang/Object;
.source "CarDataManager.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarDataManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataItem"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/base/CarDataManager$DataItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final key:Ljava/lang/String;

.field protected type:Landroid/car/base/CarDataManager$DataType;

.field protected value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 861
    new-instance v0, Landroid/car/base/CarDataManager$DataItem$1;

    invoke-direct {v0}, Landroid/car/base/CarDataManager$DataItem$1;-><init>()V

    sput-object v0, Landroid/car/base/CarDataManager$DataItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 642
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 646
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->key:Ljava/lang/String;

    .line 647
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/base/CarDataManager$DataType;->fromInt(I)Landroid/car/base/CarDataManager$DataType;

    move-result-object v0

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 648
    iget-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    invoke-static {p1, v0}, Landroid/car/base/CarDataManager;->access$000(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 651
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 642
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 652
    iput-object p1, p0, Landroid/car/base/CarDataManager$DataItem;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/car/base/CarDataManager$DataType;Ljava/lang/Object;)V
    .locals 1

    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 642
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 656
    iput-object p1, p0, Landroid/car/base/CarDataManager$DataItem;->key:Ljava/lang/String;

    .line 657
    iput-object p2, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 658
    iput-object p3, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    return-void
.end method

.method private internalGet(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 752
    invoke-direct {p0, p1, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 740
    iget-object p1, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    return-object p1
.end method

.method private internalSet(Ljava/lang/Object;)V
    .locals 1

    .line 671
    invoke-static {p1}, Landroid/car/base/CarDataManager;->getObjectType(Ljava/lang/Object;)Landroid/car/base/CarDataManager$DataType;

    move-result-object v0

    iput-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    .line 672
    iput-object p1, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBoolean()Z
    .locals 1

    const/4 v0, 0x0

    .line 774
    invoke-virtual {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->getBoolean(Z)Z

    move-result v0

    return v0
.end method

.method public getBoolean(Z)Z
    .locals 2

    const/4 v0, -0x1

    .line 778
    invoke-virtual {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->getInt(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    return p1

    :cond_0
    if-eqz v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getBooleanArray()[Z
    .locals 1

    .line 830
    const-class v0, [Z

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Z

    return-object v0
.end method

.method public getBundle()Landroid/os/Bundle;
    .locals 1

    .line 822
    const-class v0, Landroid/os/Bundle;

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    return-object v0
.end method

.method public getByteArray()[B
    .locals 1

    .line 834
    const-class v0, [B

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getDouble()D
    .locals 2

    const-wide/16 v0, 0x0

    .line 810
    invoke-virtual {p0, v0, v1}, Landroid/car/base/CarDataManager$DataItem;->getDouble(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public getDouble(D)D
    .locals 1

    .line 814
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method public getDoubleArray()[D
    .locals 1

    .line 850
    const-class v0, [D

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    return-object v0
.end method

.method public getFloat()F
    .locals 1

    const/4 v0, 0x0

    .line 802
    invoke-virtual {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->getFloat(F)F

    move-result v0

    return v0
.end method

.method public getFloat(F)F
    .locals 1

    .line 806
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public getFloatArray()[F
    .locals 1

    .line 846
    const-class v0, [F

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public getInt()I
    .locals 1

    const/4 v0, 0x0

    .line 786
    invoke-virtual {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->getInt(I)I

    move-result v0

    return v0
.end method

.method public getInt(I)I
    .locals 1

    .line 790
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getIntArray()[I
    .locals 1

    .line 838
    const-class v0, [I

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public getLong()J
    .locals 2

    const-wide/16 v0, 0x0

    .line 794
    invoke-virtual {p0, v0, v1}, Landroid/car/base/CarDataManager$DataItem;->getLong(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong(J)J
    .locals 1

    .line 798
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method public getLongArray()[J
    .locals 1

    .line 842
    const-class v0, [J

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    return-object v0
.end method

.method public getParcelable()Landroid/os/Parcelable;
    .locals 1

    .line 826
    const-class v0, Landroid/os/Parcelable;

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable;

    return-object v0
.end method

.method public getParcelableArray()[Landroid/os/Parcelable;
    .locals 1

    .line 858
    const-class v0, [Landroid/os/Parcelable;

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/os/Parcelable;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 818
    const-class v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getStringArray()[Ljava/lang/String;
    .locals 1

    .line 854
    const-class v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalGet(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public final getType()Landroid/car/base/CarDataManager$DataType;
    .locals 1

    .line 761
    iget-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    .line 770
    iget-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public set(D)V
    .locals 0

    .line 696
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(F)V
    .locals 0

    .line 692
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(I)V
    .locals 0

    .line 684
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(J)V
    .locals 0

    .line 688
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(Landroid/os/Bundle;)V
    .locals 0

    .line 704
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(Ljava/lang/String;)V
    .locals 0

    .line 700
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set(Z)V
    .locals 0

    .line 680
    invoke-virtual {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->set(I)V

    return-void
.end method

.method public set([B)V
    .locals 0

    .line 712
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([D)V
    .locals 0

    .line 728
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([F)V
    .locals 0

    .line 724
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([I)V
    .locals 0

    .line 716
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([J)V
    .locals 0

    .line 720
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([Landroid/os/Parcelable;)V
    .locals 0

    .line 736
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([Ljava/lang/String;)V
    .locals 0

    .line 732
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public set([Z)V
    .locals 0

    .line 708
    invoke-direct {p0, p1}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public setNull()V
    .locals 1

    const/4 v0, 0x0

    .line 676
    invoke-direct {p0, v0}, Landroid/car/base/CarDataManager$DataItem;->internalSet(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 663
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataItem{key=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/base/CarDataManager$DataItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 880
    iget-object p2, p0, Landroid/car/base/CarDataManager$DataItem;->key:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 881
    iget-object p2, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {p2}, Landroid/car/base/CarDataManager$DataType;->ordinal()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 882
    iget-object p2, p0, Landroid/car/base/CarDataManager$DataItem;->type:Landroid/car/base/CarDataManager$DataType;

    iget-object v0, p0, Landroid/car/base/CarDataManager$DataItem;->value:Ljava/lang/Object;

    invoke-static {p1, p2, v0}, Landroid/car/base/CarDataManager;->access$100(Landroid/os/Parcel;Landroid/car/base/CarDataManager$DataType;Ljava/lang/Object;)V

    return-void
.end method
