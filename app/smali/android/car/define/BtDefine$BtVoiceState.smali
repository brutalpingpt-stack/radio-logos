.class public final enum Landroid/car/define/BtDefine$BtVoiceState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtVoiceState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtVoiceState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtVoiceState;

.field public static final enum Connected:Landroid/car/define/BtDefine$BtVoiceState;

.field public static final enum Idle:Landroid/car/define/BtDefine$BtVoiceState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 664
    new-instance v0, Landroid/car/define/BtDefine$BtVoiceState;

    const/4 v1, 0x0

    const-string v2, "Idle"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtVoiceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    .line 665
    new-instance v0, Landroid/car/define/BtDefine$BtVoiceState;

    const/4 v2, 0x1

    const-string v3, "Connected"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtVoiceState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtVoiceState;->Connected:Landroid/car/define/BtDefine$BtVoiceState;

    const/4 v0, 0x2

    .line 663
    new-array v0, v0, [Landroid/car/define/BtDefine$BtVoiceState;

    sget-object v3, Landroid/car/define/BtDefine$BtVoiceState;->Idle:Landroid/car/define/BtDefine$BtVoiceState;

    aput-object v3, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtVoiceState;->Connected:Landroid/car/define/BtDefine$BtVoiceState;

    aput-object v1, v0, v2

    sput-object v0, Landroid/car/define/BtDefine$BtVoiceState;->$VALUES:[Landroid/car/define/BtDefine$BtVoiceState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 663
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtVoiceState;
    .locals 1

    if-ltz p0, :cond_0

    .line 669
    invoke-static {}, Landroid/car/define/BtDefine$BtVoiceState;->values()[Landroid/car/define/BtDefine$BtVoiceState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtVoiceState;->values()[Landroid/car/define/BtDefine$BtVoiceState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtVoiceState;
    .locals 1

    .line 663
    const-class v0, Landroid/car/define/BtDefine$BtVoiceState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtVoiceState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtVoiceState;
    .locals 1

    .line 663
    sget-object v0, Landroid/car/define/BtDefine$BtVoiceState;->$VALUES:[Landroid/car/define/BtDefine$BtVoiceState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtVoiceState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtVoiceState;

    return-object v0
.end method
