.class public Lpxb/android/axml/Axml;
.super Lpxb/android/axml/AxmlVisitor;
.source "Axml.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lpxb/android/axml/Axml$Ns;,
        Lpxb/android/axml/Axml$Node;
    }
.end annotation


# instance fields
.field public firsts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/axml/Axml$Node;",
            ">;"
        }
    .end annotation
.end field

.field public nses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/axml/Axml$Ns;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lpxb/android/axml/AxmlVisitor;-><init>()V

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/Axml;->firsts:Ljava/util/List;

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/Axml;->nses:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public accept(Lpxb/android/axml/AxmlVisitor;)V
    .locals 2

    .line 117
    iget-object v0, p0, Lpxb/android/axml/Axml;->nses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpxb/android/axml/Axml$Ns;

    .line 118
    invoke-virtual {v1, p1}, Lpxb/android/axml/Axml$Ns;->accept(Lpxb/android/axml/AxmlVisitor;)V

    goto :goto_0

    .line 120
    :cond_0
    iget-object p0, p0, Lpxb/android/axml/Axml;->firsts:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpxb/android/axml/Axml$Node;

    .line 121
    invoke-virtual {v0, p1}, Lpxb/android/axml/Axml$Node;->accept(Lpxb/android/axml/NodeVisitor;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 1

    .line 127
    new-instance v0, Lpxb/android/axml/Axml$Node;

    invoke-direct {v0}, Lpxb/android/axml/Axml$Node;-><init>()V

    .line 128
    iput-object p2, v0, Lpxb/android/axml/Axml$Node;->name:Ljava/lang/String;

    .line 129
    iput-object p1, v0, Lpxb/android/axml/Axml$Node;->ns:Ljava/lang/String;

    .line 130
    iget-object p0, p0, Lpxb/android/axml/Axml;->firsts:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public ns(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 136
    new-instance v0, Lpxb/android/axml/Axml$Ns;

    invoke-direct {v0}, Lpxb/android/axml/Axml$Ns;-><init>()V

    .line 137
    iput-object p1, v0, Lpxb/android/axml/Axml$Ns;->prefix:Ljava/lang/String;

    .line 138
    iput-object p2, v0, Lpxb/android/axml/Axml$Ns;->uri:Ljava/lang/String;

    .line 139
    iput p3, v0, Lpxb/android/axml/Axml$Ns;->ln:I

    .line 140
    iget-object p0, p0, Lpxb/android/axml/Axml;->nses:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
