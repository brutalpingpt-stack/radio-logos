.class Landroid/car/ui/LongClickRepeatButton$1;
.super Ljava/lang/Object;
.source "LongClickRepeatButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/LongClickRepeatButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/LongClickRepeatButton;


# direct methods
.method constructor <init>(Landroid/car/ui/LongClickRepeatButton;)V
    .locals 0

    .line 101
    iput-object p1, p0, Landroid/car/ui/LongClickRepeatButton$1;->this$0:Landroid/car/ui/LongClickRepeatButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 104
    iget-object v0, p0, Landroid/car/ui/LongClickRepeatButton$1;->this$0:Landroid/car/ui/LongClickRepeatButton;

    invoke-virtual {v0}, Landroid/car/ui/LongClickRepeatButton;->beforePerformLongClick()V

    .line 105
    iget-object v0, p0, Landroid/car/ui/LongClickRepeatButton$1;->this$0:Landroid/car/ui/LongClickRepeatButton;

    invoke-static {v0}, Landroid/car/ui/LongClickRepeatButton;->access$000(Landroid/car/ui/LongClickRepeatButton;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Landroid/car/ui/LongClickRepeatButton$1;->this$0:Landroid/car/ui/LongClickRepeatButton;

    invoke-static {v2}, Landroid/car/ui/LongClickRepeatButton;->access$100(Landroid/car/ui/LongClickRepeatButton;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/car/ui/LongClickRepeatButton;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
