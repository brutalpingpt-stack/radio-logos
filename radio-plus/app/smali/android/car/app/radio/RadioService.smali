.class public Landroid/car/app/radio/RadioService;
.super Landroid/app/Service;
.source "RadioService.java"


# static fields
.field static final TAG:Ljava/lang/String; = "RadioService"


# instance fields
.field mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private initTaFloat()V
    .locals 5

    .line 84
    iget-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    if-nez v0, :cond_3

    .line 85
    invoke-virtual {p0}, Landroid/car/app/radio/RadioService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090034

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 86
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 87
    const-class v0, Landroid/car/app/radio/ui/TaFloatDef;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 92
    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 94
    const-class v1, Landroid/car/app/radio/ui/TaFloatBase;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 95
    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 96
    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/app/radio/ui/TaFloatBase;

    iput-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 99
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 103
    :cond_1
    :goto_0
    iget-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    if-nez v0, :cond_2

    .line 104
    new-instance v0, Landroid/car/app/radio/ui/TaFloatDef;

    invoke-direct {v0, p0}, Landroid/car/app/radio/ui/TaFloatDef;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    .line 107
    :cond_2
    sget-object v0, Landroid/car/app/radio/RadioService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initTaFloat class="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method private onRadioCmd(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    .line 58
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x1218956f

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_2

    const v2, 0x5b6c25df

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "ta_state_on"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const-string v1, "ta_state_off"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    :goto_0
    if-eqz v0, :cond_5

    if-eq v0, v4, :cond_4

    goto :goto_1

    .line 63
    :cond_4
    invoke-direct {p0, v3}, Landroid/car/app/radio/RadioService;->onTaStateChanged(Z)V

    goto :goto_1

    .line 60
    :cond_5
    invoke-direct {p0, v4}, Landroid/car/app/radio/RadioService;->onTaStateChanged(Z)V

    :goto_1
    return-void
.end method

.method private onTaStateChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 71
    invoke-direct {p0}, Landroid/car/app/radio/RadioService;->initTaFloat()V

    .line 72
    iget-object p1, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    if-eqz p1, :cond_1

    .line 73
    invoke-virtual {p1}, Landroid/car/app/radio/ui/TaFloatBase;->show()V

    goto :goto_0

    .line 76
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    if-eqz p1, :cond_1

    .line 77
    invoke-virtual {p1}, Landroid/car/app/radio/ui/TaFloatBase;->hide()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 25
    sget-object v0, Landroid/car/app/radio/RadioService;->TAG:Ljava/lang/String;

    const-string v1, "onCreate..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 31
    sget-object v0, Landroid/car/app/radio/RadioService;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    iget-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Landroid/car/app/radio/RadioService;->mTaFloatUi:Landroid/car/app/radio/ui/TaFloatBase;

    .line 35
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .line 45
    sget-object v0, Landroid/car/app/radio/RadioService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStartCommand intent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", startId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    const-string v0, "radio_cmd"

    .line 47
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 49
    invoke-direct {p0, v0}, Landroid/car/app/radio/RadioService;->onRadioCmd(Ljava/lang/String;)V

    .line 52
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
