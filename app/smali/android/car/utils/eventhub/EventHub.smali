.class public Landroid/car/utils/eventhub/EventHub;
.super Ljava/lang/Object;
.source "EventHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/eventhub/EventHub$EventListener;,
        Landroid/car/utils/eventhub/EventHub$Event;,
        Landroid/car/utils/eventhub/EventHub$MyHandler;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Enum;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EventHub"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mListenerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/utils/eventhub/EventHub$EventListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 1

    const-string v0, "CarEventHub"

    .line 29
    invoke-direct {p0, v0}, Landroid/car/utils/eventhub/EventHub;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mHandlerThread:Landroid/os/HandlerThread;

    .line 34
    iget-object p1, p0, Landroid/car/utils/eventhub/EventHub;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 35
    new-instance p1, Landroid/car/utils/eventhub/EventHub$MyHandler;

    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/car/utils/eventhub/EventHub$MyHandler;-><init>(Landroid/car/utils/eventhub/EventHub;Landroid/os/Looper;)V

    iput-object p1, p0, Landroid/car/utils/eventhub/EventHub;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Landroid/car/utils/eventhub/EventHub;Landroid/car/utils/eventhub/EventHub$Event;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/car/utils/eventhub/EventHub;->notifyListener(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method private notifyListener(Landroid/car/utils/eventhub/EventHub$Event;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 71
    :cond_0
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 72
    :try_start_0
    iget-object v1, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/utils/eventhub/EventHub$EventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    :try_start_1
    invoke-interface {v2, p1}, Landroid/car/utils/eventhub/EventHub$EventListener;->onEvent(Landroid/car/utils/eventhub/EventHub$Event;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 76
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 79
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public registerEventListener(Landroid/car/utils/eventhub/EventHub$EventListener;)V
    .locals 2

    .line 53
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 54
    :try_start_0
    iget-object v1, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 55
    iget-object v1, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeEvent(Ljava/lang/Enum;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 112
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public sendEvent(Landroid/car/utils/eventhub/EventHub$Event;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 83
    iget-object v0, p1, Landroid/car/utils/eventhub/EventHub$Event;->what:Ljava/lang/Enum;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mHandler:Landroid/os/Handler;

    iget-object v1, p1, Landroid/car/utils/eventhub/EventHub$Event;->what:Ljava/lang/Enum;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    :cond_0
    const-string p1, "EventHub"

    const-string v0, "sendEvent fail! event=null or event.what=null"

    .line 86
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public sendEvent(Ljava/lang/Enum;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 99
    new-instance v0, Landroid/car/utils/eventhub/EventHub$Event;

    invoke-direct {v0, p1}, Landroid/car/utils/eventhub/EventHub$Event;-><init>(Ljava/lang/Enum;)V

    invoke-virtual {p0, v0}, Landroid/car/utils/eventhub/EventHub;->sendEvent(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method public sendEvent(Ljava/lang/Enum;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)V"
        }
    .end annotation

    .line 95
    new-instance v0, Landroid/car/utils/eventhub/EventHub$Event;

    invoke-direct {v0, p1, p2, p3}, Landroid/car/utils/eventhub/EventHub$Event;-><init>(Ljava/lang/Enum;II)V

    invoke-virtual {p0, v0}, Landroid/car/utils/eventhub/EventHub;->sendEvent(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method public sendEvent(Ljava/lang/Enum;IILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 91
    new-instance v0, Landroid/car/utils/eventhub/EventHub$Event;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/car/utils/eventhub/EventHub$Event;-><init>(Ljava/lang/Enum;IILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/car/utils/eventhub/EventHub;->sendEvent(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method public sendEvent(Ljava/lang/Enum;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 103
    new-instance v0, Landroid/car/utils/eventhub/EventHub$Event;

    invoke-direct {v0, p1, p2}, Landroid/car/utils/eventhub/EventHub$Event;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/car/utils/eventhub/EventHub;->sendEvent(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method public sendEventSync(Landroid/car/utils/eventhub/EventHub$Event;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Landroid/car/utils/eventhub/EventHub;->notifyListener(Landroid/car/utils/eventhub/EventHub$Event;)V

    return-void
.end method

.method public unregisterEventListener(Landroid/car/utils/eventhub/EventHub$EventListener;)V
    .locals 2

    .line 61
    iget-object v0, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 62
    :try_start_0
    iget-object v1, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 63
    iget-object v1, p0, Landroid/car/utils/eventhub/EventHub;->mListenerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 65
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
