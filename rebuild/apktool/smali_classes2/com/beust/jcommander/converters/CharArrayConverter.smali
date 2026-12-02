.class public Lcom/beust/jcommander/converters/CharArrayConverter;
.super Ljava/lang/Object;
.source "CharArrayConverter.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/beust/jcommander/IStringConverter<",
        "[C>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic convert(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/beust/jcommander/converters/CharArrayConverter;->convert(Ljava/lang/String;)[C

    move-result-object p0

    return-object p0
.end method

.method public convert(Ljava/lang/String;)[C
    .locals 0

    .line 31
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    return-object p0
.end method
