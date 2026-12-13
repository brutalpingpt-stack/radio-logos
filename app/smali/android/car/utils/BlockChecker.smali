.class public Landroid/car/utils/BlockChecker;
.super Ljava/lang/Object;
.source "BlockChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/BlockChecker$CheckerHandler;,
        Landroid/car/utils/BlockChecker$CheckItem;,
        Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;
    }
.end annotation


# static fields
.field private static final MSG_CHECK_TIMEOUT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "BlockChecker"

.field public static final TYPE_CANCEL:I = 0x4

.field public static final TYPE_END:I = 0x2

.field public static final TYPE_EXCEPTION:I = 0x3

.field public static final TYPE_NONE:I = 0x0

.field public static final TYPE_START:I = 0x1


# instance fields
.field private mCheckTimeoutListener:Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;

.field private mDebug:Z

.field private mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mLogLongTimeout:I

.field private final mStateMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/car/utils/BlockChecker$CheckItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "BlockChecker"

    .line 83
    invoke-direct {p0, v0}, Landroid/car/utils/BlockChecker;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/utils/BlockChecker;->mStateMap:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Landroid/car/utils/BlockChecker;->mDebug:Z

    const/16 v0, 0x12c

    .line 42
    iput v0, p0, Landroid/car/utils/BlockChecker;->mLogLongTimeout:I

    .line 87
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/car/utils/BlockChecker;->mHandlerThread:Landroid/os/HandlerThread;

    .line 88
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 89
    new-instance v0, Landroid/car/utils/BlockChecker$CheckerHandler;

    iget-object v1, p0, Landroid/car/utils/BlockChecker;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/car/utils/BlockChecker$CheckerHandler;-><init>(Landroid/car/utils/BlockChecker;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Construction... name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BlockChecker"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic access$000(Landroid/car/utils/BlockChecker;Landroid/car/utils/BlockChecker$CheckItem;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/car/utils/BlockChecker;->onCheckTimeout(Landroid/car/utils/BlockChecker$CheckItem;)V

    return-void
.end method

.method private findItem(Ljava/lang/String;)Landroid/car/utils/BlockChecker$CheckItem;
    .locals 2

    .line 209
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mStateMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 210
    :try_start_0
    iget-object v1, p0, Landroid/car/utils/BlockChecker;->mStateMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/utils/BlockChecker$CheckItem;

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 211
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private onCheckTimeout(Landroid/car/utils/BlockChecker$CheckItem;)V
    .locals 2

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "check timeout! item="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BlockChecker"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mCheckTimeoutListener:Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 204
    iget-object v1, p1, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    iget p1, p1, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    invoke-interface {v0, v1, p1}, Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;->onTimeout(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private putItem(Landroid/car/utils/BlockChecker$CheckItem;)V
    .locals 3

    .line 215
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mStateMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 216
    :try_start_0
    iget-object v1, p0, Landroid/car/utils/BlockChecker;->mStateMap:Ljava/util/HashMap;

    iget-object v2, p1, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public check(IILjava/lang/String;)V
    .locals 6

    const/4 v0, 0x1

    if-lt p1, v0, :cond_8

    const/4 v1, 0x4

    if-gt p1, v1, :cond_8

    if-eqz p3, :cond_7

    .line 128
    invoke-direct {p0, p3}, Landroid/car/utils/BlockChecker;->findItem(Ljava/lang/String;)Landroid/car/utils/BlockChecker$CheckItem;

    move-result-object v1

    const-string v2, "BlockChecker"

    if-nez v1, :cond_0

    if-eq p1, v0, :cond_0

    .line 132
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "call other check in no start type! key="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", type="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-nez v1, :cond_1

    .line 137
    new-instance v1, Landroid/car/utils/BlockChecker$CheckItem;

    invoke-direct {v1, p0, p3}, Landroid/car/utils/BlockChecker$CheckItem;-><init>(Landroid/car/utils/BlockChecker;Ljava/lang/String;)V

    .line 138
    invoke-direct {p0, v1}, Landroid/car/utils/BlockChecker;->putItem(Landroid/car/utils/BlockChecker$CheckItem;)V

    .line 141
    :cond_1
    iput p1, v1, Landroid/car/utils/BlockChecker$CheckItem;->type:I

    if-lez p2, :cond_2

    .line 143
    iput p2, v1, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    .line 146
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 147
    iget p3, v1, Landroid/car/utils/BlockChecker$CheckItem;->type:I

    const-string v3, "check "

    const/16 v4, 0xa

    if-ne p3, v0, :cond_3

    .line 148
    iput-wide p1, v1, Landroid/car/utils/BlockChecker$CheckItem;->startTime:J

    .line 149
    iget-object p1, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    invoke-virtual {p1, v4, v1}, Landroid/car/utils/BlockChecker$CheckerHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 150
    iget-object p2, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    iget p3, v1, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    int-to-long v4, p3

    invoke-virtual {p2, p1, v4, v5}, Landroid/car/utils/BlockChecker$CheckerHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 151
    iget-boolean p1, p0, Landroid/car/utils/BlockChecker;->mDebug:Z

    if-eqz p1, :cond_6

    .line 152
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v1, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "++++, timeout="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, v1, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 155
    :cond_3
    iget-object p3, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    invoke-virtual {p3, v4, v1}, Landroid/car/utils/BlockChecker$CheckerHandler;->removeMessages(ILjava/lang/Object;)V

    .line 156
    iget-wide v4, v1, Landroid/car/utils/BlockChecker$CheckItem;->startTime:J

    sub-long/2addr p1, v4

    .line 157
    iget-boolean p3, p0, Landroid/car/utils/BlockChecker;->mDebug:Z

    if-nez p3, :cond_4

    iget p3, p0, Landroid/car/utils/BlockChecker;->mLogLongTimeout:I

    int-to-long v4, p3

    cmp-long p3, p1, v4

    if-lez p3, :cond_5

    .line 158
    :cond_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "----, type="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v1, Landroid/car/utils/BlockChecker$CheckItem;->type:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", offset="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    :cond_5
    invoke-virtual {v1}, Landroid/car/utils/BlockChecker$CheckItem;->reset()V

    :cond_6
    :goto_0
    return-void

    .line 125
    :cond_7
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "key must not null!"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 122
    :cond_8
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "type error! type="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public checkCancel(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 177
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/utils/BlockChecker;->check(IILjava/lang/String;)V

    return-void
.end method

.method public checkEnd(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 169
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/utils/BlockChecker;->check(IILjava/lang/String;)V

    return-void
.end method

.method public checkException(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 173
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/utils/BlockChecker;->check(IILjava/lang/String;)V

    return-void
.end method

.method public checkStart(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 165
    invoke-virtual {p0, v0, p1, p2}, Landroid/car/utils/BlockChecker;->check(IILjava/lang/String;)V

    return-void
.end method

.method public destroy()V
    .locals 2

    .line 95
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/car/utils/BlockChecker$CheckerHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 96
    iget-object v0, p0, Landroid/car/utils/BlockChecker;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 97
    iput-object v1, p0, Landroid/car/utils/BlockChecker;->mHandlerThread:Landroid/os/HandlerThread;

    .line 98
    iput-object v1, p0, Landroid/car/utils/BlockChecker;->mHandler:Landroid/car/utils/BlockChecker$CheckerHandler;

    return-void
.end method

.method public setCheckTimeoutListener(Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;)V
    .locals 0

    .line 110
    iput-object p1, p0, Landroid/car/utils/BlockChecker;->mCheckTimeoutListener:Landroid/car/utils/BlockChecker$OnCheckTimeoutListener;

    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    .line 102
    iput-boolean p1, p0, Landroid/car/utils/BlockChecker;->mDebug:Z

    return-void
.end method

.method public setLogLongTimeout(I)V
    .locals 0

    .line 106
    iput p1, p0, Landroid/car/utils/BlockChecker;->mLogLongTimeout:I

    return-void
.end method
