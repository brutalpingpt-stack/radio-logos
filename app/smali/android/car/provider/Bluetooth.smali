.class public Landroid/car/provider/Bluetooth;
.super Ljava/lang/Object;
.source "Bluetooth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/provider/Bluetooth$TableInfo;,
        Landroid/car/provider/Bluetooth$PhonebookItem;,
        Landroid/car/provider/Bluetooth$PhonebookCursor;,
        Landroid/car/provider/Bluetooth$Calllog;,
        Landroid/car/provider/Bluetooth$Phonebook;,
        Landroid/car/provider/Bluetooth$ItemBase;
    }
.end annotation


# static fields
.field public static final PB_MINI_SUFFIX_MATCH_LENGTH:I = 0x5

.field private static final TAG:Ljava/lang/String; = "CarProvider-Bluetooth"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
