.class public Landroid/car/hw/PanelColorManager;
.super Ljava/lang/Object;
.source "PanelColorManager.java"


# static fields
.field private static final CODE_SET_CONFIG:I = 0x2

.field private static final CODE_SET_PANEL_TYPE:I = 0x1

.field private static final CODE_SET_PARAM:I = 0x5

.field private static final CODE_SET_POWER:I = 0x3

.field private static final CODE_SET_TEMP_POWER:I = 0x4

.field private static INSTANCE:Landroid/car/hw/PanelColorManager; = null

.field public static final PANEL_COLOR_POWER_MODE_BY_LIGHT:I = 0x0

.field public static final PANEL_COLOR_POWER_MODE_BY_LIGHT_AND_POWER:I = 0x2

.field public static final PANEL_COLOR_POWER_MODE_BY_POWER:I = 0x1

.field private static final PANEL_COLOR_SERVICE_NAME:Ljava/lang/String; = "car.panel_color"

.field public static final PANEL_COLOR_TEMP_POWER_NULL:I = 0x0

.field public static final PANEL_COLOR_TEMP_POWER_OFF:I = 0x2

.field public static final PANEL_COLOR_TEMP_POWER_ON:I = 0x1

.field public static final PANEL_COLOR_TYPE_BGR_PWM_G:I = 0x2

.field public static final PANEL_COLOR_TYPE_NONE:I = 0x0

.field public static final PANEL_COLOR_TYPE_RGB_PWM_G:I = 0x1

.field public static final PANEL_MODE_AUTO:I = 0x1

.field public static final PANEL_MODE_GRADIENT:I = 0x3

.field public static final PANEL_MODE_RANDOM:I = 0x2

.field public static final PANEL_MODE_USER:I = 0x0

.field private static final TAG:Ljava/lang/String; = "Car-PanelColorManager"


# instance fields
.field private mAutoConnect:Z

.field private mIBinder:Landroid/os/IBinder;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Landroid/car/hw/PanelColorManager;->mAutoConnect:Z

    const-string v0, "Car-PanelColorManager"

    const-string v1, "Constructor..."

    .line 60
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->connect()Z

    return-void
.end method

.method static synthetic access$002(Landroid/car/hw/PanelColorManager;Landroid/os/IBinder;)Landroid/os/IBinder;
    .locals 0

    .line 14
    iput-object p1, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public static final getInstance()Landroid/car/hw/PanelColorManager;
    .locals 1

    .line 50
    sget-object v0, Landroid/car/hw/PanelColorManager;->INSTANCE:Landroid/car/hw/PanelColorManager;

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Landroid/car/hw/PanelColorManager;

    invoke-direct {v0}, Landroid/car/hw/PanelColorManager;-><init>()V

    sput-object v0, Landroid/car/hw/PanelColorManager;->INSTANCE:Landroid/car/hw/PanelColorManager;

    .line 53
    :cond_0
    sget-object v0, Landroid/car/hw/PanelColorManager;->INSTANCE:Landroid/car/hw/PanelColorManager;

    return-object v0
.end method

.method private transact(ILandroid/os/Parcel;)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 154
    invoke-direct {p0, p1, p2, v0, v1}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method

.method private transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1

    .line 158
    iget-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    .line 160
    :try_start_0
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 162
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    .line 163
    iput-object p1, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public checkService()Z
    .locals 1

    .line 93
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->isConnect()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 96
    :cond_0
    iget-boolean v0, p0, Landroid/car/hw/PanelColorManager;->mAutoConnect:Z

    if-eqz v0, :cond_1

    .line 97
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->connect()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public connect()Z
    .locals 3

    .line 65
    iget-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "car.panel_color"

    .line 66
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    .line 67
    iget-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    .line 69
    :try_start_0
    new-instance v2, Landroid/car/hw/PanelColorManager$1;

    invoke-direct {v2, p0}, Landroid/car/hw/PanelColorManager$1;-><init>(Landroid/car/hw/PanelColorManager;)V

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 77
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 81
    :cond_0
    :goto_0
    iget-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isConnect()Z
    .locals 1

    .line 85
    iget-object v0, p0, Landroid/car/hw/PanelColorManager;->mIBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAutoConnect(Z)V
    .locals 0

    .line 89
    iput-boolean p1, p0, Landroid/car/hw/PanelColorManager;->mAutoConnect:Z

    return-void
.end method

.method public setConfig(II)V
    .locals 2

    .line 113
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->checkService()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "car.panel_color"

    .line 117
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 119
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x2

    .line 120
    invoke-direct {p0, p1, v0}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;)Z

    return-void
.end method

.method public setPanelType(I)V
    .locals 2

    .line 103
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->checkService()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "car.panel_color"

    .line 107
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x1

    .line 109
    invoke-direct {p0, p1, v0}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;)Z

    return-void
.end method

.method public setParam(Ljava/lang/String;)V
    .locals 2

    .line 144
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->checkService()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "car.panel_color"

    .line 148
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 p1, 0x5

    .line 150
    invoke-direct {p0, p1, v0}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;)Z

    return-void
.end method

.method public setPower(I)V
    .locals 2

    .line 124
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->checkService()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "car.panel_color"

    .line 128
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x3

    .line 130
    invoke-direct {p0, p1, v0}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;)Z

    return-void
.end method

.method public setTempPower(I)V
    .locals 2

    .line 134
    invoke-virtual {p0}, Landroid/car/hw/PanelColorManager;->checkService()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 137
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "car.panel_color"

    .line 138
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 139
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x4

    .line 140
    invoke-direct {p0, p1, v0}, Landroid/car/hw/PanelColorManager;->transact(ILandroid/os/Parcel;)Z

    return-void
.end method
