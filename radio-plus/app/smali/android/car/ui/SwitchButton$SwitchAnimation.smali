.class final Landroid/car/ui/SwitchButton$SwitchAnimation;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SwitchAnimation"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/SwitchButton;


# direct methods
.method private constructor <init>(Landroid/car/ui/SwitchButton;)V
    .locals 0

    .line 356
    iput-object p1, p0, Landroid/car/ui/SwitchButton$SwitchAnimation;->this$0:Landroid/car/ui/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/ui/SwitchButton;Landroid/car/ui/SwitchButton$1;)V
    .locals 0

    .line 356
    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton$SwitchAnimation;-><init>(Landroid/car/ui/SwitchButton;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 360
    iget-object v0, p0, Landroid/car/ui/SwitchButton$SwitchAnimation;->this$0:Landroid/car/ui/SwitchButton;

    invoke-static {v0}, Landroid/car/ui/SwitchButton;->access$200(Landroid/car/ui/SwitchButton;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 363
    :cond_0
    iget-object v0, p0, Landroid/car/ui/SwitchButton$SwitchAnimation;->this$0:Landroid/car/ui/SwitchButton;

    invoke-static {v0}, Landroid/car/ui/SwitchButton;->access$300(Landroid/car/ui/SwitchButton;)V

    .line 364
    invoke-static {p0}, Landroid/car/ui/FrameAnimationController;->requestAnimationFrame(Ljava/lang/Runnable;)V

    return-void
.end method
