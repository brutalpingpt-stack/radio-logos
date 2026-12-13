.class public Landroid/car/ui/UiHideApi;
.super Ljava/lang/Object;
.source "UiHideApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ui/UiHideApi$R;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InternalRPatch"

.field private static sAccessibilityManagerGetInstance:Ljava/lang/reflect/Method;

.field private static sGetStateCount:Ljava/lang/reflect/Method;

.field private static sGetStateDrawable:Ljava/lang/reflect/Method;

.field private static sGetStateSet:Ljava/lang/reflect/Method;

.field private static sViewIsInScrollingContainer:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 138
    const-class v0, Landroid/graphics/drawable/StateListDrawable;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getStateCount"

    invoke-static {v0, v3, v2}, Landroid/car/utils/reflect/ReflectUtils;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/ui/UiHideApi;->sGetStateCount:Ljava/lang/reflect/Method;

    .line 139
    const-class v0, Landroid/graphics/drawable/StateListDrawable;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    const-string v4, "getStateSet"

    invoke-static {v0, v4, v3}, Landroid/car/utils/reflect/ReflectUtils;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/ui/UiHideApi;->sGetStateSet:Ljava/lang/reflect/Method;

    .line 140
    const-class v0, Landroid/graphics/drawable/StateListDrawable;

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    const-string v4, "getStateDrawable"

    invoke-static {v0, v4, v3}, Landroid/car/utils/reflect/ReflectUtils;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/ui/UiHideApi;->sGetStateDrawable:Ljava/lang/reflect/Method;

    .line 154
    const-class v0, Landroid/view/accessibility/AccessibilityManager;

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v1

    const-string v3, "getInstance"

    invoke-static {v0, v3, v2}, Landroid/car/utils/reflect/ReflectUtils;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/ui/UiHideApi;->sAccessibilityManagerGetInstance:Ljava/lang/reflect/Method;

    .line 160
    const-class v0, Landroid/view/View;

    new-array v1, v1, [Ljava/lang/Class;

    const-string v2, "isInScrollingContainer"

    invoke-static {v0, v2, v1}, Landroid/car/utils/reflect/ReflectUtils;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroid/car/ui/UiHideApi;->sViewIsInScrollingContainer:Ljava/lang/reflect/Method;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AccessibilityManagerGetInstance(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;
    .locals 3

    .line 157
    sget-object v0, Landroid/car/ui/UiHideApi;->sAccessibilityManagerGetInstance:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invokeStatic(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityManager;

    return-object p0
.end method

.method public static StateListDrawableGetStateCount(Landroid/graphics/drawable/StateListDrawable;)I
    .locals 2

    .line 143
    sget-object v0, Landroid/car/ui/UiHideApi;->sGetStateCount:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invokeForInt(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static StateListDrawableGetStateDrawable(Landroid/graphics/drawable/StateListDrawable;I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 151
    sget-object v0, Landroid/car/ui/UiHideApi;->sGetStateDrawable:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, p0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public static StateListDrawableGetStateSet(Landroid/graphics/drawable/StateListDrawable;I)[I
    .locals 3

    .line 147
    sget-object v0, Landroid/car/ui/UiHideApi;->sGetStateSet:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, p0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    check-cast p0, [I

    return-object p0
.end method

.method public static ViewIsInScrollingContainer(Landroid/view/View;)Z
    .locals 2

    .line 163
    sget-object v0, Landroid/car/ui/UiHideApi;->sViewIsInScrollingContainer:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Landroid/car/utils/reflect/ReflectUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static getInternalRClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 2

    .line 19
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.android.internal.R$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 21
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method
