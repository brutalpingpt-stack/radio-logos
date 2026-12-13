.class public Landroid/car/app/radio/CloviBack;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private a:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroid/car/app/radio/CloviBack;->a:Landroid/app/Activity;
    return-void
.end method

.method public run()V
    .locals 3
    :try_start_0
    iget-object v0, p0, Landroid/car/app/radio/CloviBack;->a:Landroid/app/Activity;
    new-instance v1, Landroid/content/Intent;
    const-class v2, Landroid/car/app/radio/RadioMain;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const v2, 0x10020000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :ret
    :ret
    return-void
.end method
