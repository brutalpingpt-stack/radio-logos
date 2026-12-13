.class public final enum Landroid/car/define/BtDefine$BtPhonebookState;
.super Ljava/lang/Enum;
.source "BtDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/BtDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BtPhonebookState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/define/BtDefine$BtPhonebookState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum Downloading:Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum Idle:Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum NotSupport:Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum Request:Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum UserRequest:Landroid/car/define/BtDefine$BtPhonebookState;

.field public static final enum UserStop:Landroid/car/define/BtDefine$BtPhonebookState;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 674
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v1, 0x0

    const-string v2, "Idle"

    invoke-direct {v0, v2, v1}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 675
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v2, 0x1

    const-string v3, "UserRequest"

    invoke-direct {v0, v3, v2}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->UserRequest:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 676
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v3, 0x2

    const-string v4, "Request"

    invoke-direct {v0, v4, v3}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Request:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 677
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v4, 0x3

    const-string v5, "Downloading"

    invoke-direct {v0, v5, v4}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Downloading:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 678
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v5, 0x4

    const-string v6, "NotSupport"

    invoke-direct {v0, v6, v5}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->NotSupport:Landroid/car/define/BtDefine$BtPhonebookState;

    .line 679
    new-instance v0, Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v6, 0x5

    const-string v7, "UserStop"

    invoke-direct {v0, v7, v6}, Landroid/car/define/BtDefine$BtPhonebookState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->UserStop:Landroid/car/define/BtDefine$BtPhonebookState;

    const/4 v0, 0x6

    .line 673
    new-array v0, v0, [Landroid/car/define/BtDefine$BtPhonebookState;

    sget-object v7, Landroid/car/define/BtDefine$BtPhonebookState;->Idle:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v7, v0, v1

    sget-object v1, Landroid/car/define/BtDefine$BtPhonebookState;->UserRequest:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/define/BtDefine$BtPhonebookState;->Request:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/define/BtDefine$BtPhonebookState;->Downloading:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/define/BtDefine$BtPhonebookState;->NotSupport:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v1, v0, v5

    sget-object v1, Landroid/car/define/BtDefine$BtPhonebookState;->UserStop:Landroid/car/define/BtDefine$BtPhonebookState;

    aput-object v1, v0, v6

    sput-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->$VALUES:[Landroid/car/define/BtDefine$BtPhonebookState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 673
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/define/BtDefine$BtPhonebookState;
    .locals 1

    if-ltz p0, :cond_0

    .line 691
    invoke-static {}, Landroid/car/define/BtDefine$BtPhonebookState;->values()[Landroid/car/define/BtDefine$BtPhonebookState;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    invoke-static {}, Landroid/car/define/BtDefine$BtPhonebookState;->values()[Landroid/car/define/BtDefine$BtPhonebookState;

    move-result-object v0

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/define/BtDefine$BtPhonebookState;
    .locals 1

    .line 673
    const-class v0, Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/define/BtDefine$BtPhonebookState;

    return-object p0
.end method

.method public static values()[Landroid/car/define/BtDefine$BtPhonebookState;
    .locals 1

    .line 673
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->$VALUES:[Landroid/car/define/BtDefine$BtPhonebookState;

    invoke-virtual {v0}, [Landroid/car/define/BtDefine$BtPhonebookState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/define/BtDefine$BtPhonebookState;

    return-object v0
.end method


# virtual methods
.method public isDownloadState()Z
    .locals 1

    .line 687
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Downloading:Landroid/car/define/BtDefine$BtPhonebookState;

    if-eq p0, v0, :cond_1

    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->Request:Landroid/car/define/BtDefine$BtPhonebookState;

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

.method public isNotSupport()Z
    .locals 1

    .line 683
    sget-object v0, Landroid/car/define/BtDefine$BtPhonebookState;->NotSupport:Landroid/car/define/BtDefine$BtPhonebookState;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
