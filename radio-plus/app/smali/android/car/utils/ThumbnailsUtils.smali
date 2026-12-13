.class public Landroid/car/utils/ThumbnailsUtils;
.super Ljava/lang/Object;
.source "ThumbnailsUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;,
        Landroid/car/utils/ThumbnailsUtils$TaskInfo;
    }
.end annotation


# static fields
.field private static final ADD_TO_QUEUE:I = 0x0

.field private static final ASYNC_LOAD_FILE_THUMBNAIL:I = 0xb

.field private static final ASYNC_LOAD_VIDEO_THUMBNAIL:I = 0xa

.field public static final BG:I = 0x1

.field public static final FILE:I = 0x1

.field private static INSTANCE:Landroid/car/utils/ThumbnailsUtils; = null

.field private static final SET_THUMBNAIL:I = 0x14

.field public static final SRC:I = 0x0

.field private static final START_TASK:I = 0x1

.field private static final TAG:Ljava/lang/String; = "VideoUtils"

.field public static final VIDEO:I

.field private static debug:Z

.field private static mFailTask:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mMaxTaskCount:I

.field public static mMemoryCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static mTaskInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/car/utils/ThumbnailsUtils$TaskInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static mTaskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mTaskQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mThumbnailHeight:I

.field private static mThumbnailWidth:I


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDefaultThumbnailRes:I

.field mHandler:Landroid/os/Handler;

.field private mOnSetThumbnailCallback:Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "persist.car.thumbnail_debug"

    const/4 v1, 0x0

    .line 43
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/car/utils/ThumbnailsUtils;->debug:Z

    const/16 v0, 0xa

    .line 80
    sput v0, Landroid/car/utils/ThumbnailsUtils;->mMaxTaskCount:I

    const/16 v0, 0x90

    .line 83
    sput v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailWidth:I

    .line 84
    sput v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailHeight:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    .line 86
    new-instance v0, Landroid/car/utils/ThumbnailsUtils$1;

    invoke-direct {v0, p0}, Landroid/car/utils/ThumbnailsUtils$1;-><init>(Landroid/car/utils/ThumbnailsUtils;)V

    iput-object v0, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    .line 48
    iput-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mContext:Landroid/content/Context;

    return-void
.end method

.method private AsyncLoadFileIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V
    .locals 2

    .line 388
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailWidth:I

    sget v1, Landroid/car/utils/ThumbnailsUtils;->mThumbnailHeight:I

    invoke-direct {p0, p1, v0, v1}, Landroid/car/utils/ThumbnailsUtils;->AsyncLoadFileIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V

    return-void
.end method

.method private AsyncLoadFileIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V
    .locals 1

    .line 398
    new-instance v0, Landroid/car/utils/ThumbnailsUtils$4;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/car/utils/ThumbnailsUtils$4;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    .line 428
    invoke-virtual {v0, p1, p2}, Landroid/car/utils/ThumbnailsUtils$4;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private AsyncLoadVideoIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V
    .locals 2

    .line 338
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailWidth:I

    sget v1, Landroid/car/utils/ThumbnailsUtils;->mThumbnailHeight:I

    invoke-direct {p0, p1, v0, v1}, Landroid/car/utils/ThumbnailsUtils;->AsyncLoadVideoIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V

    return-void
.end method

.method private AsyncLoadVideoIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V
    .locals 1

    .line 348
    new-instance v0, Landroid/car/utils/ThumbnailsUtils$3;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/car/utils/ThumbnailsUtils$3;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;II)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/String;

    .line 380
    invoke-virtual {v0, p1, p2}, Landroid/car/utils/ThumbnailsUtils$3;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .locals 1

    .line 40
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mTaskQueue:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 40
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mTaskList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/List;
    .locals 1

    .line 40
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mFailTask:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$300()Ljava/util/Map;
    .locals 1

    .line 40
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mTaskInfoMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 40
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mMaxTaskCount:I

    return v0
.end method

