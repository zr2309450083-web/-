.class public Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "DeleteMetaDataVisitor.java"


# instance fields
.field private deleteMetaDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;"
        }
    .end annotation
.end field

.field private shouldDeleteNode:Z


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->shouldDeleteNode:Z

    .line 19
    iput-object p2, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->deleteMetaDataList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 3

    .line 24
    const-string v0, "name"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->shouldDeleteNode:Z

    if-nez v0, :cond_1

    .line 25
    iget-object v0, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->deleteMetaDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    .line 26
    invoke-virtual {v1}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->shouldDeleteNode:Z

    .line 32
    :cond_1
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;->shouldDeleteNode:Z

    if-nez v0, :cond_2

    .line 33
    invoke-super/range {p0 .. p5}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    :cond_2
    return-void
.end method
