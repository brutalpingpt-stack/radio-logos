.class public Landroid/car/provider/Bluetooth$Calllog;
.super Landroid/car/provider/Bluetooth$ItemBase;
.source "Bluetooth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/provider/Bluetooth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Calllog"
.end annotation


# static fields
.field private static final INSTANCE:Landroid/car/provider/Bluetooth$Calllog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 233
    new-instance v0, Landroid/car/provider/Bluetooth$Calllog;

    invoke-direct {v0}, Landroid/car/provider/Bluetooth$Calllog;-><init>()V

    sput-object v0, Landroid/car/provider/Bluetooth$Calllog;->INSTANCE:Landroid/car/provider/Bluetooth$Calllog;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 236
    sget-object v0, Landroid/car/provider/Bluetooth$TableInfo;->CONTENT_CALLLOG_URI:Landroid/net/Uri;

    invoke-direct {p0, v0}, Landroid/car/provider/Bluetooth$ItemBase;-><init>(Landroid/net/Uri;)V

    return-void
.end method

.method public static getInstance()Landroid/car/provider/Bluetooth$Calllog;
    .locals 1

    .line 240
    sget-object v0, Landroid/car/provider/Bluetooth$Calllog;->INSTANCE:Landroid/car/provider/Bluetooth$Calllog;

    return-object v0
.end method


# virtual methods
.method public addItem(Landroid/content/ContentResolver;Ljava/lang/String;Landroid/car/provider/Bluetooth$PhonebookItem;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 245
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 248
    :cond_0
    invoke-virtual {p3}, Landroid/car/provider/Bluetooth$PhonebookItem;->isNameAndNumberEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 251
    :cond_1
    iget-object v1, p0, Landroid/car/provider/Bluetooth$Calllog;->mBaseUri:Landroid/net/Uri;

    invoke-static {v1, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 253
    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    .line 255
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 256
    iget-object v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    const-string v3, "_name"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget-object v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    const-string v3, "_phone"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_type:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "_type"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 259
    iget-wide v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_beginTime:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "_begin"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 260
    iget-wide v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_duringTime:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string v2, "_during"

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 263
    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :cond_2
    :goto_0
    return v0
.end method

.method public bridge synthetic deleteAll(Landroid/content/ContentResolver;Ljava/lang/String;)Z
    .locals 0

    .line 232
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->deleteAll(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic deleteItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .locals 0

    .line 232
    invoke-super {p0, p1, p2, p3}, Landroid/car/provider/Bluetooth$ItemBase;->deleteItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic getCount(Landroid/content/ContentResolver;Ljava/lang/String;)I
    .locals 0

    .line 232
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->getCount(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Landroid/car/provider/Bluetooth$PhonebookItem;
    .locals 0

    .line 232
    invoke-super {p0, p1, p2, p3}, Landroid/car/provider/Bluetooth$ItemBase;->getItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Landroid/car/provider/Bluetooth$PhonebookItem;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .locals 0

    .line 232
    invoke-super {p0, p1}, Landroid/car/provider/Bluetooth$ItemBase;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getUriFor(Ljava/lang/String;I)Landroid/net/Uri;
    .locals 0

    .line 232
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->getUriFor(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic query(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 232
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->query(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic query(Landroid/content/ContentResolver;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 232
    invoke-super/range {p0 .. p6}, Landroid/car/provider/Bluetooth$ItemBase;->query(Landroid/content/ContentResolver;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
