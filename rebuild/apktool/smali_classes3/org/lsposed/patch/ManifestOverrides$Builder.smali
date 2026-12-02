.class public final Lorg/lsposed/patch/ManifestOverrides$Builder;
.super Ljava/lang/Object;
.source "ManifestOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lsposed/patch/ManifestOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final addedPermissions:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private extractNativeLibs:Ljava/lang/Boolean;

.field private injectDocumentsProvider:Z

.field private label:Ljava/lang/String;

.field private targetSdkVersion:Ljava/lang/Integer;

.field private usesCleartextTraffic:Ljava/lang/Boolean;

.field private versionCode:Ljava/lang/Integer;


# direct methods
.method static bridge synthetic -$$Nest$fgetaddedPermissions(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/util/LinkedHashSet;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->addedPermissions:Ljava/util/LinkedHashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetextractNativeLibs(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->extractNativeLibs:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinjectDocumentsProvider(Lorg/lsposed/patch/ManifestOverrides$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->injectDocumentsProvider:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlabel(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->label:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettargetSdkVersion(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->targetSdkVersion:Ljava/lang/Integer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetusesCleartextTraffic(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->usesCleartextTraffic:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetversionCode(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->versionCode:Ljava/lang/Integer;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->addedPermissions:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public addPermission(Ljava/lang/String;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 152
    invoke-static {p1}, Landroidx/core/graphics/TypefaceCompat$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 153
    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->addedPermissions:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public build()Lorg/lsposed/patch/ManifestOverrides;
    .locals 2

    .line 171
    new-instance v0, Lorg/lsposed/patch/ManifestOverrides;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/lsposed/patch/ManifestOverrides;-><init>(Lorg/lsposed/patch/ManifestOverrides$Builder;Lorg/lsposed/patch/ManifestOverrides-IA;)V

    return-object v0
.end method

.method public extractNativeLibs(Ljava/lang/Boolean;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 0

    .line 141
    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->extractNativeLibs:Ljava/lang/Boolean;

    return-object p0
.end method

.method public injectDocumentsProvider(Z)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 0

    .line 166
    iput-boolean p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->injectDocumentsProvider:Z

    return-object p0
.end method

.method public label(Ljava/lang/String;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 131
    invoke-static {p1}, Landroidx/core/graphics/TypefaceCompat$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    :cond_1
    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->label:Ljava/lang/String;

    return-object p0
.end method

.method public permissions(Ljava/util/List;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/lsposed/patch/ManifestOverrides$Builder;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 160
    new-instance v0, Lorg/lsposed/patch/ManifestOverrides$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/lsposed/patch/ManifestOverrides$Builder$$ExternalSyntheticLambda1;-><init>(Lorg/lsposed/patch/ManifestOverrides$Builder;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    :cond_0
    return-object p0
.end method

.method public targetSdkVersion(Ljava/lang/Integer;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 0

    .line 136
    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->targetSdkVersion:Ljava/lang/Integer;

    return-object p0
.end method

.method public usesCleartextTraffic(Ljava/lang/Boolean;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 0

    .line 146
    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->usesCleartextTraffic:Ljava/lang/Boolean;

    return-object p0
.end method

.method public versionCode(Ljava/lang/Integer;)Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 0

    .line 126
    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder;->versionCode:Ljava/lang/Integer;

    return-object p0
.end method
