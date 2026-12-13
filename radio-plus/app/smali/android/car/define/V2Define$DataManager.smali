.class public Landroid/car/define/V2Define$DataManager;
.super Ljava/lang/Object;
.source "V2Define.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/define/V2Define;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DataManager"
.end annotation


# static fields
.field public static final DM_CBK_DATA_CHANGED:Ljava/lang/String; = "callback.dm.data_changed"

.field public static final DM_CBK_PREFIX:Ljava/lang/String; = "callback.dm."

.field public static final DM_REQ_GET_DATA_ITEM:Ljava/lang/String; = "request.dm.get_data_item"

.field public static final DM_REQ_GET_VALUE:Ljava/lang/String; = "request.dm.get_value"

.field public static final DM_REQ_GET_VALUE_BY_FILTER:Ljava/lang/String; = "request.dm.get_value_by_filter"

.field public static final DM_REQ_GET_VALUE_BY_PREFIX:Ljava/lang/String; = "request.dm.get_value_by_prefix"

.field public static final DM_REQ_PREFIX:Ljava/lang/String; = "request.dm."

.field public static final DM_REQ_REMOVE_VALUE:Ljava/lang/String; = "request.dm.remove_value"

.field public static final DM_REQ_REMOVE_VALUE_BY_FILTER:Ljava/lang/String; = "request.dm.remove_value_by_filter"

.field public static final DM_REQ_REMOVE_VALUE_BY_PREFIX:Ljava/lang/String; = "request.dm.remove_value_by_prefix"

.field public static final DM_REQ_SET_VALUE:Ljava/lang/String; = "request.dm.set_value"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
