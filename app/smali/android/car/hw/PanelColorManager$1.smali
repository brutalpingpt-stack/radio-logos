.class Landroid/car/hw/PanelColorManager$1;
.super Ljava/lang/Object;
.source "PanelColorManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/hw/PanelColorManager;->connect()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/hw/PanelColorManager;


# direct methods
.method constructor <init>(Landroid/car/hw/PanelColorManager;)V
    .locals 0

    .line 69
    iput-object p1, p0, Landroid/car/hw/PanelColorManager$1;->this$0:Landroid/car/hw/PanelColorManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    const-string v0, "Car-PanelColorManager"

    const-string v1, "binderDied..."

    .line 72
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget-object v0, p0, Landroid/car/hw/PanelColorManager$1;->this$0:Landroid/car/hw/PanelColorManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/car/hw/PanelColorManager;->access$002(Landroid/car/hw/PanelColorManager;Landroid/os/IBinder;)Landroid/os/IBinder;

    return-void
.end method
