.class public interface abstract annotation Lcom/wind/meditor/base/BaseCommand$Syntax;
.super Ljava/lang/Object;
.source "BaseCommand.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/wind/meditor/base/BaseCommand$Syntax;
        desc = ""
        onlineHelp = ""
        syntax = ""
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/base/BaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Syntax"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract cmd()Ljava/lang/String;
.end method

.method public abstract desc()Ljava/lang/String;
.end method

.method public abstract onlineHelp()Ljava/lang/String;
.end method

.method public abstract syntax()Ljava/lang/String;
.end method
