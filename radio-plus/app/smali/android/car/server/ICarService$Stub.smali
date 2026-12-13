.class public abstract Landroid/car/server/ICarService$Stub;
.super Landroid/os/Binder;
.source "ICarService.java"

# interfaces
.implements Landroid/car/server/ICarService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/server/ICarService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/server/ICarService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.server.ICarService"

.field static final TRANSACTION_getService:I = 0x4

.field static final TRANSACTION_registerCallback:I = 0x1

.field static final TRANSACTION_request:I = 0x3

.field static final TRANSACTION_requestOneway:I = 0x6

.field static final TRANSACTION_requestSync:I = 0x5

.field static final TRANSACTION_unregisterCallback:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.server.ICarService"

    .line 15
    invoke-virtual {p0, p0, v0}, Landroid/car/server/ICarService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/server/ICarService;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.server.ICarService"

    .line 26
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 27
    instance-of v1, v0, Landroid/car/server/ICarService;

    if-eqz v1, :cond_1

    .line 28
    check-cast v0, Landroid/car/server/ICarService;

    return-object v0

    .line 30
    :cond_1
    new-instance v0, Landroid/car/server/ICarService$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/server/ICarService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object v7, p0

    move v0, p1

    move-object v1, p2

    move-object/from16 v8, p3

    const v2, 0x5f4e5446

    const/4 v9, 0x1

    const-string v3, "android.car.server.ICarService"

    if-eq v0, v2, :cond_9

    const/4 v10, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 187
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 164
    :pswitch_0
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 168
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 170
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 172
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 174
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    move-object v8, v0

    goto :goto_0

    :cond_0
    move-object v8, v2

    .line 181
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    move-object v0, p0

    move-object v1, v3

    move v2, v4

    move v3, v5

    move-object v4, v6

    move-object v5, v8

    move v6, v10

    .line 182
    invoke-virtual/range {v0 .. v6}, Landroid/car/server/ICarService$Stub;->requestOneway(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)V

    return v9

    .line 132
    :pswitch_1
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 140
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 142
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1

    .line 143
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    move-object v11, v0

    goto :goto_1

    :cond_1
    move-object v11, v2

    .line 149
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v12

    move-object v0, p0

    move-object v1, v3

    move v2, v4

    move v3, v5

    move-object v4, v6

    move-object v5, v11

    move v6, v12

    .line 150
    invoke-virtual/range {v0 .. v6}, Landroid/car/server/ICarService$Stub;->requestSync(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)I

    move-result v0

    .line 151
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 152
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v11, :cond_2

    .line 154
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    invoke-virtual {v11, v8, v9}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2

    .line 158
    :cond_2
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2
    return v9

    .line 108
    :pswitch_2
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 110
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_3

    .line 113
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/os/Bundle;

    .line 118
    :cond_3
    invoke-virtual {p0, v0, v2}, Landroid/car/server/ICarService$Stub;->getService(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/IBinder;

    move-result-object v0

    .line 119
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    if-eqz v2, :cond_4

    .line 122
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    invoke-virtual {v2, v8, v9}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_3

    .line 126
    :cond_4
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->writeInt(I)V

    :goto_3
    return v9

    .line 82
    :pswitch_3
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 88
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_5

    .line 89
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/os/Bundle;

    .line 94
    :cond_5
    invoke-virtual {p0, v0, v3, v2}, Landroid/car/server/ICarService$Stub;->request(IILandroid/os/Bundle;)I

    move-result v0

    .line 95
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v2, :cond_6

    .line 98
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    invoke-virtual {v2, v8, v9}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_4

    .line 102
    :cond_6
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->writeInt(I)V

    :goto_4
    return v9

    .line 72
    :pswitch_4
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/car/server/ICarCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/server/ICarCallback;

    move-result-object v0

    .line 75
    invoke-virtual {p0, v0}, Landroid/car/server/ICarService$Stub;->unregisterCallback(Landroid/car/server/ICarCallback;)Z

    move-result v0

    .line 76
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 77
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    return v9

    .line 48
    :pswitch_5
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_7

    .line 51
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/os/Bundle;

    .line 57
    :cond_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/car/server/ICarCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/server/ICarCallback;

    move-result-object v0

    .line 58
    invoke-virtual {p0, v2, v0}, Landroid/car/server/ICarService$Stub;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result v0

    .line 59
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 60
    invoke-virtual {v8, v0}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v2, :cond_8

    .line 62
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    invoke-virtual {v2, v8, v9}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_5

    .line 66
    :cond_8
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->writeInt(I)V

    :goto_5
    return v9

    .line 43
    :cond_9
    invoke-virtual {v8, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v9

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
