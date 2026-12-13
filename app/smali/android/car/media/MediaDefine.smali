.class public Landroid/car/media/MediaDefine;
.super Ljava/lang/Object;
.source "MediaDefine.java"


# static fields
.field public static final BUTTON_NEXT:I = 0x5

.field public static final BUTTON_NONE:I = 0x0

.field public static final BUTTON_PAUSE:I = 0x3

.field public static final BUTTON_PLAY:I = 0x2

.field public static final BUTTON_PLAY_PAUSE:I = 0x1

.field public static final BUTTON_PREV:I = 0x6

.field public static final BUTTON_STOP:I = 0x4

.field public static final CMD_NEXT:Ljava/lang/String; = "next"

.field public static final CMD_PAUSE:Ljava/lang/String; = "pause"

.field public static final CMD_PLAY:Ljava/lang/String; = "play"

.field public static final CMD_PLAY_NAME:Ljava/lang/String; = "play_name"

.field public static final CMD_PLAY_PAUSE:Ljava/lang/String; = "play_pause"

.field public static final CMD_PREV:Ljava/lang/String; = "prev"

.field public static final CMD_RANDOM:Ljava/lang/String; = "random"

.field public static final CMD_REPEAT_ONE:Ljava/lang/String; = "repeat_one"

.field public static final CMD_STOP:Ljava/lang/String; = "stop"

.field public static final KEY_ALBUM:Ljava/lang/String; = "album"

.field public static final KEY_ARTIST:Ljava/lang/String; = "artist"

.field public static final KEY_CURR:Ljava/lang/String; = "curr"

.field public static final KEY_FILE:Ljava/lang/String; = "file"

.field public static final KEY_TITLE:Ljava/lang/String; = "title"

.field public static final KEY_TOTAL:Ljava/lang/String; = "total"

.field public static final MEDIA_CURR_DEVICE_TYPE:Ljava/lang/String; = "media.device_type"

.field public static final MEDIA_DEVICE_NONE:I = 0x0

.field public static final MEDIA_DEVICE_SD:I = 0x1

.field public static final MEDIA_DEVICE_USB:I = 0x2

.field public static final MEDIA_DIR:Ljava/lang/String; = "media.dir"

.field public static final MEDIA_ID3:Ljava/lang/String; = "media.id3"

.field public static final MEDIA_INDEX:Ljava/lang/String; = "media.index"

.field public static final MEDIA_IS_PLAYING:Ljava/lang/String; = "media.is_playing"

.field public static final MEDIA_PREFIX:Ljava/lang/String; = "media."

.field public static final MEDIA_SCAN_OFF:I = 0x0

.field public static final MEDIA_SCAN_ON:I = 0x1

.field public static final MEDIA_SCAN_STATE:Ljava/lang/String; = "media.scan_state"

.field public static final MEDIA_TIME:Ljava/lang/String; = "media.time"

.field public static final MP4_MEDIA_CURR_DEVICE_TYPE:Ljava/lang/String; = "media.mp4.device_type"

.field public static final MP4_MEDIA_DIR:Ljava/lang/String; = "media.mp4.dir"

.field public static final MP4_MEDIA_ID3:Ljava/lang/String; = "media.mp4.id3"

.field public static final MP4_MEDIA_INDEX:Ljava/lang/String; = "media.mp4.index"

.field public static final MP4_MEDIA_IS_PLAYING:Ljava/lang/String; = "media.mp4.is_playing"

.field public static final MP4_MEDIA_SCAN_STATE:Ljava/lang/String; = "media.mp4.scan_state"

.field public static final MP4_MEDIA_TIME:Ljava/lang/String; = "media.mp4.time"

.field public static final MP4_PREFIX:Ljava/lang/String; = "media.mp4."

.field public static final PROP_SHOW_MEDIA_SERVER_BLOCK:Ljava/lang/String; = "car.show_media_server_block"

.field public static final PROP_USE_MP4_MEDIA_INFO:Ljava/lang/String; = "car.use_mp4_media_info"

.field public static final ZOOM_CROP:I = 0x2

.field public static final ZOOM_FIT:I = 0x0

.field public static final ZOOM_SCALE:I = 0x1

.field public static final ZOOM_VIDEO:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final isUseMp4MediaInfo()Z
    .locals 2

    const-string v0, "car.use_mp4_media_info"

    const/4 v1, 0x0

    .line 98
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
