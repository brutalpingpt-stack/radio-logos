.class public interface abstract Landroid/car/server/ICarInputController;
.super Ljava/lang/Object;
.source "ICarInputController.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/server/ICarInputController$Stub;
    }
.end annotation


# virtual methods
.method public abstract interceptKeyBeforeDispatching(Landroid/view/KeyEvent;I)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract interceptKeyBeforeQueueing(Landroid/view/KeyEvent;IZ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
