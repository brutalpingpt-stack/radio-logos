.class Landroid/car/ui/MyToast$1;
.super Landroid/os/Handler;
.source "MyToast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/MyToast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/MyToast;


# direct methods
.method constructor <init>(Landroid/car/ui/MyToast;)V
    .locals 0

    .line 180
    iput-object p1, p0, Landroid/car/ui/MyToast$1;->this$0:Landroid/car/ui/MyToast;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 183
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    iget-object p1, p0, Landroid/car/ui/MyToast$1;->this$0:Landroid/car/ui/MyToast;

    invoke-virtual {p1}, Landroid/car/ui/MyToast;->hide()V

    :goto_0
    return-void
.end method
