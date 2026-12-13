.class final Landroid/car/ui/SwitchButton$PerformClick;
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
    name = "PerformClick"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/SwitchButton;


# direct methods
.method private constructor <init>(Landroid/car/ui/SwitchButton;)V
    .locals 0

    .line 276
    iput-object p1, p0, Landroid/car/ui/SwitchButton$PerformClick;->this$0:Landroid/car/ui/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/ui/SwitchButton;Landroid/car/ui/SwitchButton$1;)V
    .locals 0

    .line 276
    invoke-direct {p0, p1}, Landroid/car/ui/SwitchButton$PerformClick;-><init>(Landroid/car/ui/SwitchButton;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 278
    iget-object v0, p0, Landroid/car/ui/SwitchButton$PerformClick;->this$0:Landroid/car/ui/SwitchButton;

    invoke-virtual {v0}, Landroid/car/ui/SwitchButton;->performClick()Z

    return-void
.end method
