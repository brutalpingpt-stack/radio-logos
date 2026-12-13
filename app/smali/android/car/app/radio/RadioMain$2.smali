.class Landroid/car/app/radio/RadioMain$2;
.super Ljava/lang/Object;
.source "RadioMain.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/RadioMain;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/RadioMain;


# direct methods
.method constructor <init>(Landroid/car/app/radio/RadioMain;)V
    .locals 0

    .line 475
    iput-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 479
    iget-object v0, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->access$000(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 480
    iget-object v0, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->access$000(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/app/radio/RadioMain$UiControl;->onLongClickView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 484
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f070006

    if-eq p1, v0, :cond_1

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    const/4 p1, 0x0

    return p1

    .line 510
    :pswitch_0
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand6()V

    goto :goto_0

    .line 507
    :pswitch_1
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand5()V

    goto :goto_0

    .line 504
    :pswitch_2
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand4()V

    goto :goto_0

    .line 501
    :pswitch_3
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand3()V

    goto :goto_0

    .line 498
    :pswitch_4
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand2()V

    goto :goto_0

    .line 495
    :pswitch_5
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->longClickBand1()V

    goto :goto_0

    .line 489
    :pswitch_6
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnLongPRE()V

    goto :goto_0

    .line 492
    :pswitch_7
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnLongNEXT()V

    goto :goto_0

    .line 486
    :cond_1
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$2;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnLongAPS()V

    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x7f070009
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f07003c
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
