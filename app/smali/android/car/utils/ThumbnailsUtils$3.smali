.class Landroid/car/utils/ThumbnailsUtils$3;
.super Landroid/os/AsyncTask;
.source "ThumbnailsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/car/utils/ThumbnailsUtils;->AsyncLoadVideoIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/utils/ThumbnailsUtils;

.field final synthetic val$height:I

.field final synthetic val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V
    .locals 0

    .line 348
    iput-object p1, p0, Landroid/car/utils/ThumbnailsUtils$3;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iput-object p2, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iput p3, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$width:I

    iput p4, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$height:I

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7

    .line 351
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 352
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$800()Z

    move-result p1

    const-string v2, "   path = "

    const-string v3, "VideoUtils"

    if-eqz p1, :cond_0

    .line 353
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load thumbnail: start time = "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iget-object v4, v4, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    :cond_0
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iget-object p1, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    iget v4, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$width:I

    iget v5, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$height:I

    const/4 v6, 0x3

    invoke-static {p1, v4, v5, v6}, Landroid/car/utils/ThumbnailsUtils;->getVideoThumbnail(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 358
    iget-object v4, p0, Landroid/car/utils/ThumbnailsUtils$3;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object v5, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iget-object v5, v5, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-static {v4, v5, p1}, Landroid/car/utils/ThumbnailsUtils;->access$900(Landroid/car/utils/ThumbnailsUtils;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 360
    :cond_1
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$200()Ljava/util/List;

    move-result-object v4

    iget-object v5, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iget-object v5, v5, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    :goto_0
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$800()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 363
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load thumbnail: finish time = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "   use time = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "   is succeed = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iget-object v0, v0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 348
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils$3;->doInBackground([Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 373
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 375
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils$3;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object p1, p1, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x14

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 376
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$3;->val$info:Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 377
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$3;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object v0, v0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 348
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils$3;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
