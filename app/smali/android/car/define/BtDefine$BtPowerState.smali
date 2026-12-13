.class public final enum Landroid/car/define/BtDefine$BtPowerState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtPowerState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtPowerState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtPowerState;

.field public static final enum PowerOff:Landroid/car/define/BtDefine$BtPowerState;

.field public static final enum PowerOn:Landroid/car/define/BtDefine$BtPowerState;

.field public static final enum UserPowerOff:Landroid/car/define/BtDefine$BtPowerState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 560
    new-instance v0, Landroid/car/define/BtDefine$BtPowerState;

    const/4 v1, 0x0

    const-string v2, "PowerOff"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtPowerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    .line 561
    new-instance v0, Landroid/car/define/BtDefine$BtPowerState;

    const/4 v2, 0x1

    const-string v3, "PowerOn"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtPowerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPowerState;->PowerOn:Landroid/car/define/BtDefine$BtPowerState;

    .line 562
    new-instance v0, Landroid/car/define/BtDefine$BtPowerState;

    const/4 v3, 0x2

    const-string v4, "UserPowerOff"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtPowerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPowerState;->UserPowerOff:Landroid/car/define/BtDefine$BtPowerState;

    const/4 v0, 0x3

    .line 559
    new-array v0, v0, [Landroid/car/define/BtDefine$BtPowerState;

    sget-object v4, Landroid/car/define/BtDefine$BtPowerState;->PowerOff:Landroid/car/define/BtDefine$BtPowerState;

    aput-object v4, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtPowerState;->PowerOn:Landroid/car/define/BtDefine$BtPowerState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtPowerState;->UserPowerOff:Landroid/car/define/BtDefine$BtPowerState;

    aput-object v1, v0, v3

    sput-object v0, Landroid/car/define/BtDefine$BtPowerState;->$VALUES:[Landroid/car/define/BtDefine$BtPowerState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 559
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtPowerState;
    .locals 1

    if-ltz p0, :cond_0

    .line 566
    invoke-static {}, Landroid/car/define/BtDefine$BtPowerState;->values()[Landroid/car/define/BtDefine$BtPowerState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtPowerState;->values()[Landroid/car/define/BtDefine$BtPowerState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtPowerState;
    .locals 1

    .line 559
    const-class v0, Landroid/car/define/BtDefine$BtPowerState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtPowerState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtPowerState;
    .locals 1

    .line 559
    sget-object v0, Landroid/car/define/BtDefine$BtPowerState;->$VALUES:[Landroid/car/define/BtDefine$BtPowerState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtPowerState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtPowerState;

    return-object v0
.end method
