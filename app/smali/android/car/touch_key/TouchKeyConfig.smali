.class public Landroid/car/touch_key/TouchKeyConfig;
.super Ljava/lang/Object;
.source "TouchKeyConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/touch_key/TouchKeyConfig$SlideKey;,
        Landroid/car/touch_key/TouchKeyConfig$TouchKey;
    }
.end annotation


# static fields
.field public static final CFG_ALIAS:Ljava/lang/String; = "ALIAS"

.field public static final CFG_CONFIG:Ljava/lang/String; = "CONFIG"

.field public static final CFG_KEY:Ljava/lang/String; = "KEY"

.field public static final CFG_RECT:Ljava/lang/String; = "RECT"

.field public static final CFG_SLIDE_KEY:Ljava/lang/String; = "SLIDE_KEY"

.field public static final CFG_SLIDE_VERSION:Ljava/lang/String; = "SLIDE_VERSION"

.field public static final CFG_TOUCH:Ljava/lang/String; = "TOUCH"

.field public static final CFG_VERSION:Ljava/lang/String; = "VERSION"

.field public static final CFG_XY_SWAP:Ljava/lang/String; = "XY_SWAP"

.field public static final CFG_X_REV:Ljava/lang/String; = "X_REV"

.field public static final CFG_Y_REV:Ljava/lang/String; = "Y_REV"

.field static final KEY_POS_NAME:[Ljava/lang/String;

.field public static final POS_BOTTOM:I = 0x3

.field public static final POS_INDEX:I = 0x4

.field public static final POS_LEFT:I = 0x0

.field public static final POS_NAME_BOTTOM:Ljava/lang/String; = "BOTTOM"

.field public static final POS_NAME_INDEX:Ljava/lang/String; = "INDEX"

.field public static final POS_NAME_LEFT:Ljava/lang/String; = "LEFT"

.field public static final POS_NAME_RIGHT:Ljava/lang/String; = "RIGHT"

.field public static final POS_NAME_UP:Ljava/lang/String; = "UP"

.field public static final POS_RIGHT:I = 0x1

.field public static final POS_UNKNOWN:I = -0x1

.field public static final POS_UP:I = 0x2

.field private static final TAG:Ljava/lang/String; = "TouchKeyConfig"


# instance fields
.field public final comments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final configs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final keys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/touch_key/TouchKeyConfig$TouchKey;",
            ">;"
        }
    .end annotation
.end field

.field public final rect:Landroid/graphics/Rect;

.field public slideKeyVersion:I

.field public final slideKeys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/touch_key/TouchKeyConfig$SlideKey;",
            ">;"
        }
    .end annotation
.end field

.field public version:I

.field public xRev:Z

.field public xySwap:Z

.field public yRev:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "LEFT"

    const-string v1, "RIGHT"

    const-string v2, "UP"

    const-string v3, "BOTTOM"

    const-string v4, "INDEX"

    .line 45
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/touch_key/TouchKeyConfig;->KEY_POS_NAME:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    .line 259
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    .line 262
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    .line 265
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    return-void
.end method

