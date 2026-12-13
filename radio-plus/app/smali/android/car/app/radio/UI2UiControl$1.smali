.class Landroid/car/app/radio/UI2UiControl$1;
.super Ljava/lang/Object;
.source "UI2UiControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/UI2UiControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/UI2UiControl;


# direct methods
.method constructor <init>(Landroid/car/app/radio/UI2UiControl;)V
    .locals 0

    .line 94
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$1;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 98
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ltz p1, :cond_0

    .line 99
    sget-object v0, Landroid/car/define/RadioDefine;->PTY_NAME_LIST:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 100
    iget-object v0, p0, Landroid/car/app/radio/UI2UiControl$1;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object v0, v0, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    invoke-virtual {v0, p1}, Landroid/car/app/radio/RadioMain;->setPtyIndex(I)V

    .line 103
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$1;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object p1, p1, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
