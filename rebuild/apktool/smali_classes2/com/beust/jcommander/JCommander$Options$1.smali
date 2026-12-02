.class Lcom/beust/jcommander/JCommander$Options$1;
.super Ljava/lang/Object;
.source "JCommander.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander$Options;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/beust/jcommander/ParameterDescription;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/beust/jcommander/JCommander$Options;


# direct methods
.method constructor <init>(Lcom/beust/jcommander/JCommander$Options;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Options$1;->this$0:Lcom/beust/jcommander/JCommander$Options;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I
    .locals 3

    .line 182
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p0

    .line 183
    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz p0, :cond_0

    .line 184
    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result v2

    if-eq v2, v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result v2

    if-eq v2, v1, :cond_0

    .line 185
    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result p0

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    if-eqz p0, :cond_1

    .line 186
    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result p0

    if-eq p0, v1, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_2

    .line 188
    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->order()I

    move-result p0

    if-eq p0, v1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 191
    :cond_2
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getLongestName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->getLongestName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 179
    check-cast p1, Lcom/beust/jcommander/ParameterDescription;

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {p0, p1, p2}, Lcom/beust/jcommander/JCommander$Options$1;->compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I

    move-result p0

    return p0
.end method
