.class public Lcom/wind/meditor/property/ModificationProperty;
.super Ljava/lang/Object;
.source "ModificationProperty.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/wind/meditor/property/ModificationProperty$Provider;,
        Lcom/wind/meditor/property/ModificationProperty$MetaData;,
        Lcom/wind/meditor/property/ModificationProperty$Activity;
    }
.end annotation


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

.field private applicationAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation
.end field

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

.field private manifestAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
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

.field private permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

.field private providerAuthorityMapper:Lcom/wind/meditor/property/AttributeMapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private providerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Provider;",
            ">;"
        }
    .end annotation
.end field

.field private usesPermissionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usesSdkAttributeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesPermissionList:Ljava/util/List;

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->metaDataList:Ljava/util/List;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteMetaDataList:Ljava/util/List;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->applicationAttributeList:Ljava/util/List;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->manifestAttributeList:Ljava/util/List;

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesSdkAttributeList:Ljava/util/List;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->activityList:Ljava/util/List;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->providerList:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteProviderAuthorities:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addActivity(Lcom/wind/meditor/property/ModificationProperty$Activity;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->activityList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->applicationAttributeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addDeleteMetaData(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteMetaDataList:Ljava/util/List;

    new-instance v1, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    const-string v2, ""

    invoke-direct {v1, p1, v2}, Lcom/wind/meditor/property/ModificationProperty$MetaData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addDeleteProviderAuthorities(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteProviderAuthorities:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->manifestAttributeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addMetaData(Lcom/wind/meditor/property/ModificationProperty$MetaData;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->metaDataList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addProvider(Ljava/util/List;Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/wind/meditor/property/ModificationProperty;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->providerList:Ljava/util/List;

    new-instance v1, Lcom/wind/meditor/property/ModificationProperty$Provider;

    invoke-direct {v1, p1, p2}, Lcom/wind/meditor/property/ModificationProperty$Provider;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUsesPermission(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesPermissionList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUsesSdkAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesSdkAttributeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getActivityList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Activity;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->activityList:Ljava/util/List;

    return-object p0
.end method

.method public getApplicationAttributeList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->applicationAttributeList:Ljava/util/List;

    return-object p0
.end method

.method public getAuthorityMapper()Lcom/wind/meditor/property/AttributeMapper;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 118
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->providerAuthorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    return-object p0
.end method

.method public getDeleteMetaDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteMetaDataList:Ljava/util/List;

    return-object p0
.end method

.method public getDeleteProviderAuthorities()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->deleteProviderAuthorities:Ljava/util/List;

    return-object p0
.end method

.method public getManifestAttributeList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->manifestAttributeList:Ljava/util/List;

    return-object p0
.end method

.method public getMetaDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$MetaData;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->metaDataList:Ljava/util/List;

    return-object p0
.end method

.method public getPermissionMapper()Lcom/wind/meditor/property/PermissionMapper;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    return-object p0
.end method

.method public getProviderList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/ModificationProperty$Provider;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->providerList:Ljava/util/List;

    return-object p0
.end method

.method public getUsesPermissionList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesPermissionList:Ljava/util/List;

    return-object p0
.end method

.method public getUsesSdkAttributeList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty;->usesSdkAttributeList:Ljava/util/List;

    return-object p0
.end method

.method public setAuthorityMapper(Lcom/wind/meditor/property/AttributeMapper;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/wind/meditor/property/AttributeMapper<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/wind/meditor/property/ModificationProperty;"
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty;->providerAuthorityMapper:Lcom/wind/meditor/property/AttributeMapper;

    return-object p0
.end method

.method public setPermissionMapper(Lcom/wind/meditor/property/PermissionMapper;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty;->permissionMapper:Lcom/wind/meditor/property/PermissionMapper;

    return-object p0
.end method