.method static synthetic access$500(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->AsyncLoadVideoIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V

    return-void
.end method

.method static synthetic access$600(Landroid/car/utils/ThumbnailsUtils;Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->AsyncLoadFileIcon(Landroid/car/utils/ThumbnailsUtils$TaskInfo;)V

    return-void
.end method

.method static synthetic access$700(Landroid/car/utils/ThumbnailsUtils;)Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;
    .locals 0

    .line 40
    iget-object p0, p0, Landroid/car/utils/ThumbnailsUtils;->mOnSetThumbnailCallback:Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;

    return-object p0
.end method

.method static synthetic access$800()Z
    .locals 1

    .line 40
    sget-boolean v0, Landroid/car/utils/ThumbnailsUtils;->debug:Z

    return v0
.end method

.method static synthetic access$900(Landroid/car/utils/ThumbnailsUtils;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/car/utils/ThumbnailsUtils;->addBitmapToMemoryCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private addBitmapToMemoryCache(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 486
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mMemoryCache:Landroid/util/LruCache;

    if-eqz v0, :cond_0

    .line 487
    invoke-virtual {v0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static getINSTANCE()Landroid/car/utils/ThumbnailsUtils;
    .locals 1

    .line 52
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->INSTANCE:Landroid/car/utils/ThumbnailsUtils;

    return-object v0
.end method

.method public static getImageThumbnail(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 3

    .line 455
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 456
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 457
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 458
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 459
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 460
    div-int/2addr v2, p1

    .line 461
    div-int/2addr v1, p2

    if-ge v2, v1, :cond_0

    move v1, v2

    .line 471
    :cond_0
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v1, 0x0

    .line 473
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 474
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v0, 0x2

    .line 476
    invoke-static {p0, p1, p2, v0}, Landroid/media/ThumbnailUtils;->extractThumbnail(Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getMaxTaskCount()I
    .locals 1

    .line 570
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mMaxTaskCount:I

    return v0
.end method

.method public static getThumbnailHeight()I
    .locals 1

    .line 555
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailHeight:I

    return v0
.end method

.method public static getThumbnailWidth()I
    .locals 1

    .line 540
    sget v0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailWidth:I

    return v0
.end method

.method public static getVideoThumbnail(Ljava/lang/String;III)Landroid/graphics/Bitmap;
    .locals 0

    .line 441
    invoke-static {p0, p3}, Landroid/media/ThumbnailUtils;->createVideoThumbnail(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p3, 0x2

    .line 442
    invoke-static {p0, p1, p2, p3}, Landroid/media/ThumbnailUtils;->extractThumbnail(Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static initThumbnailsCache(Landroid/content/Context;)V
    .locals 1

    .line 170
    new-instance v0, Landroid/car/utils/ThumbnailsUtils;

    invoke-direct {v0, p0}, Landroid/car/utils/ThumbnailsUtils;-><init>(Landroid/content/Context;)V

    sput-object v0, Landroid/car/utils/ThumbnailsUtils;->INSTANCE:Landroid/car/utils/ThumbnailsUtils;

    const-string v0, "activity"

    .line 171
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 172
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result p0

    .line 173
    new-instance v0, Landroid/car/utils/ThumbnailsUtils$2;

    mul-int/lit16 p0, p0, 0x400

    mul-int/lit16 p0, p0, 0x400

    div-int/lit8 p0, p0, 0x4

    invoke-direct {v0, p0}, Landroid/car/utils/ThumbnailsUtils$2;-><init>(I)V

    sput-object v0, Landroid/car/utils/ThumbnailsUtils;->mMemoryCache:Landroid/util/LruCache;

    .line 189
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Landroid/car/utils/ThumbnailsUtils;->mTaskList:Ljava/util/List;

    .line 190
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Landroid/car/utils/ThumbnailsUtils;->mTaskQueue:Ljava/util/List;

    .line 191
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Landroid/car/utils/ThumbnailsUtils;->mTaskInfoMap:Ljava/util/Map;

    .line 192
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sput-object p0, Landroid/car/utils/ThumbnailsUtils;->mFailTask:Ljava/util/List;

    return-void
.end method

.method public static setMaxTaskCount(I)V
    .locals 0

    .line 578
    sput p0, Landroid/car/utils/ThumbnailsUtils;->mMaxTaskCount:I

    return-void
.end method

.method public static setThumbnailHeight(I)V
    .locals 0

    .line 562
    sput p0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailHeight:I

    return-void
.end method

.method public static setThumbnailWidth(I)V
    .locals 0

    .line 547
    sput p0, Landroid/car/utils/ThumbnailsUtils;->mThumbnailWidth:I

    return-void
.end method


# virtual methods
.method public getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 497
    sget-object v0, Landroid/car/utils/ThumbnailsUtils;->mMemoryCache:Landroid/util/LruCache;

    if-eqz v0, :cond_0

    .line 498
    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 500
    :cond_0
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Landroid/car/R$drawable;->video_player:I

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public getDefaultThumbnailRes()I
    .locals 1

    .line 524
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    return v0
.end method

.method public getOnSetThumbnailCallback()Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;
    .locals 1

    .line 508
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils;->mOnSetThumbnailCallback:Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;

    return-object v0
.end method

.method public setBgFileThumbnail(Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 316
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 319
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 323
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 325
    :cond_2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x0

    .line 326
    iput v1, v0, Landroid/os/Message;->what:I

    .line 327
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x1

    const/4 v7, 0x1

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 328
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 329
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public setBgVideoThumbnail(Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 247
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 250
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 254
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 256
    :cond_2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x0

    .line 257
    iput v1, v0, Landroid/os/Message;->what:I

    .line 258
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 259
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 260
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public setDefaultThumbnailRes(I)V
    .locals 0

    .line 532
    iput p1, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    return-void
.end method

.method public setOnSetThumbnailCallback(Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;)V
    .locals 0

    .line 516
    iput-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mOnSetThumbnailCallback:Landroid/car/utils/ThumbnailsUtils$OnSetThumbnailCallback;

    return-void
.end method

.method public setSrcFileThumbnail(Ljava/lang/String;Landroid/widget/ImageButton;)V
    .locals 8

    .line 270
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 273
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 277
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 279
    :cond_2
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x0

    .line 280
    iput v1, v0, Landroid/os/Message;->what:I

    .line 281
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x0

    const/4 v7, 0x1

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 282
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 283
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public setSrcFileThumbnail(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 8

    .line 293
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 296
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 300
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 302
    :cond_2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x0

    .line 303
    iput v1, v0, Landroid/os/Message;->what:I

    .line 304
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x0

    const/4 v7, 0x1

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 305
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 306
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public setSrcVideoThumbnail(Ljava/lang/String;Landroid/widget/ImageButton;)V
    .locals 8

    .line 201
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 204
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 208
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 210
    :cond_2
    iget-object v0, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x0

    .line 211
    iput v1, v0, Landroid/os/Message;->what:I

    .line 212
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 213
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 214
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public setSrcVideoThumbnail(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 8

    .line 224
    invoke-virtual {p0, p1}, Landroid/car/utils/ThumbnailsUtils;->getBitmapFromMemCache(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_3

    .line 227
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 231
    iget v0, p0, Landroid/car/utils/ThumbnailsUtils;->mDefaultThumbnailRes:I

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Landroid/car/R$drawable;->video_player:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 233
    :cond_2
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x0

    .line 234
    iput v1, v0, Landroid/os/Message;->what:I

    .line 235
    new-instance v1, Landroid/car/utils/ThumbnailsUtils$TaskInfo;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, p0

    move-object v4, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Landroid/car/utils/ThumbnailsUtils$TaskInfo;-><init>(Landroid/car/utils/ThumbnailsUtils;Landroid/view/View;ILjava/lang/String;I)V

    .line 236
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 237
    iget-object p1, p0, Landroid/car/utils/ThumbnailsUtils;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    :goto_1
    return-void
.end method
