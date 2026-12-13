.class public Landroid/car/utils/TtsUtils;
.super Ljava/lang/Object;
.source "TtsUtils.java"


# static fields
.field public static final ACTION_TTS:Ljava/lang/String; = "android.car.action.TTS"

.field public static final DELAY_NO:J = 0x0L

.field public static final KEY_DELAY:Ljava/lang/String; = "delay"

.field public static final KEY_TEXT:Ljava/lang/String; = "text"

.field public static final KEY_TIMEOUT:Ljava/lang/String; = "timeout"

.field public static final KEY_TYPE:Ljava/lang/String; = "type"

.field private static final MSG_TTS:I = 0x1

.field public static final PERSIST_TYPE_AUX:Ljava/lang/String; = "persist.car.vtype_aux"

.field public static final PERSIST_TYPE_CANBUS:Ljava/lang/String; = "persist.car.vtype_canbus"

.field public static final PERSIST_TYPE_DVR:Ljava/lang/String; = "persist.car.vtype_dvr"

.field public static final PERSIST_TYPE_MEDIA:Ljava/lang/String; = "persist.car.vtype_media"

.field public static final PERSIST_TYPE_NAVI:Ljava/lang/String; = "persist.car.vtype_navi"

.field public static final PERSIST_TYPE_NORMAL:Ljava/lang/String; = "persist.car.vtype_normal"

.field public static final PERSIST_TYPE_RADIO:Ljava/lang/String; = "persist.car.vtype_radio"

.field public static final PERSIST_TYPE_SETTING:Ljava/lang/String; = "persist.car.vtype_setting"

.field public static final PERSIST_TYPE_SYSTEM:Ljava/lang/String; = "persist.car.vtype_system"

.field public static final PERSIST_TYPE_TPMS:Ljava/lang/String; = "persist.car.vtype_tpms"

.field static final TAG:Ljava/lang/String; = "TtsUtils"

.field public static final TEXT_EMPTY:Ljava/lang/String; = ""

.field public static final TIMEOUT_NO:J = 0x0L

.field public static final TYPE_ABSOLUTE:Ljava/lang/String; = "absolute"

.field public static final TYPE_AUX:Ljava/lang/String; = "aux"

.field public static final TYPE_CANBUS:Ljava/lang/String; = "canbus"

.field public static final TYPE_DVR:Ljava/lang/String; = "dvr"

.field public static final TYPE_MEDIA:Ljava/lang/String; = "media"

.field public static final TYPE_NAVI:Ljava/lang/String; = "navi"

.field public static final TYPE_NORMAL:Ljava/lang/String; = "normal"

.field public static final TYPE_RADIO:Ljava/lang/String; = "radio"

.field public static final TYPE_SETTING:Ljava/lang/String; = "setting"

.field public static final TYPE_SYSTEM:Ljava/lang/String; = "system"

.field public static final TYPE_TPMS:Ljava/lang/String; = "tpms"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDelay:J

.field private mHandler:Landroid/os/Handler;

.field private mIntent:Landroid/content/Intent;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 81
    iput-wide v0, p0, Landroid/car/utils/TtsUtils;->mDelay:J

    .line 85
    new-instance v0, Landroid/car/utils/TtsUtils$1;

    invoke-direct {v0, p0}, Landroid/car/utils/TtsUtils$1;-><init>(Landroid/car/utils/TtsUtils;)V

    iput-object v0, p0, Landroid/car/utils/TtsUtils;->mHandler:Landroid/os/Handler;

    .line 99
    iput-object p1, p0, Landroid/car/utils/TtsUtils;->mContext:Landroid/content/Context;

    .line 100
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.car.action.TTS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Landroid/car/utils/TtsUtils;)Landroid/content/Intent;
    .locals 0

    .line 13
    iget-object p0, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    return-object p0
.end method

.method static synthetic access$100(Landroid/car/utils/TtsUtils;)Landroid/content/Context;
    .locals 0

    .line 13
    iget-object p0, p0, Landroid/car/utils/TtsUtils;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static canTypePlay(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 176
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static makeText(Landroid/content/Context;)Landroid/car/utils/TtsUtils;
    .locals 1

    .line 112
    new-instance v0, Landroid/car/utils/TtsUtils;

    invoke-direct {v0, p0}, Landroid/car/utils/TtsUtils;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/String;)Landroid/car/utils/TtsUtils;
    .locals 0

    .line 117
    invoke-static {p0}, Landroid/car/utils/TtsUtils;->makeText(Landroid/content/Context;)Landroid/car/utils/TtsUtils;

    move-result-object p0

    .line 118
    invoke-virtual {p0, p1}, Landroid/car/utils/TtsUtils;->setText(Ljava/lang/String;)V

    return-object p0
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/String;J)Landroid/car/utils/TtsUtils;
    .locals 0

    .line 123
    invoke-static {p0}, Landroid/car/utils/TtsUtils;->makeText(Landroid/content/Context;)Landroid/car/utils/TtsUtils;

    move-result-object p0

    .line 124
    invoke-virtual {p0, p1}, Landroid/car/utils/TtsUtils;->setText(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0, p2, p3}, Landroid/car/utils/TtsUtils;->setDelay(J)V

    return-object p0
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Landroid/car/utils/TtsUtils;
    .locals 0

    .line 130
    invoke-static {p0}, Landroid/car/utils/TtsUtils;->makeText(Landroid/content/Context;)Landroid/car/utils/TtsUtils;

    move-result-object p0

    .line 131
    invoke-virtual {p0, p1}, Landroid/car/utils/TtsUtils;->setText(Ljava/lang/String;)V

    .line 132
    invoke-virtual {p0, p2, p3}, Landroid/car/utils/TtsUtils;->setDelay(J)V

    .line 133
    invoke-virtual {p0, p4}, Landroid/car/utils/TtsUtils;->setType(Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public play()V
    .locals 4

    .line 107
    invoke-virtual {p0}, Landroid/car/utils/TtsUtils;->removeTts()V

    .line 108
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mHandler:Landroid/os/Handler;

    iget-wide v1, p0, Landroid/car/utils/TtsUtils;->mDelay:J

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public removeTts()V
    .locals 2

    .line 183
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public setDelay(J)V
    .locals 2

    .line 158
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    const-string v1, "delay"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 159
    iput-wide p1, p0, Landroid/car/utils/TtsUtils;->mDelay:J

    return-void
.end method

.method public setId(J)V
    .locals 2

    .line 167
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    const-string v1, "timeout"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    .line 142
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    const-string v1, "text"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 2

    .line 150
    iget-object v0, p0, Landroid/car/utils/TtsUtils;->mIntent:Landroid/content/Intent;

    const-string v1, "type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method
