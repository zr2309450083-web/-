.class public final Lorg/lsposed/patch/ManifestOverrides;
.super Ljava/lang/Object;
.source "ManifestOverrides.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lsposed/patch/ManifestOverrides$Builder;
    }
.end annotation


# instance fields
.field public final addedPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final extractNativeLibs:Ljava/lang/Boolean;

.field public final injectDocumentsProvider:Z

.field public final label:Ljava/lang/String;

.field public final targetSdkVersion:Ljava/lang/Integer;

.field public final usesCleartextTraffic:Ljava/lang/Boolean;

.field public final versionCode:Ljava/lang/Integer;


# direct methods
.method private constructor <init>(Lorg/lsposed/patch/ManifestOverrides$Builder;)V
    .locals 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetversionCode(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    .line 72
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetlabel(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->label:Ljava/lang/String;

    .line 73
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgettargetSdkVersion(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->targetSdkVersion:Ljava/lang/Integer;

    .line 74
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetextractNativeLibs(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->extractNativeLibs:Ljava/lang/Boolean;

    .line 75
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetusesCleartextTraffic(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->usesCleartextTraffic:Ljava/lang/Boolean;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetaddedPermissions(Lorg/lsposed/patch/ManifestOverrides$Builder;)Ljava/util/LinkedHashSet;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->addedPermissions:Ljava/util/List;

    .line 77
    invoke-static {p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->-$$Nest$fgetinjectDocumentsProvider(Lorg/lsposed/patch/ManifestOverrides$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/lsposed/patch/ManifestOverrides;->injectDocumentsProvider:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/lsposed/patch/ManifestOverrides$Builder;Lorg/lsposed/patch/ManifestOverrides-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/lsposed/patch/ManifestOverrides;-><init>(Lorg/lsposed/patch/ManifestOverrides$Builder;)V

    return-void
.end method

.method public static builder()Lorg/lsposed/patch/ManifestOverrides$Builder;
    .locals 1

    .line 111
    new-instance v0, Lorg/lsposed/patch/ManifestOverrides$Builder;

    invoke-direct {v0}, Lorg/lsposed/patch/ManifestOverrides$Builder;-><init>()V

    return-object v0
.end method

.method public static none()Lorg/lsposed/patch/ManifestOverrides;
    .locals 1

    .line 107
    new-instance v0, Lorg/lsposed/patch/ManifestOverrides$Builder;

    invoke-direct {v0}, Lorg/lsposed/patch/ManifestOverrides$Builder;-><init>()V

    invoke-virtual {v0}, Lorg/lsposed/patch/ManifestOverrides$Builder;->build()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v0

    return-object v0
.end method

.method public static normalizePermission(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 99
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 100
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    const/16 v0, 0x2e

    .line 102
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    return-object p0

    .line 103
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android.permission."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isEmpty()Z
    .locals 1

    .line 82
    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->label:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->targetSdkVersion:Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->extractNativeLibs:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->usesCleartextTraffic:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/lsposed/patch/ManifestOverrides;->addedPermissions:Ljava/util/List;

    .line 84
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lorg/lsposed/patch/ManifestOverrides;->injectDocumentsProvider:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
