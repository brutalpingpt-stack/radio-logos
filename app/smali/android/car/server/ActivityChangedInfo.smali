.class public Landroid/car/server/ActivityChangedInfo;
.super Ljava/lang/Object;
.source "ActivityChangedInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/server/ActivityChangedInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final DESCRIBE:I = -0x555f5f10


# instance fields
.field public activity:Ljava/lang/String;

.field public isHomeActivity:Z

.field public packageName:Ljava/lang/String;

.field public pid:I

.field public processName:Ljava/lang/String;

.field public reason:Ljava/lang/String;

.field public taskId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Landroid/car/server/ActivityChangedInfo$1;

    invoke-direct {v0}, Landroid/car/server/ActivityChangedInfo$1;-><init>()V

    sput-object v0, Landroid/car/server/ActivityChangedInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Landroid/car/server/ActivityChangedInfo;->pid:I

    const/4 v1, -0x1

    .line 14
    iput v1, p0, Landroid/car/server/ActivityChangedInfo;->taskId:I

    .line 15
    iput-boolean v0, p0, Landroid/car/server/ActivityChangedInfo;->isHomeActivity:Z

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Landroid/car/server/ActivityChangedInfo;->pid:I

    const/4 v1, -0x1

    .line 14
    iput v1, p0, Landroid/car/server/ActivityChangedInfo;->taskId:I

    .line 15
    iput-boolean v0, p0, Landroid/car/server/ActivityChangedInfo;->isHomeActivity:Z

    .line 46
    invoke-virtual {p0, p1}, Landroid/car/server/ActivityChangedInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/car/server/ActivityChangedInfo$1;)V
    .locals 0

    .line 6
    invoke-direct {p0, p1}, Landroid/car/server/ActivityChangedInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const v0, -0x555f5f10

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/server/ActivityChangedInfo;->packageName:Ljava/lang/String;

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/server/ActivityChangedInfo;->activity:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/server/ActivityChangedInfo;->processName:Ljava/lang/String;

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/server/ActivityChangedInfo;->pid:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/server/ActivityChangedInfo;->taskId:I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Landroid/car/server/ActivityChangedInfo;->isHomeActivity:Z

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/car/server/ActivityChangedInfo;->reason:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 25
    iget-object p2, p0, Landroid/car/server/ActivityChangedInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 26
    iget-object p2, p0, Landroid/car/server/ActivityChangedInfo;->activity:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 27
    iget-object p2, p0, Landroid/car/server/ActivityChangedInfo;->processName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 28
    iget p2, p0, Landroid/car/server/ActivityChangedInfo;->pid:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 29
    iget p2, p0, Landroid/car/server/ActivityChangedInfo;->taskId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 30
    iget-boolean p2, p0, Landroid/car/server/ActivityChangedInfo;->isHomeActivity:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 31
    iget-object p2, p0, Landroid/car/server/ActivityChangedInfo;->reason:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
