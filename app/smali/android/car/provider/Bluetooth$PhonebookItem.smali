.class public Landroid/car/provider/Bluetooth$PhonebookItem;
.super Ljava/lang/Object;
.source "Bluetooth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/provider/Bluetooth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PhonebookItem"
.end annotation


# static fields
.field static final EMPTY_STRING:Ljava/lang/String; = ""

.field public static final TYPE_CallIn:I = 0x2

.field public static final TYPE_CallOut:I = 0x1

.field public static final TYPE_Missed:I = 0x3

.field public static final TYPE_Phonebook:I


# instance fields
.field public _beginTime:J

.field public _duringTime:J

.field public _id:I

.field public _name:Ljava/lang/String;

.field public _number:Ljava/lang/String;

.field public _py_char:C

.field public _type:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 359
    iput v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    const/4 v0, 0x0

    .line 360
    iput v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    const-string v1, ""

    .line 361
    iput-object v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    .line 362
    iput-object v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 363
    iput-wide v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    .line 364
    iput-wide v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    .line 365
    iput-char v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;JJ)V
    .locals 0

    .line 389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 390
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    .line 391
    iput p2, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    const-string p1, ""

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p1

    .line 392
    :goto_0
    iput-object p3, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    if-eqz p4, :cond_1

    move-object p1, p4

    .line 393
    :cond_1
    iput-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    .line 394
    iput-wide p5, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    .line 395
    iput-wide p7, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    const/4 p1, 0x0

    .line 396
    iput-char p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;JJC)V
    .locals 0

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 401
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    .line 402
    iput p2, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    const-string p1, ""

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p1

    .line 403
    :goto_0
    iput-object p3, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    if-eqz p4, :cond_1

    move-object p1, p4

    .line 404
    :cond_1
    iput-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    .line 405
    iput-wide p5, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    .line 406
    iput-wide p7, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    .line 407
    iput-char p9, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 379
    iput v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    .line 380
    iput p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    const-string p1, ""

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    .line 381
    :goto_0
    iput-object p2, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    if-eqz p3, :cond_1

    move-object p1, p3

    .line 382
    :cond_1
    iput-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 383
    iput-wide p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    .line 384
    iput-wide p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    const/4 p1, 0x0

    .line 385
    iput-char p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 369
    iput v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    const/4 v0, 0x0

    .line 370
    iput v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    const-string v1, ""

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 371
    :goto_0
    iput-object p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, v1

    .line 372
    :goto_1
    iput-object p2, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 373
    iput-wide p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    .line 374
    iput-wide p1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    .line 375
    iput-char v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    return-void
.end method


# virtual methods
.method public getID()I
    .locals 1

    .line 411
    iget v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 419
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 423
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 415
    iget v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    return v0
.end method

.method public isNameAndNumberEmpty()Z
    .locals 1

    .line 427
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 428
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PhonebookItem [_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", _name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", _number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_py_char="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-char v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_py_char:C

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", _beginTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", duringTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
