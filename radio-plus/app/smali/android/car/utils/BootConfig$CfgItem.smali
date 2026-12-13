.class Landroid/car/utils/BootConfig$CfgItem;
.super Ljava/lang/Object;
.source "BootConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/BootConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CfgItem"
.end annotation


# instance fields
.field intValue:I

.field final name:Ljava/lang/String;

.field final pos:I

.field final size:I

.field strValue:Ljava/lang/String;

.field final type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iput-object p1, p0, Landroid/car/utils/BootConfig$CfgItem;->name:Ljava/lang/String;

    .line 138
    iput p4, p0, Landroid/car/utils/BootConfig$CfgItem;->type:I

    .line 139
    iput p2, p0, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    .line 140
    iput p3, p0, Landroid/car/utils/BootConfig$CfgItem;->size:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 145
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Landroid/car/utils/BootConfig$CfgItem;->name:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget v2, p0, Landroid/car/utils/BootConfig$CfgItem;->type:I

    .line 146
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget v2, p0, Landroid/car/utils/BootConfig$CfgItem;->pos:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget v2, p0, Landroid/car/utils/BootConfig$CfgItem;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget v2, p0, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iget v2, p0, Landroid/car/utils/BootConfig$CfgItem;->intValue:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    const-string v2, "CfgItem{name=%s, type=%d, pos=%d, size=%d, intValue=%d(0x%x)}"

    .line 145
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
