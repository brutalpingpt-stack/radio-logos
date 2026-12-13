.class public abstract Landroid/car/base/CarBaseManager;
.super Landroid/car/base/CarServiceConnection;
.source "CarBaseManager.java"

# interfaces
.implements Landroid/car/base/ICarManagerInterface;


# static fields
.field private static final TAG:Ljava/lang/String; = "CarBaseManager"


# instance fields
.field protected mCallback:Landroid/car/server/ICarCallback;

.field private mCarServiceVersion:I

.field private final mDataManager:Landroid/car/base/CarDataManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 77
    invoke-direct {p0, p1}, Landroid/car/base/CarServiceConnection;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 74
    iput v0, p0, Landroid/car/base/CarBaseManager;->mCarServiceVersion:I

    .line 309
    new-instance v0, Landroid/car/base/CarBaseManager$1;

    invoke-direct {v0, p0}, Landroid/car/base/CarBaseManager$1;-><init>(Landroid/car/base/CarBaseManager;)V

    iput-object v0, p0, Landroid/car/base/CarBaseManager;->mCallback:Landroid/car/server/ICarCallback;

    .line 78
    iput-object p1, p0, Landroid/car/base/CarBaseManager;->mContext:Landroid/content/Context;

    .line 79
    new-instance p1, Landroid/car/base/CarDataManager;

    invoke-direct {p1, p0}, Landroid/car/base/CarDataManager;-><init>(Landroid/car/base/ICarManagerInterface;)V

    iput-object p1, p0, Landroid/car/base/CarBaseManager;->mDataManager:Landroid/car/base/CarDataManager;

    .line 80
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->connectToCarService()V

    .line 81
    invoke-direct {p0}, Landroid/car/base/CarBaseManager;->getCarServiceVersion()V

    return-void
.end method

