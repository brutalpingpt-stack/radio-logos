.class Landroid/car/utils/TtsUtils$1;
.super Landroid/os/Handler;
.source "TtsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/TtsUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/utils/TtsUtils;


# direct methods
.method constructor <init>(Landroid/car/utils/TtsUtils;)V
    .locals 0

    .line 85
    iput-object p1, p0, Landroid/car/utils/TtsUtils$1;->this$0:Landroid/car/utils/TtsUtils;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 88
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 89
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Landroid/car/utils/TtsUtils$1;->this$0:Landroid/car/utils/TtsUtils;

    invoke-static {p1}, Landroid/car/utils/TtsUtils;->access$100(Landroid/car/utils/TtsUtils;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Landroid/car/utils/TtsUtils$1;->this$0:Landroid/car/utils/TtsUtils;

    invoke-static {v0}, Landroid/car/utils/TtsUtils;->access$000(Landroid/car/utils/TtsUtils;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
