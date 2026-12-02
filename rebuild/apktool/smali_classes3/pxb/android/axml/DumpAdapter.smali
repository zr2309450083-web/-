.class public Lpxb/android/axml/DumpAdapter;
.super Lpxb/android/axml/AxmlVisitor;
.source "DumpAdapter.java"


# instance fields
.field protected deep:I

.field protected nses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lpxb/android/axml/DumpAdapter;-><init>(Lpxb/android/axml/NodeVisitor;)V

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;)V
    .locals 2

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lpxb/android/axml/DumpAdapter;-><init>(Lpxb/android/axml/NodeVisitor;ILjava/util/Map;)V

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;ILjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lpxb/android/axml/AxmlVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 40
    iput p2, p0, Lpxb/android/axml/DumpAdapter;->deep:I

    .line 41
    iput-object p3, p0, Lpxb/android/axml/DumpAdapter;->nses:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 4

    const/4 v0, 0x0

    .line 46
    :goto_0
    iget v1, p0, Lpxb/android/axml/DumpAdapter;->deep:I

    if-ge v0, v1, :cond_0

    .line 47
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 50
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Lpxb/android/axml/DumpAdapter;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s:"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 52
    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p3, v0, :cond_2

    .line 54
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "(%08x)"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 56
    :cond_2
    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 57
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, p5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "=[%08x]\"%s\""

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 58
    :cond_3
    instance-of v0, p5, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    .line 59
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, p5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "=[%08x]\"%b\""

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 60
    :cond_4
    instance-of v0, p5, Lpxb/android/axml/ValueWrapper;

    if-eqz v0, :cond_5

    .line 61
    move-object v0, p5

    check-cast v0, Lpxb/android/axml/ValueWrapper;

    .line 62
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v0, Lpxb/android/axml/ValueWrapper;->ref:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, v0, Lpxb/android/axml/ValueWrapper;->raw:Ljava/lang/String;

    filled-new-array {v2, v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "=[%08x]@%08x, raw: \"%s\""

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const/4 v0, 0x1

    if-ne p4, v0, :cond_6

    .line 64
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, p5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "=[%08x]@%08x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_1

    .line 66
    :cond_6
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1, p5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "=[%08x]%08x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 68
    :goto_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->println()V

    .line 69
    invoke-super/range {p0 .. p5}, Lpxb/android/axml/AxmlVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 3

    const/4 v0, 0x0

    .line 74
    :goto_0
    iget v1, p0, Lpxb/android/axml/DumpAdapter;->deep:I

    if-ge v0, v1, :cond_0

    .line 75
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 77
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 79
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Lpxb/android/axml/DumpAdapter;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 81
    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 82
    invoke-super {p0, p1, p2}, Lpxb/android/axml/AxmlVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 84
    new-instance p2, Lpxb/android/axml/DumpAdapter;

    iget v0, p0, Lpxb/android/axml/DumpAdapter;->deep:I

    add-int/lit8 v0, v0, 0x1

    iget-object p0, p0, Lpxb/android/axml/DumpAdapter;->nses:Ljava/util/Map;

    invoke-direct {p2, p1, v0, p0}, Lpxb/android/axml/DumpAdapter;-><init>(Lpxb/android/axml/NodeVisitor;ILjava/util/Map;)V

    return-object p2

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lpxb/android/axml/DumpAdapter;->nses:Ljava/util/Map;

    if-eqz p0, :cond_0

    .line 91
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public ns(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 101
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Lpxb/android/axml/DumpAdapter;->nses:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    invoke-super {p0, p1, p2, p3}, Lpxb/android/axml/AxmlVisitor;->ns(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public text(ILjava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 108
    :goto_0
    iget v1, p0, Lpxb/android/axml/DumpAdapter;->deep:I

    add-int/lit8 v1, v1, 0x1

    if-ge v0, v1, :cond_0

    .line 109
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 111
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "T: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 112
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 113
    invoke-super {p0, p1, p2}, Lpxb/android/axml/AxmlVisitor;->text(ILjava/lang/String;)V

    return-void
.end method
