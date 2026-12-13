.class public final enum Landroid/car/define/BtDefine$BtHfpState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtHfpState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtHfpState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum CallIn:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum CallOut:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum Connected:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum Connecting:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum Idle:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum Init:Landroid/car/define/BtDefine$BtHfpState;

.field public static final enum Talking:Landroid/car/define/BtDefine$BtHfpState;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 571
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v1, 0x0

    const-string v2, "Init"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    .line 572
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v2, 0x1

    const-string v3, "Idle"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->Idle:Landroid/car/define/BtDefine$BtHfpState;

    .line 573
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v3, 0x2

    const-string v4, "Connecting"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->Connecting:Landroid/car/define/BtDefine$BtHfpState;

    .line 574
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v4, 0x3

    const-string v5, "Connected"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->Connected:Landroid/car/define/BtDefine$BtHfpState;

    .line 575
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v5, 0x4

    const-string v6, "CallOut"

    invoke-direct {v0, v6, v5}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallOut:Landroid/car/define/BtDefine$BtHfpState;

    .line 576
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v6, 0x5

    const-string v7, "CallIn"

    invoke-direct {v0, v7, v6}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallIn:Landroid/car/define/BtDefine$BtHfpState;

    .line 577
    new-instance v0, Landroid/car/define/BtDefine$BtHfpState;

    const/4 v7, 0x6

    const-string v8, "Talking"

    invoke-direct {v0, v8, v7}, Landroid/car/define/BtDefine$BtHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->Talking:Landroid/car/define/BtDefine$BtHfpState;

    const/4 v0, 0x7

    .line 570
    new-array v0, v0, [Landroid/car/define/BtDefine$BtHfpState;

    sget-object v8, Landroid/car/define/BtDefine$BtHfpState;->Init:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v8, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->Idle:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->Connecting:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->Connected:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->CallOut:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v5

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->CallIn:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v6

    sget-object v1, Landroid/car/define/BtDefine$BtHfpState;->Talking:Landroid/car/define/BtDefine$BtHfpState;

    aput-object v1, v0, v7

    sput-object v0, Landroid/car/define/BtDefine$BtHfpState;->$VALUES:[Landroid/car/define/BtDefine$BtHfpState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 570
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtHfpState;
    .locals 1

    if-ltz p0, :cond_0

    .line 581
    invoke-static {}, Landroid/car/define/BtDefine$BtHfpState;->values()[Landroid/car/define/BtDefine$BtHfpState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtHfpState;->values()[Landroid/car/define/BtDefine$BtHfpState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtHfpState;
    .locals 1

    .line 570
    const-class v0, Landroid/car/define/BtDefine$BtHfpState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtHfpState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtHfpState;
    .locals 1

    .line 570
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->$VALUES:[Landroid/car/define/BtDefine$BtHfpState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtHfpState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtHfpState;

    return-object v0
.end method


# virtual methods
.method public isConnectedState()Z
    .locals 1

    .line 590
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Connected:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallOut:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallIn:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Talking:Landroid/car/define/BtDefine$BtHfpState;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isTalkingState()Z
    .locals 1

    .line 610
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Talking:Landroid/car/define/BtDefine$BtHfpState;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTelState()Z
    .locals 1

    .line 600
    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallOut:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->CallIn:Landroid/car/define/BtDefine$BtHfpState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtHfpState;->Talking:Landroid/car/define/BtDefine$BtHfpState;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
