.class public Landroid/car/app/radio/manager/RadioManager;
.super Landroid/car/base/CarBaseManager;
.source "RadioManager.java"


# static fields
.field public static final EVENT_AREA_STATE:I = 0xb

.field public static final EVENT_BASE_INFO:I = 0x1

.field public static final EVENT_EXIT_MODE:I = 0x0

.field public static final EVENT_FREQ_INFO:I = 0x2

.field public static final EVENT_FREQ_RANGE:I = 0x3

.field public static final EVENT_MUTE_STATE:I = 0x9

.field public static final EVENT_PTY_CUR:I = 0x6

.field public static final EVENT_PTY_SEL:I = 0x7

.field public static final EVENT_RDS_ENABLE:I = 0x8

.field public static final EVENT_RDS_FLAG:I = 0x4

.field public static final EVENT_RDS_STRING:I = 0x5

.field private static INSTANCE:Landroid/car/app/radio/manager/RadioManager; = null

.field public static final MSG_RADIO_CHANGED:I = 0x7d0

.field protected static final TAG:Ljava/lang/String; = "RadioManager"

.field private static mDataFilter:[Ljava/lang/String;


# instance fields
.field private mChangeFreqWhenBandTypeChanged:Z

.field private mChangeToFreq:I

.field private final mClients:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field

.field private mIsInMode:Z

.field private mMuteState:Z

.field private final mRadioData:Landroid/car/define/RadioDefine$RadioData;

.field private mRdsEnable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "data.factory.rds_enable"

    const-string v1, "data.factory.radio_area"

    const-string v2, "state.main.mute"

    .line 83
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/app/radio/manager/RadioManager;->mDataFilter:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Application;)V
    .locals 3

    .line 109
    invoke-direct {p0, p1}, Landroid/car/base/CarBaseManager;-><init>(Landroid/content/Context;)V

    .line 90
    new-instance p1, Landroid/car/define/RadioDefine$RadioData;

    invoke-direct {p1}, Landroid/car/define/RadioDefine$RadioData;-><init>()V

    iput-object p1, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    const/4 p1, 0x0

    .line 92
    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mIsInMode:Z

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    .line 94
    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mRdsEnable:Z

    .line 97
    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeFreqWhenBandTypeChanged:Z

    .line 98
    iput p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    .line 110
    sget-object v0, Landroid/car/app/radio/manager/RadioManager;->mDataFilter:[Ljava/lang/String;

    const/4 v1, 0x3

    const-string v2, "Radio"

    invoke-virtual {p0, v1, v0, v2}, Landroid/car/app/radio/manager/RadioManager;->registerCallback(I[Ljava/lang/String;Ljava/lang/String;)Z

    .line 111
    invoke-virtual {p0}, Landroid/car/app/radio/manager/RadioManager;->getDataManager()Landroid/car/base/CarDataManager;

    move-result-object v0

    const-string v1, "state.main.mute"

    invoke-virtual {v0, v1, p1}, Landroid/car/base/CarDataManager;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mMuteState:Z

    return-void
.end method

.method public static create(Landroid/app/Application;)V
    .locals 1

    .line 105
    new-instance v0, Landroid/car/app/radio/manager/RadioManager;

    invoke-direct {v0, p0}, Landroid/car/app/radio/manager/RadioManager;-><init>(Landroid/app/Application;)V

    sput-object v0, Landroid/car/app/radio/manager/RadioManager;->INSTANCE:Landroid/car/app/radio/manager/RadioManager;

    return-void
.end method

.method public static getInstance()Landroid/car/app/radio/manager/RadioManager;
    .locals 1

    .line 101
    sget-object v0, Landroid/car/app/radio/manager/RadioManager;->INSTANCE:Landroid/car/app/radio/manager/RadioManager;

    return-object v0
.end method

.method private onRadioCallback(ILandroid/os/Bundle;)V
    .locals 5

    const/high16 v0, 0x10000

    and-int/2addr v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    monitor-enter v0

    :try_start_0
    const-string v2, "arg_byte_array"

    .line 194
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 195
    iget-object v3, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    array-length v4, v2

    invoke-virtual {v3, v2, v1, v4}, Landroid/car/define/RadioDefine$RadioData;->readFromByteArray([BII)V

    .line 196
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    const/4 v0, 0x4

    if-eq p1, v0, :cond_6

    const/4 v0, 0x5

    if-eq p1, v0, :cond_5

    const/4 v0, 0x6

    if-eq p1, v0, :cond_4

    const/4 v0, 0x7

    if-eq p1, v0, :cond_3

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    .line 208
    :pswitch_0
    iget-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeFreqWhenBandTypeChanged:Z

    if-eqz p1, :cond_2

    .line 209
    iput-boolean v1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeFreqWhenBandTypeChanged:Z

    .line 210
    iget p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    if-eqz p1, :cond_2

    .line 211
    iget-object p1, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    iget p2, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget v0, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    iget-object v2, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget v2, v2, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    iget-object v3, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget v3, v3, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    invoke-static {v3}, Landroid/car/define/RadioDefine;->isFmBand(I)Z

    move-result v3

    invoke-static {p1, p2, v0, v2, v3}, Landroid/car/app/radio/manager/RadioManager;->roundFreq(IIIIZ)I

    move-result p1

    if-eqz p1, :cond_1

    .line 213
    iget p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    invoke-virtual {p0, p1}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    .line 215
    :cond_1
    iput v1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    :cond_2
    const/4 p1, 0x3

    .line 218
    invoke-virtual {p0, p1, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    :pswitch_1
    const/4 p1, 0x2

    .line 205
    invoke-virtual {p0, p1, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    :pswitch_2
    const/4 p1, 0x1

    .line 201
    invoke-virtual {p0, p1, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    .line 202
    sget-object p1, Landroid/car/app/radio/manager/RadioManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onRadioCallback: min="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget v0, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iget v0, v0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    const-string p1, "arg_int"

    .line 236
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 237
    iget-object p2, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iput p1, p2, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    .line 238
    invoke-virtual {p0, v0, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    :cond_4
    const-string p1, "arg_int"

    .line 231
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 232
    iget-object p2, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iput p1, p2, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    .line 233
    invoke-virtual {p0, v0, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    :cond_5
    const-string p1, "arg_string"

    .line 226
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 227
    iget-object p2, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iput-object p1, p2, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    .line 228
    invoke-virtual {p0, v0, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    :cond_6
    const-string p1, "arg_int"

    .line 221
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 222
    iget-object p2, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    iput p1, p2, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    .line 223
    invoke-virtual {p0, v0, v1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x10001
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static roundFreq(IIIIZ)I
    .locals 0

    if-eqz p4, :cond_0

    .line 410
    div-int/lit8 p0, p0, 0xa

    :cond_0
    if-lt p1, p2, :cond_1

    if-gt p1, p3, :cond_1

    sub-int/2addr p1, p2

    .line 413
    div-int/2addr p1, p0

    mul-int p1, p1, p0

    add-int/2addr p2, p1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    return p2
.end method


# virtual methods
.method public btnAPS()V
    .locals 1

    const/16 v0, 0x7a

    .line 281
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnBAND()V
    .locals 1

    const/16 v0, 0x72

    .line 269
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnLOC()V
    .locals 1

    const/16 v0, 0x71

    .line 277
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnLongAPS()V
    .locals 1

    const/16 v0, 0x79

    .line 285
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnLongNEXT()V
    .locals 1

    const/16 v0, 0x44

    .line 309
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnLongPRE()V
    .locals 1

    const/16 v0, 0x45

    .line 293
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnNEXT()V
    .locals 1

    const/16 v0, 0x43

    .line 297
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnNEXTNew()V
    .locals 1

    const/16 v0, 0x85

    .line 305
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnPRE()V
    .locals 1

    const/16 v0, 0x42

    .line 289
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnPRENew()V
    .locals 1

    const/16 v0, 0x86

    .line 301
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public btnST()V
    .locals 1

    const/16 v0, 0x70

    .line 273
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public changeToAM()V
    .locals 1

    const/16 v0, 0x7c

    .line 397
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public changeToFM()V
    .locals 1

    const/16 v0, 0x7b

    .line 393
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickAF()V
    .locals 1

    const/16 v0, 0x7e

    .line 365
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand1()V
    .locals 1

    const/4 v0, 0x2

    .line 313
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand2()V
    .locals 1

    const/4 v0, 0x3

    .line 317
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand3()V
    .locals 1

    const/4 v0, 0x4

    .line 321
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand4()V
    .locals 1

    const/4 v0, 0x5

    .line 325
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand5()V
    .locals 1

    const/4 v0, 0x6

    .line 329
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickBand6()V
    .locals 1

    const/4 v0, 0x7

    .line 333
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickNextChannel()V
    .locals 1

    const/16 v0, 0x83

    .line 377
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickPTY()V
    .locals 1

    const/16 v0, 0x80

    .line 369
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickPTYMore()V
    .locals 1

    const/16 v0, 0x82

    .line 373
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickPrevChannel()V
    .locals 1

    const/16 v0, 0x84

    .line 381
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public clickTA()V
    .locals 1

    const/16 v0, 0x81

    .line 361
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public getMuteState()Z
    .locals 1

    .line 262
    iget-boolean v0, p0, Landroid/car/app/radio/manager/RadioManager;->mMuteState:Z

    return v0
.end method

.method public getRdsEnable()Z
    .locals 3

    .line 256
    invoke-virtual {p0}, Landroid/car/app/radio/manager/RadioManager;->getDataManager()Landroid/car/base/CarDataManager;

    move-result-object v0

    const-string v1, "data.factory.rds_enable"

    const/16 v2, 0xff

    invoke-virtual {v0, v1, v2}, Landroid/car/base/CarDataManager;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 257
    :goto_0
    iput-boolean v1, p0, Landroid/car/app/radio/manager/RadioManager;->mRdsEnable:Z

    .line 258
    iget-boolean v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRdsEnable:Z

    return v0
.end method

.method public isInMode()Z
    .locals 1

    .line 131
    iget-boolean v0, p0, Landroid/car/app/radio/manager/RadioManager;->mIsInMode:Z

    return v0
.end method

.method public longClickBand1()V
    .locals 1

    const/16 v0, 0x73

    .line 337
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public longClickBand2()V
    .locals 1

    const/16 v0, 0x74

    .line 341
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public longClickBand3()V
    .locals 1

    const/16 v0, 0x75

    .line 345
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public longClickBand4()V
    .locals 1

    const/16 v0, 0x76

    .line 349
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public longClickBand5()V
    .locals 1

    const/16 v0, 0x77

    .line 353
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method public longClickBand6()V
    .locals 1

    const/16 v0, 0x78

    .line 357
    invoke-virtual {p0, v0}, Landroid/car/app/radio/manager/RadioManager;->requestMcuKey(I)V

    return-void
.end method

.method notifyClient(II)V
    .locals 5

    .line 149
    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    monitor-enter v0

    .line 150
    :try_start_0
    iget-object v1, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0x7d0

    .line 152
    :try_start_1
    iget-object v4, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    invoke-virtual {v2, v3, p1, p2, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 154
    :catch_0
    :try_start_2
    iget-object v3, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 157
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public onCallback(IILandroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    invoke-direct {p0, p2, p3}, Landroid/car/app/radio/manager/RadioManager;->onRadioCallback(ILandroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method protected onDataChange(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5

    if-eqz p1, :cond_7

    .line 176
    sget-object v0, Landroid/car/app/radio/manager/RadioManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataChange: key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 178
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x23f58811

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    const v2, 0x72cb6729

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "data.factory.rds_enable"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const-string v1, "state.main.mute"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_0
    if-eqz v0, :cond_5

    if-eq v0, v4, :cond_3

    goto :goto_1

    .line 184
    :cond_3
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_4

    const/4 v3, 0x1

    :cond_4
    iput-boolean v3, p0, Landroid/car/app/radio/manager/RadioManager;->mMuteState:Z

    const/16 p1, 0x9

    .line 185
    iget-boolean p2, p0, Landroid/car/app/radio/manager/RadioManager;->mMuteState:Z

    invoke-virtual {p0, p1, p2}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    goto :goto_1

    .line 180
    :cond_5
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_6

    const/4 v3, 0x1

    :cond_6
    iput-boolean v3, p0, Landroid/car/app/radio/manager/RadioManager;->mRdsEnable:Z

    const/16 p1, 0x8

    .line 181
    iget-boolean p2, p0, Landroid/car/app/radio/manager/RadioManager;->mRdsEnable:Z

    invoke-virtual {p0, p1, p2}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    :cond_7
    :goto_1
    return-void
.end method

.method protected onMcuKey(I)V
    .locals 3

    .line 116
    sget-object v0, Landroid/car/app/radio/manager/RadioManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMcuKey: keyValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onSourceChange(IILjava/lang/String;)V
    .locals 1

    .line 162
    sget-object p2, Landroid/car/app/radio/manager/RadioManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onSourceChange sourceTo="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/car/define/AppDefine;->getAppName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 p2, 0x10000

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    .line 165
    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mIsInMode:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 167
    iput-boolean p1, p0, Landroid/car/app/radio/manager/RadioManager;->mIsInMode:Z

    .line 168
    invoke-virtual {p0, p1, p1}, Landroid/car/app/radio/manager/RadioManager;->notifyClient(II)V

    :goto_0
    return-void
.end method

.method public registerClient(Landroid/os/Handler;)V
    .locals 2

    .line 135
    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    monitor-enter v0

    .line 136
    :try_start_0
    iget-object v1, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 137
    iget-object v1, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public requestRadioData()Landroid/car/define/RadioDefine$RadioData;
    .locals 4

    .line 244
    invoke-virtual {p0}, Landroid/car/app/radio/manager/RadioManager;->getCurrentSource()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v3, 0x10000

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Landroid/car/app/radio/manager/RadioManager;->mIsInMode:Z

    .line 245
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x2

    .line 246
    invoke-virtual {p0, v3, v1, v0}, Landroid/car/app/radio/manager/RadioManager;->request(IILandroid/os/Bundle;)I

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "arg_byte_array"

    .line 247
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 248
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 249
    iget-object v1, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    array-length v3, v0

    invoke-virtual {v1, v0, v2, v3}, Landroid/car/define/RadioDefine$RadioData;->readFromByteArray([BII)V

    .line 250
    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mRadioData:Landroid/car/define/RadioDefine$RadioData;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public setChangeFreqWhenBandTypeChanged(I)V
    .locals 1

    const/4 v0, 0x1

    .line 403
    iput-boolean v0, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeFreqWhenBandTypeChanged:Z

    .line 404
    iput p1, p0, Landroid/car/app/radio/manager/RadioManager;->mChangeToFreq:I

    return-void
.end method

.method public setRadioFreq(I)V
    .locals 1

    const/4 v0, 0x2

    .line 389
    invoke-virtual {p0, v0, v0, p1}, Landroid/car/app/radio/manager/RadioManager;->requestInt1(III)I

    return-void
.end method

.method public setSelectPtyIndex(I)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x3

    .line 385
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/app/radio/manager/RadioManager;->requestInt1(III)I

    return-void
.end method

.method public unregisterClient(Landroid/os/Handler;)V
    .locals 2

    .line 143
    iget-object v0, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    monitor-enter v0

    .line 144
    :try_start_0
    iget-object v1, p0, Landroid/car/app/radio/manager/RadioManager;->mClients:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 145
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
