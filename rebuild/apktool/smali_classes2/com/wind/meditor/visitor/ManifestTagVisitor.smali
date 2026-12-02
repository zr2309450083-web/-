.class public Lcom/wind/meditor/visitor/ManifestTagVisitor;
.super Lcom/wind/meditor/visitor/ModifyAttributeVisitor;
.source "ManifestTagVisitor.java"


# instance fields
.field private addedPermissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

.field private hasIncludedUsesPermissionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private modificationProperty:Lcom/wind/meditor/property/ModificationProperty;


# direct methods
.method public static synthetic $r8$lambda$Cc7FKdj0YJ7QSXynhSESDZQHBo0(Lcom/wind/meditor/visitor/ManifestTagVisitor;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/wind/meditor/visitor/ManifestTagVisitor;->lambda$getUsesPermissionGetter$0(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty;)V
    .locals 1

    .line 21
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getManifestAttributeList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V

    .line 16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->hasIncludedUsesPermissionList:Ljava/util/List;

    .line 22
    iput-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    return-void
.end method

.method private getUsesPermissionGetter()Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->addedPermissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/wind/meditor/visitor/ManifestTagVisitor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/wind/meditor/visitor/ManifestTagVisitor$$ExternalSyntheticLambda0;-><init>(Lcom/wind/meditor/visitor/ManifestTagVisitor;)V

    iput-object v0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->addedPermissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    .line 90
    :cond_0
    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->addedPermissionGetter:Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    return-object p0
.end method

.method private synthetic lambda$getUsesPermissionGetter$0(Ljava/lang/String;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->hasIncludedUsesPermissionList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 86
    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->hasIncludedUsesPermissionList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 3

    .line 62
    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ManifestTagVisitor attr  --> ns = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " name = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " resourceId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " obj = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/utils/Log;->d(Ljava/lang/String;)V

    .line 64
    invoke-super/range {p0 .. p5}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 11

    const/4 v0, 0x0

    .line 28
    const-string v1, "uses-permission"

    if-eqz p1, :cond_0

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 29
    invoke-super {p0, v0, v1}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p2

    .line 30
    new-instance v1, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty;->getPermissionMapper()Lcom/wind/meditor/property/PermissionMapper;

    move-result-object p0

    invoke-direct {v1, p2, v0, p1, p0}, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;Ljava/lang/String;Lcom/wind/meditor/property/PermissionMapper;)V

    return-object v1

    .line 33
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v3

    .line 34
    const-string p1, "application"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 35
    new-instance p1, Lcom/wind/meditor/visitor/ApplicationTagVisitor;

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getApplicationAttributeList()Ljava/util/List;

    move-result-object v4

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    .line 36
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getMetaDataList()Ljava/util/List;

    move-result-object v5

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getDeleteMetaDataList()Ljava/util/List;

    move-result-object v6

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    .line 37
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getPermissionMapper()Lcom/wind/meditor/property/PermissionMapper;

    move-result-object v7

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getAuthorityMapper()Lcom/wind/meditor/property/AttributeMapper;

    move-result-object v8

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    .line 38
    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getProviderList()Ljava/util/List;

    move-result-object v9

    iget-object p2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p2}, Lcom/wind/meditor/property/ModificationProperty;->getActivityList()Ljava/util/List;

    move-result-object v10

    move-object v2, p1

    invoke-direct/range {v2 .. v10}, Lcom/wind/meditor/visitor/ApplicationTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/wind/meditor/property/PermissionMapper;Lcom/wind/meditor/property/AttributeMapper;Ljava/util/List;Ljava/util/List;)V

    .line 39
    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty;->getDeleteProviderAuthorities()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 40
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 41
    invoke-virtual {p1, p0}, Lcom/wind/meditor/visitor/ApplicationTagVisitor;->setDeleteProviderAuthorities(Ljava/util/List;)V

    :cond_1
    return-object p1

    .line 46
    :cond_2
    const-string p1, "uses-sdk"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 47
    new-instance p1, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty;->getUsesSdkAttributeList()Ljava/util/List;

    move-result-object p0

    invoke-direct {p1, v3, p0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Ljava/util/List;)V

    return-object p1

    .line 50
    :cond_3
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 51
    new-instance p1, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;

    invoke-direct {p0}, Lcom/wind/meditor/visitor/ManifestTagVisitor;->getUsesPermissionGetter()Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;

    move-result-object p2

    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty;->getPermissionMapper()Lcom/wind/meditor/property/PermissionMapper;

    move-result-object p0

    invoke-direct {p1, v3, p2, v0, p0}, Lcom/wind/meditor/visitor/UserPermissionTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/visitor/UserPermissionTagVisitor$IUsesPermissionGetter;Ljava/lang/String;Lcom/wind/meditor/property/PermissionMapper;)V

    return-object p1

    .line 54
    :cond_4
    const-string p1, "permission"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 55
    new-instance p1, Lcom/wind/meditor/visitor/PermissionTagVisitor;

    iget-object p0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {p0}, Lcom/wind/meditor/property/ModificationProperty;->getPermissionMapper()Lcom/wind/meditor/property/PermissionMapper;

    move-result-object p0

    invoke-direct {p1, v3, p0}, Lcom/wind/meditor/visitor/PermissionTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/PermissionMapper;)V

    return-object p1

    :cond_5
    return-object v3
.end method

.method public end()V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->modificationProperty:Lcom/wind/meditor/property/ModificationProperty;

    invoke-virtual {v0}, Lcom/wind/meditor/property/ModificationProperty;->getUsesPermissionList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 70
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 71
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 73
    iget-object v2, p0, Lcom/wind/meditor/visitor/ManifestTagVisitor;->hasIncludedUsesPermissionList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 75
    const-string v2, "uses-permission"

    invoke-virtual {p0, v1, v2}, Lcom/wind/meditor/visitor/ManifestTagVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    goto :goto_0

    .line 79
    :cond_1
    invoke-super {p0}, Lcom/wind/meditor/visitor/ModifyAttributeVisitor;->end()V

    return-void
.end method
