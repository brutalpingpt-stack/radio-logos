.class public abstract Landroid/car/define/ServiceDefine$ServerDataBase;
.super Ljava/lang/Object;
.source "ServiceDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/ServiceDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ServerDataBase"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public readFromByteArray([BII)V
    .locals 1

    .line 253
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 254
    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Parcel;->unmarshall([BII)V

    const/4 p1, 0x0

    .line 255
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 256
    invoke-virtual {p0, v0}, Landroid/car/define/ServiceDefine$ServerDataBase;->readFromParcel(Landroid/os/Parcel;)V

    .line 257
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void
.end method

.method public abstract readFromParcel(Landroid/os/Parcel;)V
.end method

.method public abstract reset()V
.end method

.method public toByteArray()[B
    .locals 1

    .line 261
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 262
    invoke-virtual {p0, v0}, Landroid/car/define/ServiceDefine$ServerDataBase;->writeToParcel(Landroid/os/Parcel;)V

    .line 263
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    move-result-object v0

    return-object v0
.end method

.method public abstract writeToParcel(Landroid/os/Parcel;)V
.end method
