.class public Landroid/car/app/radio/RadioMain;
.super Landroid/app/Activity;
.source "RadioMain.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/app/radio/RadioMain$UiControlBase;,
        Landroid/car/app/radio/RadioMain$UiControl;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RadioMain"


# instance fields
.field mCallbackHandler:Landroid/os/Handler;

.field mClickListener:Landroid/view/View$OnClickListener;

.field private mIsInit:Z

.field private mIsRootViewFitsSystemWindows:Z

.field mLongClickListener:Landroid/view/View$OnLongClickListener;

.field mRadioManager:Landroid/car/app/radio/manager/RadioManager;

.field private mRootView:Landroid/view/View;

.field private mUiControl:Landroid/car/app/radio/RadioMain$UiControl;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Landroid/car/app/radio/RadioMain;->mIsInit:Z

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Landroid/car/app/radio/RadioMain;->mIsRootViewFitsSystemWindows:Z

    .line 410
    new-instance v0, Landroid/car/app/radio/RadioMain$1;

    invoke-direct {v0, p0}, Landroid/car/app/radio/RadioMain$1;-><init>(Landroid/car/app/radio/RadioMain;)V

    iput-object v0, p0, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    .line 475
    new-instance v0, Landroid/car/app/radio/RadioMain$2;

    invoke-direct {v0, p0}, Landroid/car/app/radio/RadioMain$2;-><init>(Landroid/car/app/radio/RadioMain;)V

    iput-object v0, p0, Landroid/car/app/radio/RadioMain;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 519
    new-instance v0, Landroid/car/app/radio/RadioMain$3;

    invoke-direct {v0, p0}, Landroid/car/app/radio/RadioMain$3;-><init>(Landroid/car/app/radio/RadioMain;)V

    iput-object v0, p0, Landroid/car/app/radio/RadioMain;->mCallbackHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;
    .locals 0

    .line 31
    iget-object p0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    return-object p0
.end method

