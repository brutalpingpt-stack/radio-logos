.class public Landroid/car/app/radio/CloviEdit;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 8
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    const v1, 0x7f070027
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/car/app/radio/ImageNumberView;
    if-eqz v1, :no
    check-cast v0, Landroid/car/app/radio/ImageNumberView;
    iget-object v0, v0, Landroid/car/app/radio/ImageNumberView;->mShowNumber:Ljava/lang/String;
    if-eqz v0, :no
    const-string v1, "."
    const-string v2, ""
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    new-instance v3, Landroid/widget/EditText;
    invoke-direct {v3, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V
    invoke-static {v1}, Lpt/clovi/Names;->get(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :noname
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v4
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSelection(I)V
    :noname
    const-string v4, "Nome da estação (vazio = automático)"
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    new-instance v4, Landroid/app/AlertDialog$Builder;
    invoke-direct {v4, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Nome para "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    new-instance v5, Landroid/car/app/radio/CloviSave;
    invoke-direct {v5, v1, v3, p1}, Landroid/car/app/radio/CloviSave;-><init>(Ljava/lang/String;Landroid/widget/EditText;Landroid/view/View;)V
    const-string v6, "Guardar"
    invoke-virtual {v4, v6, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v6, "Cancelar"
    const/4 v7, 0x0
    invoke-virtual {v4, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    const/4 v0, 0x1
    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :no
    :no
    const/4 v0, 0x0
    return v0
.end method
