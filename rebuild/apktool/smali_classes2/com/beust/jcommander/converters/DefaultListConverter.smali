.class public Lcom/beust/jcommander/converters/DefaultListConverter;
.super Ljava/lang/Object;
.source "DefaultListConverter.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/beust/jcommander/IStringConverter<",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final converter:Lcom/beust/jcommander/IStringConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/beust/jcommander/IStringConverter<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final splitter:Lcom/beust/jcommander/converters/IParameterSplitter;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/converters/IParameterSplitter;Lcom/beust/jcommander/IStringConverter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/beust/jcommander/converters/IParameterSplitter;",
            "Lcom/beust/jcommander/IStringConverter<",
            "TT;>;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/beust/jcommander/converters/DefaultListConverter;->splitter:Lcom/beust/jcommander/converters/IParameterSplitter;

    .line 25
    iput-object p2, p0, Lcom/beust/jcommander/converters/DefaultListConverter;->converter:Lcom/beust/jcommander/IStringConverter;

    return-void
.end method


# virtual methods
.method public bridge synthetic convert(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lcom/beust/jcommander/converters/DefaultListConverter;->convert(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public convert(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 30
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    .line 31
    iget-object v1, p0, Lcom/beust/jcommander/converters/DefaultListConverter;->splitter:Lcom/beust/jcommander/converters/IParameterSplitter;

    invoke-interface {v1, p1}, Lcom/beust/jcommander/converters/IParameterSplitter;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 32
    iget-object v2, p0, Lcom/beust/jcommander/converters/DefaultListConverter;->converter:Lcom/beust/jcommander/IStringConverter;

    invoke-interface {v2, v1}, Lcom/beust/jcommander/IStringConverter;->convert(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
