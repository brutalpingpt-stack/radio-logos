.class final Landroid/car/base/CarDataManager$DataItem$1;
.super Ljava/lang/Object;
.source "CarDataManager.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarDataManager$DataItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/car/base/CarDataManager$DataItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 861
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/car/base/CarDataManager$DataItem;
    .locals 1

    .line 864
    new-instance v0, Landroid/car/base/CarDataManager$DataItem;

    invoke-direct {v0, p1}, Landroid/car/base/CarDataManager$DataItem;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 861
    invoke-virtual {p0, p1}, Landroid/car/base/CarDataManager$DataItem$1;->createFromParcel(Landroid/os/Parcel;)Landroid/car/base/CarDataManager$DataItem;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Landroid/car/base/CarDataManager$DataItem;
    .locals 0

    .line 869
    new-array p1, p1, [Landroid/car/base/CarDataManager$DataItem;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 861
    invoke-virtual {p0, p1}, Landroid/car/base/CarDataManager$DataItem$1;->newArray(I)[Landroid/car/base/CarDataManager$DataItem;

    move-result-object p1

    return-object p1
.end method
