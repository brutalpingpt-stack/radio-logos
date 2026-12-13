.class Landroid/car/ui/SwitchButton$1;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/ui/SwitchButton;->setCheckedDelayed(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/SwitchButton;

.field final synthetic val$checked:Z


# direct methods
.method constructor <init>(Landroid/car/ui/SwitchButton;Z)V
    .locals 0

    .line 164
    iput-object p1, p0, Landroid/car/ui/SwitchButton$1;->this$0:Landroid/car/ui/SwitchButton;

    iput-boolean p2, p0, Landroid/car/ui/SwitchButton$1;->val$checked:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 168
    iget-object v0, p0, Landroid/car/ui/SwitchButton$1;->this$0:Landroid/car/ui/SwitchButton;

    iget-boolean v1, p0, Landroid/car/ui/SwitchButton$1;->val$checked:Z

    invoke-virtual {v0, v1}, Landroid/car/ui/SwitchButton;->setChecked(Z)V

    return-void
.end method
