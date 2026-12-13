.class public final enum Landroid/car/define/BtDefine$BtA2dpState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtA2dpState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtA2dpState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtA2dpState;

.field public static final enum Idle:Landroid/car/define/BtDefine$BtA2dpState;

.field public static final enum Pause:Landroid/car/define/BtDefine$BtA2dpState;

.field public static final enum Playing:Landroid/car/define/BtDefine$BtA2dpState;

.field public static final enum Stop:Landroid/car/define/BtDefine$BtA2dpState;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 648
    new-instance v0, Landroid/car/define/BtDefine$BtA2dpState;

    const/4 v1, 0x0

    const-string v2, "Idle"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtA2dpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    .line 649
    new-instance v0, Landroid/car/define/BtDefine$BtA2dpState;

    const/4 v2, 0x1

    const-string v3, "Playing"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtA2dpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Playing:Landroid/car/define/BtDefine$BtA2dpState;

    .line 650
    new-instance v0, Landroid/car/define/BtDefine$BtA2dpState;

    const/4 v3, 0x2

    const-string v4, "Pause"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtA2dpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Pause:Landroid/car/define/BtDefine$BtA2dpState;

    .line 651
    new-instance v0, Landroid/car/define/BtDefine$BtA2dpState;

    const/4 v4, 0x3

    const-string v5, "Stop"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtA2dpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Stop:Landroid/car/define/BtDefine$BtA2dpState;

    const/4 v0, 0x4

    .line 647
    new-array v0, v0, [Landroid/car/define/BtDefine$BtA2dpState;

    sget-object v5, Landroid/car/define/BtDefine$BtA2dpState;->Idle:Landroid/car/define/BtDefine$BtA2dpState;

    aput-object v5, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtA2dpState;->Playing:Landroid/car/define/BtDefine$BtA2dpState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtA2dpState;->Pause:Landroid/car/define/BtDefine$BtA2dpState;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtA2dpState;->Stop:Landroid/car/define/BtDefine$BtA2dpState;

    aput-object v1, v0, v4

    sput-object v0, Landroid/car/define/BtDefine$BtA2dpState;->$VALUES:[Landroid/car/define/BtDefine$BtA2dpState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 647
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtA2dpState;
    .locals 1

    if-ltz p0, :cond_0

    .line 659
    invoke-static {}, Landroid/car/define/BtDefine$BtA2dpState;->values()[Landroid/car/define/BtDefine$BtA2dpState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtA2dpState;->values()[Landroid/car/define/BtDefine$BtA2dpState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtA2dpState;
    .locals 1

    .line 647
    const-class v0, Landroid/car/define/BtDefine$BtA2dpState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtA2dpState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtA2dpState;
    .locals 1

    .line 647
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->$VALUES:[Landroid/car/define/BtDefine$BtA2dpState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtA2dpState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtA2dpState;

    return-object v0
.end method


# virtual methods
.method public isPlaying()Z
    .locals 1

    .line 655
    sget-object v0, Landroid/car/define/BtDefine$BtA2dpState;->Playing:Landroid/car/define/BtDefine$BtA2dpState;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
