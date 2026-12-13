.class public Lpt/clovi/Names;
.super Ljava/lang/Object;

.field private static sPrefs:Landroid/content/SharedPreferences;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 4
    sget-object v0, Lpt/clovi/Names;->sPrefs:Landroid/content/SharedPreferences;
    if-nez v0, :done
    :try_start_0
    const-string v1, "android.app.ActivityThread"
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
    const-string v2, "currentApplication"
    const/4 v3, 0x0
    new-array v3, v3, [Ljava/lang/Class;
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    new-array v3, v3, [Ljava/lang/Object;
    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/content/Context;
    const-string v2, "clovi_names2"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    sput-object v0, Lpt/clovi/Names;->sPrefs:Landroid/content/SharedPreferences;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :done
    return-object v0
    :catch_0
    const/4 v0, 0x0
    return-object v0
.end method

.method public static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    if-nez p0, :ok
    const-string v0, ""
    return-object v0
    :ok
    const-string v0, "[\\x00-\\x1F]"
    const-string v1, " "
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static learn(ILjava/lang/String;)V
    .locals 8
    :try_start_0
    invoke-static {p1}, Lpt/clovi/Names;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v6
    const/4 v0, 0x3
    if-lt v6, v0, :ret
    const-string v0, "  "
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :ret
    if-lez p0, :ret
    invoke-static {}, Lpt/clovi/Names;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    if-eqz v0, :ret
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "L_"
    invoke-static {v2, v1}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-nez v2, :ret
    const-string v2, "c_"
    invoke-static {v2, v1}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "_"
    invoke-static {v2, v3}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2, p1}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    add-int/lit8 v3, v3, 0x1
    mul-int v7, v3, v6
    const-string v4, "bc_"
    invoke-static {v4, v1}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 0x0
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v5
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    if-le v7, v5, :apply
    invoke-interface {v0, v4, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v4, "b_"
    invoke-static {v4, v1}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-interface {v0, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :apply
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :ret
    :ret
    return-void
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    :try_start_0
    invoke-static {}, Lpt/clovi/Names;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    if-eqz v0, :nul
    const-string v1, "b_"
    invoke-static {v1, p0}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :nul
    :nul
    const/4 v0, 0x0
    return-object v0
.end method

.method public static setManual(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    :try_start_0
    invoke-static {p1}, Lpt/clovi/Names;->clean(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static {}, Lpt/clovi/Names;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    if-eqz v0, :ret
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "b_"
    invoke-static {v1, p0}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "L_"
    invoke-static {v2, p0}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "bc_"
    invoke-static {v3, p0}, Lpt/clovi/Names;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result p0
    if-nez p0, :set
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :apply
    :set
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const/4 v1, 0x1
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :apply
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :ret
    :ret
    return-void
.end method

.method public static label(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 7
    if-eqz p0, :plain
    :try_start_0
    const-string v1, "."
    const-string v2, ""
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lpt/clovi/Names;->get(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :plain
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v4
    if-eqz v4, :plain
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, "\n"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v5
    new-instance v0, Landroid/text/SpannableString;
    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
    new-instance v3, Landroid/text/style/StyleSpan;
    const/4 v6, 0x1
    invoke-direct {v3, v6}, Landroid/text/style/StyleSpan;-><init>(I)V
    const/4 v2, 0x0
    const/16 v6, 0x21
    invoke-virtual {v0, v3, v2, v4, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    new-instance v3, Landroid/text/style/RelativeSizeSpan;
    const v2, 0x3f19999a
    invoke-direct {v3, v2}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :plain
    :plain
    return-object p0
.end method

.method public static refreshAll(Landroid/view/View;)V
    .locals 5
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object p0
    const/4 v0, 0x6
    new-array v0, v0, [I
    fill-array-data v0, :ids
    const/4 v1, 0x0
    :loop
    const/4 v2, 0x6
    if-ge v1, v2, :end
    aget v2, v0, v1
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/car/app/radio/SubFreqLayout;
    if-eqz v4, :next
    check-cast v3, Landroid/car/app/radio/SubFreqLayout;
    invoke-virtual {v3}, Landroid/car/app/radio/SubFreqLayout;->getFreqText()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :next
    invoke-virtual {v3, v4}, Landroid/car/app/radio/SubFreqLayout;->setFreqText(Ljava/lang/String;)V
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :end
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :ret
    :ret
    return-void

    :ids
    .array-data 4
        0x7f07003c
        0x7f07003d
        0x7f07003e
        0x7f07003f
        0x7f070040
        0x7f070041
    .end array-data
.end method
