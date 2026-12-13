.class public Landroid/car/app/radio/ui/TaFloatDef;
.super Landroid/car/app/radio/ui/TaFloatBase;
.source "TaFloatDef.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TaFloatDef"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 10
    invoke-direct {p0, p1}, Landroid/car/app/radio/ui/TaFloatBase;-><init>(Landroid/content/Context;)V

    .line 11
    sget-object p1, Landroid/car/app/radio/ui/TaFloatDef;->TAG:Ljava/lang/String;

    const-string v0, "TaFloatDef..."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
