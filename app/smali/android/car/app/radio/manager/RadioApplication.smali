.class public Landroid/car/app/radio/manager/RadioApplication;
.super Landroid/app/Application;
.source "RadioApplication.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RadioApplication"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    const-string v0, "RadioApplication"

    const-string v1, "onCrate"

    .line 11
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 13
    invoke-static {p0}, Landroid/car/app/radio/manager/RadioManager;->create(Landroid/app/Application;)V

    return-void
.end method
