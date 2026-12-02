.class public final Lorg/lsposed/patch/PatchSpec$Builder;
.super Ljava/lang/Object;
.source "PatchSpec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lsposed/patch/PatchSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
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

.field private debuggable:Z

.field private forceOverwrite:Z

.field private injectDex:Z

.field private keystore:Lorg/lsposed/patch/KeystoreSpec;

.field private managerPackageName:Ljava/lang/String;

.field private manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

.field private final modules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private outputDir:Ljava/io/File;

.field private sigBypassLevel:I

.field private useManager:Z

.field private verbose:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetapks(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->apks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdebuggable(Lorg/lsposed/patch/PatchSpec$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->debuggable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetforceOverwrite(Lorg/lsposed/patch/PatchSpec$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->forceOverwrite:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetinjectDex(Lorg/lsposed/patch/PatchSpec$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->injectDex:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetkeystore(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/KeystoreSpec;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->keystore:Lorg/lsposed/patch/KeystoreSpec;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmanagerPackageName(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->managerPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmanifestOverrides(Lorg/lsposed/patch/PatchSpec$Builder;)Lorg/lsposed/patch/ManifestOverrides;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmodules(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->modules:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutputDir(Lorg/lsposed/patch/PatchSpec$Builder;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->outputDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsigBypassLevel(Lorg/lsposed/patch/PatchSpec$Builder;)I
    .locals 0

    iget p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->sigBypassLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetuseManager(Lorg/lsposed/patch/PatchSpec$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->useManager:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetverbose(Lorg/lsposed/patch/PatchSpec$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->verbose:Z

    return p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->apks:Ljava/util/List;

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->modules:Ljava/util/List;

    .line 121
    new-instance v0, Ljava/io/File;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->outputDir:Ljava/io/File;

    const/4 v0, 0x0

    .line 124
    iput v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->sigBypassLevel:I

    return-void
.end method


# virtual methods
.method public apk(Ljava/io/File;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 1

    .line 133
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->apks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public apks(Ljava/util/List;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Lorg/lsposed/patch/PatchSpec$Builder;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->apks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public build()Lorg/lsposed/patch/PatchSpec;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/lsposed/patch/PatchException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->apks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 211
    iget-boolean v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->useManager:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->modules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 212
    :cond_0
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string v0, "Modules cannot be embedded into a manager-backed patch"

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 214
    :cond_1
    :goto_0
    iget v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->sigBypassLevel:I

    if-ltz v0, :cond_3

    const/4 v1, 0x4

    if-ge v0, v1, :cond_3

    .line 218
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->outputDir:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 221
    new-instance v0, Lorg/lsposed/patch/PatchSpec;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/lsposed/patch/PatchSpec;-><init>(Lorg/lsposed/patch/PatchSpec$Builder;Lorg/lsposed/patch/PatchSpec-IA;)V

    return-object v0

    .line 219
    :cond_2
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string v0, "No output directory"

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 215
    :cond_3
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string v0, "Signature bypass level must be between 0 and 3"

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 209
    :cond_4
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string v0, "No apk to patch"

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public debuggable(Z)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 153
    iput-boolean p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->debuggable:Z

    return-object p0
.end method

.method public forceOverwrite(Z)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 168
    iput-boolean p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->forceOverwrite:Z

    return-object p0
.end method

.method public injectDex(Z)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 163
    iput-boolean p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->injectDex:Z

    return-object p0
.end method

.method public keystore(Lorg/lsposed/patch/KeystoreSpec;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 188
    iput-object p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->keystore:Lorg/lsposed/patch/KeystoreSpec;

    return-object p0
.end method

.method public managerPackageName(Ljava/lang/String;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 199
    iput-object p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->managerPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public manifestOverrides(Lorg/lsposed/patch/ManifestOverrides;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 193
    iput-object p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->manifestOverrides:Lorg/lsposed/patch/ManifestOverrides;

    return-object p0
.end method

.method public module(Ljava/io/File;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->modules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public modules(Ljava/util/List;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Lorg/lsposed/patch/PatchSpec$Builder;"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lorg/lsposed/patch/PatchSpec$Builder;->modules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public outputDir(Ljava/io/File;)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 143
    iput-object p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->outputDir:Ljava/io/File;

    return-object p0
.end method

.method public sigBypassLevel(I)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 158
    iput p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->sigBypassLevel:I

    return-object p0
.end method

.method public useManager(Z)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 148
    iput-boolean p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->useManager:Z

    return-object p0
.end method

.method public verbose(Z)Lorg/lsposed/patch/PatchSpec$Builder;
    .locals 0

    .line 173
    iput-boolean p1, p0, Lorg/lsposed/patch/PatchSpec$Builder;->verbose:Z

    return-object p0
.end method
