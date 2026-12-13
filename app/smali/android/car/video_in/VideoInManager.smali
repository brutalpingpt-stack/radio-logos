.class public Landroid/car/video_in/VideoInManager;
.super Ljava/lang/Object;
.source "VideoInManager.java"


# static fields
.field public static final ADC_TYPE_TP2825:Ljava/lang/String; = "tp2825"

.field public static final ADC_TYPE_TW8836:Ljava/lang/String; = "tw8836"

.field public static final CAR_VIDEO_IN_SERVICE_NAME:Ljava/lang/String; = "car_video_in"

.field public static final FMT_AHD_720P:Ljava/lang/String; = "AHD_720P_25"

.field public static final FMT_AHD_720P_30:Ljava/lang/String; = "AHD_720P_30"

.field public static final FMT_IDX_AHD_720P:I = 0x4

.field public static final FMT_IDX_AHD_720P_30:I = 0x6

.field public static final FMT_IDX_NONE:I = -0x1

.field public static final FMT_IDX_NTSC:I = 0x0

.field public static final FMT_IDX_PAL:I = 0x1

.field public static final FMT_IDX_TVI_720P:I = 0x3

.field public static final FMT_IDX_TVI_720P_30:I = 0x5

.field public static final FMT_IDX_YUV:I = 0x2

.field public static final FMT_NONE:Ljava/lang/String; = "NONE"

.field public static final FMT_NTSC:Ljava/lang/String; = "NTSC"

.field public static final FMT_PAL:Ljava/lang/String; = "PAL"

.field public static final FMT_TVI_720P:Ljava/lang/String; = "TVI_720P_25"

.field public static final FMT_TVI_720P_30:Ljava/lang/String; = "TVI_720P_30"

.field public static final FMT_YUV:Ljava/lang/String; = "YUV"

.field public static final KEY_RECT:Ljava/lang/String; = "rect"

.field public static final PARAM_BUNDLE_VIDEO_RECT:Ljava/lang/String; = "video_rect"

.field public static final PARAM_INT_BRIGHT:Ljava/lang/String; = "bright"

.field public static final PARAM_INT_CHANNEL:Ljava/lang/String; = "channel"

.field public static final PARAM_INT_CON:Ljava/lang/String; = "con"

.field public static final PARAM_INT_MIRROR:Ljava/lang/String; = "mirror"

.field public static final PARAM_INT_SAT:Ljava/lang/String; = "sat"

.field public static final PARAM_STR_ADC_TYPE:Ljava/lang/String; = "adc_type"

.field public static final PARAM_STR_FORMAT:Ljava/lang/String; = "format"

.field private static final TAG:Ljava/lang/String; = "VideoInManager"


# instance fields
.field private mService:Landroid/car/server/video_in/IVideoInService;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Landroid/car/video_in/VideoInManager;Landroid/car/server/video_in/IVideoInService;)Landroid/car/server/video_in/IVideoInService;
    .locals 0

    .line 12
    iput-object p1, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    return-object p1
.end method

.method public static videoSystemToIndex(Ljava/lang/String;)I
    .locals 9

    .line 43
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 46
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, 0x6

    const/4 v3, 0x4

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "TVI_720P_30"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "TVI_720P_25"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_2
    const-string v0, "AHD_720P_30"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v0, "AHD_720P_25"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_4
    const-string v0, "NTSC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "YUV"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_6
    const-string v0, "PAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    return v1

    :pswitch_0
    return v2

    :pswitch_1
    return v3

    :pswitch_2
    return v4

    :pswitch_3
    return v5

    :pswitch_4
    return v6

    :pswitch_5
    return v7

    :pswitch_6
    return v8

    nop

    :sswitch_data_0
    .sparse-switch
        0x1347b -> :sswitch_6
        0x158ba -> :sswitch_5
        0x24ba96 -> :sswitch_4
        0x27099185 -> :sswitch_3
        0x2709919f -> :sswitch_2
        0x755d308f -> :sswitch_1
        0x755d30a9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public closeVideo(I)V
    .locals 1

    .line 152
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 154
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/server/video_in/IVideoInService;->closeVideo(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 156
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public connect()Z
    .locals 3

    const-string v0, "car_video_in"

    .line 98
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/car/server/video_in/IVideoInService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/server/video_in/IVideoInService;

    move-result-object v0

    iput-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    .line 99
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 101
    :try_start_0
    invoke-interface {v0}, Landroid/car/server/video_in/IVideoInService;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    new-instance v1, Landroid/car/video_in/VideoInManager$1;

    invoke-direct {v1, p0}, Landroid/car/video_in/VideoInManager$1;-><init>(Landroid/car/video_in/VideoInManager;)V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 108
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 111
    :cond_0
    :goto_0
    invoke-virtual {p0}, Landroid/car/video_in/VideoInManager;->isConnect()Z

    move-result v0

    return v0
.end method

.method public getAdcType()Ljava/lang/String;
    .locals 1

    const-string v0, "adc_type"

    .line 251
    invoke-virtual {p0, v0}, Landroid/car/video_in/VideoInManager;->getStringParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBundleParam(Ljava/lang/String;)Landroid/os/Bundle;
    .locals 1

    .line 224
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 226
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/server/video_in/IVideoInService;->getBundleParam(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 228
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getIntParam(Ljava/lang/String;)I
    .locals 1

    .line 202
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 204
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/server/video_in/IVideoInService;->getIntParam(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 206
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getStringParam(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 213
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 215
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/server/video_in/IVideoInService;->getStringParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 217
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isConnect()Z
    .locals 1

    .line 115
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public openVideo(ILjava/lang/String;)V
    .locals 1

    .line 141
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 143
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/server/video_in/IVideoInService;->openVideo(ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 145
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public registerCallback(Ljava/lang/String;Landroid/car/server/video_in/IVideoInCallback;)Z
    .locals 1

    .line 119
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 121
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/server/video_in/IVideoInService;->registerCallback(Ljava/lang/String;Landroid/car/server/video_in/IVideoInCallback;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 123
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setBundleParam(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    .line 235
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 237
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/server/video_in/IVideoInService;->setBundleParam(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 239
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setIntParam(Ljava/lang/String;I)V
    .locals 1

    .line 182
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 184
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/server/video_in/IVideoInService;->setIntParam(Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 186
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setStringParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 192
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 194
    :try_start_0
    invoke-interface {v0, p1, p2}, Landroid/car/server/video_in/IVideoInService;->setStringParam(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 196
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setVideoRect(Landroid/graphics/Rect;)V
    .locals 2

    .line 245
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "rect"

    .line 246
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "video_rect"

    .line 247
    invoke-virtual {p0, p1, v0}, Landroid/car/video_in/VideoInManager;->setBundleParam(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public startVideo()V
    .locals 1

    .line 162
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 164
    :try_start_0
    invoke-interface {v0}, Landroid/car/server/video_in/IVideoInService;->startVideo()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 166
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public stopVideo()V
    .locals 1

    .line 172
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 174
    :try_start_0
    invoke-interface {v0}, Landroid/car/server/video_in/IVideoInService;->stopVideo()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 176
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public unregisterCallback(Landroid/car/server/video_in/IVideoInCallback;)Z
    .locals 1

    .line 130
    iget-object v0, p0, Landroid/car/video_in/VideoInManager;->mService:Landroid/car/server/video_in/IVideoInService;

    if-eqz v0, :cond_0

    .line 132
    :try_start_0
    invoke-interface {v0, p1}, Landroid/car/server/video_in/IVideoInService;->unregisterCallback(Landroid/car/server/video_in/IVideoInCallback;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 134
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
