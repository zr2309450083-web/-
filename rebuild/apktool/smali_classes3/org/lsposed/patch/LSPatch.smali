.class public Lorg/lsposed/patch/LSPatch;
.super Ljava/lang/Object;
.source "LSPatch.java"


# instance fields
.field private addedPermissions:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Add a <uses-permission> to the manifest (repeatable). A bare name is prefixed with android.permission."
        names = {
            "--add-permission"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private apkPaths:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "apks"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private debuggableFlag:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Set app to be debuggable"
        names = {
            "-d",
            "--debuggable"
        }
    .end annotation
.end field

.field private extractNativeLibs:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Force android:extractNativeLibs=true"
        names = {
            "--extract-libs"
        }
    .end annotation
.end field

.field private forceOverwrite:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Force overwrite exists output file"
        names = {
            "-f",
            "--force"
        }
    .end annotation
.end field

.field private help:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Print this message"
        help = true
        names = {
            "-h",
            "--help"
        }
        order = 0x0
    .end annotation
.end field

.field private injectDex:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Inject directly the loder dex file into the original application package"
        names = {
            "--injectdex"
        }
    .end annotation
.end field

.field private injectDocumentsProvider:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Inject a DocumentsProvider exposing the app\'s private data to the system file picker"
        names = {
            "--documents-provider"
        }
    .end annotation
.end field

.field private final jCommander:Lcom/beust/jcommander/JCommander;

.field private keystoreArgs:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        arity = 0x4
        description = "Set custom signature keystore. Followed by 4 arguments: keystore path, keystore password, keystore alias, keystore alias password"
        names = {
            "-k",
            "--keystore"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private labelOverride:Ljava/lang/String;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Override the patched app\'s launcher label"
        names = {
            "--name"
        }
    .end annotation
.end field

.field private managerPackageName:Ljava/lang/String;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "The manager package a manager-mode app binds to at runtime (defaults to the built-in manager). Set this to match a manager reinstalled under a custom package name."
        names = {
            "--manager-package"
        }
    .end annotation
.end field

.field private modules:Ljava/util/List;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Embed provided modules to apk"
        names = {
            "-m",
            "--embed"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private outputPath:Ljava/lang/String;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Output directory"
        names = {
            "-o",
            "--output"
        }
    .end annotation
.end field

.field private sigbypassLevel:I
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Signature bypass level. 0 (disable), 1 (pm), 2 (pm+openat), 3 (pm+openat+svc, instruments raw-syscall apk reads; patches native code, so an app that verifies its own code may detect it -- prefer 2 unless it is not enough). default 0"
        names = {
            "-l",
            "--sigbypasslv"
        }
    .end annotation
.end field

.field private targetSdkOverride:Ljava/lang/Integer;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Override the patched app\'s targetSdkVersion"
        names = {
            "--target-sdk"
        }
    .end annotation
.end field

.field private useManager:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Use manager (Cannot work with embedding modules)"
        names = {
            "--manager"
        }
    .end annotation
.end field

.field private usesCleartextTraffic:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Force android:usesCleartextTraffic=true"
        names = {
            "--cleartext"
        }
    .end annotation
.end field

.field private verbose:Z
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Verbose output"
        names = {
            "-v",
            "--verbose"
        }
    .end annotation
.end field

.field private versionCodeOverride:Ljava/lang/Integer;
    .annotation runtime Lcom/beust/jcommander/Parameter;
        description = "Set the patched app\'s versionCode to this value (e.g. 1, so a later build can be installed over it)"
        names = {
            "--version-code"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$3UDCRuryPMpPdeZ_mA8WA5301tk(Ljava/lang/String;)Ljava/io/File;
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public varargs constructor <init>([Ljava/lang/String;)V
    .locals 6

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lsposed/patch/LSPatch;->apkPaths:Ljava/util/List;

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->help:Z

    .line 35
    const-string v1, "."

    iput-object v1, p0, Lorg/lsposed/patch/LSPatch;->outputPath:Ljava/lang/String;

    .line 38
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->forceOverwrite:Z

    .line 41
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->debuggableFlag:Z

    .line 44
    iput v0, p0, Lorg/lsposed/patch/LSPatch;->sigbypassLevel:I

    .line 47
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->injectDex:Z

    const/4 v1, 0x4

    .line 50
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    const/4 v3, 0x1

    const-string v4, "123456"

    aput-object v4, v1, v3

    const/4 v3, 0x2

    const-string v5, "key0"

    aput-object v5, v1, v3

    const/4 v3, 0x3

    aput-object v4, v1, v3

    .line 51
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    .line 53
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->useManager:Z

    .line 56
    iput-object v2, p0, Lorg/lsposed/patch/LSPatch;->managerPackageName:Ljava/lang/String;

    .line 59
    iput-object v2, p0, Lorg/lsposed/patch/LSPatch;->versionCodeOverride:Ljava/lang/Integer;

    .line 62
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->verbose:Z

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/lsposed/patch/LSPatch;->modules:Ljava/util/List;

    .line 68
    iput-object v2, p0, Lorg/lsposed/patch/LSPatch;->labelOverride:Ljava/lang/String;

    .line 71
    iput-object v2, p0, Lorg/lsposed/patch/LSPatch;->targetSdkOverride:Ljava/lang/Integer;

    .line 74
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->extractNativeLibs:Z

    .line 77
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->usesCleartextTraffic:Z

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/lsposed/patch/LSPatch;->addedPermissions:Ljava/util/List;

    .line 83
    iput-boolean v0, p0, Lorg/lsposed/patch/LSPatch;->injectDocumentsProvider:Z

    .line 89
    invoke-static {}, Lcom/beust/jcommander/JCommander;->newBuilder()Lcom/beust/jcommander/JCommander$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/beust/jcommander/JCommander$Builder;->addObject(Ljava/lang/Object;)Lcom/beust/jcommander/JCommander$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander$Builder;->build()Lcom/beust/jcommander/JCommander;

    move-result-object v0

    iput-object v0, p0, Lorg/lsposed/patch/LSPatch;->jCommander:Lcom/beust/jcommander/JCommander;

    .line 90
    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->parse([Ljava/lang/String;)V

    return-void
.end method

.method public static varargs main([Ljava/lang/String;)V
    .locals 3

    .line 94
    new-instance v0, Lorg/lsposed/patch/util/JavaLogger;

    invoke-direct {v0}, Lorg/lsposed/patch/util/JavaLogger;-><init>()V

    .line 97
    :try_start_0
    new-instance v1, Lorg/lsposed/patch/LSPatch;

    invoke-direct {v1, p0}, Lorg/lsposed/patch/LSPatch;-><init>([Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/beust/jcommander/ParameterException; {:try_start_0 .. :try_end_0} :catch_2

    .line 104
    iget-boolean p0, v1, Lorg/lsposed/patch/LSPatch;->help:Z

    if-eqz p0, :cond_0

    .line 105
    iget-object p0, v1, Lorg/lsposed/patch/LSPatch;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->usage()V

    return-void

    :cond_0
    const/4 p0, 0x1

    .line 109
    :try_start_1
    new-instance v2, Lorg/lsposed/patch/ApkPatcher;

    invoke-virtual {v1}, Lorg/lsposed/patch/LSPatch;->toSpec()Lorg/lsposed/patch/PatchSpec;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lorg/lsposed/patch/ApkPatcher;-><init>(Lorg/lsposed/patch/util/Logger;Lorg/lsposed/patch/PatchSpec;)V

    invoke-virtual {v2}, Lorg/lsposed/patch/ApkPatcher;->patch()Ljava/util/List;
    :try_end_1
    .catch Lorg/lsposed/patch/PatchException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 117
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/io/IOException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 118
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 113
    invoke-virtual {v1}, Lorg/lsposed/patch/PatchException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/lsposed/patch/util/Logger;->e(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v1}, Lorg/lsposed/patch/PatchException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Lorg/lsposed/patch/PatchException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 115
    :cond_1
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    :goto_0
    return-void

    :catch_2
    move-exception p0

    .line 99
    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/lsposed/patch/util/Logger;->e(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterException;->getJCommander()Lcom/beust/jcommander/JCommander;

    move-result-object p0

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->usage()V

    const/4 p0, 0x2

    .line 101
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method


# virtual methods
.method public toSpec()Lorg/lsposed/patch/PatchSpec;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/lsposed/patch/PatchException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 125
    invoke-static {}, Lorg/lsposed/patch/KeystoreSpec;->builtIn()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v0

    goto :goto_0

    .line 126
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    .line 127
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    const/4 v2, 0x1

    .line 128
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    const/4 v3, 0x2

    .line 129
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/lsposed/patch/LSPatch;->keystoreArgs:Ljava/util/List;

    const/4 v4, 0x3

    .line 130
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 126
    invoke-static {v0, v1, v2, v3}, Lorg/lsposed/patch/KeystoreSpec;->of(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v0

    .line 131
    :goto_0
    invoke-static {}, Lorg/lsposed/patch/ManifestOverrides;->builder()Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->versionCodeOverride:Ljava/lang/Integer;

    .line 132
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->versionCode(Ljava/lang/Integer;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->labelOverride:Ljava/lang/String;

    .line 133
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->label(Ljava/lang/String;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->targetSdkOverride:Ljava/lang/Integer;

    .line 134
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->targetSdkVersion(Ljava/lang/Integer;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    .line 135
    iget-boolean v2, p0, Lorg/lsposed/patch/LSPatch;->extractNativeLibs:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->extractNativeLibs(Ljava/lang/Boolean;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    .line 136
    iget-boolean v2, p0, Lorg/lsposed/patch/LSPatch;->usesCleartextTraffic:Z

    if-eqz v2, :cond_2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_2
    invoke-virtual {v1, v3}, Lorg/lsposed/patch/ManifestOverrides$Builder;->usesCleartextTraffic(Ljava/lang/Boolean;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/lsposed/patch/LSPatch;->addedPermissions:Ljava/util/List;

    .line 137
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda0;-><init>()V

    .line 138
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 139
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 137
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->permissions(Ljava/util/List;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/lsposed/patch/LSPatch;->injectDocumentsProvider:Z

    .line 140
    invoke-virtual {v1, v2}, Lorg/lsposed/patch/ManifestOverrides$Builder;->injectDocumentsProvider(Z)Lorg/lsposed/patch/ManifestOverrides$Builder;

    move-result-object v1

    .line 141
    invoke-virtual {v1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->build()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v1

    .line 142
    invoke-static {}, Lorg/lsposed/patch/PatchSpec;->builder()Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-object v3, p0, Lorg/lsposed/patch/LSPatch;->apkPaths:Ljava/util/List;

    .line 143
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->apks(Ljava/util/List;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/lsposed/patch/LSPatch;->outputPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 144
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->outputDir(Ljava/io/File;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/lsposed/patch/LSPatch;->useManager:Z

    .line 145
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->useManager(Z)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/lsposed/patch/LSPatch;->debuggableFlag:Z

    .line 146
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->debuggable(Z)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget v3, p0, Lorg/lsposed/patch/LSPatch;->sigbypassLevel:I

    .line 147
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->sigBypassLevel(I)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/lsposed/patch/LSPatch;->injectDex:Z

    .line 148
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->injectDex(Z)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/lsposed/patch/LSPatch;->forceOverwrite:Z

    .line 149
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->forceOverwrite(Z)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-boolean v3, p0, Lorg/lsposed/patch/LSPatch;->verbose:Z

    .line 150
    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->verbose(Z)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    iget-object v3, p0, Lorg/lsposed/patch/LSPatch;->modules:Ljava/util/List;

    .line 151
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lorg/lsposed/patch/LSPatch$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-virtual {v2, v3}, Lorg/lsposed/patch/PatchSpec$Builder;->modules(Ljava/util/List;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v2

    .line 152
    invoke-virtual {v2, v0}, Lorg/lsposed/patch/PatchSpec$Builder;->keystore(Lorg/lsposed/patch/KeystoreSpec;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v0

    .line 153
    invoke-virtual {v0, v1}, Lorg/lsposed/patch/PatchSpec$Builder;->manifestOverrides(Lorg/lsposed/patch/ManifestOverrides;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object v0

    iget-object p0, p0, Lorg/lsposed/patch/LSPatch;->managerPackageName:Ljava/lang/String;

    .line 154
    invoke-virtual {v0, p0}, Lorg/lsposed/patch/PatchSpec$Builder;->managerPackageName(Ljava/lang/String;)Lorg/lsposed/patch/PatchSpec$Builder;

    move-result-object p0

    .line 155
    invoke-virtual {p0}, Lorg/lsposed/patch/PatchSpec$Builder;->build()Lorg/lsposed/patch/PatchSpec;

    move-result-object p0

    return-object p0
.end method
