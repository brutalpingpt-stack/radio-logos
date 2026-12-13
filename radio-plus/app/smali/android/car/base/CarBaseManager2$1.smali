.class Landroid/car/base/CarBaseManager2$1;
.super Landroid/car/server/ICarCallback$Stub;
.source "CarBaseManager2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarBaseManager2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/base/CarBaseManager2;


# direct methods
.method constructor <init>(Landroid/car/base/CarBaseManager2;)V
    .locals 0

    .line 238
    iput-object p1, p0, Landroid/car/base/CarBaseManager2$1;->this$0:Landroid/car/base/CarBaseManager2;

    invoke-direct {p0}, Landroid/car/server/ICarCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 269
    iget-object p2, p0, Landroid/car/base/CarBaseManager2$1;->this$0:Landroid/car/base/CarBaseManager2;

    invoke-virtual {p2, p1, p5}, Landroid/car/base/CarBaseManager2;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

    return-void
.end method

.method public onCarCallbackSync(Ljava/lang/String;IILjava/lang/String;Landroid/os/Bundle;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 264
    iget-object p2, p0, Landroid/car/base/CarBaseManager2$1;->this$0:Landroid/car/base/CarBaseManager2;

    invoke-virtual {p2, p1, p5}, Landroid/car/base/CarBaseManager2;->dispatchV2Callback(Ljava/lang/String;Landroid/os/Bundle;)I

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
