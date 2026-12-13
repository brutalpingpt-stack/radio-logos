.class public Landroid/car/app/radio/CloviSave;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private key:Ljava/lang/String;
.field private et:Landroid/widget/EditText;
.field private v:Landroid/view/View;

.method public constructor <init>(Ljava/lang/String;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroid/car/app/radio/CloviSave;->key:Ljava/lang/String;
    iput-object p2, p0, Landroid/car/app/radio/CloviSave;->et:Landroid/widget/EditText;
    iput-object p3, p0, Landroid/car/app/radio/CloviSave;->v:Landroid/view/View;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    :try_start_0
    iget-object v0, p0, Landroid/car/app/radio/CloviSave;->et:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Landroid/car/app/radio/CloviSave;->key:Ljava/lang/String;
    invoke-static {v1, v0}, Lpt/clovi/Names;->setManual(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v2, p0, Landroid/car/app/radio/CloviSave;->v:Landroid/view/View;
    invoke-static {v2}, Lpt/clovi/Names;->refreshAll(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :ret
    :ret
    return-void
.end method
