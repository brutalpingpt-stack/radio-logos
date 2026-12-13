.class Landroid/car/app/radio/UI2UiControl$4;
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

    .line 150
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$4;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 153
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f070006

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$4;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object p1, p1, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnLongAPS()V

    :goto_0
    return-void
.end method
