.class public final Landroid/car/define/BtDefine$BtData;
.super Landroid/car/define/ServiceDefine$ServerDataBase;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BtData"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

.field hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

.field hfpState:Landroid/car/define/BtDefine$BtHfpState;

.field lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

.field lastHfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

.field lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

.field lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

.field lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

.field lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

.field public pbDownloadCount:I

.field phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

.field powerState:Landroid/car/define/BtDefine$BtPowerState;

.field userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

.field voiceState:Landroid/car/define/BtDefine$BtVoiceState;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 322
    invoke-direct {p0}, Landroid/car/define/ServiceDefine$ServerDataBase;-><init>()V

    .line 323
    sget-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 324
    sget-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 325
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 326
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 327
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 328
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 329
    sget-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 330
    sget-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 331
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 332
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 333
    sget-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->None:Landroid/car/define/BtDefine$BtUserHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 334
    sget-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->None:Landroid/car/define/BtDefine$BtHfpOtState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 335
    sget-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->None:Landroid/car/define/BtDefine$BtHfpOtState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    return-void
.end method


# virtual methods
.method public changeA2dpState(Landroid/car/define/BtDefine$BtA2dpState;)Z
    .locals 1

    .line 443
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    if-eq p1, v0, :cond_0

    .line 444
    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 445
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public changeHfpOtState(Landroid/car/define/BtDefine$BtHfpOtState;)Z
    .locals 1

    const/4 v0, 0x0

    .line 418
    invoke-virtual {p0, p1, v0}, Landroid/car/define/BtDefine$BtData;->changeHfpOtState(Landroid/car/define/BtDefine$BtHfpOtState;Z)Z

    move-result p1

    return p1
.end method

.method public changeHfpOtState(Landroid/car/define/BtDefine$BtHfpOtState;Z)Z
    .locals 1

    .line 428
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 429
    :cond_1
    :goto_0
    iget-object p2, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    iput-object p2, p0, Landroid/car/define/BtDefine$BtData;->lastHfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 430
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 p1, 0x1

    return p1
.end method

.method public changeHfpState(Landroid/car/define/BtDefine$BtHfpState;)Z
    .locals 1

    .line 409
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p1, v0, :cond_0

    .line 410
    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 411
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public changePhonebookState(Landroid/car/define/BtDefine$BtPhonebookState;)Z
    .locals 1

    .line 458
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    if-eq p1, v0, :cond_0

    .line 459
    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 460
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public changePowerState(Landroid/car/define/BtDefine$BtPowerState;)Z
    .locals 1

    .line 394
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    if-eq p1, v0, :cond_0

    .line 395
    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 396
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public changeVoiceState(Landroid/car/define/BtDefine$BtVoiceState;)Z
    .locals 1

    .line 473
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    if-eq p1, v0, :cond_0

    .line 474
    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 475
    iput-object p1, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getA2dpState()Landroid/car/define/BtDefine$BtA2dpState;
    .locals 1

    .line 508
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    return-object v0
.end method

.method public getHfpOtState()Landroid/car/define/BtDefine$BtHfpOtState;
    .locals 1

    .line 499
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    return-object v0
.end method

.method public getHfpState()Landroid/car/define/BtDefine$BtHfpState;
    .locals 1

    .line 490
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    return-object v0
.end method

.method public getLastA2dpState()Landroid/car/define/BtDefine$BtA2dpState;
    .locals 1

    .line 512
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    return-object v0
.end method

.method public getLastHfpOtState()Landroid/car/define/BtDefine$BtHfpOtState;
    .locals 1

    .line 504
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    return-object v0
.end method

.method public getLastHfpState()Landroid/car/define/BtDefine$BtHfpState;
    .locals 1

    .line 494
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    return-object v0
.end method

.method public getLastPhonebookState()Landroid/car/define/BtDefine$BtPhonebookState;
    .locals 1

    .line 528
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    return-object v0
.end method

.method public getLastPowerState()Landroid/car/define/BtDefine$BtPowerState;
    .locals 1

    .line 486
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    return-object v0
.end method

