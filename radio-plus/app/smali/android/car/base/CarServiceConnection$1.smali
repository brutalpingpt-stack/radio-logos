.class Landroid/car/base/CarServiceConnection$1;
.super Ljava/lang/Object;
.source "CarServiceConnection.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarServiceConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/base/CarServiceConnection;


# direct methods
.method constructor <init>(Landroid/car/base/CarServiceConnection;)V
    .locals 0

    .line 29
    iput-object p1, p0, Landroid/car/base/CarServiceConnection$1;->this$0:Landroid/car/base/CarServiceConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    .line 32
    iget-object v0, p0, Landroid/car/base/CarServiceConnection$1;->this$0:Landroid/car/base/CarServiceConnection;

    invoke-virtual {v0}, Landroid/car/base/CarServiceConnection;->onCarServiceDied()V

    .line 33
    iget-object v0, p0, Landroid/car/base/CarServiceConnection$1;->this$0:Landroid/car/base/CarServiceConnection;

    const/4 v1, 0x0

    iput-object v1, v0, Landroid/car/base/CarServiceConnection;->mCarService:Landroid/car/server/ICarService;

    return-void
.end method
