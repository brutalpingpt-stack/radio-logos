.class Landroid/car/ui/ProgressBar$AccessibilityEventSender;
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
    name = "AccessibilityEventSender"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/ui/ProgressBar;


# direct methods
.method private constructor <init>(Landroid/car/ui/ProgressBar;)V
    .locals 0

    .line 1039
    iput-object p1, p0, Landroid/car/ui/ProgressBar$AccessibilityEventSender;->this$0:Landroid/car/ui/ProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/car/ui/ProgressBar;Landroid/car/ui/ProgressBar$1;)V
    .locals 0

    .line 1039
    invoke-direct {p0, p1}, Landroid/car/ui/ProgressBar$AccessibilityEventSender;-><init>(Landroid/car/ui/ProgressBar;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1041
    iget-object v0, p0, Landroid/car/ui/ProgressBar$AccessibilityEventSender;->this$0:Landroid/car/ui/ProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/car/ui/ProgressBar;->sendAccessibilityEvent(I)V

    return-void
.end method
