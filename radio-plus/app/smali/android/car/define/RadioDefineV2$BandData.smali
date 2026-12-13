.class public Landroid/car/define/RadioDefineV2$BandData;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefineV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BandData"
.end annotation


# instance fields
.field public final MAIN_FREQ_KEY:Ljava/lang/String;

.field public final RANGE_INFO_KEY:Ljava/lang/String;

.field public final band:I

.field public final list:[Landroid/car/define/RadioDefineV2$SavedList;

.field public mainFreq:I

.field public final rangeInfo:Landroid/car/define/RadioDefineV2$FreqRangeInfo;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    .line 558
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 550
    new-instance v0, Landroid/car/define/RadioDefineV2$FreqRangeInfo;

    invoke-direct {v0}, Landroid/car/define/RadioDefineV2$FreqRangeInfo;-><init>()V

    iput-object v0, p0, Landroid/car/define/RadioDefineV2$BandData;->rangeInfo:Landroid/car/define/RadioDefineV2$FreqRangeInfo;

    const/4 v0, 0x2

    .line 553
    new-array v0, v0, [Landroid/car/define/RadioDefineV2$SavedList;

    iput-object v0, p0, Landroid/car/define/RadioDefineV2$BandData;->list:[Landroid/car/define/RadioDefineV2$SavedList;

    .line 559
    iput p1, p0, Landroid/car/define/RadioDefineV2$BandData;->band:I

    .line 560
    invoke-static {p1}, Landroid/car/define/RadioDefineV2;->getBandDefFreq(I)I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefineV2$BandData;->mainFreq:I

    const-string v0, "data.radio.range_info_"

    .line 562
    invoke-static {v0, p1}, Landroid/car/define/RadioDefineV2;->getBandKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/RadioDefineV2$BandData;->RANGE_INFO_KEY:Ljava/lang/String;

    const-string v0, "data.radio.main_freq_"

    .line 563
    invoke-static {v0, p1}, Landroid/car/define/RadioDefineV2;->getBandKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/car/define/RadioDefineV2$BandData;->MAIN_FREQ_KEY:Ljava/lang/String;

    const/4 p1, 0x0

    .line 565
    :goto_0
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$BandData;->list:[Landroid/car/define/RadioDefineV2$SavedList;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 566
    new-instance v1, Landroid/car/define/RadioDefineV2$SavedList;

    invoke-direct {v1}, Landroid/car/define/RadioDefineV2$SavedList;-><init>()V

    aput-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getList(I)Landroid/car/define/RadioDefineV2$SavedList;
    .locals 2

    if-ltz p1, :cond_0

    .line 582
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$BandData;->list:[Landroid/car/define/RadioDefineV2$SavedList;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 583
    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getListItem(II)Landroid/car/define/RadioDefineV2$SavedItem;
    .locals 0

    .line 590
    invoke-virtual {p0, p1}, Landroid/car/define/RadioDefineV2$BandData;->getList(I)Landroid/car/define/RadioDefineV2$SavedList;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 592
    invoke-virtual {p1, p2}, Landroid/car/define/RadioDefineV2$SavedList;->get(I)Landroid/car/define/RadioDefineV2$SavedItem;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 572
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BandData{band="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$BandData;->band:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rangeInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefineV2$BandData;->rangeInfo:Landroid/car/define/RadioDefineV2$FreqRangeInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mainFreq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$BandData;->mainFreq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", list="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefineV2$BandData;->list:[Landroid/car/define/RadioDefineV2$SavedList;

    .line 576
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
