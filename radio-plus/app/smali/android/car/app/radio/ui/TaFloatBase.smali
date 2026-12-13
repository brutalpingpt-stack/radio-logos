.class public Landroid/car/app/radio/ui/TaFloatBase;
.super Ljava/lang/Object;
.source "TaFloatBase.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TaFloatBase"


# instance fields
.field private mContext:Landroid/content/Context;

.field protected mFloatFlags:I

.field private mFloatView:Landroid/car/ui/FloatView;

.field protected mLayoutRes:I

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mRootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x800008

    .line 24
    iput v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatFlags:I

    const v0, 0x7f08000d

    .line 27
    iput v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mLayoutRes:I

    .line 74
    new-instance v0, Landroid/car/app/radio/ui/TaFloatBase$1;

    invoke-direct {v0, p0}, Landroid/car/app/radio/ui/TaFloatBase$1;-><init>(Landroid/car/app/radio/ui/TaFloatBase;)V

    iput-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 30
    iput-object p1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Landroid/car/app/radio/ui/TaFloatBase;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private ensureFloatView()V
    .locals 1

    .line 58
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    if-nez v0, :cond_0

    .line 59
    invoke-virtual {p0}, Landroid/car/app/radio/ui/TaFloatBase;->initUi()V

    :cond_0
    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 69
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 70
    invoke-virtual {v0, v1}, Landroid/car/ui/FloatView;->setShow(Z)V

    :cond_0
    return-void
.end method

.method public initUi()V
    .locals 3

    .line 34
    new-instance v0, Landroid/car/ui/FloatView;

    iget-object v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/car/ui/FloatView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    .line 35
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    iget v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mLayoutRes:I

    invoke-virtual {v0, v1}, Landroid/car/ui/FloatView;->inflateLayout(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mRootView:Landroid/view/View;

    .line 37
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    invoke-virtual {v0}, Landroid/car/ui/FloatView;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x0

    .line 39
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 40
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 41
    iget-object v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050007

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 42
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x7d3

    .line 43
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 44
    iget v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatFlags:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, 0x1

    .line 45
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v1, 0x11

    .line 46
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 47
    iget-object v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const-string v1, "RadioTaFloat"

    .line 49
    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 51
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mRootView:Landroid/view/View;

    const v1, 0x7f07001a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 53
    iget-object v1, p0, Landroid/car/app/radio/ui/TaFloatBase;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 2

    .line 64
    invoke-direct {p0}, Landroid/car/app/radio/ui/TaFloatBase;->ensureFloatView()V

    .line 65
    iget-object v0, p0, Landroid/car/app/radio/ui/TaFloatBase;->mFloatView:Landroid/car/ui/FloatView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/car/ui/FloatView;->setShow(Z)V

    return-void
.end method
