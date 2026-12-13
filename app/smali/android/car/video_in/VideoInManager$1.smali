.class Landroid/car/video_in/VideoInManager$1;
.super Ljava/lang/Object;
.source "VideoInManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/video_in/VideoInManager;->connect()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/video_in/VideoInManager;


# direct methods
.method constructor <init>(Landroid/car/video_in/VideoInManager;)V
    .locals 0

    .line 101
    iput-object p1, p0, Landroid/car/video_in/VideoInManager$1;->this$0:Landroid/car/video_in/VideoInManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    .line 104
    iget-object v0, p0, Landroid/car/video_in/VideoInManager$1;->this$0:Landroid/car/video_in/VideoInManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/car/video_in/VideoInManager;->access$002(Landroid/car/video_in/VideoInManager;Landroid/car/server/video_in/IVideoInService;)Landroid/car/server/video_in/IVideoInService;

    return-void
.end method
