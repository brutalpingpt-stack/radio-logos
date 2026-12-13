.class Landroid/car/utils/BlockChecker$CheckerHandler;
.super Landroid/os/Handler;
.source "BlockChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/BlockChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckerHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/utils/BlockChecker;


# direct methods
.method public constructor <init>(Landroid/car/utils/BlockChecker;Landroid/os/Looper;)V
    .locals 0

    .line 181
    iput-object p1, p0, Landroid/car/utils/BlockChecker$CheckerHandler;->this$0:Landroid/car/utils/BlockChecker;

    .line 182
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 187
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 191
    :try_start_0
    iget-object v0, p0, Landroid/car/utils/BlockChecker$CheckerHandler;->this$0:Landroid/car/utils/BlockChecker;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/BlockChecker$CheckItem;

    invoke-static {v0, p1}, Landroid/car/utils/BlockChecker;->access$000(Landroid/car/utils/BlockChecker;Landroid/car/utils/BlockChecker$CheckItem;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 193
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
