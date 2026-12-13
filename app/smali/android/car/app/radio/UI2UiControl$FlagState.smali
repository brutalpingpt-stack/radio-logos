.class final enum Landroid/car/app/radio/UI2UiControl$FlagState;
.super Ljava/lang/Enum;
.source "UI2UiControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/UI2UiControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "FlagState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/app/radio/UI2UiControl$FlagState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/app/radio/UI2UiControl$FlagState;

.field public static final enum FLASH:Landroid/car/app/radio/UI2UiControl$FlagState;

.field public static final enum HIDE:Landroid/car/app/radio/UI2UiControl$FlagState;

.field public static final enum SHOW:Landroid/car/app/radio/UI2UiControl$FlagState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 959
    new-instance v0, Landroid/car/app/radio/UI2UiControl$FlagState;

    const/4 v1, 0x0

    const-string v2, "HIDE"

    invoke-direct {v0, v2, v1}, Landroid/car/app/radio/UI2UiControl$FlagState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/app/radio/UI2UiControl$FlagState;->HIDE:Landroid/car/app/radio/UI2UiControl$FlagState;

    .line 960
    new-instance v0, Landroid/car/app/radio/UI2UiControl$FlagState;

    const/4 v2, 0x1

    const-string v3, "FLASH"

    invoke-direct {v0, v3, v2}, Landroid/car/app/radio/UI2UiControl$FlagState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/app/radio/UI2UiControl$FlagState;->FLASH:Landroid/car/app/radio/UI2UiControl$FlagState;

    .line 961
    new-instance v0, Landroid/car/app/radio/UI2UiControl$FlagState;

    const/4 v3, 0x2

    const-string v4, "SHOW"

    invoke-direct {v0, v4, v3}, Landroid/car/app/radio/UI2UiControl$FlagState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/app/radio/UI2UiControl$FlagState;->SHOW:Landroid/car/app/radio/UI2UiControl$FlagState;

    const/4 v0, 0x3

    .line 958
    new-array v0, v0, [Landroid/car/app/radio/UI2UiControl$FlagState;

    sget-object v4, Landroid/car/app/radio/UI2UiControl$FlagState;->HIDE:Landroid/car/app/radio/UI2UiControl$FlagState;

    aput-object v4, v0, v1

    sget-object v1, Landroid/car/app/radio/UI2UiControl$FlagState;->FLASH:Landroid/car/app/radio/UI2UiControl$FlagState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/app/radio/UI2UiControl$FlagState;->SHOW:Landroid/car/app/radio/UI2UiControl$FlagState;

    aput-object v1, v0, v3

    sput-object v0, Landroid/car/app/radio/UI2UiControl$FlagState;->$VALUES:[Landroid/car/app/radio/UI2UiControl$FlagState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 958
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/app/radio/UI2UiControl$FlagState;
    .locals 1

    .line 958
    const-class v0, Landroid/car/app/radio/UI2UiControl$FlagState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/app/radio/UI2UiControl$FlagState;

    return-object p0
.end method

.method public static values()[Landroid/car/app/radio/UI2UiControl$FlagState;
    .locals 1

    .line 958
    sget-object v0, Landroid/car/app/radio/UI2UiControl$FlagState;->$VALUES:[Landroid/car/app/radio/UI2UiControl$FlagState;

    invoke-virtual {v0}, [Landroid/car/app/radio/UI2UiControl$FlagState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/app/radio/UI2UiControl$FlagState;

    return-object v0
.end method
