.class public final Lorg/lsposed/patch/ApkPatcher;
.super Ljava/lang/Object;
.source "ApkPatcher.java"


# static fields
.field private static final ANDROID_MANIFEST_XML:Ljava/lang/String; = "AndroidManifest.xml"

.field private static final ARCHES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final Z_FILE_OPTIONS:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;


# instance fields
.field private final logger:Lorg/lsposed/patch/util/Logger;

.field private final spec:Lorg/lsposed/patch/PatchSpec;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 74
    new-instance v0, Ljava/util/LinkedHashSet;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "armeabi-v7a"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "arm64-v8a"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "x86"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const/4 v2, 0x3

    const-string v6, "x86_64"

    aput-object v6, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/lsposed/patch/ApkPatcher;->ARCHES:Ljava/util/Set;

    .line 87
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    new-array v1, v5, [Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    .line 88
    const-string v2, ".so"

    const/16 v5, 0x1000

    invoke-static {v2, v5}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "assets/lspatch/origin.apk"

    .line 89
    invoke-static {v2, v5}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v2

    aput-object v2, v1, v4

    .line 87
    invoke-static {v1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->setAlignmentRule(Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    move-result-object v0

    sput-object v0, Lorg/lsposed/patch/ApkPatcher;->Z_FILE_OPTIONS:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    return-void
.end method

.method public constructor <init>(Lorg/lsposed/patch/util/Logger;Lorg/lsposed/patch/PatchSpec;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    .line 97
    iput-object p2, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 98
    invoke-virtual {p2}, Lorg/lsposed/patch/PatchSpec;->verbose()Z

    move-result p0

    iput-boolean p0, p1, Lorg/lsposed/patch/util/Logger;->verbose:Z

    return-void
.end method

.method private addDocumentsProvider(Lcom/wind/meditor/property/ModificationProperty;Ljava/lang/String;)V
    .locals 3

    .line 510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".lspatch.documents"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 511
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Add documents provider: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 512
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 513
    new-instance v0, Lcom/wind/meditor/property/AttributeItem;

    const-string v1, "name"

    const-string v2, "org.lsposed.lspatch.loader.LSPatchDocumentsProvider"

    invoke-direct {v0, v1, v2}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 514
    new-instance v0, Lcom/wind/meditor/property/AttributeItem;

    const-string v1, "authorities"

    invoke-direct {v0, v1, p2}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 515
    new-instance p2, Lcom/wind/meditor/property/AttributeItem;

    const-string v0, "exported"

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p2, v0, v1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    new-instance p2, Lcom/wind/meditor/property/AttributeItem;

    const-string v0, "grantUriPermissions"

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p2, v0, v1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 517
    new-instance p2, Lcom/wind/meditor/property/AttributeItem;

    const-string v0, "permission"

    const-string v1, "android.permission.MANAGE_DOCUMENTS"

    invoke-direct {p2, v0, v1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 518
    const-string p2, "android.content.action.DOCUMENTS_PROVIDER"

    invoke-virtual {p1, p0, p2}, Lcom/wind/meditor/property/ModificationProperty;->addProvider(Ljava/util/List;Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;

    return-void
.end method

.method private addLoaderPayload(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    const-string v0, "assets/lspatch/loader.dex"

    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string v2, "Adding loader dex..."

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 345
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Lorg/lsposed/patch/PatchException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v1, :cond_5

    .line 347
    :try_start_1
    invoke-virtual {p1, v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_0

    .line 348
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lorg/lsposed/patch/PatchException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 354
    :cond_0
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string v1, "Adding native lib..."

    invoke-virtual {v0, v1}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 355
    sget-object v0, Lorg/lsposed/patch/ApkPatcher;->ARCHES:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 356
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "assets/lspatch/so/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/liblspatch.so"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 357
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_3
    .catch Lorg/lsposed/patch/PatchException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v3, :cond_2

    const/4 v4, 0x0

    .line 360
    :try_start_4
    invoke-virtual {p1, v2, v3, v4}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_1

    .line 361
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Lorg/lsposed/patch/PatchException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 366
    :cond_1
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "added "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 358
    :cond_2
    :try_start_6
    new-instance p0, Lorg/lsposed/patch/PatchException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Missing native library for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_1
    if-eqz v3, :cond_3

    .line 357
    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p0
    :try_end_8
    .catch Lorg/lsposed/patch/PatchException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p0

    .line 364
    new-instance p1, Lorg/lsposed/patch/PatchException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Error when adding native lib for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 362
    throw p0

    :cond_4
    return-void

    .line 346
    :cond_5
    :try_start_9
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string p1, "The loader dex is missing from this build"

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_6

    .line 345
    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw p0
    :try_end_b
    .catch Lorg/lsposed/patch/PatchException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2

    :catch_2
    move-exception p0

    .line 351
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string v0, "Error when adding assets"

    invoke-direct {p1, v0, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_3
    move-exception p0

    .line 349
    throw p0
.end method

.method private applyManifestOverrides(Lcom/wind/meditor/property/ModificationProperty;Ljava/lang/String;)V
    .locals 6

    .line 465
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v0}, Lorg/lsposed/patch/PatchSpec;->manifestOverrides()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v0

    .line 466
    invoke-virtual {v0}, Lorg/lsposed/patch/ManifestOverrides;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 467
    :cond_0
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 468
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v2, v0, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Override versionCode: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 469
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "versionCode"

    iget-object v3, v0, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/wind/meditor/property/ModificationProperty;->addManifestAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 471
    :cond_1
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->label:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 472
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v2, v0, Lorg/lsposed/patch/ManifestOverrides;->label:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Override label: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 473
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "label"

    iget-object v3, v0, Lorg/lsposed/patch/ManifestOverrides;->label:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 475
    :cond_2
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->targetSdkVersion:Ljava/lang/Integer;

    if-eqz v1, :cond_3

    .line 476
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v2, v0, Lorg/lsposed/patch/ManifestOverrides;->targetSdkVersion:Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Override targetSdkVersion: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 477
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "targetSdkVersion"

    iget-object v3, v0, Lorg/lsposed/patch/ManifestOverrides;->targetSdkVersion:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/wind/meditor/property/ModificationProperty;->addUsesSdkAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 479
    :cond_3
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->extractNativeLibs:Ljava/lang/Boolean;

    if-eqz v1, :cond_4

    .line 480
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v2, v0, Lorg/lsposed/patch/ManifestOverrides;->extractNativeLibs:Ljava/lang/Boolean;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Override extractNativeLibs: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 481
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "extractNativeLibs"

    iget-object v3, v0, Lorg/lsposed/patch/ManifestOverrides;->extractNativeLibs:Ljava/lang/Boolean;

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 483
    :cond_4
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->usesCleartextTraffic:Ljava/lang/Boolean;

    if-eqz v1, :cond_5

    .line 484
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v2, v0, Lorg/lsposed/patch/ManifestOverrides;->usesCleartextTraffic:Ljava/lang/Boolean;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Override usesCleartextTraffic: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 485
    new-instance v1, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "usesCleartextTraffic"

    iget-object v3, v0, Lorg/lsposed/patch/ManifestOverrides;->usesCleartextTraffic:Ljava/lang/Boolean;

    invoke-direct {v1, v2, v3}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 489
    :cond_5
    iget-object v1, v0, Lorg/lsposed/patch/ManifestOverrides;->addedPermissions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 490
    iget-object v3, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Add permission: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 491
    invoke-virtual {p1, v2}, Lcom/wind/meditor/property/ModificationProperty;->addUsesPermission(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;

    goto :goto_0

    .line 493
    :cond_6
    iget-boolean v0, v0, Lorg/lsposed/patch/ManifestOverrides;->injectDocumentsProvider:Z

    if-eqz v0, :cond_7

    .line 494
    invoke-direct {p0, p1, p2}, Lorg/lsposed/patch/ApkPatcher;->addDocumentsProvider(Lcom/wind/meditor/property/ModificationProperty;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method private embedModules(Lcom/android/tools/build/apkzlib/zip/ZFile;II)V
    .locals 8

    .line 379
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v0}, Lorg/lsposed/patch/PatchSpec;->modules()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 380
    :cond_0
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v1, Lorg/lsposed/patch/util/Logger$Stage;->EMBEDDING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v0, v1, p2, p3}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 381
    iget-object p2, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string p3, "Embedding modules..."

    invoke-virtual {p2, p3}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 382
    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 383
    iget-object p3, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p3}, Lorg/lsposed/patch/PatchSpec;->modules()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 384
    :try_start_0
    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadOnly(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 385
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 386
    :try_start_2
    const-string v3, "AndroidManifest.xml"

    invoke-virtual {v1, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 387
    :try_start_3
    invoke-static {v3}, Lorg/lsposed/patch/util/ManifestParser;->parseManifestFile(Ljava/io/InputStream;)Lorg/lsposed/patch/util/ManifestParser$Pair;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/lsposed/patch/util/ManifestParser$Pair;

    .line 388
    iget-object v4, v4, Lorg/lsposed/patch/util/ManifestParser$Pair;->packageName:Ljava/lang/String;

    .line 389
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v6, "  - "

    if-nez v5, :cond_3

    .line 390
    :try_start_4
    iget-object v5, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " given more than once, keeping the first"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lorg/lsposed/patch/util/Logger;->e(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_2

    .line 395
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_2
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v1, :cond_1

    :goto_1
    :try_start_7
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_0

    .line 393
    :cond_3
    :try_start_8
    iget-object v5, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 394
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "assets/lspatch/modules/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v3, :cond_4

    .line 395
    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :cond_4
    :try_start_a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    if-eqz v1, :cond_1

    goto :goto_1

    :catchall_0
    move-exception v4

    if-eqz v3, :cond_5

    .line 384
    :try_start_b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_c
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :catchall_2
    move-exception v3

    :try_start_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v2

    :try_start_e
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    move-exception v2

    if-eqz v1, :cond_6

    :try_start_f
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v1

    :try_start_10
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw v2
    :try_end_10
    .catch Ljava/lang/NullPointerException; {:try_start_10 .. :try_end_10} :catch_0
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_0

    .line 396
    :catch_0
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " does not exist or is not a valid apk file."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/lsposed/patch/util/Logger;->e(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method private injectLoader(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v1, Lorg/lsposed/patch/util/Logger$Stage;->INJECTING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v0, v1, p3, p4}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 323
    iget-object p3, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string p4, "Adding metaloader dex..."

    invoke-virtual {p3, p4}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 324
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p3

    const-string p4, "assets/lspatch/metaloader.dex"

    invoke-virtual {p3, p4}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p3
    :try_end_0
    .catch Lorg/lsposed/patch/PatchException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p3, :cond_4

    .line 326
    :try_start_1
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p0}, Lorg/lsposed/patch/PatchSpec;->injectDex()Z

    move-result p0

    if-nez p0, :cond_0

    .line 327
    const-string p0, "classes.dex"

    invoke-virtual {p2, p0, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V

    goto :goto_1

    .line 330
    :cond_0
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entries()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 331
    invoke-virtual {p4}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p4

    invoke-virtual {p4}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lorg/lsposed/patch/ApkPatcher;->isDexEntry(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 333
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "classes"

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".dex"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz p3, :cond_3

    .line 335
    :try_start_2
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lorg/lsposed/patch/PatchException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_3
    return-void

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 325
    :cond_4
    :try_start_3
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string p1, "The metaloader dex is missing from this build"

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    if-eqz p3, :cond_5

    .line 324
    :try_start_4
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p0
    :try_end_5
    .catch Lorg/lsposed/patch/PatchException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p0

    .line 338
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string p2, "Error when adding dex"

    invoke-direct {p1, p2, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 336
    throw p0
.end method

.method private static isDexEntry(Ljava/lang/String;)Z
    .locals 1

    .line 422
    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isSignatureEntry(Ljava/lang/String;)Z
    .locals 1

    .line 426
    const-string v0, "META-INF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ".SF"

    .line 427
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".MF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".RSA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$patchOne$0(Lcom/android/tools/build/apkzlib/zip/ZFile;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    const-string p0, "assets/lspatch/origin.apk"

    return-object p0
.end method

.method private linkRemainingEntries(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 410
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string v1, "Creating nested apk link..."

    invoke-virtual {v0, v1}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V

    .line 411
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entries()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 412
    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    .line 413
    invoke-virtual {p2, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 414
    :cond_0
    iget-object v2, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v2}, Lorg/lsposed/patch/PatchSpec;->injectDex()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1}, Lorg/lsposed/patch/ApkPatcher;->isDexEntry(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 415
    :cond_1
    const-string v2, "AndroidManifest.xml"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 416
    :cond_2
    invoke-static {v1}, Lorg/lsposed/patch/ApkPatcher;->isSignatureEntry(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 417
    :cond_3
    invoke-virtual {p1, v1, v1}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->addFileLink(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_4
    return-void
.end method

.method private modifyManifestFile(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 432
    new-instance v0, Lcom/wind/meditor/property/ModificationProperty;

    invoke-direct {v0}, Lcom/wind/meditor/property/ModificationProperty;-><init>()V

    const/16 v1, 0x1c

    if-ge p4, v1, :cond_0

    .line 436
    new-instance p4, Lcom/wind/meditor/property/AttributeItem;

    const-string v2, "minSdkVersion"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p4, v2, v1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, p4}, Lcom/wind/meditor/property/ModificationProperty;->addUsesSdkAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 438
    :cond_0
    new-instance p4, Lcom/wind/meditor/property/AttributeItem;

    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v1}, Lorg/lsposed/patch/PatchSpec;->debuggable()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "debuggable"

    invoke-direct {p4, v2, v1}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, p4}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 439
    new-instance p4, Lcom/wind/meditor/property/AttributeItem;

    const-string v1, "appComponentFactory"

    const-string v2, "org.lsposed.lspatch.metaloader.LSPAppComponentFactoryStub"

    invoke-direct {p4, v1, v2}, Lcom/wind/meditor/property/AttributeItem;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, p4}, Lcom/wind/meditor/property/ModificationProperty;->addApplicationAttribute(Lcom/wind/meditor/property/AttributeItem;)Lcom/wind/meditor/property/ModificationProperty;

    .line 440
    new-instance p4, Lcom/wind/meditor/property/ModificationProperty$MetaData;

    const-string v1, "lspatch"

    invoke-direct {p4, v1, p2}, Lcom/wind/meditor/property/ModificationProperty$MetaData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lcom/wind/meditor/property/ModificationProperty;->addMetaData(Lcom/wind/meditor/property/ModificationProperty$MetaData;)Lcom/wind/meditor/property/ModificationProperty;

    .line 441
    invoke-direct {p0, v0, p3}, Lorg/lsposed/patch/ApkPatcher;->applyManifestOverrides(Lcom/wind/meditor/property/ModificationProperty;Ljava/lang/String;)V

    .line 443
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p0}, Lorg/lsposed/patch/PatchSpec;->useManager()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 444
    const-string p0, "android.permission.QUERY_ALL_PACKAGES"

    invoke-virtual {v0, p0}, Lcom/wind/meditor/property/ModificationProperty;->addUsesPermission(Ljava/lang/String;)Lcom/wind/meditor/property/ModificationProperty;

    .line 447
    :cond_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 449
    :try_start_0
    new-instance p2, Lcom/wind/meditor/core/ManifestEditor;

    invoke-direct {p2, p1, p0, v0}, Lcom/wind/meditor/core/ManifestEditor;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/wind/meditor/property/ModificationProperty;)V

    invoke-virtual {p2}, Lcom/wind/meditor/core/ManifestEditor;->processManifest()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    .line 450
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 451
    :cond_2
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 452
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_3

    .line 448
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p0
.end method

.method private outputFileFor(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 138
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 141
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/io/FilenameUtils;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/lsposed/lspatch/share/LSPConfig;->instance:Lorg/lsposed/lspatch/share/LSPConfig;

    iget v1, v1, Lorg/lsposed/lspatch/share/LSPConfig;->VERSION_CODE:I

    .line 142
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 138
    const-string v1, "%s-%d-lspatched.apk"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 143
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p0}, Lorg/lsposed/patch/PatchSpec;->outputDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private packSplit(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v1, Lorg/lsposed/patch/util/Logger$Stage;->PACKING_SPLIT:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v0, v1, p3, p4}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 275
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string p3, "Packing split apk..."

    invoke-virtual {p0, p3}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 276
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entries()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 277
    invoke-virtual {p3}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p3

    .line 278
    invoke-virtual {p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p4

    if-eqz p4, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    invoke-static {p3}, Lorg/lsposed/patch/ApkPatcher;->isSignatureEntry(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_1

    goto :goto_0

    .line 280
    :cond_1
    invoke-virtual {p1, p3, p3}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->addFileLink(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private patchOne(Ljava/io/File;Ljava/io/File;II)V
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v9, p3

    move/from16 v10, p4

    .line 147
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 153
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    new-instance v0, Lorg/lsposed/patch/PatchException;

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot overwrite "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 157
    :cond_1
    :goto_0
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "apk path: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V

    .line 158
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v2, Lorg/lsposed/patch/util/Logger$Stage;->READING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v1, v2, v9, v10}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 159
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string v2, "Parsing original apk..."

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 161
    sget-object v1, Lorg/lsposed/patch/ApkPatcher;->Z_FILE_OPTIONS:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    move-object/from16 v11, p2

    invoke-static {v11, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadWrite(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object v12

    .line 162
    :try_start_0
    new-instance v1, Lorg/lsposed/patch/ApkPatcher$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/lsposed/patch/ApkPatcher$$ExternalSyntheticLambda0;-><init>()V

    const/4 v2, 0x0

    move-object/from16 v3, p1

    invoke-virtual {v12, v1, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addNestedZip(Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;Ljava/io/File;Z)Lcom/android/tools/build/apkzlib/zip/NestedZip;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    :try_start_1
    invoke-direct {v0, v12, v9, v10}, Lorg/lsposed/patch/ApkPatcher;->registerSigner(Lcom/android/tools/build/apkzlib/zip/ZFile;II)V

    .line 166
    invoke-direct/range {p0 .. p1}, Lorg/lsposed/patch/ApkPatcher;->readOriginalSignature(Ljava/io/File;)Ljava/lang/String;

    move-result-object v19

    .line 167
    invoke-direct {v0, v13}, Lorg/lsposed/patch/ApkPatcher;->readManifest(Lcom/android/tools/build/apkzlib/zip/NestedZip;)Lorg/lsposed/patch/util/ManifestParser$Pair;

    move-result-object v1

    .line 172
    iget-object v4, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v4}, Lorg/lsposed/patch/PatchSpec;->apks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_4

    .line 173
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "split_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, v1, Lorg/lsposed/patch/util/ManifestParser$Pair;->appComponentFactory:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 176
    invoke-direct {v0, v13, v12, v9, v10}, Lorg/lsposed/patch/ApkPatcher;->packSplit(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v13, :cond_2

    .line 208
    :try_start_2
    invoke-virtual {v13}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_2
    if-eqz v12, :cond_3

    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V

    :cond_3
    return-void

    .line 180
    :cond_4
    :try_start_3
    new-instance v3, Lorg/lsposed/lspatch/share/PatchConfig;

    iget-object v4, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 181
    invoke-virtual {v4}, Lorg/lsposed/patch/PatchSpec;->useManager()Z

    move-result v15

    iget-object v4, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 182
    invoke-virtual {v4}, Lorg/lsposed/patch/PatchSpec;->debuggable()Z

    move-result v16

    iget-object v4, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 183
    invoke-virtual {v4}, Lorg/lsposed/patch/PatchSpec;->manifestOverrides()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v4

    iget-object v4, v4, Lorg/lsposed/patch/ManifestOverrides;->versionCode:Ljava/lang/Integer;

    iget-object v5, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 184
    invoke-virtual {v5}, Lorg/lsposed/patch/PatchSpec;->sigBypassLevel()I

    move-result v18

    iget-object v5, v1, Lorg/lsposed/patch/util/ManifestParser$Pair;->appComponentFactory:Ljava/lang/String;

    iget-object v6, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 187
    invoke-virtual {v6}, Lorg/lsposed/patch/PatchSpec;->injectDex()Z

    move-result v21

    iget-object v6, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 188
    invoke-virtual {v6}, Lorg/lsposed/patch/PatchSpec;->manifestOverrides()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v6

    iget-object v6, v6, Lorg/lsposed/patch/ManifestOverrides;->addedPermissions:Ljava/util/List;

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v6, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, [Ljava/lang/String;

    iget-object v2, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 189
    invoke-virtual {v2}, Lorg/lsposed/patch/PatchSpec;->manifestOverrides()Lorg/lsposed/patch/ManifestOverrides;

    move-result-object v2

    iget-boolean v2, v2, Lorg/lsposed/patch/ManifestOverrides;->injectDocumentsProvider:Z

    .line 190
    iget-object v6, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v6}, Lorg/lsposed/patch/PatchSpec;->useManager()Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v6}, Lorg/lsposed/patch/PatchSpec;->managerPackageName()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_5
    const/4 v6, 0x0

    :goto_1
    move-object/from16 v24, v6

    move-object v14, v3

    move-object/from16 v17, v4

    move-object/from16 v20, v5

    move/from16 v23, v2

    invoke-direct/range {v14 .. v24}, Lorg/lsposed/lspatch/share/PatchConfig;-><init>(ZZLjava/lang/Integer;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;ZLjava/lang/String;)V

    .line 191
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 193
    iget-object v5, v1, Lorg/lsposed/patch/util/ManifestParser$Pair;->packageName:Ljava/lang/String;

    iget v6, v1, Lorg/lsposed/patch/util/ManifestParser$Pair;->minSdkVersion:I

    move-object/from16 v1, p0

    move-object v2, v13

    move-object v3, v12

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-direct/range {v1 .. v8}, Lorg/lsposed/patch/ApkPatcher;->rewriteManifest(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;[BLjava/lang/String;III)V

    .line 194
    invoke-direct {v0, v13, v12, v9, v10}, Lorg/lsposed/patch/ApkPatcher;->injectLoader(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;II)V

    .line 195
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v1}, Lorg/lsposed/patch/PatchSpec;->useManager()Z

    move-result v1

    if-nez v1, :cond_6

    .line 196
    invoke-direct {v0, v12}, Lorg/lsposed/patch/ApkPatcher;->addLoaderPayload(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 197
    invoke-direct {v0, v12, v9, v10}, Lorg/lsposed/patch/ApkPatcher;->embedModules(Lcom/android/tools/build/apkzlib/zip/ZFile;II)V

    .line 199
    :cond_6
    invoke-direct {v0, v13, v12}, Lorg/lsposed/patch/ApkPatcher;->linkRemainingEntries(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 201
    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/ZFile;->realign()Z

    .line 206
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v2, Lorg/lsposed/patch/util/Logger$Stage;->WRITING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v1, v2, v9, v10}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 207
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string v2, "Writing apk..."

    invoke-virtual {v1, v2}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v13, :cond_7

    .line 208
    :try_start_4
    invoke-virtual {v13}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_7
    if-eqz v12, :cond_8

    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V

    .line 209
    :cond_8
    iget-object v1, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v2, Lorg/lsposed/patch/util/Logger$Stage;->DONE:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v1, v2, v9, v10}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 210
    iget-object v0, v0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Done. Output APK: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v13, :cond_9

    .line 161
    :try_start_5
    invoke-virtual {v13}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_2
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v12, :cond_a

    :try_start_7
    invoke-virtual {v12}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_3
    throw v1

    :cond_b
    move-object/from16 v3, p1

    .line 148
    new-instance v0, Lorg/lsposed/patch/PatchException;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The source apk file does not exist: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readManifest(Lcom/android/tools/build/apkzlib/zip/NestedZip;)Lorg/lsposed/patch/util/ManifestParser$Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "original minSdkVersion: "

    const-string v1, "original appComponentFactory class: "

    .line 257
    const-string v2, "AndroidManifest.xml"

    invoke-virtual {p1, v2}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 261
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object p1

    .line 262
    :try_start_0
    invoke-static {p1}, Lorg/lsposed/patch/util/ManifestParser;->parseManifestFile(Ljava/io/InputStream;)Lorg/lsposed/patch/util/ManifestParser$Pair;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 266
    iget-object v3, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object v4, v2, Lorg/lsposed/patch/util/ManifestParser$Pair;->appComponentFactory:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V

    .line 267
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget v1, v2, Lorg/lsposed/patch/util/ManifestParser$Pair;->minSdkVersion:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 269
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object v2

    .line 264
    :cond_1
    :try_start_1
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string v0, "Failed to parse AndroidManifest.xml"

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_2

    .line 261
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p0

    .line 259
    :cond_3
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string p1, "Provided file is not a valid apk"

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readOriginalSignature(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v0}, Lorg/lsposed/patch/PatchSpec;->sigBypassLevel()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 248
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/lsposed/patch/util/ApkSignatureHelper;->getApkSignInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 249
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 252
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Original signature\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/lsposed/patch/util/Logger;->d(Ljava/lang/String;)V

    return-object p1

    .line 250
    :cond_1
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string p1, "Could not read the original apk\'s signature"

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private registerSigner(Lcom/android/tools/build/apkzlib/zip/ZFile;II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "No key named \'"

    .line 215
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v2, Lorg/lsposed/patch/util/Logger$Stage;->SIGNING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v1, v2, p2, p3}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 216
    iget-object p2, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    iget-object p3, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p3}, Lorg/lsposed/patch/PatchSpec;->keystore()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object p3

    invoke-virtual {p3}, Lorg/lsposed/patch/KeystoreSpec;->isBuiltIn()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 217
    const-string p3, "Register apk signer with default keystore..."

    goto :goto_0

    .line 218
    :cond_0
    const-string p3, "Register apk signer with custom keystore..."

    .line 216
    :goto_0
    invoke-virtual {p2, p3}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 220
    :try_start_0
    iget-object p2, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p2}, Lorg/lsposed/patch/PatchSpec;->keystore()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lorg/lsposed/patch/KeystoreSpec;->load(Ljava/lang/ClassLoader;)Ljava/security/KeyStore;

    move-result-object p2

    .line 221
    iget-object p3, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 222
    invoke-virtual {p3}, Lorg/lsposed/patch/PatchSpec;->keystore()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object p3

    invoke-virtual {p3}, Lorg/lsposed/patch/KeystoreSpec;->alias()Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/security/KeyStore$PasswordProtection;

    iget-object v2, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    .line 223
    invoke-virtual {v2}, Lorg/lsposed/patch/PatchSpec;->keystore()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object v2

    invoke-virtual {v2}, Lorg/lsposed/patch/KeystoreSpec;->aliasPassword()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/security/KeyStore$PasswordProtection;-><init>([C)V

    .line 221
    invoke-virtual {p2, p3, v1}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object p2

    check-cast p2, Ljava/security/KeyStore$PrivateKeyEntry;

    if-eqz p2, :cond_1

    .line 227
    new-instance p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->builder()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object p3

    const/16 v0, 0x1c

    .line 228
    invoke-virtual {p3, v0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setMinSdkVersion(I)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object p3

    const/4 v0, 0x1

    .line 229
    invoke-virtual {p3, v0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setV2SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object p3

    .line 230
    invoke-virtual {p2}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificateChain()[Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, [Ljava/security/cert/X509Certificate;

    invoke-virtual {p3, v0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setCertificates([Ljava/security/cert/X509Certificate;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object p3

    .line 231
    invoke-virtual {p2}, Ljava/security/KeyStore$PrivateKeyEntry;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setKey(Ljava/security/PrivateKey;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object p2

    .line 232
    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->build()Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)V

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    return-void

    .line 225
    :cond_1
    new-instance p1, Lorg/lsposed/patch/PatchException;

    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {p0}, Lorg/lsposed/patch/PatchSpec;->keystore()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lsposed/patch/KeystoreSpec;->alias()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\' in the keystore"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lorg/lsposed/patch/PatchException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 236
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string p2, "Failed to register signer"

    invoke-direct {p1, p2, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 234
    throw p0
.end method

.method private rewriteManifest(Lcom/android/tools/build/apkzlib/zip/NestedZip;Lcom/android/tools/build/apkzlib/zip/ZFile;[BLjava/lang/String;III)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    sget-object v1, Lorg/lsposed/patch/util/Logger$Stage;->REWRITING:Lorg/lsposed/patch/util/Logger$Stage;

    invoke-virtual {v0, v1, p6, p7}, Lorg/lsposed/patch/util/Logger;->stage(Lorg/lsposed/patch/util/Logger$Stage;II)V

    .line 296
    iget-object p6, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string p7, "Patching apk..."

    invoke-virtual {p6, p7}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 297
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object p6

    invoke-virtual {p6, p3}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p6

    .line 298
    const-string p7, "AndroidManifest.xml"

    invoke-virtual {p1, p7}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 299
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p0, p1, p6, p4, p5}, Lorg/lsposed/patch/ApkPatcher;->modifyManifestFile(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 300
    :try_start_1
    invoke-virtual {p2, p7, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 301
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 305
    iget-object p0, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    const-string p1, "Adding config..."

    invoke-virtual {p0, p1}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 306
    :try_start_3
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, p3}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 307
    :try_start_4
    const-string p1, "assets/lspatch/config.json"

    invoke-virtual {p2, p1, p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 308
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    return-void

    :catchall_0
    move-exception p1

    .line 306
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_7
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    move-exception p0

    .line 309
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string p2, "Error when saving config"

    invoke-direct {p1, p2, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catchall_2
    move-exception p0

    .line 299
    :try_start_8
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_9
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    :catch_1
    move-exception p0

    .line 302
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string p2, "Error when modifying manifest"

    invoke-direct {p1, p2, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public patch()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v1}, Lorg/lsposed/patch/PatchSpec;->outputDir()Ljava/io/File;

    move-result-object v1

    .line 111
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    new-instance p0, Lorg/lsposed/patch/PatchException;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot create output directory "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 115
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v1}, Lorg/lsposed/patch/PatchSpec;->apks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 116
    iget-object v2, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v2}, Lorg/lsposed/patch/PatchSpec;->apks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    add-int/lit8 v3, v3, 0x1

    .line 118
    invoke-virtual {v4}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v4

    .line 119
    invoke-direct {p0, v4}, Lorg/lsposed/patch/ApkPatcher;->outputFileFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 120
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lorg/lsposed/patch/ApkPatcher;->spec:Lorg/lsposed/patch/PatchSpec;

    invoke-virtual {v6}, Lorg/lsposed/patch/PatchSpec;->forceOverwrite()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    .line 121
    :cond_2
    new-instance p0, Lorg/lsposed/patch/PatchException;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " exists. Use --force to overwrite"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 123
    :cond_3
    :goto_2
    iget-object v6, p0, Lorg/lsposed/patch/ApkPatcher;->logger:Lorg/lsposed/patch/util/Logger;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Processing "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " -> "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/lsposed/patch/util/Logger;->i(Ljava/lang/String;)V

    .line 124
    invoke-direct {p0, v4, v5, v3, v1}, Lorg/lsposed/patch/ApkPatcher;->patchOne(Ljava/io/File;Ljava/io/File;II)V

    .line 125
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    return-object v0
.end method
