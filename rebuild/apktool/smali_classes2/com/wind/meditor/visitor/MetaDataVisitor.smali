.class public Lcom/wind/meditor/visitor/MetaDataVisitor;
.super Lcom/wind/meditor/visitor/ModifyAttributeVisitor;
.source "MetaDataVisitor.java"


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$MetaData;)V
    .locals 1

    .line 17
    invoke-static {p2}, Lcom/wind/meditor/visitor/MetaDataVisitor;->convertToAttr(Lcom/wind/meditor/property/ModificationProperty$MetaData;)Ljava/util/List;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Z)V

    return-void
.end method

.method private static convertToAttr(Lcom/wind/meditor/property/ModificationProperty$MetaData;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ")",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 24
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 25
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "name"

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "value"

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
