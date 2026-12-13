.class Landroid/car/utils/BlockChecker$CheckItem;
.super Ljava/lang/Object;
.source "BlockChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/BlockChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckItem"
.end annotation


# instance fields
.field public final key:Ljava/lang/String;

.field public startTime:J

.field final synthetic this$0:Landroid/car/utils/BlockChecker;

.field public timeout:I

.field public type:I


# direct methods
.method public constructor <init>(Landroid/car/utils/BlockChecker;Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Landroid/car/utils/BlockChecker$CheckItem;->this$0:Landroid/car/utils/BlockChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p2, p0, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    .line 67
    iput v0, p0, Landroid/car/utils/BlockChecker$CheckItem;->type:I

    const-wide/16 v0, 0x0

    .line 68
    iput-wide v0, p0, Landroid/car/utils/BlockChecker$CheckItem;->startTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CheckItem{key=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/utils/BlockChecker$CheckItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", timeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/utils/BlockChecker$CheckItem;->timeout:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/utils/BlockChecker$CheckItem;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/car/utils/BlockChecker$CheckItem;->startTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
