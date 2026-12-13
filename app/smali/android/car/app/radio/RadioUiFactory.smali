.class public Landroid/car/app/radio/RadioUiFactory;
.super Ljava/lang/Object;
.source "RadioUiFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createUiControler(Landroid/car/app/radio/RadioMain;)Landroid/car/app/radio/RadioMain$UiControl;
    .locals 1

    .line 8
    new-instance v0, Landroid/car/app/radio/UI2UiControl;

    invoke-direct {v0, p0}, Landroid/car/app/radio/UI2UiControl;-><init>(Landroid/car/app/radio/RadioMain;)V

    return-object v0
.end method
