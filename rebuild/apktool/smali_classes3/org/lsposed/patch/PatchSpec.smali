.class public final Lorg/lsposed/patch/PatchSpec;
.super Ljava/lang/Object;
.source "PatchSpec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lsposed/patch/PatchSpec$Builder;
    }
.end annotation


# instance fields
.field private final apks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final debuggable:Z

.field private final forceOverwrite:Z

.field private final injectDex:Z

.field private final keystore:Lorg/lsposed/patch/KeystoreSpec;

.field private final managerPackageName:Ljava/lang/String;

.field private final manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

.field private final modules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final outputDir:Ljava/io/File;

.field private final sigBypassLevel:I

.field private final useManager:Z

.field private final verbose:Z


# direct methods
.method private constructor <init>(Lorg/lsposed/patch/PatchSpec$Builder;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetapks(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec;->apks:Ljava/util/List;

    .line 39
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetoutputDir(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec;->outputDir:Ljava/io/File;

    .line 40
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetuseManager(Lorg/lsposed/patch/PatchSpec$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lsposed/patch/PatchSpec;->useManager:Z

    .line 41
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetdebuggable(Lorg/lsposed/patch/PatchSpec$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lsposed/patch/PatchSpec;->debuggable:Z

    .line 42
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetsigBypassLevel(Lorg/lsposed/patch/PatchSpec$Builder;)I

    move-result v0

    iput v0, p0, Lorg/lsposed/patch/PatchSpec;->sigBypassLevel:I

    .line 43
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetinjectDex(Lorg/lsposed/patch/PatchSpec$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lsposed/patch/PatchSpec;->injectDex:Z

    .line 44
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetforceOverwrite(Lorg/lsposed/patch/PatchSpec$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lsposed/patch/PatchSpec;->forceOverwrite:Z

    .line 45
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetverbose(Lorg/lsposed/patch/PatchSpec$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lsposed/patch/PatchSpec;->verbose:Z

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetmodules(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec;->modules:Ljava/util/List;

    .line 47
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetkeystore(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lorg/lsposed/patch/KeystoreSpec;->builtIn()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetkeystore(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec;->keystore:Lorg/lsposed/patch/KeystoreSpec;

    .line 48
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetmanifestOverrides(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lorg/lsposed/patch/ManifestOverrides;->none()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetmanifestOverrides(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec;->manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

    .line 49
    invoke-static {p1}, Lorg/lsposed/patch/PatchSpec$Builder;->-$$Nest$fgetmanagerPackageName(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/lsposed/patch/PatchSpec;->managerPackageName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lorg/lsposed/patch/PatchSpec$Builder;Lorg/lsposed/patch/PatchSpec-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchSpec;-><init>(Lorg/lsposed/patch/PatchSpec$Builder;)V

    return-void
.end method

.method public static builder()Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 1

    .line 114
    new-instance v0, Lorg/lsposed/patch/PatchSpec$Builder;

    invoke-direct {v0}, Lorg/lsposed/patch/PatchSpec$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public apks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->apks:Ljava/util/List;

    return-object p0
.end method

.method public debuggable()Z
    .locals 0

    .line 71
    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec;->debuggable:Z

    return p0
.end method

.method public forceOverwrite()Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec;->forceOverwrite:Z

    return p0
.end method

.method public injectDex()Z
    .locals 0

    .line 79
    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec;->injectDex:Z

    return p0
.end method

.method public keystore()Lorg/lsposed/patch/KeystoreSpec;
    .locals 0

    .line 96
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->keystore:Lorg/lsposed/patch/KeystoreSpec;

    return-object p0
.end method

.method public managerPackageName()Ljava/lang/String;
    .locals 0

    .line 110
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->managerPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public manifestOverrides()Lorg/lsposed/patch/ManifestOverrides;
    .locals 0

    .line 101
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

    return-object p0
.end method

.method public modules()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->modules:Ljava/util/List;

    return-object p0
.end method

.method public outputDir()Ljava/io/File;
    .locals 0

    .line 57
    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec;->outputDir:Ljava/io/File;

    return-object p0
.end method

.method public sigBypassLevel()I
    .locals 0

    .line 75
    iget p0, p0, Lorg/lsposed/patch/PatchSpec;->sigBypassLevel:I

    return p0
.end method

.method public useManager()Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec;->useManager:Z

    return p0
.end method

.method public verbose()Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec;->verbose:Z

    return p0
.end method
