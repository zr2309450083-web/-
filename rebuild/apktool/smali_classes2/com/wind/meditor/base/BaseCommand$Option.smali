.class public Lcom/wind/meditor/base/BaseCommand$Option;
.super Ljava/lang/Object;
.source "BaseCommand.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/base/BaseCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Option"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/wind/meditor/base/BaseCommand$Option;",
        ">;"
    }
.end annotation


# instance fields
.field public argName:Ljava/lang/String;

.field public description:Ljava/lang/String;

.field public field:Ljava/lang/reflect/Field;

.field public hasArg:Z

.field public longOpt:Ljava/lang/String;

.field public opt:Ljava/lang/String;

.field public required:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-string v0, "arg"

    iput-object v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->argName:Ljava/lang/String;

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->hasArg:Z

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->required:Z

    return-void
.end method

.method private static s(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 79
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    if-eqz p1, :cond_2

    const/4 p0, -0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public compareTo(Lcom/wind/meditor/base/BaseCommand$Option;)I
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->opt:Ljava/lang/String;

    iget-object v1, p1, Lcom/wind/meditor/base/BaseCommand$Option;->opt:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/wind/meditor/base/BaseCommand$Option;->s(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->longOpt:Ljava/lang/String;

    iget-object v1, p1, Lcom/wind/meditor/base/BaseCommand$Option;->longOpt:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/wind/meditor/base/BaseCommand$Option;->s(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->argName:Ljava/lang/String;

    iget-object v1, p1, Lcom/wind/meditor/base/BaseCommand$Option;->argName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/wind/meditor/base/BaseCommand$Option;->s(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 70
    iget-object p0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->description:Ljava/lang/String;

    iget-object p1, p1, Lcom/wind/meditor/base/BaseCommand$Option;->description:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/wind/meditor/base/BaseCommand$Option;->s(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :cond_0
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 53
    check-cast p1, Lcom/wind/meditor/base/BaseCommand$Option;

    invoke-virtual {p0, p1}, Lcom/wind/meditor/base/BaseCommand$Option;->compareTo(Lcom/wind/meditor/base/BaseCommand$Option;)I

    move-result p0

    return p0
.end method

.method public getOptAndLongOpt()Ljava/lang/String;
    .locals 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    iget-object v1, p0, Lcom/wind/meditor/base/BaseCommand$Option;->opt:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 93
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/wind/meditor/base/BaseCommand$Option;->opt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 96
    :goto_0
    iget-object v2, p0, Lcom/wind/meditor/base/BaseCommand$Option;->longOpt:Ljava/lang/String;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    if-eqz v1, :cond_1

    .line 98
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    :cond_1
    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/wind/meditor/base/BaseCommand$Option;->longOpt:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
