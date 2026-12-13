.class public interface abstract annotation Landroid/car/annotation/ViewIOC;
.super Ljava/lang/Object;
.source "ViewIOC.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Landroid/car/annotation/ViewIOC;
        click = false
        group = 0x0
        longClick = false
        touch = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract click()Z
.end method

.method public abstract group()I
.end method

.method public abstract id()I
.end method

.method public abstract longClick()Z
.end method

.method public abstract touch()Z
.end method
