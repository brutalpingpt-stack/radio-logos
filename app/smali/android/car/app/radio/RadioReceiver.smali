.class public Landroid/car/app/radio/RadioReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RadioReceiver.java"


# static fields
.field static AM_STEP:I = 0x9

.field static FM_STEP:I = 0x5

.field static final TAG:Ljava/lang/String; = "RadioReceiver"


# instance fields
.field private mRadioManager:Landroid/car/app/radio/manager/RadioManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 21
    sget-object v0, Landroid/car/app/radio/RadioReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive act="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    invoke-static {}, Landroid/car/app/radio/manager/RadioManager;->getInstance()Landroid/car/app/radio/manager/RadioManager;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    .line 23
    iget-object v0, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v0}, Landroid/car/app/radio/manager/RadioManager;->requestRadioData()Landroid/car/define/RadioDefine$RadioData;

    .line 24
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.car.action.RADIO_CMD"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "_cmd"

    .line 25
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_band"

    .line 26
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "_freq"

    .line 27
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz v0, :cond_1

    const-string p1, "next"

    .line 29
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 30
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickNextChannel()V

    goto :goto_0

    .line 32
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickPrevChannel()V

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    if-eqz p2, :cond_3

    .line 35
    :cond_2
    sget-object v0, Landroid/car/app/radio/RadioReceiver;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Recv bandValue="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", freq="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {p0, v1, p2}, Landroid/car/app/radio/RadioReceiver;->voiceCmd(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    new-instance p2, Landroid/content/Intent;

    const-class v0, Landroid/car/app/radio/RadioMain;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    .line 38
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 39
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_3
    :goto_0
    return-void
.end method

.method parseAmFreq(Ljava/lang/String;)I
    .locals 0

    .line 59
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 62
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method parseFmFreq(Ljava/lang/String;)I
    .locals 4

    .line 49
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v0, v0, v2

    double-to-int p1, v0

    return p1

    :catch_0
    move-exception p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public voiceCmd(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 69
    iget-object v0, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v0}, Landroid/car/app/radio/manager/RadioManager;->requestRadioData()Landroid/car/define/RadioDefine$RadioData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    iget v1, v0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 74
    invoke-static {v1}, Landroid/car/define/RadioDefine;->isFmBand(I)Z

    move-result v1

    .line 75
    iget v2, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    .line 76
    iget v3, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    .line 77
    iget v0, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    .line 79
    sget-object v4, Landroid/car/app/radio/RadioReceiver;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "current isFm:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_6

    const-string v4, "FM"

    .line 82
    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_1

    .line 84
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseFmFreq(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_a

    .line 86
    invoke-static {v0, p1, v2, v3, v1}, Landroid/car/app/radio/manager/RadioManager;->roundFreq(IIIIZ)I

    move-result p1

    if-eqz p1, :cond_a

    .line 88
    iget-object p2, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p2, p1}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    goto :goto_0

    .line 93
    :cond_1
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseFmFreq(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_2

    .line 95
    iget-object p2, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p2, p1}, Landroid/car/app/radio/manager/RadioManager;->setChangeFreqWhenBandTypeChanged(I)V

    .line 97
    :cond_2
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->changeToFM()V

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_5

    .line 102
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseAmFreq(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_4

    .line 104
    iget-object p2, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p2, p1}, Landroid/car/app/radio/manager/RadioManager;->setChangeFreqWhenBandTypeChanged(I)V

    .line 106
    :cond_4
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->changeToAM()V

    goto :goto_0

    .line 108
    :cond_5
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseAmFreq(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_a

    .line 110
    invoke-static {v0, p1, v2, v3, v1}, Landroid/car/app/radio/manager/RadioManager;->roundFreq(IIIIZ)I

    move-result p1

    if-eqz p1, :cond_a

    .line 112
    iget-object p2, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p2, p1}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    goto :goto_0

    :cond_6
    if-eqz p2, :cond_a

    const-string p1, "The freq is beyond the scale"

    if-eqz v1, :cond_8

    .line 119
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseFmFreq(Ljava/lang/String;)I

    move-result p2

    .line 120
    invoke-static {v0, p2, v2, v3, v1}, Landroid/car/app/radio/manager/RadioManager;->roundFreq(IIIIZ)I

    move-result p2

    if-eqz p2, :cond_7

    .line 122
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1, p2}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    goto :goto_0

    .line 124
    :cond_7
    sget-object p2, Landroid/car/app/radio/RadioReceiver;->TAG:Ljava/lang/String;

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 127
    :cond_8
    invoke-virtual {p0, p2}, Landroid/car/app/radio/RadioReceiver;->parseAmFreq(Ljava/lang/String;)I

    move-result p2

    .line 128
    invoke-static {v0, p2, v2, v3, v1}, Landroid/car/app/radio/manager/RadioManager;->roundFreq(IIIIZ)I

    move-result p2

    if-eqz p2, :cond_9

    .line 130
    iget-object p1, p0, Landroid/car/app/radio/RadioReceiver;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1, p2}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    goto :goto_0

    .line 132
    :cond_9
    sget-object p2, Landroid/car/app/radio/RadioReceiver;->TAG:Ljava/lang/String;

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_0
    return-void
.end method
