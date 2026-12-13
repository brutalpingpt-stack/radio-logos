.class public final enum Landroid/car/define/BtDefine$BtUserHfpState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtUserHfpState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtUserHfpState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtUserHfpState;

.field public static final enum None:Landroid/car/define/BtDefine$BtUserHfpState;

.field public static final enum UserCallOut:Landroid/car/define/BtDefine$BtUserHfpState;

.field public static final enum UserConnect:Landroid/car/define/BtDefine$BtUserHfpState;

.field public static final enum UserDisconnect:Landroid/car/define/BtDefine$BtUserHfpState;

.field public static final enum UserHangup:Landroid/car/define/BtDefine$BtUserHfpState;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 635
    new-instance v0, Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v1, 0x0

    const-string v2, "None"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtUserHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->None:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 636
    new-instance v0, Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v2, 0x1

    const-string v3, "UserConnect"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtUserHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->UserConnect:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 637
    new-instance v0, Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v3, 0x2

    const-string v4, "UserDisconnect"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtUserHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->UserDisconnect:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 638
    new-instance v0, Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v4, 0x3

    const-string v5, "UserCallOut"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtUserHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->UserCallOut:Landroid/car/define/BtDefine$BtUserHfpState;

    .line 639
    new-instance v0, Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v5, 0x4

    const-string v6, "UserHangup"

    invoke-direct {v0, v6, v5}, Landroid/car/define/BtDefine$BtUserHfpState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->UserHangup:Landroid/car/define/BtDefine$BtUserHfpState;

    const/4 v0, 0x5

    .line 634
    new-array v0, v0, [Landroid/car/define/BtDefine$BtUserHfpState;

    sget-object v6, Landroid/car/define/BtDefine$BtUserHfpState;->None:Landroid/car/define/BtDefine$BtUserHfpState;

    aput-object v6, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtUserHfpState;->UserConnect:Landroid/car/define/BtDefine$BtUserHfpState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtUserHfpState;->UserDisconnect:Landroid/car/define/BtDefine$BtUserHfpState;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtUserHfpState;->UserCallOut:Landroid/car/define/BtDefine$BtUserHfpState;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/define/BtDefine$BtUserHfpState;->UserHangup:Landroid/car/define/BtDefine$BtUserHfpState;

    aput-object v1, v0, v5

    sput-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->$VALUES:[Landroid/car/define/BtDefine$BtUserHfpState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 634
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtUserHfpState;
    .locals 1

    if-ltz p0, :cond_0

    .line 643
    invoke-static {}, Landroid/car/define/BtDefine$BtUserHfpState;->values()[Landroid/car/define/BtDefine$BtUserHfpState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtUserHfpState;->values()[Landroid/car/define/BtDefine$BtUserHfpState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtUserHfpState;
    .locals 1

    .line 634
    const-class v0, Landroid/car/define/BtDefine$BtUserHfpState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtUserHfpState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtUserHfpState;
    .locals 1

    .line 634
    sget-object v0, Landroid/car/define/BtDefine$BtUserHfpState;->$VALUES:[Landroid/car/define/BtDefine$BtUserHfpState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtUserHfpState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtUserHfpState;

    return-object v0
.end method
