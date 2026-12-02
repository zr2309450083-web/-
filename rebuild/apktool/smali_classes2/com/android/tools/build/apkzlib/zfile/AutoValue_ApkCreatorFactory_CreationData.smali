.class final Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;
.super Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
.source "AutoValue_ApkCreatorFactory_CreationData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;
    }
.end annotation


# instance fields
.field private final apkPath:Ljava/io/File;

.field private final builtBy:Ljava/lang/String;

.field private final createdBy:Ljava/lang/String;

.field private final incremental:Z

.field private final nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

.field private final noCompressPredicate:Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final signingOptions:Lcom/google/common/base/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/io/File;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;Lcom/google/common/base/Predicate;Z)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->apkPath:Ljava/io/File;

    .line 37
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->signingOptions:Lcom/google/common/base/Optional;

    .line 38
    iput-object p3, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->builtBy:Ljava/lang/String;

    .line 39
    iput-object p4, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->createdBy:Ljava/lang/String;

    .line 40
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    .line 41
    iput-object p6, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->noCompressPredicate:Lcom/google/common/base/Predicate;

    .line 42
    iput-boolean p7, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->incremental:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/File;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;Lcom/google/common/base/Predicate;ZLcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;-><init>(Ljava/io/File;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;Lcom/google/common/base/Predicate;Z)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 101
    :cond_0
    instance-of v1, p1, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 102
    check-cast p1, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;

    .line 103
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->apkPath:Ljava/io/File;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getApkPath()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->signingOptions:Lcom/google/common/base/Optional;

    .line 104
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getSigningOptions()Lcom/google/common/base/Optional;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/common/base/Optional;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->builtBy:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 105
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getBuiltBy()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getBuiltBy()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :goto_0
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->createdBy:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 106
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getCreatedBy()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getCreatedBy()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :goto_1
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    .line 107
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getNativeLibrariesPackagingMode()Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->noCompressPredicate:Lcom/google/common/base/Predicate;

    .line 108
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getNoCompressPredicate()Lcom/google/common/base/Predicate;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/google/common/base/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->incremental:Z

    .line 109
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->isIncremental()Z

    move-result p1

    if-ne p0, p1, :cond_3

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    return v0

    :cond_4
    return v2
.end method

.method public getApkPath()Ljava/io/File;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->apkPath:Ljava/io/File;

    return-object p0
.end method

.method public getBuiltBy()Ljava/lang/String;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 59
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->builtBy:Ljava/lang/String;

    return-object p0
.end method

.method public getCreatedBy()Ljava/lang/String;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 65
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->createdBy:Ljava/lang/String;

    return-object p0
.end method

.method public getNativeLibrariesPackagingMode()Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    return-object p0
.end method

.method public getNoCompressPredicate()Lcom/google/common/base/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->noCompressPredicate:Lcom/google/common/base/Predicate;

    return-object p0
.end method

.method public getSigningOptions()Lcom/google/common/base/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 53
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->signingOptions:Lcom/google/common/base/Optional;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    .line 118
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->apkPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 120
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->signingOptions:Lcom/google/common/base/Optional;

    invoke-virtual {v2}, Lcom/google/common/base/Optional;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 122
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->builtBy:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 124
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->createdBy:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    xor-int/2addr v0, v3

    mul-int/2addr v0, v1

    .line 126
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 128
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->noCompressPredicate:Lcom/google/common/base/Predicate;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 130
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->incremental:Z

    if-eqz p0, :cond_2

    const/16 p0, 0x4cf

    goto :goto_2

    :cond_2
    const/16 p0, 0x4d5

    :goto_2
    xor-int/2addr p0, v0

    return p0
.end method

.method public isIncremental()Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->incremental:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    .line 85
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->apkPath:Ljava/io/File;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->signingOptions:Lcom/google/common/base/Optional;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->builtBy:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->createdBy:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->noCompressPredicate:Lcom/google/common/base/Predicate;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;->incremental:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "CreationData{apkPath="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", signingOptions="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", builtBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdBy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nativeLibrariesPackagingMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", noCompressPredicate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", incremental="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
