.class public Landroid/car/provider/Bluetooth$PhonebookCursor;
.super Ljava/lang/Object;
.source "Bluetooth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/provider/Bluetooth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PhonebookCursor"
.end annotation


# instance fields
.field mCursor:Landroid/database/Cursor;

.field mIBeginTime:I

.field mIDuringTIme:I

.field mIID:I

.field mIName:I

.field mINumber:I

.field mIPyChar:I

.field mIType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 284
    invoke-virtual {p0, v0}, Landroid/car/provider/Bluetooth$PhonebookCursor;->setCursor(Landroid/database/Cursor;)V

    return-void
.end method

.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 0

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    invoke-virtual {p0, p1}, Landroid/car/provider/Bluetooth$PhonebookCursor;->setCursor(Landroid/database/Cursor;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 323
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getCursor()Landroid/database/Cursor;
    .locals 1

    .line 319
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method public getPhonebookItem()Landroid/car/provider/Bluetooth$PhonebookItem;
    .locals 13

    .line 327
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 330
    :cond_0
    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIID:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 331
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIType:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 332
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIName:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 333
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mINumber:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 334
    iget v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIBeginTime:I

    const-wide/16 v1, 0x0

    const/4 v7, -0x1

    if-eq v0, v7, :cond_1

    iget-object v8, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    goto :goto_0

    :cond_1
    move-wide v8, v1

    .line 335
    :goto_0
    iget v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIDuringTIme:I

    if-eq v0, v7, :cond_2

    iget-object v1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    goto :goto_1

    :cond_2
    move-wide v0, v1

    .line 338
    :goto_1
    iget v2, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIPyChar:I

    const/4 v10, 0x0

    if-eq v2, v7, :cond_3

    .line 339
    iget-object v7, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 340
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    .line 341
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v2

    move v11, v2

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    .line 345
    :goto_2
    new-instance v12, Landroid/car/provider/Bluetooth$PhonebookItem;

    move-object v2, v12

    move-wide v7, v8

    move-wide v9, v0

    invoke-direct/range {v2 .. v11}, Landroid/car/provider/Bluetooth$PhonebookItem;-><init>(IILjava/lang/String;Ljava/lang/String;JJC)V

    return-object v12
.end method

.method public setCursor(Landroid/database/Cursor;)V
    .locals 1

    .line 292
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    if-eq v0, p1, :cond_2

    if-eqz v0, :cond_0

    .line 294
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 296
    :cond_0
    iput-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    .line 298
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    if-nez p1, :cond_1

    const/4 p1, -0x1

    .line 299
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIID:I

    .line 300
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIName:I

    .line 301
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mINumber:I

    .line 302
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIType:I

    return-void

    :cond_1
    const-string v0, "_id"

    .line 306
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIID:I

    .line 307
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIName:I

    .line 308
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_phone"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mINumber:I

    .line 309
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_type"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIType:I

    .line 310
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_begin"

    .line 311
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIBeginTime:I

    .line 312
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_during"

    .line 313
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIDuringTIme:I

    .line 314
    iget-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mCursor:Landroid/database/Cursor;

    const-string v0, "_py_char"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookCursor;->mIPyChar:I

    :cond_2
    return-void
.end method
