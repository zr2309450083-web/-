.class public Lcom/wind/meditor/visitor/ApplicationTagVisitor;
.super Lcom/wind/meditor/visitor/ModifyAttributeVisitor;
.source "ApplicationTagVisitor.java"


# static fields
.field private static final META_DATA_FLAG:Ljava/lang/String; = "meta_data_flag"


# instance fields
.field private activityList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;"
        }
    .end annotation
.end field

.field private authorityMapper:Lcom/wind/meditor/property/AttributeMapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

.field private deleteMetaDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;"
        }
    .end annotation
.end field

.field private deleteProviderAuthorities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private metaDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;"
        }
    .end annotation
.end field

.field private pendingActivitiesByName:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;"
        }
    .end annotation
.end field

.field private permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

.field private providerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Provider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/wind/meditor/property/PermissionMapper;Lcom/wind/meditor/property/AttributeMapper;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpxb/android/axml/NodeVisitor;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;",
            "Lcom/wind/meditor/property/PermissionMapper;",
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Provider;",
            ">;",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V

    .line 44
    iput-object p3, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->metaDataList:Ljava/util/List;

    .line 45
    iput-object p4, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteMetaDataList:Ljava/util/List;

    .line 46
    iput-object p5, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    .line 47
    iput-object p6, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    .line 48
    iput-object p7, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->providerList:Ljava/util/List;

    .line 49
    iput-object p8, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->activityList:Ljava/util/List;

    .line 50
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->pendingActivitiesByName:Ljava/util/Map;

    if-eqz p8, :cond_0

    .line 52
    invoke-interface {p8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/wind/meditor/property/ModificationProperty$Activity;

    .line 53
    iget-object p3, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->pendingActivitiesByName:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty$Activity;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addChild(Lcom/wind/meditor/property/ModificationProperty$MetaData;)V
    .locals 1

    .line 86
    iput-object p1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

    .line 87
    const-string p1, "meta_data_flag"

    const-string v0, "meta-data"

    invoke-virtual {p0, p1, v0}, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    const/4 p1, 0x0

    .line 88
    iput-object p1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

    return-void
.end method

.method public static getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 4

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 93
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 94
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 97
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 3

    .line 60
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ManifestTagVisitor child  --> ns = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " name = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 61
    const-string v0, "meta_data_flag"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 62
    invoke-super {p0, v0, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

    if-eqz v1, :cond_4

    .line 64
    new-instance p1, Lcom/wind/meditor/visitor/MetaDataVisitor;

    new-instance p2, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    iget-object v1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

    .line 65
    invoke-virtual {v1}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->curMetaData:Lcom/wind/meditor/property/ModificationProperty$MetaData;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty$MetaData;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, v1, p0}, Lcom/wind/meditor/property/ModificationProperty$MetaData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v0, p2}, Lcom/wind/meditor/visitor/MetaDataVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$MetaData;)V

    return-object p1

    .line 67
    :cond_0
    const-string v0, "meta-data"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteMetaDataList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 69
    invoke-super {p0, p1, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p1

    .line 70
    new-instance p2, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteMetaDataList:Ljava/util/List;

    invoke-direct {p2, p1, p0}, Lcom/wind/meditor/visitor/DeleteMetaDataVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V

    return-object p2

    .line 71
    :cond_1
    sget-object v0, Lcom/wind/meditor/utils/NodeValue$Application;->COMPONENT_TAGS:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 72
    const-string v0, "provider"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteProviderAuthorities:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 73
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 74
    new-instance v0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;

    iget-object v1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->nv:Lpxb/android/axml/NodeVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteProviderAuthorities:Ljava/util/List;

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/wind/meditor/visitor/ProviderDeleteVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 76
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p1

    .line 77
    const-string v0, "activity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 78
    new-instance p2, Lcom/wind/meditor/visitor/ActivityTagVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->pendingActivitiesByName:Ljava/util/Map;

    invoke-direct {p2, p1, p0}, Lcom/wind/meditor/visitor/ActivityTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/Map;)V

    return-object p2

    .line 80
    :cond_3
    new-instance p2, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;

    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->authorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    invoke-direct {p2, p1, v0, p0}, Lcom/wind/meditor/visitor/ApplicationComponentTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/PermissionMapper;Lcom/wind/meditor/property/AttributeMapper;)V

    return-object p2

    .line 82
    :cond_4
    invoke-super {p0, p1, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p0

    return-object p0
.end method

.method public end()V
    .locals 5

    .line 102
    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->metaDataList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 103
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    .line 104
    invoke-direct {p0, v1}, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->addChild(Lcom/wind/meditor/property/ModificationProperty$MetaData;)V

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->providerList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 108
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/wind/meditor/property/ModificationProperty$Provider;

    .line 109
    const-string v3, "provider"

    invoke-super {p0, v1, v3}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v3

    .line 110
    new-instance v4, Lcom/wind/meditor/visitor/ProviderVisitor;

    invoke-direct {v4, v3, v2}, Lcom/wind/meditor/visitor/ProviderVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$Provider;)V

    goto :goto_1

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->pendingActivitiesByName:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 114
    iget-object v0, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->pendingActivitiesByName:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/wind/meditor/property/ModificationProperty$Activity;

    .line 115
    const-string v3, "activity"

    invoke-super {p0, v1, v3}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 117
    new-instance v4, Lcom/wind/meditor/visitor/ActivityTagVisitor;

    invoke-direct {v4, v3, v2}, Lcom/wind/meditor/visitor/ActivityTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty$Activity;)V

    .line 118
    invoke-virtual {v4}, Lcom/wind/meditor/visitor/ActivityTagVisitor;->end()V

    goto :goto_2

    .line 122
    :cond_3
    invoke-super {p0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->end()V

    return-void
.end method

.method setDeleteProviderAuthorities(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->deleteProviderAuthorities:Ljava/util/List;

    return-void
.end method
