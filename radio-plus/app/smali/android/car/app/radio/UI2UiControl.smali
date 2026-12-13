.class public Landroid/car/app/radio/UI2UiControl;
.super Landroid/car/app/radio/RadioMain$UiControlBase;
.source "UI2UiControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/app/radio/UI2UiControl$PtyListAdapter;,
        Landroid/car/app/radio/UI2UiControl$FlagState;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "UI2UiControl"


# instance fields
.field SEEK_STATE_TEXT:[Ljava/lang/String;

.field private ViewClickEvent:Landroid/view/View$OnClickListener;

.field private ViewClickLongEvent:Landroid/view/View$OnLongClickListener;

.field private currentFreqAfter:I

.field private currentFreqBefore:I

.field mBarEnterAnimation:Landroid/view/animation/Animation;

.field mBarExitAnimation:Landroid/view/animation/Animation;

.field mCurrentMainFreq:I

.field mFlagCircleView:Landroid/view/View;

.field mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

.field mFlagLocView:Landroid/view/View;

.field mFlagSeekStateView:Landroid/car/ui/ShadowTextView;

.field mFlagStView:Landroid/view/View;

.field private mFrepRule:Landroid/widget/SeekBar;

.field private final mFreqImgArr:[I

.field mFreqMax:I

.field mFreqMin:I

.field mFreqRuleBg:Landroid/widget/ImageView;

.field mFreqStep:I

.field private mHandle:Landroid/os/Handler;

.field private mIsFm:Z

.field mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mManFreqView:Landroid/car/app/radio/ImageNumberView;

.field private mMoveX:F

.field private mMoveY:F

.field mPtyBtnClickListener:Landroid/view/View$OnClickListener;

.field mPtyListDlg:Landroid/app/Dialog;

.field mRadioMain:Landroid/car/app/radio/RadioMain;

.field mRdsAfFlag:Landroid/view/View;

.field mRdsBtn:Landroid/view/View;

.field mRdsBtnBar:Landroid/view/View;

.field mRdsEnable:Z

.field mRdsFlagBar:Landroid/view/View;

.field mRdsPsName:Landroid/widget/TextView;

.field mRdsPtyFlag:Landroid/view/View;

.field mRdsPtyName:Landroid/widget/TextView;

.field mRdsPtySelName:Landroid/widget/TextView;

.field mRdsTaFlag:Landroid/view/View;

.field mRdsTpFlag:Landroid/view/View;

.field mShadowColor:I

.field mShadowSize:F

.field mStBtn:Landroid/widget/ImageView;

.field private mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

.field mSubFreqNumber:Ljava/lang/String;

.field private mTextBandType:Landroid/widget/TextView;

.field private mTextBandUnit:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/car/app/radio/RadioMain;)V
    .locals 2

    .line 177
    invoke-direct {p0}, Landroid/car/app/radio/RadioMain$UiControlBase;-><init>()V

    const/16 v0, 0xb

    .line 46
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqImgArr:[I

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    .line 79
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mShadowColor:I

    const/4 v1, 0x0

    .line 80
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mShadowSize:F

    .line 81
    sget-object v1, Landroid/car/define/RadioDefine;->SEEK_STATE_TEXT_ARRAY:[Ljava/lang/String;

    iput-object v1, p0, Landroid/car/app/radio/UI2UiControl;->SEEK_STATE_TEXT:[Ljava/lang/String;

    .line 83
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mCurrentMainFreq:I

    const/16 v1, 0x222e

    .line 87
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    const/16 v1, 0x2a30

    .line 88
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMax:I

    const/16 v1, 0x32

    .line 89
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    .line 94
    new-instance v1, Landroid/car/app/radio/UI2UiControl$1;

    invoke-direct {v1, p0}, Landroid/car/app/radio/UI2UiControl$1;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    iput-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mPtyBtnClickListener:Landroid/view/View$OnClickListener;

    .line 108
    new-instance v1, Landroid/car/app/radio/UI2UiControl$2;

    invoke-direct {v1, p0}, Landroid/car/app/radio/UI2UiControl$2;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    iput-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    const/4 v1, 0x6

    .line 119
    new-array v1, v1, [Landroid/car/app/radio/SubFreqLayout;

    iput-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const/4 v1, 0x1

    .line 124
    iput-boolean v1, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    .line 130
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->currentFreqBefore:I

    .line 131
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->currentFreqAfter:I

    .line 133
    new-instance v0, Landroid/car/app/radio/UI2UiControl$3;

    invoke-direct {v0, p0}, Landroid/car/app/radio/UI2UiControl$3;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->ViewClickLongEvent:Landroid/view/View$OnLongClickListener;

    .line 150
    new-instance v0, Landroid/car/app/radio/UI2UiControl$4;

    invoke-direct {v0, p0}, Landroid/car/app/radio/UI2UiControl$4;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->ViewClickEvent:Landroid/view/View$OnClickListener;

    .line 164
    new-instance v0, Landroid/car/app/radio/UI2UiControl$5;

    invoke-direct {v0, p0}, Landroid/car/app/radio/UI2UiControl$5;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mHandle:Landroid/os/Handler;

    .line 178
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    .line 181
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mHandle:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/car/app/radio/manager/RadioManager;->registerClient(Landroid/os/Handler;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0600bd
        0x7f0600be
        0x7f0600bf
        0x7f0600c0
        0x7f0600c1
        0x7f0600c2
        0x7f0600c3
        0x7f0600c4
        0x7f0600c5
        0x7f0600c6
        0x7f0600c7
    .end array-data
.end method

.method static synthetic access$000(Landroid/car/app/radio/UI2UiControl;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    return p0
.end method

.method static synthetic access$100(Landroid/car/app/radio/UI2UiControl;)Landroid/car/app/radio/ImageNumberView;
    .locals 0

    .line 41
    iget-object p0, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    return-object p0
.end method

.method static synthetic access$200(Landroid/car/app/radio/UI2UiControl;)Landroid/widget/SeekBar;
    .locals 0

    .line 41
    iget-object p0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$302(Landroid/car/app/radio/UI2UiControl;I)I
    .locals 0

    .line 41
    iput p1, p0, Landroid/car/app/radio/UI2UiControl;->currentFreqBefore:I

    return p1
.end method

.method static synthetic access$402(Landroid/car/app/radio/UI2UiControl;I)I
    .locals 0

    .line 41
    iput p1, p0, Landroid/car/app/radio/UI2UiControl;->currentFreqAfter:I

    return p1
.end method

.method private setSelectFreq(I)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 572
    :goto_0
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 573
    sget-object v2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSelectFreq   index="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    sget-object v2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSelectFreq   i="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v1, p1, :cond_0

    .line 577
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    .line 579
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f040013

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 580
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 582
    :cond_0
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    .line 584
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f04000d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 585
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method private setShowLocalView(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 527
    :goto_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagLocView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 528
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagStView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setShowRdsBtnBar(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 928
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mBarEnterAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 929
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 931
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mBarExitAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 932
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setShowRdsButton(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 943
    :goto_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtn:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setSubFreq(III)V
    .locals 5

    .line 712
    invoke-static {p1}, Landroid/car/app/radio/RadioMain;->isFmBand(I)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 716
    div-int/lit8 p1, p3, 0x64

    .line 717
    rem-int/lit8 p3, p3, 0x64

    const v2, 0x7f090019

    .line 720
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v1

    const-string p1, "%d.%02d"

    invoke-static {v3, p1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const v2, 0x7f090017

    .line 723
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v1, v0

    const-string p3, "%d"

    invoke-static {p1, p3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-ltz p2, :cond_1

    .line 726
    iget-object p3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v0, p3

    if-ge p2, v0, :cond_1

    aget-object p3, p3, p2

    if-eqz p3, :cond_1

    .line 727
    sget-object p3, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSubFreq    FreqText="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    iget-object p3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object p3, p3, p2

    invoke-virtual {p3, v2}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 729
    iget-object p3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object p2, p3, p2

    invoke-virtual {p2, p1}, Landroid/car/app/radio/SubFreqLayout;->setFreqText(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private updateFlagView(Landroid/view/View;Landroid/car/app/radio/UI2UiControl$FlagState;)V
    .locals 3

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_0

    .line 788
    :cond_0
    sget-object v0, Landroid/car/app/radio/UI2UiControl$7;->$SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I

    invoke-virtual {p2}, Landroid/car/app/radio/UI2UiControl$FlagState;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_3

    const/4 v0, 0x2

    const/4 v2, 0x0

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    goto :goto_0

    .line 798
    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 799
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 794
    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    const/4 p2, 0x4

    .line 795
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 790
    :cond_3
    iget-object p2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {p1, p2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 791
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method findViewById(I)Landroid/view/View;
    .locals 1

    .line 186
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/RadioMain;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method getFlagState(ZZ)Landroid/car/app/radio/UI2UiControl$FlagState;
    .locals 0

    if-nez p1, :cond_0

    .line 759
    sget-object p1, Landroid/car/app/radio/UI2UiControl$FlagState;->HIDE:Landroid/car/app/radio/UI2UiControl$FlagState;

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    sget-object p1, Landroid/car/app/radio/UI2UiControl$FlagState;->FLASH:Landroid/car/app/radio/UI2UiControl$FlagState;

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/car/app/radio/UI2UiControl$FlagState;->SHOW:Landroid/car/app/radio/UI2UiControl$FlagState;

    :goto_0
    return-object p1
.end method

.method getPtyName(I)Ljava/lang/String;
    .locals 1

    if-ltz p1, :cond_0

    .line 825
    sget-object v0, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 826
    sget-object v0, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method getResources()Landroid/content/res/Resources;
    .locals 1

    .line 190
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v0}, Landroid/car/app/radio/RadioMain;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method getWindow()Landroid/view/Window;
    .locals 1

    .line 194
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v0}, Landroid/car/app/radio/RadioMain;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method initFlagView()V
    .locals 3

    .line 402
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f040018

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 403
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05001b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 405
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mShadowColor:I

    .line 406
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mShadowSize:F

    .line 408
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyFlag:Landroid/view/View;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 409
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTaFlag:Landroid/view/View;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 410
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsAfFlag:Landroid/view/View;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 411
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTpFlag:Landroid/view/View;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 413
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPsName:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 414
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyName:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 415
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtySelName:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 417
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagCircleView:Landroid/view/View;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    .line 419
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagSeekStateView:Landroid/car/ui/ShadowTextView;

    invoke-virtual {p0, v2, v0, v1}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    return-void
.end method

.method initPtyListDlg2()V
    .locals 6

    .line 884
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    if-nez v0, :cond_2

    .line 885
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    const v2, 0x1030071

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    .line 886
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    const v1, 0x7f080008

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 888
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    const v1, 0x7f070034

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridLayout;

    .line 890
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x1

    .line 891
    :goto_0
    sget-object v3, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    array-length v3, v3

    const/4 v4, 0x0

    const v5, 0x7f080009

    if-ge v2, v3, :cond_0

    .line 892
    invoke-virtual {v1, v5, v0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 894
    sget-object v4, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 895
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 896
    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mPtyBtnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 897
    invoke-virtual {v0, v3}, Landroid/widget/GridLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 900
    :cond_0
    invoke-virtual {v1, v5, v0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const-string v2, "EXIT"

    .line 902
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, -0x1

    .line 903
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 904
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mPtyBtnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 905
    invoke-virtual {v0, v1}, Landroid/widget/GridLayout;->addView(Landroid/view/View;)V

    .line 906
    invoke-virtual {v1}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/GridLayout$LayoutParams;

    const/4 v2, 0x5

    .line 907
    invoke-static {v2}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v2

    iput-object v2, v0, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    .line 908
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 910
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 911
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x11

    .line 913
    invoke-virtual {v0, v2}, Landroid/view/Window;->setGravity(I)V

    .line 915
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-static {v2}, Landroid/car/app/radio/DimentUtil;->getScreenSize(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v2

    .line 916
    iget v2, v2, Landroid/graphics/Point;->x:I

    const/16 v3, 0x320

    if-ge v2, v3, :cond_1

    const/16 v2, 0x1f4

    .line 917
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 v2, 0x190

    .line 918
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    :cond_1
    const v2, 0x3f59999a    # 0.85f

    .line 921
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 922
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public initUI()Landroid/view/View;
    .locals 12

    .line 204
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqImgArr:[I

    .line 206
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    const v2, 0x7f08000e

    invoke-virtual {v1, v2}, Landroid/car/app/radio/RadioMain;->setContentView(I)V

    const v1, 0x7f070026

    .line 208
    invoke-virtual {p0, v1}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 209
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    const/high16 v3, 0x7f010000

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    iput-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mBarEnterAnimation:Landroid/view/animation/Animation;

    .line 210
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    const v3, 0x7f010001

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    iput-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mBarExitAnimation:Landroid/view/animation/Animation;

    .line 211
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

    .line 212
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v3, v4}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 213
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/view/animation/AlphaAnimation;->setRepeatCount(I)V

    .line 214
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagFlashAnim:Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/view/animation/AlphaAnimation;->setRepeatMode(I)V

    .line 217
    :try_start_0
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v4, v4, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-static {v2, v4, v5}, Landroid/car/utils/WidgetUtils;->setButtonsClickListener(Landroid/view/View;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    const v2, 0x7f07000e

    .line 222
    invoke-virtual {p0, v2}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 223
    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v4, v4, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v4, v4, Landroid/car/app/radio/RadioMain;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v2, 0x7f07000d

    .line 227
    invoke-virtual {p0, v2}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 228
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    new-instance v5, Landroid/car/app/radio/CloviEdit;

    invoke-direct {v5}, Landroid/car/app/radio/CloviEdit;-><init>()V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v4, 0x7f070007

    .line 231
    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 232
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v4, 0x7f070008

    .line 236
    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 237
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v5, v5, Landroid/car/app/radio/RadioMain;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v4, 0x7f070006

    .line 240
    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 241
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->ViewClickEvent:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->ViewClickLongEvent:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v4, 0x7f070027

    .line 245
    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/ImageNumberView;

    iput-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    .line 246
    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    invoke-virtual {v4, v0}, Landroid/car/app/radio/ImageNumberView;->setImageResList([I)V

    new-instance v0, Landroid/car/app/radio/CloviEdit;

    invoke-direct {v0}, Landroid/car/app/radio/CloviEdit;-><init>()V

    invoke-virtual {v4, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 248
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f07003c

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    const/4 v5, 0x0

    aput-object v4, v0, v5

    .line 249
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f07003d

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    const/4 v6, 0x1

    aput-object v4, v0, v6

    .line 250
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f07003e

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    aput-object v4, v0, v3

    .line 251
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f07003f

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    const/4 v7, 0x3

    aput-object v4, v0, v7

    .line 252
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f070040

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    const/4 v8, 0x4

    aput-object v4, v0, v8

    .line 253
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    const v4, 0x7f070041

    invoke-virtual {p0, v4}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/car/app/radio/SubFreqLayout;

    const/4 v9, 0x5

    aput-object v4, v0, v9

    .line 255
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f020001

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    const/4 v4, 0x0

    .line 257
    :goto_0
    iget-object v10, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v10, v10

    if-ge v4, v10, :cond_0

    .line 258
    aget v10, v0, v4

    invoke-direct {p0, v5, v4, v10}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 260
    iget-object v10, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v10, v10, v4

    iget-object v11, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object v11, v11, Landroid/car/app/radio/RadioMain;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v10, v11}, Landroid/car/app/radio/SubFreqLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 264
    :cond_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v5

    const v4, 0x7f09001a

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 265
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v5

    const v4, 0x7f090017

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 266
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v6

    const v10, 0x7f09001b

    invoke-virtual {v0, v10}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 267
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v6

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 268
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v3

    const v6, 0x7f09001c

    invoke-virtual {v0, v6}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 269
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v3

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 270
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v7

    const v3, 0x7f09001d

    invoke-virtual {v0, v3}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 271
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v7

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 272
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v8

    const v3, 0x7f09001e

    invoke-virtual {v0, v3}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 273
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v8

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    .line 274
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v9

    const v3, 0x7f09001f

    invoke-virtual {v0, v3}, Landroid/car/app/radio/SubFreqLayout;->setIndexTextRes(I)V

    .line 275
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v0, v0, v9

    invoke-virtual {v0, v4}, Landroid/car/app/radio/SubFreqLayout;->setHzTextRes(I)V

    const v0, 0x7f070020

    .line 277
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mTextBandType:Landroid/widget/TextView;

    const v0, 0x7f070022

    .line 278
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mTextBandUnit:Landroid/widget/TextView;

    const v0, 0x7f070018

    .line 280
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagStView:Landroid/view/View;

    const v0, 0x7f070038

    .line 281
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mStBtn:Landroid/widget/ImageView;

    const v0, 0x7f070013

    .line 282
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagCircleView:Landroid/view/View;

    const v0, 0x7f070016

    .line 283
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagLocView:Landroid/view/View;

    const v0, 0x7f070017

    .line 284
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/car/ui/ShadowTextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagSeekStateView:Landroid/car/ui/ShadowTextView;

    .line 286
    invoke-virtual {p0, v2}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtn:Landroid/view/View;

    .line 287
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtn:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f070029

    .line 288
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    const v0, 0x7f07002c

    .line 289
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsFlagBar:Landroid/view/View;

    const v0, 0x7f070035

    .line 290
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyName:Landroid/widget/TextView;

    const v0, 0x7f070036

    .line 291
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtySelName:Landroid/widget/TextView;

    const v0, 0x7f070031

    .line 292
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPsName:Landroid/widget/TextView;

    const v0, 0x7f07002e

    .line 294
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTaFlag:Landroid/view/View;

    const v0, 0x7f07002b

    .line 295
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsAfFlag:Landroid/view/View;

    const v0, 0x7f07002f

    .line 296
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTpFlag:Landroid/view/View;

    const v0, 0x7f07002d

    .line 297
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyFlag:Landroid/view/View;

    const v0, 0x7f07001e

    .line 298
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f07001d

    .line 301
    invoke-virtual {p0, v0}, Landroid/car/app/radio/UI2UiControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    .line 302
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    iget v2, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMax:I

    iget v3, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 315
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    new-instance v2, Landroid/car/app/radio/UI2UiControl$6;

    invoke-direct {v2, p0}, Landroid/car/app/radio/UI2UiControl$6;-><init>(Landroid/car/app/radio/UI2UiControl;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 391
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->initFlagView()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 394
    sget-object v2, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-object v1
.end method

.method public onClickView(Landroid/view/View;)Z
    .locals 2

    .line 846
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    return v1

    .line 848
    :pswitch_0
    iget-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    if-eqz p1, :cond_1

    .line 849
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    .line 850
    :cond_0
    invoke-direct {p0, v1}, Landroid/car/app/radio/UI2UiControl;->setShowRdsBtnBar(Z)V

    goto :goto_0

    .line 854
    :pswitch_1
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->initPtyListDlg2()V

    .line 855
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x7f07000c
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onEvent(II)V
    .locals 0

    return-void
.end method

.method public onLongClickView(Landroid/view/View;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public refreshAreaText(I)V
    .locals 0

    return-void
.end method

.method refreshBandType(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 7

    .line 591
    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->refreshFlag(Landroid/car/define/RadioDefine$RadioData;)V

    .line 593
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 594
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    sub-int v2, v0, v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 595
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    .line 596
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    .line 598
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 599
    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mCurrentMainFreq:I

    .line 600
    invoke-static {p1}, Landroid/car/app/radio/RadioMain;->isFmBand(I)Z

    move-result p1

    .line 602
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    if-eqz v3, :cond_1

    if-eqz p1, :cond_0

    .line 605
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    div-int/lit8 v5, v0, 0x64

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    rem-int/lit8 v0, v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v4

    const-string v0, "%d.%02d"

    invoke-static {p1, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 607
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 610
    :goto_0
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "refreshBandType   mManFreqView="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/ImageNumberView;->setNumber(Ljava/lang/String;)V

    .line 614
    :cond_1
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "refreshBandType   freqCurrentMin="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "refreshBandType   freqCurrentMax="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x1964

    if-ne v1, p1, :cond_2

    const/16 v0, 0x1ce8

    if-ne v2, v0, :cond_2

    .line 620
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f06005c

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_1

    :cond_2
    const/16 v0, 0x1db0

    if-ne v1, v0, :cond_3

    const/16 v0, 0x2328

    if-ne v2, v0, :cond_3

    .line 623
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f06005e

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_3
    const v0, 0x7f060060

    const/16 v3, 0x2a30

    const/16 v4, 0x222e

    if-ne v1, v4, :cond_4

    if-ne v2, v3, :cond_4

    .line 626
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_4
    const/16 v5, 0x20a

    if-ne v1, v5, :cond_5

    const/16 v6, 0x654

    if-ne v2, v6, :cond_5

    .line 628
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f060001

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_5
    if-ne v1, v5, :cond_6

    const/16 v5, 0x65d

    if-ne v2, v5, :cond_6

    .line 630
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f060002

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_6
    const/16 v5, 0x212

    if-ne v1, v5, :cond_7

    const/16 v5, 0x6ae

    if-ne v2, v5, :cond_7

    .line 632
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f060003

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_7
    if-ne v1, p1, :cond_8

    if-ne v2, v3, :cond_8

    .line 635
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const v0, 0x7f06005a

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_8
    if-ne v1, v4, :cond_9

    const/16 p1, 0x2a26

    if-ne v2, p1, :cond_9

    .line 638
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_9
    :goto_1
    return-void
.end method

.method public refreshBaseInfo(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 9

    .line 467
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 468
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v1}, Landroid/car/app/radio/RadioMain;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 470
    sget-object v1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window   width="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    sget-object v1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window   height="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 474
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 477
    sget-object v2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "refreshBaseInfo: bandType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->isFmBand(I)Z

    move-result v2

    .line 480
    iget-boolean v3, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    if-eq v3, v2, :cond_0

    .line 481
    iput-boolean v2, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    .line 484
    :cond_0
    iput v1, p0, Landroid/car/app/radio/UI2UiControl;->mCurrentMainFreq:I

    const/4 v3, 0x0

    .line 487
    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_2

    if-eqz v2, :cond_1

    .line 490
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    div-int/lit8 v5, v1, 0x64

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v6

    rem-int/lit8 v5, v1, 0x64

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v7

    const-string v5, "%d.%02d"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 492
    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    :goto_0
    move-object v3, v2

    .line 495
    sget-object v2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "refreshBaseInfo   str="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    iput-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqNumber:Ljava/lang/String;

    .line 497
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mManFreqView:Landroid/car/app/radio/ImageNumberView;

    invoke-virtual {v2, v3}, Landroid/car/app/radio/ImageNumberView;->setNumber(Ljava/lang/String;)V

    .line 501
    :cond_2
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    invoke-virtual {p0, v3, v2}, Landroid/car/app/radio/UI2UiControl;->setSelectSixFreq(Ljava/lang/String;I)V

    .line 503
    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->showFreqRuleBackground(Landroid/car/define/RadioDefine$RadioData;)V

    .line 505
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    if-eqz v2, :cond_3

    .line 506
    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    sub-int/2addr v2, v7

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 509
    :cond_3
    iget-boolean v1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    if-eqz v1, :cond_4

    const/4 v6, 0x1

    :cond_4
    invoke-virtual {p0, v6}, Landroid/car/app/radio/UI2UiControl;->setShowRdsInfo(Z)V

    if-ltz v0, :cond_5

    .line 511
    sget-object v1, Landroid/car/define/RadioDefine;->BAND_TYPE_STRING_LIST:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_5

    .line 513
    sget-object v1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/car/define/RadioDefine;->BAND_TYPE_STRING_LIST:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mTextBandType:Landroid/widget/TextView;

    sget-object v2, Landroid/car/define/RadioDefine;->BAND_TYPE_STRING_LIST:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    :cond_5
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mTextBandUnit:Landroid/widget/TextView;

    iget-boolean v1, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    if-eqz v1, :cond_6

    const-string v1, "MHz"

    goto :goto_1

    :cond_6
    const-string v1, "KHz"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->refreshFlag(Landroid/car/define/RadioDefine$RadioData;)V

    .line 522
    iget-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mIsFm:Z

    invoke-direct {p0, p1}, Landroid/car/app/radio/UI2UiControl;->setShowLocalView(Z)V

    return-void
.end method

.method public refreshFlag(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 5

    .line 663
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    .line 664
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    if-ltz p1, :cond_0

    .line 667
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->SEEK_STATE_TEXT:[Ljava/lang/String;

    array-length v2, v1

    if-ge p1, v2, :cond_0

    .line 668
    aget-object p1, v1, p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const/4 v1, 0x0

    .line 671
    invoke-static {v0, v1}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v2

    const/4 v3, 0x1

    .line 672
    invoke-static {v0, v3}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v3

    const/4 v4, 0x2

    .line 673
    invoke-static {v0, v4}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v0

    .line 675
    iget-object v4, p0, Landroid/car/app/radio/UI2UiControl;->mFlagStView:Landroid/view/View;

    check-cast v4, Landroid/car/ui/ShadowTextView;

    if-eqz v2, :cond_1

    const v2, 0x7f09002e

    goto :goto_1

    :cond_1
    const v2, 0x7f090022

    .line 676
    :goto_1
    invoke-virtual {v4, v2}, Landroid/car/ui/ShadowTextView;->setText(I)V

    .line 678
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mFlagCircleView:Landroid/view/View;

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x4

    :goto_2
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 680
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mFlagLocView:Landroid/view/View;

    check-cast v1, Landroid/car/ui/ShadowTextView;

    if-eqz v0, :cond_3

    const v0, 0x7f090029

    goto :goto_3

    :cond_3
    const v0, 0x7f09002c

    .line 681
    :goto_3
    invoke-virtual {v1, v0}, Landroid/car/ui/ShadowTextView;->setText(I)V

    .line 683
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFlagSeekStateView:Landroid/car/ui/ShadowTextView;

    invoke-virtual {v0, p1}, Landroid/car/ui/ShadowTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public refreshFreqRange(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 3

    .line 738
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    .line 739
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    iput v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMax:I

    .line 740
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    iput p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    .line 741
    iget p1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMax:I

    iget v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    sub-int/2addr p1, v0

    .line 750
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 751
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshFreqRange   range="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshFreqRange   mFreqMin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshFreqRange   mFreqMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 754
    sget-object p1, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshFreqRange   mFreqStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/app/radio/UI2UiControl;->mFreqStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public refreshPtyCurIndex(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 1

    .line 814
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    .line 815
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyName:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->getPtyName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public refreshPtySelIndex(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 1

    .line 820
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    .line 821
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtySelName:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->getPtyName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public refreshRdsEnable(Z)V
    .locals 3

    .line 833
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshRdsEnable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    iput-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    .line 835
    iget-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    invoke-direct {p0, p1}, Landroid/car/app/radio/UI2UiControl;->setShowRdsButton(Z)V

    .line 836
    iget-boolean p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsEnable:Z

    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->setShowRdsInfo(Z)V

    return-void
.end method

.method public refreshRdsFlag(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 8

    .line 764
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    const/4 v0, 0x0

    .line 766
    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v0

    const/4 v1, 0x1

    .line 767
    invoke-static {p1, v1}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v2

    const/4 v3, 0x2

    .line 768
    invoke-static {p1, v3}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v3

    const/4 v4, 0x3

    .line 769
    invoke-static {p1, v4}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v4

    const/4 v5, 0x4

    .line 770
    invoke-static {p1, v5}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v5

    const/4 v6, 0x5

    .line 771
    invoke-static {p1, v6}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result v6

    const/4 v7, 0x6

    .line 772
    invoke-static {p1, v7}, Landroid/car/utils/NumberUtils;->testBit(II)Z

    move-result p1

    .line 774
    invoke-virtual {p0, v0, v4}, Landroid/car/app/radio/UI2UiControl;->getFlagState(ZZ)Landroid/car/app/radio/UI2UiControl$FlagState;

    move-result-object v0

    .line 775
    invoke-virtual {p0, v2, v5}, Landroid/car/app/radio/UI2UiControl;->getFlagState(ZZ)Landroid/car/app/radio/UI2UiControl$FlagState;

    move-result-object v2

    .line 776
    invoke-virtual {p0, v3, p1}, Landroid/car/app/radio/UI2UiControl;->getFlagState(ZZ)Landroid/car/app/radio/UI2UiControl$FlagState;

    move-result-object p1

    .line 777
    invoke-virtual {p0, v6, v1}, Landroid/car/app/radio/UI2UiControl;->getFlagState(ZZ)Landroid/car/app/radio/UI2UiControl$FlagState;

    move-result-object v1

    .line 779
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mRdsAfFlag:Landroid/view/View;

    invoke-direct {p0, v3, v0}, Landroid/car/app/radio/UI2UiControl;->updateFlagView(Landroid/view/View;Landroid/car/app/radio/UI2UiControl$FlagState;)V

    .line 780
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTaFlag:Landroid/view/View;

    invoke-direct {p0, v0, v2}, Landroid/car/app/radio/UI2UiControl;->updateFlagView(Landroid/view/View;Landroid/car/app/radio/UI2UiControl$FlagState;)V

    .line 781
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyFlag:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Landroid/car/app/radio/UI2UiControl;->updateFlagView(Landroid/view/View;Landroid/car/app/radio/UI2UiControl$FlagState;)V

    .line 782
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsTpFlag:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Landroid/car/app/radio/UI2UiControl;->updateFlagView(Landroid/view/View;Landroid/car/app/radio/UI2UiControl$FlagState;)V

    return-void
.end method

.method public refreshRdsString(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 2

    iget-object v1, p1, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPsName:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    invoke-static {v0, v1}, Lpt/clovi/Names;->learn(ILjava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->refreshSubFreq(Landroid/car/define/RadioDefine$RadioData;)V

    return-void
.end method

.method public refreshSubFreq(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 3

    .line 688
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 689
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 690
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 691
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    const/4 v2, 0x2

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 692
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    const/4 v2, 0x3

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 693
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    const/4 v2, 0x4

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 694
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    const/4 v2, 0x5

    invoke-direct {p0, v0, v2, v1}, Landroid/car/app/radio/UI2UiControl;->setSubFreq(III)V

    .line 696
    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl;->refreshBandType(Landroid/car/define/RadioDefine$RadioData;)V

    .line 698
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshSubFreq   min="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshSubFreq   max="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method setContentView(I)V
    .locals 1

    .line 198
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/RadioMain;->setContentView(I)V

    return-void
.end method

.method setSelectFreqNumber(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 449
    :goto_0
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v3, v3

    if-ge v1, v3, :cond_1

    .line 451
    sget-object v3, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setSelectFreqNumber   getFreqText="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v5, v5, v1

    invoke-virtual {v5}, Landroid/car/app/radio/SubFreqLayout;->getFreqText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    sget-object v3, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setSelectFreqNumber   number="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/car/app/radio/SubFreqLayout;->getFreqText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    if-nez v2, :cond_0

    .line 455
    sget-object v2, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    const-string v3, "setSelectFreqNumber   equals"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    invoke-virtual {v2, v4}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    const/4 v2, 0x1

    goto :goto_1

    .line 459
    :cond_0
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v3, v3, v1

    invoke-virtual {v3, v0}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setSelectSixFreq(Ljava/lang/String;I)V
    .locals 7

    .line 534
    sget-object v0, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSelectSixFreq: curPos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 537
    :goto_0
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v3, v2

    const v4, 0x7f04000d

    if-ge v1, v3, :cond_0

    .line 538
    aget-object v2, v2, v1

    invoke-virtual {v2, v0}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    .line 540
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 541
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v2, v2, v1

    iget-object v2, v2, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-nez p2, :cond_2

    const/4 p2, 0x0

    .line 547
    :goto_1
    iget-object v2, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    array-length v3, v2

    if-ge p2, v3, :cond_3

    .line 548
    aget-object v2, v2, p2

    invoke-virtual {v2}, Landroid/car/app/radio/SubFreqLayout;->getFreqText()Ljava/lang/String;

    move-result-object v2

    .line 550
    sget-object v3, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setSelectSixFreq: freqText="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v3, v3, p2

    invoke-virtual {v3, v0}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    .line 553
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v3, v3, p2

    iget-object v3, v3, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 554
    iget-object v3, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object v3, v3, p2

    iget-object v3, v3, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 556
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 558
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object p1, p1, p2

    invoke-virtual {p1, v1}, Landroid/car/app/radio/SubFreqLayout;->setSelected(Z)V

    .line 559
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object p1, p1, p2

    iget-object p1, p1, Landroid/car/app/radio/SubFreqLayout;->mFreqText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f040013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 560
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mSubFreqArr:[Landroid/car/app/radio/SubFreqLayout;

    aget-object p1, p1, p2

    iget-object p1, p1, Landroid/car/app/radio/SubFreqLayout;->mIndexText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_2
    sub-int/2addr p2, v1

    .line 566
    invoke-direct {p0, p2}, Landroid/car/app/radio/UI2UiControl;->setSelectFreq(I)V

    :cond_3
    :goto_2
    return-void
.end method

.method setShowRdsInfo(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 948
    :goto_0
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsFlagBar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 949
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtyName:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 950
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPtySelName:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 951
    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsPsName:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p1, :cond_1

    .line 954
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl;->mRdsBtnBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method setupShadowTextView(Landroid/view/View;IF)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 426
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 427
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 428
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 429
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 430
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 431
    invoke-virtual {p0, v2, p2, p3}, Landroid/car/app/radio/UI2UiControl;->setupShadowTextView(Landroid/view/View;IF)V

    goto :goto_1

    .line 432
    :cond_1
    instance-of v3, v2, Landroid/car/ui/ShadowTextView;

    if-eqz v3, :cond_2

    .line 433
    check-cast v2, Landroid/car/ui/ShadowTextView;

    .line 434
    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-virtual {v2, p2, p3, v3}, Landroid/car/ui/ShadowTextView;->setShadow(IFLandroid/graphics/BlurMaskFilter$Blur;)V

    .line 435
    invoke-virtual {v2, v1}, Landroid/car/ui/ShadowTextView;->setEnableShadow(Z)V

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 438
    :cond_3
    instance-of v0, p1, Landroid/car/ui/ShadowTextView;

    if-eqz v0, :cond_4

    .line 439
    check-cast p1, Landroid/car/ui/ShadowTextView;

    .line 440
    sget-object v0, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-virtual {p1, p2, p3, v0}, Landroid/car/ui/ShadowTextView;->setShadow(IFLandroid/graphics/BlurMaskFilter$Blur;)V

    .line 441
    invoke-virtual {p1, v1}, Landroid/car/ui/ShadowTextView;->setEnableShadow(Z)V

    :cond_4
    return-void
.end method

.method public showFreqRuleBackground(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 6

    .line 645
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 646
    iget v1, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 647
    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->isFmBand(I)Z

    move-result v2

    .line 649
    sget-object v3, Landroid/car/app/radio/UI2UiControl;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bandType="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_0

    .line 652
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 653
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 656
    :cond_0
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFreqRuleBg:Landroid/widget/ImageView;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 657
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl;->mFrepRule:Landroid/widget/SeekBar;

    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :goto_0
    return-void
.end method