.method static isFmBand(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/16 v1, 0x9

    if-eq p0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0
.end method


# virtual methods
.method getRadioBaseInfoString(Landroid/car/define/RadioDefine$RadioData;)Ljava/lang/String;
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "BaseInfo: Band="

    .line 172
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", CurPos="

    .line 174
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MainFreq="

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method getRadioFreqInfoString(Landroid/car/define/RadioDefine$RadioData;)Ljava/lang/String;
    .locals 3

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "FreqInfo: "

    .line 184
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    .line 186
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method getRadioFreqRangeString(Landroid/car/define/RadioDefine$RadioData;)Ljava/lang/String;
    .locals 3

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "FreqRange: step="

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", min="

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", max="

    .line 206
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 209
    sget-object p1, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRadioFreqRangeString: sb="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method initUI()V
    .locals 5

    .line 89
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 90
    invoke-interface {v0}, Landroid/car/app/radio/RadioMain$UiControl;->initUI()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/RadioMain;->mRootView:Landroid/view/View;

    .line 91
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Landroid/car/app/radio/RadioMain;->mIsRootViewFitsSystemWindows:Z

    if-eqz v2, :cond_0

    .line 92
    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 95
    :cond_0
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v0}, Landroid/car/app/radio/manager/RadioManager;->requestRadioData()Landroid/car/define/RadioDefine$RadioData;

    move-result-object v0

    .line 96
    iget-object v2, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v2}, Landroid/car/app/radio/manager/RadioManager;->getRdsEnable()Z

    move-result v2

    if-eqz v0, :cond_1

    const/4 v3, 0x0

    .line 100
    invoke-virtual {p0, v1, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v4, 0x2

    .line 101
    invoke-virtual {p0, v4, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v4, 0x3

    .line 102
    invoke-virtual {p0, v4, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/16 v4, 0x8

    .line 103
    invoke-virtual {p0, v4, v2, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v2, 0x4

    .line 104
    invoke-virtual {p0, v2, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v2, 0x5

    .line 105
    invoke-virtual {p0, v2, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v2, 0x6

    .line 106
    invoke-virtual {p0, v2, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    const/4 v2, 0x7

    .line 107
    invoke-virtual {p0, v2, v3, v0}, Landroid/car/app/radio/RadioMain;->onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V

    .line 111
    :cond_1
    iput-boolean v1, p0, Landroid/car/app/radio/RadioMain;->mIsInit:Z

    return-void
.end method

.method public isInit()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Landroid/car/app/radio/RadioMain;->mIsInit:Z

    return v0
.end method

.method public onAttachedToWindow()V
    .locals 0

    .line 167
    invoke-super {p0}, Landroid/app/Activity;->onAttachedToWindow()V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 71
    sget-boolean v0, Landroid/car/base/AppHelper;->BACK_EXIT_SRC:Z

    if-eqz v0, :cond_0

    .line 72
    invoke-static {p0}, Landroid/car/base/AppHelper;->enterEmptySource(Landroid/content/Context;)V

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0}, Landroid/car/app/radio/RadioMain;->finish()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 44
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    invoke-static {p0}, Landroid/car/utils/WidgetUtils;->setStatusBarTranslucent(Landroid/app/Activity;)V

    .line 48
    invoke-static {}, Landroid/car/app/radio/manager/RadioManager;->getInstance()Landroid/car/app/radio/manager/RadioManager;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-static {p0}, Landroid/car/app/radio/RadioUiFactory;->createUiControler(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;

    move-result-object p1

    iput-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    .line 51
    invoke-virtual {p0}, Landroid/car/app/radio/RadioMain;->initUI()V

    .line 53
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mCallbackHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/car/app/radio/manager/RadioManager;->registerClient(Landroid/os/Handler;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 2

    .line 154
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    invoke-interface {v0}, Landroid/car/app/radio/RadioMain$UiControl;->onDestroy()V

    .line 156
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    iget-object v1, p0, Landroid/car/app/radio/RadioMain;->mCallbackHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/car/app/radio/manager/RadioManager;->unregisterClient(Landroid/os/Handler;)V

    .line 157
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 402
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    invoke-interface {v0, p1, p2}, Landroid/car/app/radio/RadioMain$UiControl;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 404
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 59
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNewIntent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const-string v1, "finish"

    .line 60
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {p0}, Landroid/car/app/radio/RadioMain;->finish()V

    .line 65
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    invoke-static {p0}, Lpt/clovi/Ui;->onPause(Landroid/app/Activity;)V

    .line 141
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    invoke-interface {v0}, Landroid/car/app/radio/RadioMain$UiControl;->onPause()V

    .line 143
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 116
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onPostCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-super {p0, p1}, Landroid/app/Activity;->onPostCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method onRadioChanged(IILandroid/car/define/RadioDefine$RadioData;)V
    .locals 1

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 266
    iget-object p3, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p3, :cond_2

    .line 267
    invoke-interface {p3, p1, p2}, Landroid/car/app/radio/RadioMain$UiControl;->onEvent(II)V

    goto :goto_1

    .line 256
    :pswitch_0
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 257
    :goto_0
    invoke-interface {p1, p2}, Landroid/car/app/radio/RadioMain$UiControl;->refreshRdsEnable(Z)V

    goto :goto_1

    .line 251
    :pswitch_1
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 252
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshPtySelIndex(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 246
    :pswitch_2
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 247
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshPtyCurIndex(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 241
    :pswitch_3
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 242
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshRdsString(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 236
    :pswitch_4
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 237
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshRdsFlag(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 231
    :pswitch_5
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 232
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshFreqRange(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 226
    :pswitch_6
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 227
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshSubFreq(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 221
    :pswitch_7
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 222
    invoke-interface {p1, p3}, Landroid/car/app/radio/RadioMain$UiControl;->refreshBaseInfo(Landroid/car/define/RadioDefine$RadioData;)V

    goto :goto_1

    .line 217
    :pswitch_8
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    iget-object p2, p0, Landroid/car/app/radio/RadioMain;->mCallbackHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/car/app/radio/manager/RadioManager;->unregisterClient(Landroid/os/Handler;)V

    .line 218
    invoke-virtual {p0}, Landroid/car/app/radio/RadioMain;->finish()V

    goto :goto_1

    .line 261
    :cond_1
    iget-object p1, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    if-eqz p1, :cond_2

    .line 262
    invoke-interface {p1, p2}, Landroid/car/app/radio/RadioMain$UiControl;->refreshAreaText(I)V

    :cond_2
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onRestart()V
    .locals 2

    .line 128
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onRestart"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 134
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mUiControl:Landroid/car/app/radio/RadioMain$UiControl;

    invoke-interface {v0}, Landroid/car/app/radio/RadioMain$UiControl;->onResume()V

    invoke-static {p0}, Lpt/clovi/Ui;->skin(Landroid/app/Activity;)V

    :try_start_cl
    invoke-static {}, Landroid/car/app/radio/manager/RadioManager;->getInstance()Landroid/car/app/radio/manager/RadioManager;

    move-result-object v0

    if-eqz v0, :skip_cl

    invoke-virtual {v0}, Landroid/car/app/radio/manager/RadioManager;->getCurrentSource()I

    move-result v1

    const/high16 v2, 0x10000

    if-eq v1, v2, :skip_cl

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.car.app.radio"

    const-string v2, "android.car.app.radio.RadioMain"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Landroid/car/app/radio/CloviBack;

    invoke-direct {v1, p0}, Landroid/car/app/radio/CloviBack;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :try_end_cl
    .catch Ljava/lang/Throwable; {:try_start_cl .. :try_end_cl} :skip_cl

    :skip_cl
    .line 136
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 122
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onStart"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 148
    sget-object v0, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v1, "onStop"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method setPtyIndex(I)V
    .locals 1

    .line 274
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/manager/RadioManager;->setSelectPtyIndex(I)V

    return-void
.end method

.method setRadioFreq(I)V
    .locals 1

    .line 278
    iget-object v0, p0, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/manager/RadioManager;->setRadioFreq(I)V

    return-void
.end method

.method public setRootViewFitsSystemWindows(Z)V
    .locals 0

    .line 85
    iput-boolean p1, p0, Landroid/car/app/radio/RadioMain;->mIsRootViewFitsSystemWindows:Z

    return-void
.end method
