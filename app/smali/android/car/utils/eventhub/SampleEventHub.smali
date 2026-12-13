.class public Landroid/car/utils/eventhub/SampleEventHub;
.super Landroid/car/utils/eventhub/EventHub;
.source "SampleEventHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/utils/eventhub/SampleEventHub$EventCode;,
        Landroid/car/utils/eventhub/SampleEventHub$SampleEventListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/car/utils/eventhub/EventHub<",
        "Landroid/car/utils/eventhub/SampleEventHub$EventCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final sInstance:Landroid/car/utils/eventhub/SampleEventHub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    new-instance v0, Landroid/car/utils/eventhub/SampleEventHub;

    invoke-direct {v0}, Landroid/car/utils/eventhub/SampleEventHub;-><init>()V

    sput-object v0, Landroid/car/utils/eventhub/SampleEventHub;->sInstance:Landroid/car/utils/eventhub/SampleEventHub;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const-string v0, "SampleEventHubThread"

    .line 8
    invoke-direct {p0, v0}, Landroid/car/utils/eventhub/EventHub;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Landroid/car/utils/eventhub/SampleEventHub;
    .locals 1

    .line 12
    sget-object v0, Landroid/car/utils/eventhub/SampleEventHub;->sInstance:Landroid/car/utils/eventhub/SampleEventHub;

    return-object v0
.end method
