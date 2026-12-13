.class public Landroid/car/system_patch/IActivityManagerWrapper;
.super Ljava/lang/Object;
.source "IActivityManagerWrapper.java"


# static fields
.field private static sClassIActivityManager:Ljava/lang/Class;

.field private static sMethodForceStopPackage:Ljava/lang/reflect/Method;

.field private static sMethodGetDefault:Ljava/lang/reflect/Method;

.field private static sMethodMoveTaskToBack:Ljava/lang/reflect/Method;

.field private static sMethodMoveTaskToBackAfterM:Ljava/lang/reflect/Method;

.field private static sMethodSetCarActivityController:Ljava/lang/reflect/Method;


# instance fields
.field private mActivityManager:Landroid/app/ActivityManager;

.field private mIActivityManager:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "android.app.ActivityManagerNative"

    .line 29
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getDefault"

    .line 30
    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodGetDefault:Ljava/lang/reflect/Method;

    const-string v2, "android.app.IActivityManager"

    .line 31
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sClassIActivityManager:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 33
    :try_start_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v3, 0x16

    const-string v4, "moveTaskToBack"

    if-gt v2, v3, :cond_0

    .line 34
    :try_start_2
    sget-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sClassIActivityManager:Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v1

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodMoveTaskToBack:Ljava/lang/reflect/Method;

    goto :goto_0

    .line 36
    :cond_0
    sget-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sClassIActivityManager:Ljava/lang/Class;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v0

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodMoveTaskToBackAfterM:Ljava/lang/reflect/Method;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 39
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 42
    :goto_0
    :try_start_4
    sget-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sClassIActivityManager:Ljava/lang/Class;

    const-string v3, "setCarActivityController"

    new-array v4, v0, [Ljava/lang/Class;

    const-class v5, Landroid/car/server/ICarActivityController;

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodSetCarActivityController:Ljava/lang/reflect/Method;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 44
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_1

    :catch_2
    move-exception v2

    .line 47
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 51
    :goto_1
    :try_start_6
    const-class v2, Landroid/app/ActivityManager;

    const-string v3, "forceStopPackage"

    new-array v0, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v0, v1

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodForceStopPackage:Ljava/lang/reflect/Method;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 53
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "activity"

    .line 59
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    iput-object p1, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mActivityManager:Landroid/app/ActivityManager;

    .line 61
    :try_start_0
    sget-object p1, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodGetDefault:Ljava/lang/reflect/Method;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Landroid/car/utils/reflect/ReflectUtils;->invokeStatic(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mIActivityManager:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 63
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static invokeForceStopPackage(Landroid/app/ActivityManager;Ljava/lang/String;)V
    .locals 3

    .line 84
    sget-object v0, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodForceStopPackage:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, p0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public forceStopPackage(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mActivityManager:Landroid/app/ActivityManager;

    invoke-static {v0, p1}, Landroid/car/system_patch/IActivityManagerWrapper;->invokeForceStopPackage(Landroid/app/ActivityManager;Ljava/lang/String;)V

    return-void
.end method

.method public moveTaskToBack(II)V
    .locals 4

    .line 72
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x16

    if-gt p2, v2, :cond_0

    .line 73
    sget-object p2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodMoveTaskToBack:Ljava/lang/reflect/Method;

    iget-object v2, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mIActivityManager:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {p2, v2, v0}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 75
    :cond_0
    sget-object p2, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodMoveTaskToBackAfterM:Ljava/lang/reflect/Method;

    iget-object v2, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mIActivityManager:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v0

    invoke-static {p2, v2, v3}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public setCarActivityController(Landroid/car/server/ICarActivityController;)V
    .locals 4

    .line 68
    sget-object v0, Landroid/car/system_patch/IActivityManagerWrapper;->sMethodSetCarActivityController:Ljava/lang/reflect/Method;

    iget-object v1, p0, Landroid/car/system_patch/IActivityManagerWrapper;->mIActivityManager:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
