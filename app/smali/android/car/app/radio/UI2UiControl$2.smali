.class Landroid/car/app/radio/UI2UiControl$2;
.super Ljava/lang/Object;
.source "UI2UiControl.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 108
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$2;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 112
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$2;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object p1, p1, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p1, p3}, Landroid/car/app/radio/RadioMain;->setPtyIndex(I)V

    .line 113
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$2;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object p1, p1, Landroid/car/app/radio/UI2UiControl;->mPtyListDlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
