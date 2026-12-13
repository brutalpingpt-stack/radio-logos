.class public Landroid/car/define/RadioDefineV2$SavedList;
.super Ljava/lang/Object;
.source "RadioDefineV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefineV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SavedList"
.end annotation


# instance fields
.field private final list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/define/RadioDefineV2$SavedItem;",
            ">;"
        }
    .end annotation
.end field

.field public selected:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 472
    iput v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    return-void
.end method


# virtual methods
.method public add(Landroid/car/define/RadioDefineV2$SavedItem;)V
    .locals 1

    .line 480
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, -0x1

    .line 475
    iput v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    .line 476
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public clone()Landroid/car/define/RadioDefineV2$SavedList;
    .locals 3

    .line 540
    new-instance v0, Landroid/car/define/RadioDefineV2$SavedList;

    invoke-direct {v0}, Landroid/car/define/RadioDefineV2$SavedList;-><init>()V

    .line 541
    iget-object v1, v0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 542
    iget-object v1, v0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 543
    iget v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    iput v1, v0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 470
    invoke-virtual {p0}, Landroid/car/define/RadioDefineV2$SavedList;->clone()Landroid/car/define/RadioDefineV2$SavedList;

    move-result-object v0

    return-object v0
.end method

.method public get(I)Landroid/car/define/RadioDefineV2$SavedItem;
    .locals 1

    if-ltz p1, :cond_0

    .line 519
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 520
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/define/RadioDefineV2$SavedItem;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSelectItem()Landroid/car/define/RadioDefineV2$SavedItem;
    .locals 1

    .line 527
    iget v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    invoke-virtual {p0, v0}, Landroid/car/define/RadioDefineV2$SavedList;->get(I)Landroid/car/define/RadioDefineV2$SavedItem;

    move-result-object v0

    return-object v0
.end method

.method public loadFromBundle(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "count"

    .line 505
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 506
    iget-object v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 508
    new-instance v2, Landroid/car/define/RadioDefineV2$SavedItem;

    invoke-direct {v2}, Landroid/car/define/RadioDefineV2$SavedItem;-><init>()V

    .line 509
    invoke-virtual {v2, p1, v1}, Landroid/car/define/RadioDefineV2$SavedItem;->loadFromBundle(Landroid/os/Bundle;I)V

    .line 510
    iget-object v3, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public remove(I)V
    .locals 1

    .line 484
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public remove(Landroid/car/define/RadioDefineV2$SavedItem;)V
    .locals 1

    .line 488
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public saveToBundle(Landroid/os/Bundle;)V
    .locals 2

    .line 492
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "count"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 493
    :goto_0
    iget-object v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 494
    iget-object v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/define/RadioDefineV2$SavedItem;

    .line 495
    invoke-virtual {v1, p1, v0}, Landroid/car/define/RadioDefineV2$SavedItem;->saveToBundle(Landroid/os/Bundle;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 1

    .line 515
    iget-object v0, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 532
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SavedList{list="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->list:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", selected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefineV2$SavedList;->selected:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
