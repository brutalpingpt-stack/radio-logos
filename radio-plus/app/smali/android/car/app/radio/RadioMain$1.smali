.class Landroid/car/app/radio/RadioMain$1;
.super Ljava/lang/Object;
.source "RadioMain.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 410
    iput-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 414
    iget-object v0, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->access$000(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 415
    iget-object v0, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    invoke-static {v0}, Landroid/car/app/radio/RadioMain;->access$000(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/car/app/radio/RadioMain$UiControl;->onClickView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 419
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_0

    .line 455
    :pswitch_0
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand6()V

    goto/16 :goto_0

    .line 452
    :pswitch_1
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand5()V

    goto/16 :goto_0

    .line 449
    :pswitch_2
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand4()V

    goto/16 :goto_0

    .line 446
    :pswitch_3
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand3()V

    goto :goto_0

    .line 443
    :pswitch_4
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand2()V

    goto :goto_0

    .line 440
    :pswitch_5
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickBand1()V

    goto :goto_0

    .line 458
    :pswitch_6
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickTA()V

    goto :goto_0

    .line 431
    :pswitch_7
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnST()V

    goto :goto_0

    .line 467
    :pswitch_8
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickPTYMore()V

    goto :goto_0

    .line 464
    :pswitch_9
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickPTY()V

    goto :goto_0

    .line 434
    :pswitch_a
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnPRE()V

    goto :goto_0

    .line 437
    :pswitch_b
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnNEXT()V

    goto :goto_0

    .line 428
    :pswitch_c
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnLOC()V

    goto :goto_0

    .line 421
    :pswitch_d
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnBAND()V

    goto :goto_0

    .line 424
    :pswitch_e
    sget-object p1, Landroid/car/app/radio/RadioMain;->TAG:Ljava/lang/String;

    const-string v0, "onClick: btn_aps"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->btnAPS()V

    goto :goto_0

    .line 461
    :pswitch_f
    iget-object p1, p0, Landroid/car/app/radio/RadioMain$1;->this$0:Landroid/car/app/radio/RadioMain;

    iget-object p1, p1, Landroid/car/app/radio/RadioMain;->mRadioManager:Landroid/car/app/radio/manager/RadioManager;

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickAF()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f070005
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f07000e
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x7f07003c
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
