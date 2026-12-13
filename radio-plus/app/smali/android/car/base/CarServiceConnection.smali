.class public abstract Landroid/car/base/CarServiceConnection;
.super Ljava/lang/Object;
.source "CarServiceConnection.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CarServiceConnection"


# instance fields
.field protected mCarService:Landroid/car/server/ICarService;

.field protected mContext:Landroid/content/Context;

.field private mDeathRecipient:Landroid/os/IBinder$DeathRecipient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/car/base/CarServiceConnection$1;

    invoke-direct {v0, p0}, Landroid/car/base/CarServiceConnection$1;-><init>(Landroid/car/base/CarServiceConnection;)V

    iput-object v0, p0, Landroid/car/base/CarServiceConnection;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 25
    iput-object p1, p0, Landroid/car/base/CarServiceConnection;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected connectToCarService()V
    .locals 6

    .line 42
    iget-object v0, p0, Landroid/car/base/CarServiceConnection;->mContext:Landroid/content/Context;

    const/4 v1, 0x5

    if-eqz v0, :cond_0

    .line 44
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.car.server"

    const/16 v3, 0x80

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 46
    sget-object v2, Landroid/car/base/CarServiceConnection;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getApplicationInfo info="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const/4 v1, -0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    const-string v3, "car"

    .line 61
    invoke-static {v3}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/car/server/ICarService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/server/ICarService;

    move-result-object v3

    iput-object v3, p0, Landroid/car/base/CarServiceConnection;->mCarService:Landroid/car/server/ICarService;

    .line 62
    sget-object v3, Landroid/car/base/CarServiceConnection;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "init CarService="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Landroid/car/base/CarServiceConnection;->mCarService:Landroid/car/server/ICarService;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", maxTryTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v3, p0, Landroid/car/base/CarServiceConnection;->mCarService:Landroid/car/server/ICarService;

    if-eqz v3, :cond_1

    .line 65
    :try_start_1
    invoke-interface {v3}, Landroid/car/server/ICarService;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v2, p0, Landroid/car/base/CarServiceConnection;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v1, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 67
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :cond_1
    if-ltz v1, :cond_2

    if-le v2, v1, :cond_2

    :goto_2
    return-void

    :cond_2
    const-wide/16 v3, 0xc8

    .line 75
    :try_start_2
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception v3

    .line 77
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1
.end method

.method public final isConnectCarService()Z
    .locals 1

    .line 92
    iget-object v0, p0, Landroid/car/base/CarServiceConnection;->mCarService:Landroid/car/server/ICarService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected abstract onCarServiceDied()V
.end method
