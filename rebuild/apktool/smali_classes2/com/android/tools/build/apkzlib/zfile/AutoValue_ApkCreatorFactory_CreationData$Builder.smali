.class final Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;
.super Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
.source "AutoValue_ApkCreatorFactory_CreationData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private apkPath:Ljava/io/File;

.field private builtBy:Ljava/lang/String;

.field private createdBy:Ljava/lang/String;

.field private incremental:Z

.field private nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

.field private noCompressPredicate:Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private set$0:B

.field private signingOptions:Lcom/google/common/base/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 143
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;-><init>()V

    .line 136
    invoke-static {}, Lcom/google/common/base/Optional;->absent()Lcom/google/common/base/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->signingOptions:Lcom/google/common/base/Optional;

    return-void
.end method


# virtual methods
.method autoBuild()Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
    .locals 11

    .line 192
    iget-byte v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->set$0:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->apkPath:Ljava/io/File;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->noCompressPredicate:Lcom/google/common/base/Predicate;

    if-nez v0, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->apkPath:Ljava/io/File;

    iget-object v4, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->signingOptions:Lcom/google/common/base/Optional;

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->builtBy:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->createdBy:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    iget-object v8, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->noCompressPredicate:Lcom/google/common/base/Predicate;

    iget-boolean v9, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->incremental:Z

    const/4 v10, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData;-><init>(Ljava/io/File;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;Lcom/google/common/base/Predicate;ZLcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData-IA;)V

    return-object v0

    .line 196
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 197
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->apkPath:Ljava/io/File;

    if-nez v2, :cond_2

    .line 198
    const-string v2, " apkPath"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    :cond_2
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    if-nez v2, :cond_3

    .line 201
    const-string v2, " nativeLibrariesPackagingMode"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    :cond_3
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->noCompressPredicate:Lcom/google/common/base/Predicate;

    if-nez v2, :cond_4

    .line 204
    const-string v2, " noCompressPredicate"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    :cond_4
    iget-byte p0, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->set$0:B

    and-int/2addr p0, v1

    if-nez p0, :cond_5

    .line 207
    const-string p0, " incremental"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing required properties:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setApkPath(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 150
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->apkPath:Ljava/io/File;

    return-object p0

    .line 148
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null apkPath"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setBuiltBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 160
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->builtBy:Ljava/lang/String;

    return-object p0
.end method

.method public setCreatedBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 165
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->createdBy:Ljava/lang/String;

    return-object p0
.end method

.method public setIncremental(Z)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0

    .line 186
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->incremental:Z

    .line 187
    iget-byte p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->set$0:B

    return-object p0
.end method

.method public setNativeLibrariesPackagingMode(Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 173
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->nativeLibrariesPackagingMode:Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;

    return-object p0

    .line 171
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null nativeLibrariesPackagingMode"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setNoCompressPredicate(Lcom/google/common/base/Predicate;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 181
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->noCompressPredicate:Lcom/google/common/base/Predicate;

    return-object p0

    .line 179
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null noCompressPredicate"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setSigningOptions(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 0

    .line 155
    invoke-static {p1}, Lcom/google/common/base/Optional;->of(Ljava/lang/Object;)Lcom/google/common/base/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->signingOptions:Lcom/google/common/base/Optional;

    return-object p0
.end method
