.class public abstract Landroid/car/base/CarBaseManager2;
.super Landroid/car/base/CarServiceConnection;
.source "CarBaseManager2.java"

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

    .line 62
    invoke-direct {p0, p1}, Landroid/car/base/CarServiceConnection;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 59
    iput v0, p0, Landroid/car/base/CarBaseManager2;->mCarServiceVersion:I

    .line 238
    new-instance v0, Landroid/car/base/CarBaseManager2$1;

    invoke-direct {v0, p0}, Landroid/car/base/CarBaseManager2$1;-><init>(Landroid/car/base/CarBaseManager2;)V

    iput-object v0, p0, Landroid/car/base/CarBaseManager2;->mCallback:Landroid/car/server/ICarCallback;

    .line 63
    iput-object p1, p0, Landroid/car/base/CarBaseManager2;->mContext:Landroid/content/Context;

    .line 64
    new-instance p1, Landroid/car/base/CarDataManager;

    invoke-direct {p1, p0}, Landroid/car/base/CarDataManager;-><init>(Landroid/car/base/ICarManagerInterface;)V

    iput-object p1, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    .line 65
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager2;->connectToCarService()V

    .line 66
    invoke-direct {p0}, Landroid/car/base/CarBaseManager2;->getCarServiceVersion()V

    return-void
.end method

.method private getCarServiceVersion()V
    .locals 3

    const-string v0, "request.main.get_version"

    const/4 v1, 0x0

    .line 85
    invoke-virtual {p0, v0, v1}, Landroid/car/base/CarBaseManager2;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result v0

    .line 86
    iput v0, p0, Landroid/car/base/CarBaseManager2;->mCarServiceVersion:I

    .line 87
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


# virtual methods
.method public final beep()V
    .locals 1

    const/16 v0, 0x32

    .line 389
    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager2;->requestMcuKey(I)V

    return-void
.end method

.method public final clientRequest(Ljava/lang/String;ILandroid/os/Bundle;)I
    .locals 1

    const/4 v0, 0x0

    .line 416
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/car/base/CarBaseManager2;->clientRequest(Ljava/lang/String;ILandroid/os/Bundle;I)I

    move-result p1

    return p1
.end method

