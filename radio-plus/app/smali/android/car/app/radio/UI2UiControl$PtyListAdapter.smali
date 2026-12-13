.class Landroid/car/app/radio/UI2UiControl$PtyListAdapter;
.super Landroid/widget/BaseAdapter;
.source "UI2UiControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/UI2UiControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PtyListAdapter"
.end annotation


# instance fields
.field mInflater:Landroid/view/LayoutInflater;

.field mTextViewResId:I

.field mTexts:[Ljava/lang/String;

.field final synthetic this$0:Landroid/car/app/radio/UI2UiControl;


# direct methods
.method public constructor <init>(Landroid/car/app/radio/UI2UiControl;Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0

    .line 969
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 970
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 971
    iput p3, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mTextViewResId:I

    .line 972
    iput-object p4, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mTexts:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 977
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mTexts:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    .line 982
    invoke-virtual {p0}, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 983
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mTexts:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 999
    iget-object p2, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v0, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->mTextViewResId:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 1004
    :cond_0
    move-object p3, p2

    check-cast p3, Landroid/car/ui/ShadowTextView;

    .line 1006
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v0, v0, Landroid/car/app/radio/UI2UiControl;->mShadowColor:I

    iget-object v1, p0, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget v1, v1, Landroid/car/app/radio/UI2UiControl;->mShadowSize:F

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-virtual {p3, v0, v1, v2}, Landroid/car/ui/ShadowTextView;->setShadow(IFLandroid/graphics/BlurMaskFilter$Blur;)V

    const/4 v0, 0x1

    .line 1007
    invoke-virtual {p3, v0}, Landroid/car/ui/ShadowTextView;->setEnableShadow(Z)V

    .line 1008
    invoke-virtual {p0, p1}, Landroid/car/app/radio/UI2UiControl$PtyListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1009
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    .line 1010
    invoke-virtual {p3, p1}, Landroid/car/ui/ShadowTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1012
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/car/ui/ShadowTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-object p2
.end method
