.class public Landroid/car/ui/SeekBar;
.super Landroid/car/ui/AbsSeekBar;
.source "SeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ui/SeekBar$OnSeekBarChangeListener;
    }
.end annotation


# instance fields
.field private mOnSeekBarChangeListener:Landroid/car/ui/SeekBar$OnSeekBarChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0, p1, v0}, Landroid/car/ui/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 83
    sget v0, Landroid/car/ui/UiHideApi$R$attr;->seekBarStyle:I

    invoke-direct {p0, p1, p2, v0}, Landroid/car/ui/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/car/ui/AbsSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method onProgressRefresh(FZ)V
    .locals 1

    .line 92
    invoke-super {p0, p1, p2}, Landroid/car/ui/AbsSeekBar;->onProgressRefresh(FZ)V

    .line 94
    iget-object p1, p0, Landroid/car/ui/SeekBar;->mOnSeekBarChangeListener:Landroid/car/ui/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_0

    .line 95
    invoke-virtual {p0}, Landroid/car/ui/SeekBar;->getProgress()I

    move-result v0

    invoke-interface {p1, p0, v0, p2}, Landroid/car/ui/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/car/ui/SeekBar;IZ)V

    :cond_0
    return-void
.end method

.method onStartTrackingTouch()V
    .locals 1

    .line 114
    invoke-super {p0}, Landroid/car/ui/AbsSeekBar;->onStartTrackingTouch()V

    .line 115
    iget-object v0, p0, Landroid/car/ui/SeekBar;->mOnSeekBarChangeListener:Landroid/car/ui/SeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_0

    .line 116
    invoke-interface {v0, p0}, Landroid/car/ui/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/car/ui/SeekBar;)V

    :cond_0
    return-void
.end method

.method onStopTrackingTouch()V
    .locals 1

    .line 122
    invoke-super {p0}, Landroid/car/ui/AbsSeekBar;->onStopTrackingTouch()V

    .line 123
    iget-object v0, p0, Landroid/car/ui/SeekBar;->mOnSeekBarChangeListener:Landroid/car/ui/SeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_0

    .line 124
    invoke-interface {v0, p0}, Landroid/car/ui/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/car/ui/SeekBar;)V

    :cond_0
    return-void
.end method

.method public setOnSeekBarChangeListener(Landroid/car/ui/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    .line 109
    iput-object p1, p0, Landroid/car/ui/SeekBar;->mOnSeekBarChangeListener:Landroid/car/ui/SeekBar$OnSeekBarChangeListener;

    return-void
.end method
