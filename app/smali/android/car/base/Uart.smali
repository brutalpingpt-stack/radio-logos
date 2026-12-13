.class public Landroid/car/base/Uart;
.super Ljava/lang/Object;
.source "Uart.java"


# instance fields
.field private mPort:Landroid_serialport_api/SerialPort;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 51
    invoke-virtual {p0}, Landroid/car/base/Uart;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    invoke-virtual {v0}, Landroid_serialport_api/SerialPort;->close()V

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    :cond_0
    return-void
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Landroid/car/base/Uart;->close()V

    .line 29
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    .line 72
    iget-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    invoke-virtual {v0}, Landroid_serialport_api/SerialPort;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 81
    iget-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    invoke-virtual {v0}, Landroid_serialport_api/SerialPort;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    .line 63
    iget-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public open(Ljava/lang/String;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Landroid_serialport_api/SerialPort;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {v0, v1, p2, p1}, Landroid_serialport_api/SerialPort;-><init>(Ljava/io/File;II)V

    iput-object v0, p0, Landroid/car/base/Uart;->mPort:Landroid_serialport_api/SerialPort;

    .line 44
    invoke-virtual {p0}, Landroid/car/base/Uart;->isOpen()Z

    move-result p1

    return p1
.end method
