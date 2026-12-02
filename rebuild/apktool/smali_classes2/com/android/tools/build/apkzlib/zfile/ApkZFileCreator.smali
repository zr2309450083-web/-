.class Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;
.super Ljava/lang/Object;
.source "ApkZFileCreator.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zfile/ApkCreator;


# static fields
.field private static final NATIVE_LIBRARIES_SUFFIX:Ljava/lang/String; = ".so"

.field private static final SO_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;


# instance fields
.field private closed:Z

.field private final noCompressPredicate:Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final zip:Lcom/android/tools/build/apkzlib/zip/ZFile;


# direct methods
.method public static synthetic $r8$lambda$dGpSB36mcBrgFDmbHfRInK9UdVc(Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;Lcom/google/common/base/Predicate;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->lambda$writeZip$2(Lcom/google/common/base/Predicate;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 41
    const-string v0, ".so"

    const/16 v1, 0x1000

    .line 42
    invoke-static {v0, v1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->SO_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    sget-object v0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$1;->$SwitchMap$com$android$tools$build$apkzlib$zfile$NativeLibrariesPackagingMode:[I

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getNativeLibrariesPackagingMode()Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 68
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getNoCompressPredicate()Lcom/google/common/base/Predicate;

    move-result-object v0

    .line 69
    new-instance v4, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda2;-><init>(Lcom/google/common/base/Predicate;)V

    iput-object v4, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->noCompressPredicate:Lcom/google/common/base/Predicate;

    .line 71
    new-array v0, v3, [Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    sget-object v3, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->SO_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    aput-object v3, v0, v1

    invoke-virtual {p2}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getAlignmentRule()Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->setAlignmentRule(Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    goto :goto_0

    .line 74
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 65
    :cond_1
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getNoCompressPredicate()Lcom/google/common/base/Predicate;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->noCompressPredicate:Lcom/google/common/base/Predicate;

    .line 78
    :goto_0
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->isIncremental()Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->setSkipValidation(Z)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    .line 82
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getApkPath()Ljava/io/File;

    move-result-object v0

    .line 84
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getSigningOptions()Lcom/google/common/base/Optional;

    move-result-object v2

    .line 85
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getBuiltBy()Ljava/lang/String;

    move-result-object v3

    .line 86
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getCreatedBy()Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-static {v0, p2, v2, v3, p1}, Lcom/android/tools/build/apkzlib/zfile/ZFiles;->apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 87
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    return-void
.end method

.method static synthetic lambda$new$0(Lcom/google/common/base/Predicate;Ljava/lang/String;)Z
    .locals 0

    .line 70
    invoke-interface {p0, p1}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, ".so"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$writeZip$1(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$writeZip$2(Lcom/google/common/base/Predicate;Ljava/lang/String;)Z
    .locals 0

    .line 112
    invoke-interface {p1, p2}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->noCompressPredicate:Lcom/google/common/base/Predicate;

    invoke-interface {p0, p2}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->close()V

    const/4 v0, 0x1

    .line 174
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    return-void
.end method

.method public deleteFile(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "closed == true"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 156
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 158
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->delete()V

    :cond_0
    return-void
.end method

.method public hasPendingChangesWithWait()Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->hasPendingChangesWithWait()Z

    move-result p0

    return p0
.end method

.method public writeFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "closed == true"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->noCompressPredicate:Lcom/google/common/base/Predicate;

    invoke-interface {v0, p2}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 139
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object v1

    .line 141
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    move-result-object p1

    check-cast p1, Ljava/io/FileInputStream;

    .line 142
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0, p2, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    invoke-virtual {v1}, Lcom/google/common/io/Closer;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 146
    :try_start_1
    invoke-virtual {v1, p0}, Lcom/google/common/io/Closer;->rethrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    :catch_0
    move-exception p0

    .line 144
    const-class p1, Ljava/io/IOException;

    invoke-virtual {v1, p0, p1}, Lcom/google/common/io/Closer;->rethrow(Ljava/lang/Throwable;Ljava/lang/Class;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p0

    .line 148
    invoke-virtual {v1}, Lcom/google/common/io/Closer;->close()V

    .line 149
    throw p0
.end method

.method public writeZip(Ljava/io/File;Lcom/google/common/base/Function;Lcom/google/common/base/Predicate;)V
    .locals 4
    .param p2    # Lcom/google/common/base/Function;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/google/common/base/Predicate;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/google/common/base/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-boolean p2, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->closed:Z

    xor-int/lit8 p2, p2, 0x1

    const-string v0, "closed == true"

    invoke-static {p2, v0}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 95
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    const-string v0, "!zip.isFile()"

    invoke-static {p2, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 97
    invoke-static {}, Lcom/google/common/io/Closer;->create()Lcom/google/common/io/Closer;

    move-result-object p2

    .line 99
    :try_start_0
    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadWrite(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/google/common/io/Closer;->register(Ljava/io/Closeable;)Ljava/io/Closeable;

    move-result-object p1

    check-cast p1, Lcom/android/tools/build/apkzlib/zip/ZFile;

    if-nez p3, :cond_0

    .line 103
    new-instance p3, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda0;-><init>()V

    .line 111
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p3}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;-><init>(Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;Lcom/google/common/base/Predicate;)V

    .line 114
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {v1, p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFile;->mergeFrom(Lcom/android/tools/build/apkzlib/zip/ZFile;Lcom/google/common/base/Predicate;)V

    .line 116
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->entries()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    .line 117
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    .line 118
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->noCompressPredicate:Lcom/google/common/base/Predicate;

    invoke-interface {v2, v1}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p3, v1}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 121
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->open()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 122
    :try_start_1
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->zip:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v3}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 123
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    .line 121
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 129
    :cond_3
    invoke-virtual {p2}, Lcom/google/common/io/Closer;->close()V

    return-void

    :catchall_2
    move-exception p0

    .line 127
    :try_start_5
    invoke-virtual {p2, p0}, Lcom/google/common/io/Closer;->rethrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p0

    .line 129
    invoke-virtual {p2}, Lcom/google/common/io/Closer;->close()V

    .line 130
    throw p0
.end method
