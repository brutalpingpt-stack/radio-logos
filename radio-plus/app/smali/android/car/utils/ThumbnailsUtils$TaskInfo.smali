.class public Landroid/car/utils/ThumbnailsUtils$TaskInfo;
.super Ljava/lang/Object;
.source "ThumbnailsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/ThumbnailsUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TaskInfo"
.end annotation


# instance fields
.field public path:Ljava/lang/String;

.field final synthetic this$0:Landroid/car/utils/ThumbnailsUtils;

.field public type:I

.field public view:Landroid/view/View;

.field public where:I


# direct methods
.method constructor <init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V
    .locals 0

    .line 585
    iput-object p1, p0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 586
    iput-object p2, p0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->view:Landroid/view/View;

    .line 587
    iput p3, p0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->where:I

    .line 588
    iput-object p4, p0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    .line 589
    iput p5, p0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->type:I

    return-void
.end method
