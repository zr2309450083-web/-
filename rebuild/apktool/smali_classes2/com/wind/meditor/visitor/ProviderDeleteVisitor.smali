.class Lcom/wind/meditor/visitor/ProviderDeleteVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "ProviderDeleteVisitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;
    }
.end annotation


# instance fields
.field private decided:Z

.field private final deleteAuthorities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final elementName:Ljava/lang/String;

.field private final elementNs:Ljava/lang/String;

.field private lineNumber:I

.field private final parentWriter:Lpxb/android/axml/NodeVisitor;

.field private final pendingAttrs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;",
            ">;"
        }
    .end annotation
.end field

.field private shouldDelete:Z

.field private writerNode:Lpxb/android/axml/NodeVisitor;


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Lpxb/android/axml/NodeVisitor;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->pendingAttrs:Ljava/util/List;

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->lineNumber:I

    .line 41
    iput-object p1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->parentWriter:Lpxb/android/axml/NodeVisitor;

    .line 42
    iput-object p2, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->deleteAuthorities:Ljava/util/List;

    .line 43
    iput-object p3, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->elementNs:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->elementName:Ljava/lang/String;

    return-void
.end method

.method private ensureWriterCreated()V
    .locals 3

    .line 121
    iget-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    if-nez v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->parentWriter:Lpxb/android/axml/NodeVisitor;

    iget-object v1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->elementNs:Ljava/lang/String;

    iget-object v2, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->elementName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lpxb/android/axml/NodeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v0

    iput-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    .line 123
    iget p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->lineNumber:I

    if-ltz p0, :cond_0

    .line 124
    invoke-virtual {v0, p0}, Lpxb/android/axml/NodeVisitor;->line(I)V

    :cond_0
    return-void
.end method

.method private flushPendingAttrs()V
    .locals 8

    .line 130
    iget-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->pendingAttrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;

    .line 131
    iget-object v2, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    iget-object v3, v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->ns:Ljava/lang/String;

    iget-object v4, v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->name:Ljava/lang/String;

    iget v5, v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->resourceId:I

    iget v6, v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->type:I

    iget-object v7, v1, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->obj:Ljava/lang/Object;

    invoke-virtual/range {v2 .. v7}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    goto :goto_0

    .line 133
    :cond_0
    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->pendingAttrs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private isAuthorityMatched(Ljava/lang/String;)Z
    .locals 1

    .line 112
    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->deleteAuthorities:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 113
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 7

    .line 54
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_2

    .line 58
    const-string v0, "authorities"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    instance-of v0, p5, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 59
    move-object v0, p5

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->isAuthorityMatched(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    const/4 v1, 0x1

    .line 60
    iput-boolean v1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    if-eqz v0, :cond_1

    .line 63
    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->pendingAttrs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void

    .line 67
    :cond_1
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->ensureWriterCreated()V

    .line 68
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->flushPendingAttrs()V

    .line 69
    iget-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void

    .line 73
    :cond_2
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    if-nez v0, :cond_3

    .line 74
    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->pendingAttrs:Ljava/util/List;

    new-instance v6, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    invoke-interface {p0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 78
    :cond_3
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->ensureWriterCreated()V

    .line 79
    iget-object v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 2

    .line 84
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    .line 87
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->ensureWriterCreated()V

    .line 88
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->flushPendingAttrs()V

    .line 91
    :cond_0
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    .line 94
    :cond_1
    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1, p2}, Lpxb/android/axml/NodeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public end()V
    .locals 1

    .line 99
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 100
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->decided:Z

    .line 102
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->ensureWriterCreated()V

    .line 103
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->flushPendingAttrs()V

    .line 106
    :cond_0
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->shouldDelete:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->writerNode:Lpxb/android/axml/NodeVisitor;

    if-eqz p0, :cond_1

    .line 107
    invoke-virtual {p0}, Lpxb/android/axml/NodeVisitor;->end()V

    :cond_1
    return-void
.end method

.method public line(I)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;->lineNumber:I

    return-void
.end method
