.class public final Landroid/car/provider/Bluetooth$TableInfo;
.super Ljava/lang/Object;
.source "Bluetooth.java"

# interfaces
.implements Landroid/provider/BaseColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/provider/Bluetooth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TableInfo"
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "carbt"

.field public static final CALLLOG_DEFAULT_SORT_ORDER:Ljava/lang/String; = "_id DESC"

.field public static final CALLLOG_TABLENAME_PRE:Ljava/lang/String; = "_cl_"

.field public static final CONTENT_CALLLOG_ITEM_TYPE:Ljava/lang/String; = "vnd.android.cursor.item/btcalllog"

.field public static final CONTENT_CALLLOG_TYPE:Ljava/lang/String; = "vnd.android.cursor.dir/btcalllog"

.field public static final CONTENT_CALLLOG_URI:Landroid/net/Uri;

.field public static final CONTENT_PHONEBOOK_ITEM_TYPE:Ljava/lang/String; = "vnd.android.cursor.item/btphonebook"

.field public static final CONTENT_PHONEBOOK_TYPE:Ljava/lang/String; = "vnd.android.cursor.dir/btphonebook"

.field public static final CONTENT_PHONEBOOK_URI:Landroid/net/Uri;

.field public static final FIELD_BEGIN_TIME:Ljava/lang/String; = "_begin"

.field public static final FIELD_DURING_TIME:Ljava/lang/String; = "_during"

.field public static final FIELD_NAME:Ljava/lang/String; = "_name"

.field public static final FIELD_NUMBER:Ljava/lang/String; = "_phone"

.field public static final FIELD_PY_CHAR:Ljava/lang/String; = "_py_char"

.field public static final FIELD_SEARCH_INDEX:Ljava/lang/String; = "_search_index"

.field public static final FIELD_SORT_KEY:Ljava/lang/String; = "_sort_key"

.field public static final FIELD_TYPE:Ljava/lang/String; = "_type"

.field public static final PHONEBOOK_DEFAULT_SORT_ORDER:Ljava/lang/String; = "_sort_key"

.field public static final PHONEBOOK_PY_CHAR_PROJECTION:Ljava/lang/String; = "substr(_sort_key,1,1) AS _py_char"

.field public static final PHONEBOOK_TABLENAME_PRE:Ljava/lang/String; = "_pb_"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "content://carbt/phonebook"

    .line 494
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Landroid/car/provider/Bluetooth$TableInfo;->CONTENT_PHONEBOOK_URI:Landroid/net/Uri;

    const-string v0, "content://carbt/calllog"

    .line 496
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Landroid/car/provider/Bluetooth$TableInfo;->CONTENT_CALLLOG_URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 478
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
