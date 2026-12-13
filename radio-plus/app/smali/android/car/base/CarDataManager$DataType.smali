.class public final enum Landroid/car/base/CarDataManager$DataType;
.super Ljava/lang/Enum;
.source "CarDataManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/base/CarDataManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DataType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/base/CarDataManager$DataType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/base/CarDataManager$DataType;

.field public static final enum BOOLEAN_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum BUNDLE:Landroid/car/base/CarDataManager$DataType;

.field public static final enum BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum DOUBLE:Landroid/car/base/CarDataManager$DataType;

.field public static final enum DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum FLOAT:Landroid/car/base/CarDataManager$DataType;

.field public static final enum FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum INT:Landroid/car/base/CarDataManager$DataType;

.field public static final enum INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum LONG:Landroid/car/base/CarDataManager$DataType;

.field public static final enum LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum NULL:Landroid/car/base/CarDataManager$DataType;

.field public static final enum PARCELABLE:Landroid/car/base/CarDataManager$DataType;

.field public static final enum PARCELABLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum STRING:Landroid/car/base/CarDataManager$DataType;

.field public static final enum STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

.field public static final enum UNKNOWN:Landroid/car/base/CarDataManager$DataType;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 66
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    .line 68
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v2, 0x1

    const-string v3, "NULL"

    invoke-direct {v0, v3, v2}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->NULL:Landroid/car/base/CarDataManager$DataType;

    .line 70
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v3, 0x2

    const-string v4, "INT"

    invoke-direct {v0, v4, v3}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->INT:Landroid/car/base/CarDataManager$DataType;

    .line 71
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v4, 0x3

    const-string v5, "LONG"

    invoke-direct {v0, v5, v4}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->LONG:Landroid/car/base/CarDataManager$DataType;

    .line 72
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v5, 0x4

    const-string v6, "FLOAT"

    invoke-direct {v0, v6, v5}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT:Landroid/car/base/CarDataManager$DataType;

    .line 73
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v6, 0x5

    const-string v7, "DOUBLE"

    invoke-direct {v0, v7, v6}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE:Landroid/car/base/CarDataManager$DataType;

    .line 74
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v7, 0x6

    const-string v8, "STRING"

    invoke-direct {v0, v8, v7}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    .line 76
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/4 v8, 0x7

    const-string v9, "BUNDLE"

    invoke-direct {v0, v9, v8}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->BUNDLE:Landroid/car/base/CarDataManager$DataType;

    .line 77
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v9, 0x8

    const-string v10, "PARCELABLE"

    invoke-direct {v0, v10, v9}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->PARCELABLE:Landroid/car/base/CarDataManager$DataType;

    .line 79
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v10, 0x9

    const-string v11, "BOOLEAN_ARRAY"

    invoke-direct {v0, v11, v10}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->BOOLEAN_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 80
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v11, 0xa

    const-string v12, "BYTE_ARRAY"

    invoke-direct {v0, v12, v11}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 81
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v12, 0xb

    const-string v13, "INT_ARRAY"

    invoke-direct {v0, v13, v12}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 82
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v13, 0xc

    const-string v14, "LONG_ARRAY"

    invoke-direct {v0, v14, v13}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 83
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v14, 0xd

    const-string v15, "FLOAT_ARRAY"

    invoke-direct {v0, v15, v14}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 84
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const/16 v15, 0xe

    const-string v14, "DOUBLE_ARRAY"

    invoke-direct {v0, v14, v15}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 85
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const-string v14, "STRING_ARRAY"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

    .line 87
    new-instance v0, Landroid/car/base/CarDataManager$DataType;

    const-string v14, "PARCELABLE_ARRAY"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Landroid/car/base/CarDataManager$DataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->PARCELABLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    const/16 v0, 0x11

    .line 65
    new-array v0, v0, [Landroid/car/base/CarDataManager$DataType;

    sget-object v14, Landroid/car/base/CarDataManager$DataType;->UNKNOWN:Landroid/car/base/CarDataManager$DataType;

    aput-object v14, v0, v1

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->NULL:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->INT:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v3

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->LONG:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v4

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->FLOAT:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v5

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->DOUBLE:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v6

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->STRING:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v7

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->BUNDLE:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v8

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->PARCELABLE:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v9

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->BOOLEAN_ARRAY:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v10

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->BYTE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v11

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->INT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v12

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->LONG_ARRAY:Landroid/car/base/CarDataManager$DataType;

    aput-object v1, v0, v13

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->FLOAT_ARRAY:Landroid/car/base/CarDataManager$DataType;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->DOUBLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->STRING_ARRAY:Landroid/car/base/CarDataManager$DataType;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Landroid/car/base/CarDataManager$DataType;->PARCELABLE_ARRAY:Landroid/car/base/CarDataManager$DataType;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sput-object v0, Landroid/car/base/CarDataManager$DataType;->$VALUES:[Landroid/car/base/CarDataManager$DataType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromInt(I)Landroid/car/base/CarDataManager$DataType;
    .locals 1

    if-ltz p0, :cond_0

    .line 91
    invoke-static {}, Landroid/car/base/CarDataManager$DataType;->values()[Landroid/car/base/CarDataManager$DataType;

    move-result-object v0

    array-length v0, v0

    if-ge p0, v0, :cond_0

    .line 92
    invoke-static {}, Landroid/car/base/CarDataManager$DataType;->values()[Landroid/car/base/CarDataManager$DataType;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/base/CarDataManager$DataType;
    .locals 1

    .line 65
    const-class v0, Landroid/car/base/CarDataManager$DataType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/base/CarDataManager$DataType;

    return-object p0
.end method

.method public static values()[Landroid/car/base/CarDataManager$DataType;
    .locals 1

    .line 65
    sget-object v0, Landroid/car/base/CarDataManager$DataType;->$VALUES:[Landroid/car/base/CarDataManager$DataType;

    invoke-virtual {v0}, [Landroid/car/base/CarDataManager$DataType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/base/CarDataManager$DataType;

    return-object v0
.end method
