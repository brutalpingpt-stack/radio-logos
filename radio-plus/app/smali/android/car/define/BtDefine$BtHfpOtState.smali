.class public final enum Landroid/car/define/BtDefine$BtHfpOtState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtHfpOtState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtHfpOtState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum CallInOt:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum CallOutOt:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum ConferenceCall:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum HangupCurAcHold:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum HangupHold:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum HoldCur:Landroid/car/define/BtDefine$BtHfpOtState;

.field public static final enum None:Landroid/car/define/BtDefine$BtHfpOtState;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 618
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v1, 0x0

    const-string v2, "None"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->None:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 621
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v2, 0x1

    const-string v3, "CallInOt"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->CallInOt:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 622
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v3, 0x2

    const-string v4, "HoldCur"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->HoldCur:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 623
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v4, 0x3

    const-string v5, "HangupCurAcHold"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->HangupCurAcHold:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 624
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v5, 0x4

    const-string v6, "HangupHold"

    invoke-direct {v0, v6, v5}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->HangupHold:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 625
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v6, 0x5

    const-string v7, "CallOutOt"

    invoke-direct {v0, v7, v6}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->CallOutOt:Landroid/car/define/BtDefine$BtHfpOtState;

    .line 626
    new-instance v0, Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v7, 0x6

    const-string v8, "ConferenceCall"

    invoke-direct {v0, v8, v7}, Landroid/car/define/BtDefine$BtHfpOtState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->ConferenceCall:Landroid/car/define/BtDefine$BtHfpOtState;

    const/4 v0, 0x7

    .line 615
    new-array v0, v0, [Landroid/car/define/BtDefine$BtHfpOtState;

    sget-object v8, Landroid/car/define/BtDefine$BtHfpOtState;->None:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v8, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->CallInOt:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->HoldCur:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->HangupCurAcHold:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->HangupHold:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v5

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->CallOutOt:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v6

    sget-object v1, Landroid/car/define/BtDefine$BtHfpOtState;->ConferenceCall:Landroid/car/define/BtDefine$BtHfpOtState;

    aput-object v1, v0, v7

    sput-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->$VALUES:[Landroid/car/define/BtDefine$BtHfpOtState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 615
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtHfpOtState;
    .locals 1

    if-ltz p0, :cond_0

    .line 629
    invoke-static {}, Landroid/car/define/BtDefine$BtHfpOtState;->values()[Landroid/car/define/BtDefine$BtHfpOtState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtHfpOtState;->values()[Landroid/car/define/BtDefine$BtHfpOtState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtHfpOtState;
    .locals 1

    .line 615
    const-class v0, Landroid/car/define/BtDefine$BtHfpOtState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtHfpOtState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtHfpOtState;
    .locals 1

    .line 615
    sget-object v0, Landroid/car/define/BtDefine$BtHfpOtState;->$VALUES:[Landroid/car/define/BtDefine$BtHfpOtState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtHfpOtState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtHfpOtState;

    return-object v0
.end method
