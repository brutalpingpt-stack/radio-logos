.class public final Landroid/car/app/radio/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/app/radio/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final ButtonGroup:[I

.field public static final ButtonGroup_selectedIndex:I = 0x0

.field public static final SeekBar:[I

.field public static final SeekBar_isHorizontal:I = 0x0

.field public static final SwitchButton:[I

.field public static final SwitchButton_btnNormal:I = 0x0

.field public static final SwitchButton_btnPressed:I = 0x1

.field public static final SwitchButton_switchBackground:I = 0x2

.field public static final SwitchButton_switchFrame:I = 0x3

.field public static final SwitchButton_switchMask:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    .line 510
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0x7f030003

    aput v3, v1, v2

    sput-object v1, Landroid/car/app/radio/R$styleable;->ButtonGroup:[I

    .line 533
    new-array v0, v0, [I

    const v1, 0x7f030002

    aput v1, v0, v2

    sput-object v0, Landroid/car/app/radio/R$styleable;->SeekBar:[I

    const/4 v0, 0x5

    .line 565
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Landroid/car/app/radio/R$styleable;->SwitchButton:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f030000
        0x7f030001
        0x7f030004
        0x7f030005
        0x7f030006
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
