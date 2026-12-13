.class Landroid/car/ui/LongClickRepeatImageButton$1;
.super Ljava/lang/Object;
.source "LongClickRepeatImageButton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/LongClickRepeatImageButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/LongClickRepeatImageButton;


# direct methods
.method constructor <init>(Landroid/car/ui/LongClickRepeatImageButton;)V
    .locals 0

    .line 96
    iput-object p1, p0, Landroid/car/ui/LongClickRepeatImageButton$1;->this$0:Landroid/car/ui/LongClickRepeatImageButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 99
    iget-object v0, p0, Landroid/car/ui/LongClickRepeatImageButton$1;->this$0:Landroid/car/ui/LongClickRepeatImageButton;

    invoke-static {v0}, Landroid/car/ui/LongClickRepeatImageButton;->access$000(Landroid/car/ui/LongClickRepeatImageButton;)V

    .line 100
    iget-object v0, p0, Landroid/car/ui/LongClickRepeatImageButton$1;->this$0:Landroid/car/ui/LongClickRepeatImageButton;

    invoke-static {v0}, Landroid/car/ui/LongClickRepeatImageButton;->access$100(Landroid/car/ui/LongClickRepeatImageButton;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Landroid/car/ui/LongClickRepeatImageButton$1;->this$0:Landroid/car/ui/LongClickRepeatImageButton;

    invoke-static {v2}, Landroid/car/ui/LongClickRepeatImageButton;->access$200(Landroid/car/ui/LongClickRepeatImageButton;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/car/ui/LongClickRepeatImageButton;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
