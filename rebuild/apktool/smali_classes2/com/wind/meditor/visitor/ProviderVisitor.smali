.class public Lcom/wind/meditor/visitor/ProviderVisitor;
.super Lcom/wind/meditor/visitor/ModifyAttributeVisitor;
.source "ProviderVisitor.java"


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$Provider;)V
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty$Provider;->getAttributes()Ljava/util/List;

    move-result-object v1

    :goto_0
    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Z)V

    if-nez p2, :cond_1

    move-object p1, v0

    goto :goto_1

    .line 15
    :cond_1
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty$Provider;->getFilterAction()Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_2

    .line 17
    const-string p2, "intent-filter"

    invoke-super {p0, v0, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p0

    .line 18
    const-string p2, "action"

    invoke-virtual {p0, v0, p2}, Lpxb/android/axml/NodeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p0

    .line 20
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 21
    new-instance v0, Lcom/wind/meditor/property/AttributeItem;

    const-string v1, "name"

    invoke-direct {v0, v1, p1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    new-instance p1, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;

    invoke-direct {p1, p0, p2, v2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Z)V

    :cond_2
    return-void
.end method
