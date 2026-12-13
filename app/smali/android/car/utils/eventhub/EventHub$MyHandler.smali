.class Landroid/car/utils/eventhub/EventHub$MyHandler;
.super Landroid/os/Handler;
.source "EventHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/eventhub/EventHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/utils/eventhub/EventHub;


# direct methods
.method public constructor <init>(Landroid/car/utils/eventhub/EventHub;Landroid/os/Looper;)V
    .locals 0

    .line 39
    iput-object p1, p0, Landroid/car/utils/eventhub/EventHub$MyHandler;->this$0:Landroid/car/utils/eventhub/EventHub;

    .line 40
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 45
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 46
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/eventhub/EventHub$Event;

    .line 47
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub$MyHandler;->this$0:Landroid/car/utils/eventhub/EventHub;

    invoke-static {v0, p1}, Landroid/car/utils/eventhub/EventHub;->access$000(Landroid/car/utils/eventhub/EventHub;Landroid/car/utils/eventhub/EventHub$Event;)V

    :cond_0
    return-void
.end method
