.class Landroid/car/ui/ProgressBar$RefreshProgressRunnable;
.super Ljava/lang/Object;
.source "ProgressBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ui/ProgressBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshProgressRunnable"
.end annotation


# instance fields
.field private mFromUser:Z

.field private mId:I

.field private mProgress:I

.field final synthetic this$0:Landroid/car/ui/ProgressBar;


# direct methods
.method constructor <init>(Landroid/car/ui/ProgressBar;IIZ)V
    .locals 0

    .line 455
    iput-object p1, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->this$0:Landroid/car/ui/ProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 456
    iput p2, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mId:I

    .line 457
    iput p3, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mProgress:I

    .line 458
    iput-boolean p4, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mFromUser:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 462
    iget-object v0, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->this$0:Landroid/car/ui/ProgressBar;

    iget v1, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mId:I

    iget v2, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mProgress:I

    iget-boolean v3, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mFromUser:Z

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Landroid/car/ui/ProgressBar;->access$000(Landroid/car/ui/ProgressBar;IIZZ)V

    .line 464
    iget-object v0, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->this$0:Landroid/car/ui/ProgressBar;

    invoke-static {v0, p0}, Landroid/car/ui/ProgressBar;->access$102(Landroid/car/ui/ProgressBar;Landroid/car/ui/ProgressBar$RefreshProgressRunnable;)Landroid/car/ui/ProgressBar$RefreshProgressRunnable;

    return-void
.end method

.method public setup(IIZ)V
    .locals 0

    .line 468
    iput p1, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mId:I

    .line 469
    iput p2, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mProgress:I

    .line 470
    iput-boolean p3, p0, Landroid/car/ui/ProgressBar$RefreshProgressRunnable;->mFromUser:Z

    return-void
.end method