.method private getCarServiceVersion()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 108
    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result v0

    .line 109
    iput v0, p0, Landroid/car/base/CarBaseManager;->mCarServiceVersion:I

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCarServiceVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CarBaseManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final getService(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/IBinder;
    .locals 1

    .line 161
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    if-eqz v0, :cond_0

    .line 163
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1, p2}, Landroid/car/server/ICarService;->getService(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/IBinder;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private final requestEmpty(II)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 472
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method


# virtual methods
.method public final beep()V
    .locals 1

    const/16 v0, 0x32

    .line 579
    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager;->requestMcuKey(I)V

    return-void
.end method

.method public final clientRequest(Ljava/lang/String;ILandroid/os/Bundle;)I
    .locals 1

    const/4 v0, 0x0

    .line 606
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/base/CarBaseManager;->clientRequest(Ljava/lang/String;ILandroid/os/Bundle;I)I

    move-result p1

    return p1
.end method

.method public final clientRequest(Ljava/lang/String;ILandroid/os/Bundle;I)I
    .locals 2

    .line 618
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "key"

    .line 619
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "arg_int"

    .line 620
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "arg_flag"

    .line 621
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "bundle"

    .line 622
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 623
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->isSupportV3()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "request.main.client_request"

    .line 624
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    const/4 p2, 0x7

    .line 626
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method protected dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, -0x1

    .line 365
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "callback.main.on_system_state_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "callback.main.on_source_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :sswitch_2
    const-string v2, "callback.main.on_exit_app"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x6

    goto :goto_0

    :sswitch_3
    const-string v2, "callback.main.on_enter_app"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x5

    goto :goto_0

    :sswitch_4
    const-string v2, "callback.main.on_mcu_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_5
    const-string v2, "callback.dm.data_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :sswitch_6
    const-string v2, "callback.main.on_client_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x7

    goto :goto_0

    :sswitch_7
    const-string v2, "callback.main.on_car_key"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    const-string v2, "bundle"

    const-string v3, "arg_int1"

    const-string v4, "key"

    const-string v5, "arg_int"

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    .line 395
    :pswitch_0
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager;->onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    .line 391
    :pswitch_1
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager;->onEnterApp(I)V

    goto :goto_1

    .line 387
    :pswitch_2
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager;->onEnterApp(I)V

    goto :goto_1

    .line 383
    :pswitch_3
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/car/base/CarBaseManager;->onSystemStateChange(II)V

    goto :goto_1

    .line 379
    :pswitch_4
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager;->onMcuRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    :pswitch_5
    const-string v0, "app_to"

    .line 375
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "app_from"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "reason"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager;->onSourceChange(IILjava/lang/String;)V

    goto :goto_1

    .line 371
    :pswitch_6
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager;->onCarKey(II)V

    return v0

    .line 367
    :pswitch_7
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "value"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager;->onDataChange(Ljava/lang/String;Ljava/lang/Object;)V

    return v0

    .line 399
    :goto_1
    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager;->onCallback2(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x77130740 -> :sswitch_7
        -0x650470b1 -> :sswitch_6
        -0x5bf8f745 -> :sswitch_5
        -0x335ca0c5 -> :sswitch_4
        -0x1b0ce97a -> :sswitch_3
        0x16ea97b4 -> :sswitch_2
        0x2be423c4 -> :sswitch_1
        0x46a3392a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final getCurrentSource()I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x4

    .line 521
    invoke-direct {p0, v0, v1}, Landroid/car/base/CarBaseManager;->requestEmpty(II)I

    move-result v0

    return v0
.end method

.method public final getDataManager()Landroid/car/base/CarDataManager;
    .locals 1

    .line 90
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mDataManager:Landroid/car/base/CarDataManager;

    return-object v0
.end method

.method public getMcuType()I
    .locals 3

    const/4 v0, 0x0

    .line 590
    :try_start_0
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->getDataManager()Landroid/car/base/CarDataManager;

    move-result-object v1

    const-string v2, "mcu.type"

    invoke-virtual {v1, v2, v0}, Landroid/car/base/CarDataManager;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 592
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public final getSpecialAppState(I)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    const/16 v1, 0x9

    .line 662
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/base/CarBaseManager;->requestInt1(III)I

    move-result p1

    return p1
.end method

.method public getVersion()I
    .locals 1

    .line 103
    iget v0, p0, Landroid/car/base/CarBaseManager;->mCarServiceVersion:I

    return v0
.end method

.method public isInBackCar()Z
    .locals 3

    .line 666
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_backcar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isInBackView()Z
    .locals 3

    .line 670
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_back_view"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isInFrontView()Z
    .locals 3

    .line 674
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_front_view"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSupportV2()Z
    .locals 2

    .line 94
    iget v0, p0, Landroid/car/base/CarBaseManager;->mCarServiceVersion:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isSupportV3()Z
    .locals 2

    .line 98
    iget v0, p0, Landroid/car/base/CarBaseManager;->mCarServiceVersion:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onCallback(IILandroid/os/Bundle;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public onCallback2(Ljava/lang/String;Landroid/os/Bundle;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected onCarKey(II)V
    .locals 0

    return-void
.end method

.method protected onCarServiceDied()V
    .locals 2

    const-string v0, "CarBaseManager"

    const-string v1, "onCarServiceDied... exit process!"

    .line 118
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 125
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method protected onDataChange(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method protected onEnterApp(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method protected onExitApp(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public final onMainCallback(IILandroid/os/Bundle;)V
    .locals 3

    const-string p1, "arg_int1"

    const-string v0, "bundle"

    const-string v1, "key"

    const-string v2, "arg_int"

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 454
    :pswitch_1
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/car/base/CarBaseManager;->onCarKey(II)V

    goto :goto_0

    .line 450
    :pswitch_2
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Landroid/car/base/CarBaseManager;->onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_0

    .line 446
    :pswitch_3
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/car/base/CarBaseManager;->onSystemStateChange(II)V

    goto :goto_0

    .line 442
    :pswitch_4
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/base/CarBaseManager;->onMcuKey(I)V

    goto :goto_0

    .line 438
    :pswitch_5
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/base/CarBaseManager;->onExitApp(I)V

    goto :goto_0

    .line 434
    :pswitch_6
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/base/CarBaseManager;->onEnterApp(I)V

    goto :goto_0

    .line 430
    :pswitch_7
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Landroid/car/base/CarBaseManager;->onMcuRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_0

    .line 426
    :pswitch_8
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "value"

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager;->onDataChange(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_9
    const-string p1, "app_to"

    .line 422
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string p2, "app_from"

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const-string v0, "reason"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Landroid/car/base/CarBaseManager;->onSourceChange(IILjava/lang/String;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onMcuKey(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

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

.method protected onSystemStateChange(II)V
    .locals 0

    return-void
.end method

.method protected final registerCallback(I[Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 200
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->registerCallback(I[Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method protected final registerCallback(I[Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 211
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 212
    iget-object v1, p0, Landroid/car/base/CarBaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "cbk_set"

    .line 213
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "key_filter"

    .line 214
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    const-string p1, "name"

    .line 215
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    iget-object p1, p0, Landroid/car/base/CarBaseManager;->mCallback:Landroid/car/server/ICarCallback;

    invoke-virtual {p0, v0, p1}, Landroid/car/base/CarBaseManager;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result p1

    return p1
.end method

.method public final registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z
    .locals 2

    .line 180
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 182
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1, p2}, Landroid/car/server/ICarService;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const-string p1, "CarBaseManager"

    const-string p2, "registerCallback fail!!"

    .line 188
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception p1

    .line 184
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return v1
.end method

.method protected final registerCallback(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 3

    .line 225
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 226
    iget-object v1, p0, Landroid/car/base/CarBaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "name"

    .line 227
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "key_filter"

    .line 228
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 229
    iget-object p1, p0, Landroid/car/base/CarBaseManager;->mCallback:Landroid/car/server/ICarCallback;

    invoke-virtual {p0, v0, p1}, Landroid/car/base/CarBaseManager;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result p1

    return p1
.end method

.method public final registerCallback(Ljava/lang/String;[Ljava/lang/String;Landroid/car/server/ICarCallback;)Z
    .locals 3

    .line 238
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 239
    iget-object v1, p0, Landroid/car/base/CarBaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "name"

    .line 240
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "key_filter"

    .line 241
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 242
    invoke-virtual {p0, v0, p3}, Landroid/car/base/CarBaseManager;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result p1

    return p1
.end method

.method public final request(IILandroid/os/Bundle;)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 144
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1, p2, p3}, Landroid/car/server/ICarService;->request(IILandroid/os/Bundle;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 147
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method public final requestCarKey(II)I
    .locals 1

    const/4 v0, 0x0

    .line 631
    invoke-virtual {p0, p1, p2, v0, v0}, Landroid/car/base/CarBaseManager;->requestCarKey(IIII)I

    move-result p1

    return p1
.end method

.method public final requestCarKey(IIII)I
    .locals 2

    .line 642
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "arg_int"

    .line 643
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "arg_int1"

    .line 644
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "repeat_count"

    .line 645
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "flags"

    .line 646
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 647
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->isSupportV3()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "request.main.send_car_key"

    .line 648
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    const/16 p2, 0x8

    .line 650
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestEnterApp(ILjava/lang/String;)I
    .locals 7

    .line 532
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->isSupportV3()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 533
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    .line 534
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "reason"

    .line 535
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "request.app.enter_app"

    .line 536
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x1

    const-string v3, "app_id"

    const-string v5, "reason"

    move-object v0, p0

    move v4, p1

    move-object v6, p2

    .line 538
    invoke-virtual/range {v0 .. v6}, Landroid/car/base/CarBaseManager;->requestIntString(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final requestExitApp(ILjava/lang/String;)I
    .locals 7

    .line 550
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->isSupportV3()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 551
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    .line 552
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "reason"

    .line 553
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "request.app.exit_app"

    .line 554
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x2

    const-string v3, "app_id"

    const-string v5, "reason"

    move-object v0, p0

    move v4, p1

    move-object v6, p2

    .line 556
    invoke-virtual/range {v0 .. v6}, Landroid/car/base/CarBaseManager;->requestIntString(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final requestInt1(III)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "arg_int"

    .line 477
    invoke-virtual {p0, p1, p2, v0, p3}, Landroid/car/base/CarBaseManager;->requestNamedInt1(IILjava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public final requestInt2(IILjava/lang/String;ILjava/lang/String;I)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 489
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 490
    invoke-virtual {v0, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 491
    invoke-virtual {v0, p5, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 492
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestIntString(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 509
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 510
    invoke-virtual {v0, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 511
    invoke-virtual {v0, p5, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestMcuKey(I)V
    .locals 2

    .line 566
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager;->isSupportV3()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 567
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "arg_int"

    .line 568
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "request.main.send_mcu_key"

    .line 569
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager;->requestOneway(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 571
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/base/CarBaseManager;->requestInt1(III)I

    :goto_0
    return-void
.end method

.method public final requestNamedInt1(IILjava/lang/String;I)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 482
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 483
    invoke-virtual {v0, p3, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 484
    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager;->request(IILandroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public requestOneway(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 8

    .line 299
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    if-nez v0, :cond_0

    return-void

    .line 303
    :cond_0
    :try_start_0
    iget-object v1, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v6, p2

    invoke-interface/range {v1 .. v7}, Landroid/car/server/ICarService;->requestOneway(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 305
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public requestSync(Ljava/lang/String;Landroid/os/Bundle;)I
    .locals 9

    .line 278
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 283
    :cond_0
    :try_start_0
    iget-object v2, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v3, p1

    move-object v7, p2

    invoke-interface/range {v2 .. v8}, Landroid/car/server/ICarService;->requestSync(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 286
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method protected final unregisterCallback()Z
    .locals 1

    .line 267
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCallback:Landroid/car/server/ICarCallback;

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager;->unregisterCallback(Landroid/car/server/ICarCallback;)Z

    move-result v0

    return v0
.end method

.method public final unregisterCallback(Landroid/car/server/ICarCallback;)Z
    .locals 2

    .line 252
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 254
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1}, Landroid/car/server/ICarService;->unregisterCallback(Landroid/car/server/ICarCallback;)Z

    move-result v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const-string p1, "CarBaseManager"

    const-string v0, "unregisterCallback fail!!"

    .line 260
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception p1

    .line 256
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return v1
.end method
