.class public final Landroid/car/define/RadioDefine$RadioData;
.super Landroid/car/define/ServiceDefine$ServerDataBase;
.source "RadioDefine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/RadioDefine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RadioData"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public nBandType:I

.field public nCurPos:I

.field public nFlag:I

.field public nFlagRds:I

.field public nFreqMax:I

.field public nFreqMin:I

.field public nFreqStep:I

.field public nMainFreq:I

.field public nPtyRecvIndex:I

.field public nPtySelIndex:I

.field public nSeekState:I

.field public nSubFreq1:I

.field public nSubFreq2:I

.field public nSubFreq3:I

.field public nSubFreq4:I

.field public nSubFreq5:I

.field public nSubFreq6:I

.field public strRdsPs:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Landroid/car/define/ServiceDefine$ServerDataBase;-><init>()V

    return-void
.end method


# virtual methods
.method public copyFrom(Landroid/car/define/RadioDefine$RadioData;)V
    .locals 1

    if-ne p0, p1, :cond_0

    return-void

    .line 240
    :cond_0
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 241
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    .line 242
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 243
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    .line 244
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    .line 245
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    .line 246
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    .line 247
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    .line 248
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    .line 249
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    .line 250
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    .line 251
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    .line 252
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    .line 253
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    .line 255
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    .line 257
    iget-object v0, p1, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    iput-object v0, p0, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    .line 258
    iget v0, p1, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    .line 259
    iget p1, p1, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    iput p1, p0, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    .line 172
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    .line 178
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    .line 179
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    .line 180
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    .line 186
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    .line 187
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    .line 214
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    .line 215
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    .line 216
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    .line 217
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    .line 218
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    .line 219
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    .line 220
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    .line 221
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    .line 222
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    .line 223
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    .line 224
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    .line 225
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    .line 226
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    .line 227
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    .line 229
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    const/4 v1, 0x0

    .line 231
    iput-object v1, p0, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    .line 232
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    .line 233
    iput v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RadioData{nBandType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nCurPos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nMainFreq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSeekState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq4="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq5="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nSubFreq6="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nFreqStep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nFreqMin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nFreqMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nFlagRds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", strRdsPs=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", nPtyRecvIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nPtySelIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 191
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nBandType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 192
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nCurPos:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nMainFreq:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 194
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSeekState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq1:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq2:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq3:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 199
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq4:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 200
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq5:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 201
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nSubFreq6:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 202
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqStep:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 203
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMin:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 204
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFreqMax:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 206
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nFlagRds:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 208
    iget-object v0, p0, Landroid/car/define/RadioDefine$RadioData;->strRdsPs:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 209
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtyRecvIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 210
    iget v0, p0, Landroid/car/define/RadioDefine$RadioData;->nPtySelIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
