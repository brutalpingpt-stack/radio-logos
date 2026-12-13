.class public Landroid/car/provider/Bluetooth$Phonebook;
.super Landroid/car/provider/Bluetooth$ItemBase;
.source "Bluetooth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/provider/Bluetooth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Phonebook"
.end annotation


# static fields
.field private static final INSTANCE:Landroid/car/provider/Bluetooth$Phonebook;

.field static mCollator:Ljava/text/Collator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 133
    new-instance v0, Landroid/car/provider/Bluetooth$Phonebook;

    invoke-direct {v0}, Landroid/car/provider/Bluetooth$Phonebook;-><init>()V

    sput-object v0, Landroid/car/provider/Bluetooth$Phonebook;->INSTANCE:Landroid/car/provider/Bluetooth$Phonebook;

    .line 134
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    sput-object v0, Landroid/car/provider/Bluetooth$Phonebook;->mCollator:Ljava/text/Collator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 137
    sget-object v0, Landroid/car/provider/Bluetooth$TableInfo;->CONTENT_PHONEBOOK_URI:Landroid/net/Uri;

    invoke-direct {p0, v0}, Landroid/car/provider/Bluetooth$ItemBase;-><init>(Landroid/net/Uri;)V

    return-void
.end method

.method private clearInvalidNumber(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 212
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 217
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 218
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-eq v2, v3, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-lez v0, :cond_3

    .line 225
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_3
    return-object p1
.end method

.method public static getInstance()Landroid/car/provider/Bluetooth$Phonebook;
    .locals 1

    .line 141
    sget-object v0, Landroid/car/provider/Bluetooth$Phonebook;->INSTANCE:Landroid/car/provider/Bluetooth$Phonebook;

    return-object v0
.end method


# virtual methods
.method public addItem(Landroid/content/ContentResolver;Ljava/lang/String;Landroid/car/provider/Bluetooth$PhonebookItem;)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 189
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    invoke-virtual {p3}, Landroid/car/provider/Bluetooth$PhonebookItem;->isNameAndNumberEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 195
    :cond_1
    iget-object v1, p0, Landroid/car/provider/Bluetooth$Phonebook;->mBaseUri:Landroid/net/Uri;

    invoke-static {v1, p2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 197
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 198
    iget-object v2, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_name:Ljava/lang/String;

    const-string v3, "_name"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object p3, p3, Landroid/car/provider/Bluetooth$PhonebookItem;->_number:Ljava/lang/String;

    const-string v2, "_phone"

    invoke-virtual {v1, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :cond_2
    :goto_0
    return v0
.end method

.method public bridge synthetic deleteAll(Landroid/content/ContentResolver;Ljava/lang/String;)Z
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->deleteAll(Landroid/content/ContentResolver;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic deleteItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .locals 0

    .line 132
    invoke-super {p0, p1, p2, p3}, Landroid/car/provider/Bluetooth$ItemBase;->deleteItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public findNameFromNumber(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 155
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 160
    :cond_0
    invoke-virtual {p0, p2}, Landroid/car/provider/Bluetooth$Phonebook;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 163
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x5

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-gt p2, v0, :cond_1

    const/4 p2, 0x0

    const-string v5, "_phone = ?"

    .line 164
    new-array v6, v4, [Ljava/lang/String;

    aput-object p3, v6, v2

    const/4 v7, 0x0

    move-object v2, p1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    const-string v5, "_phone like ?"

    .line 168
    new-array v6, v4, [Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "%"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-direct {p0, p3}, Landroid/car/provider/Bluetooth$Phonebook;->clearInvalidNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v6, v2

    const/4 v7, 0x0

    move-object v2, p1

    move-object v4, p2

    .line 168
    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    .line 174
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 175
    new-instance p2, Landroid/car/provider/Bluetooth$PhonebookCursor;

    invoke-direct {p2, p1}, Landroid/car/provider/Bluetooth$PhonebookCursor;-><init>(Landroid/database/Cursor;)V

    .line 176
    invoke-virtual {p2}, Landroid/car/provider/Bluetooth$PhonebookCursor;->getPhonebookItem()Landroid/car/provider/Bluetooth$PhonebookItem;

    move-result-object p2

    invoke-virtual {p2}, Landroid/car/provider/Bluetooth$PhonebookItem;->getName()Ljava/lang/String;

    move-result-object p2

    move-object v1, p2

    .line 178
    :cond_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-object v1
.end method

.method public bridge synthetic getCount(Landroid/content/ContentResolver;Ljava/lang/String;)I
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->getCount(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Landroid/car/provider/Bluetooth$PhonebookItem;
    .locals 0

    .line 132
    invoke-super {p0, p1, p2, p3}, Landroid/car/provider/Bluetooth$ItemBase;->getItem(Landroid/content/ContentResolver;Ljava/lang/String;I)Landroid/car/provider/Bluetooth$PhonebookItem;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .locals 0

    .line 132
    invoke-super {p0, p1}, Landroid/car/provider/Bluetooth$ItemBase;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getUriFor(Ljava/lang/String;I)Landroid/net/Uri;
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->getUriFor(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic query(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 132
    invoke-super {p0, p1, p2}, Landroid/car/provider/Bluetooth$ItemBase;->query(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic query(Landroid/content/ContentResolver;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 132
    invoke-super/range {p0 .. p6}, Landroid/car/provider/Bluetooth$ItemBase;->query(Landroid/content/ContentResolver;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
