.class public interface abstract annotation Lcom/wind/meditor/base/BaseCommand$Opt;
.super Ljava/lang/Object;
.source "BaseCommand.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/wind/meditor/base/BaseCommand$Opt;
        argName = ""
        description = ""
        hasArg = true
        longOpt = ""
        opt = ""
        required = false
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/base/BaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Opt"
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
.method public abstract argName()Ljava/lang/String;
.end method

.method public abstract description()Ljava/lang/String;
.end method

.method public abstract hasArg()Z
.end method

.method public abstract longOpt()Ljava/lang/String;
.end method

.method public abstract opt()Ljava/lang/String;
.end method

.method public abstract required()Z
.end method
