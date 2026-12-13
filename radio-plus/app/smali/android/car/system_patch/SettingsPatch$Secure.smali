.class public Landroid/car/system_patch/SettingsPatch$Secure;
.super Ljava/lang/Object;
.source "SettingsPatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/system_patch/SettingsPatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Secure"
.end annotation


# static fields
.field public static final USER_SETUP_COMPLETE:Ljava/lang/String; = "user_setup_complete"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
