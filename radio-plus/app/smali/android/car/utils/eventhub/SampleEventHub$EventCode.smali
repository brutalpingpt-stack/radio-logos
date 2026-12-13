.class public final enum Landroid/car/utils/eventhub/SampleEventHub$EventCode;
.super Ljava/lang/Enum;
.source "SampleEventHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/utils/eventhub/SampleEventHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EventCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/car/utils/eventhub/SampleEventHub$EventCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/car/utils/eventhub/SampleEventHub$EventCode;

.field public static final enum EVENT_SAMPLE_TEST:Landroid/car/utils/eventhub/SampleEventHub$EventCode;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    const/4 v1, 0x0

    const-string v2, "EVENT_SAMPLE_TEST"

    invoke-direct {v0, v2, v1}, Landroid/car/utils/eventhub/SampleEventHub$EventCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;->EVENT_SAMPLE_TEST:Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    const/4 v0, 0x1

    .line 19
    new-array v0, v0, [Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    sget-object v2, Landroid/car/utils/eventhub/SampleEventHub$EventCode;->EVENT_SAMPLE_TEST:Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    aput-object v2, v0, v1

    sput-object v0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;->$VALUES:[Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/car/utils/eventhub/SampleEventHub$EventCode;
    .locals 1

    .line 19
    const-class v0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    return-object p0
.end method

.method public static values()[Landroid/car/utils/eventhub/SampleEventHub$EventCode;
    .locals 1

    .line 19
    sget-object v0, Landroid/car/utils/eventhub/SampleEventHub$EventCode;->$VALUES:[Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    invoke-virtual {v0}, [Landroid/car/utils/eventhub/SampleEventHub$EventCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/car/utils/eventhub/SampleEventHub$EventCode;

    return-object v0
.end method
