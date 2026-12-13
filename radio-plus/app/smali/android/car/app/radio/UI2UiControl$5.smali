.class Landroid/car/app/radio/UI2UiControl$5;
.super Landroid/os/Handler;
.source "UI2UiControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/UI2UiControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/UI2UiControl;


# direct methods
.method constructor <init>(Landroid/car/app/radio/UI2UiControl;)V
    .locals 0

    .line 164
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$5;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 167
    iget p1, p1, Landroid/os/Message;->what:I

    return-void
.end method