.method public getLastVoiceState()Landroid/car/define/BtDefine$BtVoiceState;
    .locals 1

    .line 520
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    return-object v0
.end method

.method public getPhonebookState()Landroid/car/define/BtDefine$BtPhonebookState;
    .locals 1

    .line 524
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    return-object v0
.end method

.method public getPowerState()Landroid/car/define/BtDefine$BtPowerState;
    .locals 1

    .line 482
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    return-object v0
.end method

.method public getUserHfpState()Landroid/car/define/BtDefine$BtUserHfpState;
    .locals 1

    .line 532
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    return-object v0
.end method

.method public getVoiceState()Landroid/car/define/BtDefine$BtVoiceState;
    .locals 1

    .line 516
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 340
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtPowerState;->fromInt(I)Landroid/car/define/BtDefine$BtPowerState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 341
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtPowerState;->fromInt(I)Landroid/car/define/BtDefine$BtPowerState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 342
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtHfpState;->fromInt(I)Landroid/car/define/BtDefine$BtHfpState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 343
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtHfpState;->fromInt(I)Landroid/car/define/BtDefine$BtHfpState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 344
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtA2dpState;->fromInt(I)Landroid/car/define/BtDefine$BtA2dpState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 345
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtA2dpState;->fromInt(I)Landroid/car/define/BtDefine$BtA2dpState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 346
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtVoiceState;->fromInt(I)Landroid/car/define/BtDefine$BtVoiceState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 347
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtVoiceState;->fromInt(I)Landroid/car/define/BtDefine$BtVoiceState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 348
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtPhonebookState;->fromInt(I)Landroid/car/define/BtDefine$BtPhonebookState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 349
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtPhonebookState;->fromInt(I)Landroid/car/define/BtDefine$BtPhonebookState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 350
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/car/define/BtDefine$BtUserHfpState;->fromInt(I)Landroid/car/define/BtDefine$BtUserHfpState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 352
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/car/define/BtDefine$BtData;->pbDownloadCount:I

    return-void
.end method

.method public reset()V
    .locals 1

    .line 372
    sget-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 373
    sget-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    .line 374
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 375
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    .line 376
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 377
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    .line 378
    sget-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 379
    sget-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    .line 380
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 381
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 382
    sget-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->None:Landroid/car/define/BtDefine$BtUserHfpState;

    iput-object v0, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v0, 0x0

    .line 384
    iput v0, p0, Landroid/car/define/BtDefine$BtData;->pbDownloadCount:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BtData{powerState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastPowerState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", hfpState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastHfpState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", a2dpState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastA2dpState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", voiceState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastVoiceState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", phonebookState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastPhonebookState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", userHfpState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", hfpOtState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->hfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lastHfpOtState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/BtDefine$BtData;->lastHfpOtState:Landroid/car/define/BtDefine$BtHfpOtState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", pbDownloadCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/BtDefine$BtData;->pbDownloadCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 356
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->powerState:Landroid/car/define/BtDefine$BtPowerState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtPowerState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 357
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPowerState:Landroid/car/define/BtDefine$BtPowerState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtPowerState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 358
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->hfpState:Landroid/car/define/BtDefine$BtHfpState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtHfpState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 359
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastHfpState:Landroid/car/define/BtDefine$BtHfpState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtHfpState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 360
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->a2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtA2dpState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 361
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastA2dpState:Landroid/car/define/BtDefine$BtA2dpState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtA2dpState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 362
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->voiceState:Landroid/car/define/BtDefine$BtVoiceState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtVoiceState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 363
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastVoiceState:Landroid/car/define/BtDefine$BtVoiceState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtVoiceState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 364
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->phonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtPhonebookState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 365
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->lastPhonebookState:Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtPhonebookState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 366
    iget-object v0, p0, Landroid/car/define/BtDefine$BtData;->userHfpState:Landroid/car/define/BtDefine$BtUserHfpState;

    invoke-virtual {v0}, Landroid/car/define/BtDefine$BtUserHfpState;->ordinal()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 368
    iget v0, p0, Landroid/car/define/BtDefine$BtData;->pbDownloadCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
