.class public interface abstract Landroid/car/server/remote_ui/IRemoteUI;
.super Ljava/lang/Object;
.source "IRemoteUI.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/server/remote_ui/IRemoteUI$Stub;
    }
.end annotation


# virtual methods
.method public abstract updateUI(ILandroid/widget/RemoteViews;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
