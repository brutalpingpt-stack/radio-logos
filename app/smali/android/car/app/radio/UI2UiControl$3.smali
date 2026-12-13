.class Landroid/car/app/radio/UI2UiControl$3;
.super Ljava/lang/Object;
.source "UI2UiControl.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 133
    iput-object p1, p0, Landroid/car/app/radio/UI2UiControl$3;->this$0:Landroid/car/app/radio/UI2UiControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 137
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f070006

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 140
    :cond_0
    iget-object p1, p0, Landroid/car/app/radio/UI2UiControl$3;->this$0:Landroid/car/app/radio/UI2UiControl;

    iget-object p1, p1, Landroid/car/app/radio/UI2UiControl;->mRadioMain:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnAPS()V

    const/4 p1, 0x1

    return p1
.end method
