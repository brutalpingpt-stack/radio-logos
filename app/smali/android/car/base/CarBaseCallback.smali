.class public abstract Landroid/car/base/CarBaseCallback;
.super Landroid/car/server/ICarCallback$Stub;
.source "CarBaseCallback.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/car/server/ICarCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method protected dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, -0x1

    .line 59
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "callback.main.on_source_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v2, "callback.main.on_mcu_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v2, "callback.dm.data_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :sswitch_3
    const-string v2, "callback.main.on_client_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :sswitch_4
    const-string v2, "callback.main.on_car_key"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    const-string v2, "key"

    if-eqz v1, :cond_6

    const-string v7, "arg_int"

    if-eq v1, v6, :cond_5

    if-eq v1, v5, :cond_4

    const-string v0, "bundle"

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    goto :goto_1

    .line 77
    :cond_2
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v1, v2, v0}, Landroid/car/base/CarBaseCallback;->onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    .line 73
    :cond_3
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, v1, v2, v0}, Landroid/car/base/CarBaseCallback;->onMcuRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    :cond_4
    const-string v0, "app_to"

    .line 69
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "app_from"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "reason"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseCallback;->onSourceChange(IILjava/lang/String;)V

    .line 81
    :goto_1
    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseCallback;->onCallback(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    .line 65
    :cond_5
    invoke-virtual {p2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string v1, "arg_int1"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseCallback;->onCarKey(II)V

    return v0

    .line 61
    :cond_6
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "value"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseCallback;->onDataChange(Ljava/lang/String;Ljava/lang/Object;)V

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x77130740 -> :sswitch_4
        -0x650470b1 -> :sswitch_3
        -0x5bf8f745 -> :sswitch_2
        -0x335ca0c5 -> :sswitch_1
        0x2be423c4 -> :sswitch_0
    .end sparse-switch
.end method

.method public abstract onCallback(Ljava/lang/String;Landroid/os/Bundle;)I
.end method

.method public onCarCallback(IILandroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public onCarCallbackOneway(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0, p1, p5}, Landroid/car/base/CarBaseCallback;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

    return-void
.end method

.method public onCarCallbackSync(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    invoke-virtual {p0, p1, p5}, Landroid/car/base/CarBaseCallback;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public onCarGetClientData(IILandroid/os/Bundle;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method protected onCarKey(II)V
    .locals 0

    return-void
.end method

.method protected onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onDataChange(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method protected onMcuRequest(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected onSourceChange(IILjava/lang/String;)V
    .locals 0

    return-void
.end method
