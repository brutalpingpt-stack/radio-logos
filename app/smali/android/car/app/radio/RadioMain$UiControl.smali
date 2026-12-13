.class interface abstract Landroid/car/app/radio/RadioMain$UiControl;
.super Ljava/lang/Object;
.source "RadioMain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/RadioMain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "UiControl"
.end annotation


# virtual methods
.method public abstract initUI()Landroid/view/View;
.end method

.method public abstract onClickView(Landroid/view/View;)Z
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onEvent(II)V
.end method

.method public abstract onKeyDown(ILandroid/view/KeyEvent;)Z
.end method

.method public abstract onLongClickView(Landroid/view/View;)Z
.end method

.method public abstract onPause()V
.end method

.method public abstract onResume()V
.end method

.method public abstract refreshAreaText(I)V
.end method

.method public abstract refreshBaseInfo(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshFreqRange(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshPtyCurIndex(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshPtySelIndex(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshRdsEnable(Z)V
.end method

.method public abstract refreshRdsFlag(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshRdsString(Landroid/car/define/RadioDefine$RadioData;)V
.end method

.method public abstract refreshSubFreq(Landroid/car/define/RadioDefine$RadioData;)V
.end method
