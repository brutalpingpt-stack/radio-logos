.class public Landroid/car/utils/ConfigReader$ConfigParam;
.super Ljava/lang/Object;
.source "ConfigReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/ConfigReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConfigParam"
.end annotation


# static fields
.field static final DEFAULT_COMMENT_CHARS:[C

.field static final DEFAULT_SPLIT_CHAR:C = '='


# instance fields
.field final addSpace:Z

.field final commentChars:[C

.field final splitChar:C


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    .line 32
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Landroid/car/utils/ConfigReader$ConfigParam;->DEFAULT_COMMENT_CHARS:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x23s
        0x3bs
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3d

    .line 37
    iput-char v0, p0, Landroid/car/utils/ConfigReader$ConfigParam;->splitChar:C

    .line 38
    sget-object v0, Landroid/car/utils/ConfigReader$ConfigParam;->DEFAULT_COMMENT_CHARS:[C

    iput-object v0, p0, Landroid/car/utils/ConfigReader$ConfigParam;->commentChars:[C

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Landroid/car/utils/ConfigReader$ConfigParam;->addSpace:Z

    return-void
.end method

.method public constructor <init>(C[CZ)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-char p1, p0, Landroid/car/utils/ConfigReader$ConfigParam;->splitChar:C

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 44
    :cond_0
    iput-object p2, p0, Landroid/car/utils/ConfigReader$ConfigParam;->commentChars:[C

    .line 45
    iput-boolean p3, p0, Landroid/car/utils/ConfigReader$ConfigParam;->addSpace:Z

    return-void
.end method


# virtual methods
.method public createItem(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 55
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    iget-boolean p1, p0, Landroid/car/utils/ConfigReader$ConfigParam;->addSpace:Z

    const/16 v1, 0x20

    if-eqz p1, :cond_0

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 59
    :cond_0
    iget-char p1, p0, Landroid/car/utils/ConfigReader$ConfigParam;->splitChar:C

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 60
    iget-boolean p1, p0, Landroid/car/utils/ConfigReader$ConfigParam;->addSpace:Z

    if-eqz p1, :cond_1

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 63
    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