.method private _parseAlias([Ljava/lang/String;)V
    .locals 5

    .line 602
    array-length v0, p1

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    const-string v2, ""

    .line 603
    invoke-static {p1, v0, v2}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 604
    invoke-static {p1, v1, v2}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    .line 605
    invoke-static {p1, v3, v2}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 607
    invoke-static {v0}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v0

    .line 608
    invoke-static {v1}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v1

    .line 609
    invoke-static {p1}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result p1

    .line 611
    invoke-virtual {p0, v0, v1, p1}, Landroid/car/touch_key/TouchKeyConfig;->addAliasConfig(III)Z

    move-result v2

    if-nez v2, :cond_1

    .line 612
    sget-object v2, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_parseAlias addAliasConfig fail! aliasKey="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", shortKey="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", longKey="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 615
    :cond_0
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseAlias fail, items="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private _parseKey([Ljava/lang/String;)V
    .locals 12

    if-nez p1, :cond_0

    .line 546
    sget-object p1, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    const-string v0, "_parseKey fail, items=null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 549
    :cond_0
    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 550
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseKey fail, length < 4, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 553
    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "INDEX"

    .line 554
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, -0x1

    if-eqz v0, :cond_3

    .line 555
    aget-object v0, p1, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 556
    aget-object v2, p1, v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v2

    if-ltz v0, :cond_2

    if-ltz v2, :cond_2

    .line 558
    invoke-static {v0, v2}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->makeIndexKey(II)Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    move-result-object p1

    .line 559
    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->addKey(Landroid/car/touch_key/TouchKeyConfig$TouchKey;)V

    goto/16 :goto_0

    .line 561
    :cond_2
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_parseKey fail, INDEX mode, keyIndex="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", shortKey="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 564
    :cond_3
    array-length v0, p1

    const/4 v5, 0x7

    if-ge v0, v5, :cond_4

    .line 565
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseKey fail, POS mode length < 7, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 568
    :cond_4
    invoke-static {p1, v2, v4}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v0

    .line 569
    invoke-static {p1, v3, v4}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v6

    .line 570
    invoke-static {p1, v1, v4}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v7

    const/4 v8, 0x5

    .line 571
    invoke-static {p1, v8, v4}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v4

    const-string v9, ""

    const/4 v10, 0x6

    .line 572
    invoke-static {p1, v10, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v11

    .line 573
    invoke-static {p1, v5, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v9

    if-ltz v0, :cond_5

    if-ltz v6, :cond_5

    if-ltz v7, :cond_5

    if-ltz v4, :cond_5

    if-ltz v11, :cond_5

    move v1, v0

    move v2, v6

    move v3, v7

    move v5, v11

    move v6, v9

    .line 575
    invoke-static/range {v1 .. v6}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->makeKey(IIIIII)Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    move-result-object p1

    .line 576
    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->addKey(Landroid/car/touch_key/TouchKeyConfig$TouchKey;)V

    goto :goto_0

    .line 578
    :cond_5
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_parseKey fail, POS mode, items="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, p1, v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, p1, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p1, v8

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v10

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private _parseLine(Ljava/lang/String;)V
    .locals 9

    .line 450
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 453
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 454
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "#"

    .line 458
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 459
    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->addComment(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v0, ","

    .line 462
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 463
    array-length v0, p1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_3

    .line 464
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseLine fail, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 468
    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    .line 469
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x5

    const/4 v7, 0x3

    const/4 v8, 0x1

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v4, "CONFIG"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    goto/16 :goto_1

    :sswitch_1
    const-string v4, "SLIDE_KEY"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0xa

    goto :goto_1

    :sswitch_2
    const-string v4, "VERSION"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    :sswitch_3
    const-string v4, "Y_REV"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_4
    const-string v4, "X_REV"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x2

    goto :goto_1

    :sswitch_5
    const-string v4, "TOUCH"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x7

    goto :goto_1

    :sswitch_6
    const-string v4, "ALIAS"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x8

    goto :goto_1

    :sswitch_7
    const-string v4, "RECT"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x5

    goto :goto_1

    :sswitch_8
    const-string v4, "KEY"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x6

    goto :goto_1

    :sswitch_9
    const-string v4, "XY_SWAP"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x4

    goto :goto_1

    :sswitch_a
    const-string v4, "SLIDE_VERSION"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x9

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v2, -0x1

    :goto_1
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    .line 513
    :pswitch_0
    invoke-direct {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->_parseSlideKey([Ljava/lang/String;)V

    goto/16 :goto_2

    .line 509
    :pswitch_1
    aget-object p1, p1, v8

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setSlidVersion(I)V

    goto/16 :goto_2

    .line 505
    :pswitch_2
    invoke-direct {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->_parseAlias([Ljava/lang/String;)V

    goto/16 :goto_2

    .line 501
    :pswitch_3
    invoke-direct {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->_parseTouch([Ljava/lang/String;)V

    goto/16 :goto_2

    .line 497
    :pswitch_4
    invoke-direct {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->_parseKey([Ljava/lang/String;)V

    goto/16 :goto_2

    .line 490
    :pswitch_5
    array-length v2, p1

    if-lt v2, v6, :cond_5

    .line 491
    aget-object v2, p1, v8

    invoke-static {v2, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v2

    aget-object v1, p1, v1

    invoke-static {v1, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v1

    aget-object v3, p1, v7

    invoke-static {v3, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result v3

    aget-object p1, p1, v5

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, v2, v1, v3, p1}, Landroid/car/touch_key/TouchKeyConfig;->setRect(IIII)V

    goto :goto_2

    .line 493
    :cond_5
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseLine CFG_RECT fail, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 487
    :pswitch_6
    aget-object p1, p1, v8

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setXYSwap(Z)V

    goto :goto_2

    .line 484
    :pswitch_7
    aget-object p1, p1, v8

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setYRev(Z)V

    goto :goto_2

    .line 481
    :pswitch_8
    aget-object p1, p1, v8

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setXRev(Z)V

    goto :goto_2

    .line 478
    :pswitch_9
    aget-object p1, p1, v8

    invoke-static {p1, v0}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setVersion(I)V

    goto :goto_2

    .line 471
    :pswitch_a
    array-length v0, p1

    if-lt v0, v7, :cond_6

    .line 472
    aget-object v0, p1, v8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/car/touch_key/TouchKeyConfig;->addConfig(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 474
    :cond_6
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseLine CFG_CONFIG fail, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x474c8bf6 -> :sswitch_a
        -0x339a8fef -> :sswitch_9
        0x1223f -> :sswitch_8
        0x2651e4 -> :sswitch_7
        0x3b79e30 -> :sswitch_6
        0x4c4e71f -> :sswitch_5
        0x504801c -> :sswitch_4
        0x512979d -> :sswitch_3
        0x3fc0a8b8 -> :sswitch_2
        0x76b26691 -> :sswitch_1
        0x76d27742 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private _parseSlideKey([Ljava/lang/String;)V
    .locals 13

    if-nez p1, :cond_0

    .line 627
    sget-object p1, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    const-string v0, "_parseSlideKey fail, items=null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 630
    :cond_0
    array-length v0, p1

    const/16 v1, 0xb

    if-ge v0, v1, :cond_1

    .line 631
    sget-object v0, Landroid/car/touch_key/TouchKeyConfig;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_parseKey fail, length < 11, items.length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 634
    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 635
    invoke-static {v0}, Landroid/car/touch_key/TouchKeyConfig;->parseKeyPos(Ljava/lang/String;)I

    move-result v2

    const/4 v0, 0x2

    const/4 v3, -0x1

    .line 636
    invoke-static {p1, v0, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v0

    const/4 v4, 0x3

    .line 637
    invoke-static {p1, v4, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x4

    .line 638
    invoke-static {p1, v5, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v5

    const/4 v6, 0x5

    .line 639
    invoke-static {p1, v6, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v6

    const/4 v7, 0x6

    .line 640
    invoke-static {p1, v7, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v7

    const/4 v8, 0x7

    .line 641
    invoke-static {p1, v8, v3}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v8

    const/16 v3, 0x8

    const-string v9, ""

    .line 642
    invoke-static {p1, v3, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v10

    const/16 v3, 0x9

    .line 643
    invoke-static {p1, v3, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v11

    const/16 v3, 0xa

    .line 644
    invoke-static {p1, v3, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result v12

    .line 645
    invoke-static {p1, v1, v9}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/car/touch_key/TouchKeyConfig;->getKeyIdByName(Ljava/lang/String;)I

    move-result p1

    move v3, v0

    move v9, v10

    move v10, v11

    move v11, v12

    move v12, p1

    .line 646
    invoke-static/range {v2 .. v12}, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->make(IIIIIIIIIII)Landroid/car/touch_key/TouchKeyConfig$SlideKey;

    move-result-object p1

    .line 648
    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->addSlideKey(Landroid/car/touch_key/TouchKeyConfig$SlideKey;)V

    return-void
.end method

.method private _parseTouch([Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 585
    invoke-static {p1, v1, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToBool([Ljava/lang/String;IZ)Z

    move-result v1

    const/4 v2, 0x2

    .line 586
    invoke-static {p1, v2, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToBool([Ljava/lang/String;IZ)Z

    move-result v2

    const/4 v3, 0x5

    .line 587
    invoke-static {p1, v3, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v3

    const/4 v4, 0x6

    .line 588
    invoke-static {p1, v4, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v4

    const/4 v5, 0x7

    .line 589
    invoke-static {p1, v5, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v5

    const/16 v6, 0x8

    .line 590
    invoke-static {p1, v6, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result v6

    const/16 v7, 0xa

    .line 591
    invoke-static {p1, v7, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToBool([Ljava/lang/String;IZ)Z

    move-result v7

    const/16 v8, 0xb

    .line 592
    invoke-static {p1, v8, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStrToInt([Ljava/lang/String;II)I

    move-result p1

    .line 594
    invoke-virtual {p0, v1}, Landroid/car/touch_key/TouchKeyConfig;->setXRev(Z)V

    .line 595
    invoke-virtual {p0, v2}, Landroid/car/touch_key/TouchKeyConfig;->setYRev(Z)V

    .line 596
    invoke-virtual {p0, v7}, Landroid/car/touch_key/TouchKeyConfig;->setXYSwap(Z)V

    .line 597
    invoke-virtual {p0, v3, v4, v5, v6}, Landroid/car/touch_key/TouchKeyConfig;->setRect(IIII)V

    .line 598
    invoke-virtual {p0, p1}, Landroid/car/touch_key/TouchKeyConfig;->setVersion(I)V

    return-void
.end method

.method private static arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 521
    array-length v0, p0

    if-le v0, p1, :cond_0

    .line 522
    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p2
.end method

.method private static arrStrToBool([Ljava/lang/String;IZ)Z
    .locals 1

    const/4 v0, 0x0

    .line 536
    invoke-static {p0, p1, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 538
    invoke-static {p0, p2}, Landroid/car/utils/NumberUtils;->parseBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_0
    return p2
.end method

.method private static arrStrToInt([Ljava/lang/String;II)I
    .locals 1

    const/4 v0, 0x0

    .line 528
    invoke-static {p0, p1, v0}, Landroid/car/touch_key/TouchKeyConfig;->arrStr([Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 530
    invoke-static {p0, p2}, Landroid/car/utils/NumberUtils;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_0
    return p2
.end method

.method public static getKeyIdByName(Ljava/lang/String;)I
    .locals 0

    .line 81
    invoke-static {p0}, Landroid/car/define/CarKeyDefine;->nameToCarKey(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getKeyName(I)Ljava/lang/String;
    .locals 1

    .line 62
    invoke-static {p0}, Landroid/car/define/CarKeyDefine;->getCarKeyName(I)Ljava/lang/String;

    move-result-object p0

    .line 63
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "UNKNOWN_KEY"

    return-object p0

    :cond_0
    const-string v0, "CAR_"

    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    .line 66
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static parseKeyPos(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 72
    :goto_0
    sget-object v1, Landroid/car/touch_key/TouchKeyConfig;->KEY_POS_NAME:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 73
    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private setSlidVersion(I)V
    .locals 0

    .line 621
    iput p1, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeyVersion:I

    return-void
.end method


# virtual methods
.method public addAliasConfig(III)Z
    .locals 3

    .line 390
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 391
    iget v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    if-ne v2, p1, :cond_0

    .line 392
    iput p1, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->aliasKey:I

    .line 393
    iput p2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    .line 394
    iput p3, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->longKey:I

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public addComment(Ljava/lang/String;)V
    .locals 1

    .line 325
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 386
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addKey(Landroid/car/touch_key/TouchKeyConfig$TouchKey;)V
    .locals 1

    .line 365
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addSlideKey(Landroid/car/touch_key/TouchKeyConfig$SlideKey;)V
    .locals 1

    .line 373
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearComment()V
    .locals 1

    .line 329
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public getConfigString()Ljava/lang/String;
    .locals 8

    .line 653
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 654
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VERSION,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/touch_key/TouchKeyConfig;->version:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, ","

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 656
    iget-object v5, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 657
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CONFIG,"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 660
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RECT,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "X_REV,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Landroid/car/touch_key/TouchKeyConfig;->xRev:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Y_REV,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Landroid/car/touch_key/TouchKeyConfig;->yRev:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 663
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "XY_SWAP,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Landroid/car/touch_key/TouchKeyConfig;->xySwap:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 666
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "KEY,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasAliasKey()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 668
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ALIAS,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->toAliasString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 672
    :cond_2
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 673
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SLIDE_VERSION,"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeyVersion:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 674
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/touch_key/TouchKeyConfig$SlideKey;

    .line 675
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SLIDE_KEY,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$SlideKey;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 678
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 349
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 345
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public hasAliasKey()Z
    .locals 2

    .line 756
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 757
    invoke-virtual {v1}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasAliasKey()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public hasKey()Z
    .locals 1

    .line 752
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public loadFromFile(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 424
    :try_start_0
    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 425
    :try_start_1
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 428
    :goto_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    .line 440
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 442
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    return p1

    .line 432
    :cond_0
    :try_start_3
    invoke-direct {p0, v0}, Landroid/car/touch_key/TouchKeyConfig;->_parseLine(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v1, v0

    goto :goto_4

    :catch_2
    move-exception p1

    .line 436
    :goto_2
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_1

    .line 440
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 442
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_3
    const/4 p1, 0x0

    return p1

    :goto_4
    if-eqz v1, :cond_2

    .line 440
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    .line 442
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 443
    :cond_2
    :goto_5
    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method

.method public loadFromString(Ljava/lang/String;)Z
    .locals 1

    .line 402
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 404
    :try_start_0
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 407
    :goto_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 411
    :cond_0
    invoke-direct {p0, v0}, Landroid/car/touch_key/TouchKeyConfig;->_parseLine(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 415
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public removeAllKey()V
    .locals 1

    .line 369
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public removeAllSlideKey()V
    .locals 1

    .line 377
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 272
    iput v0, p0, Landroid/car/touch_key/TouchKeyConfig;->version:I

    .line 273
    iput-boolean v0, p0, Landroid/car/touch_key/TouchKeyConfig;->xRev:Z

    .line 274
    iput-boolean v0, p0, Landroid/car/touch_key/TouchKeyConfig;->yRev:Z

    .line 275
    iput-boolean v0, p0, Landroid/car/touch_key/TouchKeyConfig;->xySwap:Z

    .line 276
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 277
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 278
    iput v0, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeyVersion:I

    .line 279
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->slideKeys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 280
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 281
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public resetKeys()V
    .locals 0

    .line 381
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig;->removeAllKey()V

    .line 382
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig;->removeAllSlideKey()V

    return-void
.end method

.method public saveToFile(Ljava/lang/String;)V
    .locals 3

    .line 683
    invoke-virtual {p0}, Landroid/car/touch_key/TouchKeyConfig;->getConfigString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 686
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 687
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 688
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 689
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    nop

    goto :goto_0

    :catch_1
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_0

    .line 693
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 695
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_1
    return-void
.end method

.method public setRect(IIII)V
    .locals 1

    .line 337
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public setRect(Landroid/graphics/Rect;)V
    .locals 1

    .line 341
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 333
    iput p1, p0, Landroid/car/touch_key/TouchKeyConfig;->version:I

    return-void
.end method

.method public setXRev(Z)V
    .locals 0

    .line 353
    iput-boolean p1, p0, Landroid/car/touch_key/TouchKeyConfig;->xRev:Z

    return-void
.end method

.method public setXYSwap(Z)V
    .locals 0

    .line 361
    iput-boolean p1, p0, Landroid/car/touch_key/TouchKeyConfig;->xySwap:Z

    return-void
.end method

.method public setYRev(Z)V
    .locals 0

    .line 357
    iput-boolean p1, p0, Landroid/car/touch_key/TouchKeyConfig;->yRev:Z

    return-void
.end method

.method public testKeyIndex(I)I
    .locals 3

    .line 743
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 744
    invoke-virtual {v1}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->isIndexKey()Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->keyIndex:I

    if-ne v2, p1, :cond_0

    .line 745
    iget p1, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public testKeyPos(II)I
    .locals 3

    .line 734
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 735
    invoke-virtual {v1, p1, p2}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->isPtInKey(II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 736
    iget p1, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->shortKey:I

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TouchKeyConfig{"

    .line 287
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nversion="

    .line 288
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    iget v1, p0, Landroid/car/touch_key/TouchKeyConfig;->version:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\nxRev="

    .line 290
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    iget-boolean v1, p0, Landroid/car/touch_key/TouchKeyConfig;->xRev:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\nyRev="

    .line 292
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    iget-boolean v1, p0, Landroid/car/touch_key/TouchKeyConfig;->yRev:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\nxySwap="

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    iget-boolean v1, p0, Landroid/car/touch_key/TouchKeyConfig;->xySwap:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",\nrect="

    .line 296
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 298
    :goto_0
    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-string v4, "}"

    const-string v5, "]={"

    if-ge v2, v3, :cond_1

    .line 299
    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 300
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ",\nshortKey["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->hasAliasKey()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, " -- "

    .line 303
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    invoke-virtual {v3}, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->toAliasString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 309
    :cond_1
    :goto_1
    iget-object v2, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 310
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ",\ncomment["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    iget-object v2, p0, Landroid/car/touch_key/TouchKeyConfig;->comments:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 314
    :cond_2
    iget-object v1, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, ",\nconfig:"

    .line 315
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    .line 317
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->configs:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 321
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public translateToV2(II)V
    .locals 5

    .line 703
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 704
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    .line 705
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    iget v0, v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    if-gtz v0, :cond_1

    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    iget v0, v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    if-gtz v0, :cond_1

    .line 707
    :cond_0
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 709
    :cond_1
    iget-boolean v0, p0, Landroid/car/touch_key/TouchKeyConfig;->xySwap:Z

    if-eqz v0, :cond_3

    .line 710
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget-object v3, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget-object v4, p0, Landroid/car/touch_key/TouchKeyConfig;->rect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 712
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 713
    iget v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    if-ltz v2, :cond_2

    .line 714
    iget v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    .line 715
    iget v3, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    iput v3, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    .line 716
    iput v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    goto :goto_0

    .line 720
    :cond_3
    iget-boolean v0, p0, Landroid/car/touch_key/TouchKeyConfig;->xRev:Z

    if-eqz v0, :cond_4

    .line 721
    iget-object v0, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 722
    iget v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    sub-int v2, p1, v2

    iput v2, v1, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerX:I

    goto :goto_1

    .line 725
    :cond_4
    iget-boolean p1, p0, Landroid/car/touch_key/TouchKeyConfig;->yRev:Z

    if-eqz p1, :cond_5

    .line 726
    iget-object p1, p0, Landroid/car/touch_key/TouchKeyConfig;->keys:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;

    .line 727
    iget v1, v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    sub-int v1, p2, v1

    iput v1, v0, Landroid/car/touch_key/TouchKeyConfig$TouchKey;->centerY:I

    goto :goto_2

    :cond_5
    const/4 p1, 0x2

    .line 730
    iput p1, p0, Landroid/car/touch_key/TouchKeyConfig;->version:I

    return-void
.end method
