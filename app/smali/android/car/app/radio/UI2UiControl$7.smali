.class synthetic Landroid/car/app/radio/UI2UiControl$7;
.super Ljava/lang/Object;
.source "UI2UiControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/UI2UiControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 788
    invoke-static {}, Landroid/car/app/radio/UI2UiControl$FlagState;->values()[Landroid/car/app/radio/UI2UiControl$FlagState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Landroid/car/app/radio/UI2UiControl$7;->$SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I

    :try_start_0
    sget-object v0, Landroid/car/app/radio/UI2UiControl$7;->$SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I

    sget-object v1, Landroid/car/app/radio/UI2UiControl$FlagState;->FLASH:Landroid/car/app/radio/UI2UiControl$FlagState;

    invoke-virtual {v1}, Landroid/car/app/radio/UI2UiControl$FlagState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Landroid/car/app/radio/UI2UiControl$7;->$SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I

    sget-object v1, Landroid/car/app/radio/UI2UiControl$FlagState;->HIDE:Landroid/car/app/radio/UI2UiControl$FlagState;

    invoke-virtual {v1}, Landroid/car/app/radio/UI2UiControl$FlagState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Landroid/car/app/radio/UI2UiControl$7;->$SwitchMap$android$car$app$radio$UI2UiControl$FlagState:[I

    sget-object v1, Landroid/car/app/radio/UI2UiControl$FlagState;->SHOW:Landroid/car/app/radio/UI2UiControl$FlagState;

    invoke-virtual {v1}, Landroid/car/app/radio/UI2UiControl$FlagState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
