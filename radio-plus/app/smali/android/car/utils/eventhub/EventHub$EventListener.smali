.class public interface abstract Landroid/car/utils/eventhub/EventHub$EventListener;
.super Ljava/lang/Object;
.source "EventHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/eventhub/EventHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Enum;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onEvent(Landroid/car/utils/eventhub/EventHub$Event;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/car/utils/eventhub/EventHub$Event<",
            "TT;>;)V"
        }
    .end annotation
.end method