.method public final clientRequest(Ljava/lang/String;ILandroid/os/Bundle;I)I
    .locals 2

    .line 428
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "key"

    .line 429
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "arg_int"

    .line 430
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "arg_flag"

    .line 431
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "bundle"

    .line 432
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string p1, "request.main.client_request"

    .line 433
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager2;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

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

    .line 286
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "callback.main.on_system_state_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v2, "callback.main.on_source_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v2, "callback.main.on_exit_app"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x7

    goto :goto_0

    :sswitch_3
    const-string v2, "callback.main.on_enter_app"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x6

    goto :goto_0

    :sswitch_4
    const-string v2, "callback.main.on_mcu_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :sswitch_5
    const-string v2, "callback.dm.data_changed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :sswitch_6
    const-string v2, "callback.main.on_mcu_key"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :sswitch_7
    const-string v2, "callback.main.on_client_request"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :sswitch_8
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

    goto/16 :goto_1

    .line 320
    :pswitch_0
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager2;->onClientRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    .line 316
    :pswitch_1
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager2;->onEnterApp(I)V

    goto :goto_1

    .line 312
    :pswitch_2
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager2;->onEnterApp(I)V

    goto :goto_1

    .line 308
    :pswitch_3
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/car/base/CarBaseManager2;->onSystemStateChange(II)V

    goto :goto_1

    .line 304
    :pswitch_4
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager2;->onMcuRequest(Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_1

    :pswitch_5
    const-string v0, "app_to"

    .line 300
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "app_from"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "reason"

    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/car/base/CarBaseManager2;->onSourceChange(IILjava/lang/String;)V

    goto :goto_1

    .line 296
    :pswitch_6
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/base/CarBaseManager2;->onMcuKey(I)V

    return v0

    .line 292
    :pswitch_7
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager2;->onCarKey(II)V

    return v0

    .line 288
    :pswitch_8
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "value"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager2;->onDataChange(Ljava/lang/String;Ljava/lang/Object;)V

    return v0

    .line 324
    :goto_1
    invoke-virtual {p0, p1, p2}, Landroid/car/base/CarBaseManager2;->onCallback2(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x77130740 -> :sswitch_8
        -0x650470b1 -> :sswitch_7
        -0x6280bef5 -> :sswitch_6
        -0x5bf8f745 -> :sswitch_5
        -0x335ca0c5 -> :sswitch_4
        -0x1b0ce97a -> :sswitch_3
        0x16ea97b4 -> :sswitch_2
        0x2be423c4 -> :sswitch_1
        0x46a3392a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final getCurrentSource()I
    .locals 3

    .line 343
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.cur_source"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public final getDataManager()Landroid/car/base/CarDataManager;
    .locals 1

    .line 75
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    return-object v0
.end method

.method public getMcuType()I
    .locals 3

    const/4 v0, 0x0

    .line 400
    :try_start_0
    invoke-virtual {p0}, Landroid/car/base/CarBaseManager2;->getDataManager()Landroid/car/base/CarDataManager;

    move-result-object v1

    const-string v2, "mcu.type"

    invoke-virtual {v1, v2, v0}, Landroid/car/base/CarDataManager;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 402
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method

.method public getVersion()I
    .locals 1

    .line 80
    iget v0, p0, Landroid/car/base/CarBaseManager2;->mCarServiceVersion:I

    return v0
.end method

.method public isInBackCar()Z
    .locals 3

    .line 457
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_backcar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isInBackView()Z
    .locals 3

    .line 461
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_back_view"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isInFrontView()Z
    .locals 3

    .line 465
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mDataManager:Landroid/car/base/CarDataManager;

    const-string v1, "state.app.in_front_view"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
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

    .line 95
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 102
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

.method public final registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z
    .locals 2

    .line 138
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 140
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1, p2}, Landroid/car/server/ICarService;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const-string p1, "CarBaseManager"

    const-string p2, "registerCallback fail!!"

    .line 146
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception p1

    .line 142
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return v1
.end method

.method protected final registerCallback(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 1

    .line 157
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCallback:Landroid/car/server/ICarCallback;

    invoke-virtual {p0, p1, p2, v0}, Landroid/car/base/CarBaseManager2;->registerCallback(Ljava/lang/String;[Ljava/lang/String;Landroid/car/server/ICarCallback;)Z

    move-result p1

    return p1
.end method

.method public final registerCallback(Ljava/lang/String;[Ljava/lang/String;Landroid/car/server/ICarCallback;)Z
    .locals 3

    .line 166
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 167
    iget-object v1, p0, Landroid/car/base/CarBaseManager2;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "name"

    .line 168
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "key_filter"

    .line 169
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    const-string p1, "version"

    const/4 p2, 0x2

    .line 170
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 171
    invoke-virtual {p0, v0, p3}, Landroid/car/base/CarBaseManager2;->registerCallback(Landroid/os/Bundle;Landroid/car/server/ICarCallback;)Z

    move-result p1

    return p1
.end method

.method public final request(IILandroid/os/Bundle;)I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 116
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 121
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1, p2, p3}, Landroid/car/server/ICarService;->request(IILandroid/os/Bundle;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method public final requestCarKey(II)I
    .locals 1

    const/4 v0, 0x0

    .line 437
    invoke-virtual {p0, p1, p2, v0, v0}, Landroid/car/base/CarBaseManager2;->requestCarKey(IIII)I

    move-result p1

    return p1
.end method

.method public final requestCarKey(IIII)I
    .locals 2

    .line 448
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "arg_int"

    .line 449
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "arg_int1"

    .line 450
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "repeat_count"

    .line 451
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "flags"

    .line 452
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "request.main.send_car_key"

    .line 453
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager2;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestEnterApp(ILjava/lang/String;)I
    .locals 2

    .line 354
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    .line 355
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "reason"

    .line 356
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "request.app.enter_app"

    .line 357
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager2;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestExitApp(ILjava/lang/String;)I
    .locals 2

    .line 368
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    .line 369
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "reason"

    .line 370
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "request.app.exit_app"

    .line 371
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager2;->requestSync(Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method

.method public final requestMcuKey(I)V
    .locals 2

    .line 380
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "arg_int"

    .line 381
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "request.main.send_mcu_key"

    .line 382
    invoke-virtual {p0, p1, v0}, Landroid/car/base/CarBaseManager2;->requestOneway(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public requestOneway(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 8

    .line 228
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    if-nez v0, :cond_0

    return-void

    .line 232
    :cond_0
    :try_start_0
    iget-object v1, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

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

    .line 234
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public requestSync(Ljava/lang/String;Landroid/os/Bundle;)I
    .locals 9

    .line 207
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 212
    :cond_0
    :try_start_0
    iget-object v2, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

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

    .line 215
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method protected final unregisterCallback()Z
    .locals 1

    .line 196
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCallback:Landroid/car/server/ICarCallback;

    invoke-virtual {p0, v0}, Landroid/car/base/CarBaseManager2;->unregisterCallback(Landroid/car/server/ICarCallback;)Z

    move-result v0

    return v0
.end method

.method public final unregisterCallback(Landroid/car/server/ICarCallback;)Z
    .locals 2

    .line 181
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 183
    :try_start_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager2;->mCarService:Landroid/car/server/ICarService;

    invoke-interface {v0, p1}, Landroid/car/server/ICarService;->unregisterCallback(Landroid/car/server/ICarCallback;)Z

    move-result v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    const-string p1, "CarBaseManager"

    const-string v0, "unregisterCallback fail!!"

    .line 189
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception p1

    .line 185
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return v1
.end method
