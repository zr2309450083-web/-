.class public Lcom/wind/meditor/visitor/ModifyAttributeVisitor;
.super Lpxb/android/axml/NodeVisitor;
.source "ModifyAttributeVisitor.java"


# instance fields
.field private hasBeenAddedAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation
.end field

.field private isNewAddedTag:Z

.field private mModifyAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, p2, v0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Z)V

    return-void
.end method

.method constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;Z)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 13
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->hasBeenAddedAttributeList:Ljava/util/List;

    .line 21
    iput-object p2, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    .line 22
    iput-boolean p3, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->isNewAddedTag:Z

    if-eqz p3, :cond_0

    .line 25
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->modifyAttr()V

    :cond_0
    return-void
.end method

.method private modifyAttr()V
    .locals 9

    .line 78
    iget-object v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 79
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/wind/meditor/property/AttributeItem;

    .line 80
    iget-object v2, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->hasBeenAddedAttributeList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 81
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getNamespace()Ljava/lang/String;

    move-result-object v4

    .line 82
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getName()Ljava/lang/String;

    move-result-object v5

    .line 83
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getResourceId()I

    move-result v6

    .line 84
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getType()I

    move-result v7

    .line 85
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object v3, p0

    .line 81
    invoke-super/range {v3 .. v8}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addModifyAttributeItem(Lcom/wind/meditor/property/AttributeItem;)V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    .line 37
    :cond_0
    iget-object p0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 7

    .line 43
    iget-object v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->mModifyAttributeList:Ljava/util/List;

    if-eqz v0, :cond_4

    .line 44
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/wind/meditor/property/AttributeItem;

    if-nez v1, :cond_1

    goto :goto_0

    .line 49
    :cond_1
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getNamespace()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/wind/meditor/utils/Utils;->isEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 50
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/wind/meditor/utils/Utils;->isEqual(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    if-ltz p3, :cond_0

    .line 51
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getResourceId()I

    move-result v2

    if-ne p3, v2, :cond_0

    .line 52
    :cond_3
    iget-object v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->hasBeenAddedAttributeList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz p5, :cond_5

    if-eqz v0, :cond_5

    .line 54
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_5

    .line 55
    invoke-virtual {v1}, Lcom/wind/meditor/property/AttributeItem;->getType()I

    move-result p4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_1
    move v5, p4

    if-nez v0, :cond_6

    move-object v6, p5

    goto :goto_2

    :cond_6
    move-object v6, v0

    :goto_2
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    .line 66
    invoke-super/range {v1 .. v6}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public end()V
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->isNewAddedTag:Z

    if-nez v0, :cond_0

    .line 72
    invoke-direct {p0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->modifyAttr()V

    .line 74
    :cond_0
    invoke-super {p0}, Lpxb/android/axml/NodeVisitor;->end()V

    return-void
.end method
