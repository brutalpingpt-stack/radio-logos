.class public Landroid/car/system_patch/InputManagerPatch;
.super Ljava/lang/Object;
.source "InputManagerPatch.java"


# static fields
.field public static final DEFAULT_POINTER_SPEED:I = 0x0

.field public static final INJECT_INPUT_EVENT_MODE_ASYNC:I = 0x0

.field public static final INJECT_INPUT_EVENT_MODE_WAIT_FOR_FINISH:I = 0x2

.field public static final MAX_POINTER_SPEED:I = 0x7

.field public static final MIN_POINTER_SPEED:I = -0x7

.field private static sInstance:Landroid/hardware/input/InputManager;

.field private static sMethodGetInstance:Ljava/lang/reflect/Method;

.field private static sMethodInjectInputEvent:Ljava/lang/reflect/Method;

.field private static sMethodTryPointerSpeed:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x0

    .line 43
    :try_start_0
    const-class v1, Landroid/hardware/input/InputManager;

    const-string v2, "getInstance"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Landroid/car/system_patch/InputManagerPatch;->sMethodGetInstance:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 45
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v1, 0x1

    .line 48
    :try_start_1
    const-class v2, Landroid/hardware/input/InputManager;

    const-string v3, "injectInputEvent"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Landroid/view/InputEvent;

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/InputManagerPatch;->sMethodInjectInputEvent:Ljava/lang/reflect/Method;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 50
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 53
    :goto_1
    :try_start_2
    const-class v2, Landroid/hardware/input/InputManager;

    const-string v3, "tryPointerSpeed"

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v1, v0

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/system_patch/InputManagerPatch;->sMethodTryPointerSpeed:Ljava/lang/reflect/Method;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 55
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getInputManager()Landroid/hardware/input/InputManager;
    .locals 3

    .line 62
    sget-object v0, Landroid/car/system_patch/InputManagerPatch;->sInstance:Landroid/hardware/input/InputManager;

    if-nez v0, :cond_0

    .line 64
    :try_start_0
    sget-object v0, Landroid/car/system_patch/InputManagerPatch;->sMethodGetInstance:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    sput-object v0, Landroid/car/system_patch/InputManagerPatch;->sInstance:Landroid/hardware/input/InputManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 69
    :cond_0
    :goto_0
    sget-object v0, Landroid/car/system_patch/InputManagerPatch;->sInstance:Landroid/hardware/input/InputManager;

    return-object v0
.end method

.method public static declared-synchronized injectInputEvent(Landroid/view/InputEvent;I)Z
    .locals 5

    const-class v0, Landroid/car/system_patch/InputManagerPatch;

    monitor-enter v0

    .line 73
    :try_start_0
    invoke-static {}, Landroid/car/system_patch/InputManagerPatch;->getInputManager()Landroid/hardware/input/InputManager;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 76
    :try_start_1
    sget-object v3, Landroid/car/system_patch/InputManagerPatch;->sMethodInjectInputEvent:Ljava/lang/reflect/Method;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v2

    const/4 p0, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, p0

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    monitor-exit v0

    return p0

    :catch_0
    move-exception p0

    .line 79
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    .line 80
    sput-object p0, Landroid/car/system_patch/InputManagerPatch;->sInstance:Landroid/hardware/input/InputManager;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 83
    :cond_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static tryPointerSpeed(Landroid/hardware/input/InputManager;I)V
    .locals 3

    .line 87
    sget-object v0, Landroid/car/system_patch/InputManagerPatch;->sMethodTryPointerSpeed:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 89
    :try_start_0
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 91
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
