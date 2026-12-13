.class public Landroid/car/define/RadioDefineV2$RadioDataV2;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefineV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RadioDataV2"
.end annotation


# instance fields
.field public afOn:Z

.field public afSignal:Z

.field public final bandData:[Landroid/car/define/RadioDefineV2$BandData;

.field public currBand:I

.field public currListType:I

.field public locOn:Z

.field public psText:Ljava/lang/String;

.field public ptyOn:Z

.field public ptyRecvIndex:I

.field public ptySelIndex:I

.field public ptySignal:Z

.field public radioArea:I

.field public rdsEnable:Z

.field public seekState:I

.field public stOn:Z

.field public stSignal:Z

.field public taOn:Z

.field public taSignal:Z

.field public tpSignal:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 637
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 609
    new-array v0, v0, [Landroid/car/define/RadioDefineV2$BandData;

    iput-object v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->bandData:[Landroid/car/define/RadioDefineV2$BandData;

    const/4 v0, 0x0

    .line 638
    :goto_0
    iget-object v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->bandData:[Landroid/car/define/RadioDefineV2$BandData;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 639
    new-instance v2, Landroid/car/define/RadioDefineV2$BandData;

    invoke-direct {v2, v0}, Landroid/car/define/RadioDefineV2$BandData;-><init>(I)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getBandData(I)Landroid/car/define/RadioDefineV2$BandData;
    .locals 2

    if-ltz p1, :cond_0

    .line 644
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->bandData:[Landroid/car/define/RadioDefineV2$BandData;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 645
    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCurrBandData()Landroid/car/define/RadioDefineV2$BandData;
    .locals 1

    .line 651
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->currBand:I

    invoke-virtual {p0, v0}, Landroid/car/define/RadioDefineV2$RadioDataV2;->getBandData(I)Landroid/car/define/RadioDefineV2$BandData;

    move-result-object v0

    return-object v0
.end method

.method public getList(II)Landroid/car/define/RadioDefineV2$SavedList;
    .locals 0

    .line 655
    invoke-virtual {p0, p1}, Landroid/car/define/RadioDefineV2$RadioDataV2;->getBandData(I)Landroid/car/define/RadioDefineV2$BandData;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 657
    invoke-virtual {p1, p2}, Landroid/car/define/RadioDefineV2$BandData;->getList(I)Landroid/car/define/RadioDefineV2$SavedList;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getListItem(III)Landroid/car/define/RadioDefineV2$SavedItem;
    .locals 0

    .line 663
    invoke-virtual {p0, p1}, Landroid/car/define/RadioDefineV2$RadioDataV2;->getBandData(I)Landroid/car/define/RadioDefineV2$BandData;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 665
    invoke-virtual {p1, p2, p3}, Landroid/car/define/RadioDefineV2$BandData;->getListItem(II)Landroid/car/define/RadioDefineV2$SavedItem;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isCurrFmBand()Z
    .locals 1

    .line 671
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->currBand:I

    invoke-static {v0}, Landroid/car/define/RadioDefineV2;->isFmBand(I)Z

    move-result v0

    return v0
.end method

.method public isInPsSeek()Z
    .locals 2

    .line 687
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getLowShort(I)I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getLowShort(I)I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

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

.method public isInScan()Z
    .locals 2

    .line 683
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getLowShort(I)I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInSearch()Z
    .locals 2

    .line 679
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getLowShort(I)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInSeek()Z
    .locals 1

    .line 691
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getLowShort(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSeekBreak()Z
    .locals 1

    .line 675
    iget v0, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-static {v0}, Landroid/car/utils/NumberUtils;->getHighShort(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 696
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RadioDataV2{currBand="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->currBand:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", currListType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->currListType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bandData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->bandData:[Landroid/car/define/RadioDefineV2$BandData;

    .line 699
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", stOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->stOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", stSignal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->stSignal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", locOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->locOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", afOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->afOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", taOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->taOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", ptyOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->ptyOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", afSignal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->afSignal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", taSignal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->taSignal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", ptySignal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->ptySignal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", tpSignal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->tpSignal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", seekState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->seekState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ptySelIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->ptySelIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ptyRecvIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->ptyRecvIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", psText=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->psText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", rdsEnable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->rdsEnable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", radioArea="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$RadioDataV2;->radioArea:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
