.class Landroid/car/utils/ThumbnailsUtils$1;
.super Landroid/os/Handler;
.source "ThumbnailsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/ThumbnailsUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/utils/ThumbnailsUtils;


# direct methods
.method constructor <init>(Landroid/car/utils/ThumbnailsUtils;)V
    .locals 0

    .line 86
    iput-object p1, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 89
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 90
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    const/16 v2, 0xb

    const/16 v3, 0xa

    if-eq v0, v1, :cond_7

    if-eq v0, v3, :cond_6

    if-eq v0, v2, :cond_5

    const/16 v2, 0x14

    if-eq v0, v2, :cond_0

    goto/16 :goto_1

    .line 130
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    .line 131
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 133
    iget-object v2, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-static {v2}, Landroid/car/utils/ThumbnailsUtils;->access$700(Landroid/car/utils/ThumbnailsUtils;)Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;

    move-result-object v2

    if-nez v2, :cond_3

    .line 134
    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->view:Landroid/view/View;

    if-eqz v2, :cond_4

    .line 136
    iget v3, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->where:I

    if-nez v3, :cond_1

    .line 137
    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 138
    :cond_1
    iget v3, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->where:I

    if-ne v3, v1, :cond_2

    .line 139
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 141
    :cond_2
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 145
    :cond_3
    iget-object v2, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-static {v2}, Landroid/car/utils/ThumbnailsUtils;->access$700(Landroid/car/utils/ThumbnailsUtils;)Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;

    move-result-object v2

    invoke-interface {v2, v0, p1}, Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;->onSetThumbnail(Landroid/graphics/Bitmap;Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V

    .line 149
    :cond_4
    :goto_0
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$100()Ljava/util/List;

    move-result-object v0

    iget-object p1, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 150
    invoke-virtual {p0, v1}, Landroid/car/utils/ThumbnailsUtils$1;->sendEmptyMessage(I)Z

    goto/16 :goto_1

    .line 125
    :cond_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    .line 126
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-static {v0, p1}, Landroid/car/utils/ThumbnailsUtils;->access$600(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V

    goto/16 :goto_1

    .line 120
    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    .line 121
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    invoke-static {v0, p1}, Landroid/car/utils/ThumbnailsUtils;->access$500(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V

    goto/16 :goto_1

    .line 105
    :cond_7
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$100()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$400()I

    move-result v0

    if-ge p1, v0, :cond_b

    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$000()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_b

    .line 106
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$000()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 107
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$300()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    .line 108
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$300()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$100()Ljava/util/List;

    move-result-object p1

    iget-object v4, v0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object p1, p1, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 111
    iget v3, v0, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->type:I

    if-ne v3, v1, :cond_8

    .line 112
    iput v2, p1, Landroid/os/Message;->what:I

    .line 114
    :cond_8
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 115
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object v0, v0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 92
    :cond_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    .line 94
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$000()Ljava/util/List;

    move-result-object v0

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 95
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$100()Ljava/util/List;

    move-result-object v0

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 96
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$200()Ljava/util/List;

    move-result-object v0

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_1

    .line 99
    :cond_a
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$000()Ljava/util/List;

    move-result-object v0

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    invoke-static {}, Landroid/car/utils/ThumbnailsUtils;->access$300()Ljava/util/Map;

    move-result-object v0

    iget-object v2, p1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;->path:Ljava/lang/String;

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils$1;->this$0:Landroid/car/utils/ThumbnailsUtils;

    iget-object p1, p1, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_b
    :goto_1
    return-void
.end method
