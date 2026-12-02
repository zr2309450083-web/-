.class public Lcom/beust/jcommander/parser/DefaultParameterizedParser;
.super Ljava/lang/Object;
.source "DefaultParameterizedParser.java"

# interfaces
.implements Lcom/beust/jcommander/IParameterizedParser;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parseArg(Ljava/lang/Object;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/Parameterized;",
            ">;"
        }
    .end annotation

    .line 23
    invoke-static {p1}, Lcom/beust/jcommander/Parameterized;->parseArg(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
