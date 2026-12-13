.class Landroid/car/app/radio/ui/TaFloatBase$1;
.super Ljava/lang/Object;
.source "TaFloatBase.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/ui/TaFloatBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/car/app/radio/ui/TaFloatBase;


# direct methods
.method constructor <init>(Landroid/car/app/radio/ui/TaFloatBase;)V
    .locals 0

    .line 74
    iput-object p1, p0, Landroid/car/app/radio/ui/TaFloatBase$1;->this$0:Landroid/car/app/radio/ui/TaFloatBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 77
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f07001a

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-static {}, Landroid/car/app/radio/ui/TaFloatBase;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "float_btn_ta click!"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-static {}, Landroid/car/app/radio/manager/RadioManager;->getInstance()Landroid/car/app/radio/manager/RadioManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/car/app/radio/manager/RadioManager;->clickTA()V

    :goto_0
    return-void
.end method
