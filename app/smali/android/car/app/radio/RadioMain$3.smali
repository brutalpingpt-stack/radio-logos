.class Landroid/car/app/radio/RadioMain$3;
.super Landroid/os/Handler;
.source "RadioMain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/RadioMain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/RadioMain;


# direct methods
.method constructor <init>(Landroid/car/app/radio/RadioMain;)V
    .locals 0

    .line 519
    iput-object p1, p0, Landroid/car/app/radio/RadioMain$3;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 522
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_0

    .line 524
    iget-object v0, p0, Landroid/car/app/radio/RadioMain$3;->this$0:Landroid/car/app/radio/RadioMain;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/define/RadioDefine$RadioData;

    check-cast p1, Landroid/car/define/RadioDefine$RadioData;

    invoke-virtual {v0, v1, v2, p1}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    :cond_0
    return-void
.end method
