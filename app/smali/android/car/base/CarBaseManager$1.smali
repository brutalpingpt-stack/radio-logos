.class Landroid/car/base/CarBaseManager$1;
.super Landroid/car/server/ICarCallback$Stub;
.source "CarBaseManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarBaseManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/base/CarBaseManager;


# direct methods
.method constructor <init>(Landroid/car/base/CarBaseManager;)V
    .locals 0

    .line 309
    iput-object p1, p0, Landroid/car/base/CarBaseManager$1;->this$0:Landroid/car/base/CarBaseManager;

    invoke-direct {p0}, Landroid/car/server/ICarCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onCarCallback(IILandroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 324
    iget-object v0, p0, Landroid/car/base/CarBaseManager$1;->this$0:Landroid/car/base/CarBaseManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/base/CarBaseManager;->onCallback(IILandroid/os/Bundle;)V

    goto :goto_0

    .line 321
    :cond_0
    iget-object v0, p0, Landroid/car/base/CarBaseManager$1;->this$0:Landroid/car/base/CarBaseManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/base/CarBaseManager;->onMainCallback(IILandroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public onCarCallbackOneway(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 348
    iget-object p2, p0, Landroid/car/base/CarBaseManager$1;->this$0:Landroid/car/base/CarBaseManager;

    invoke-virtual {p2, p1, p5}, Landroid/car/base/CarBaseManager;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

    return-void
.end method

.method public onCarCallbackSync(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 343
    iget-object p2, p0, Landroid/car/base/CarBaseManager$1;->this$0:Landroid/car/base/CarBaseManager;

    invoke-virtual {p2, p1, p5}, Landroid/car/base/CarBaseManager;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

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
