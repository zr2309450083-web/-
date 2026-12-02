.class public abstract Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
.super Ljava/lang/Object;
.source "ApkCreatorFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract autoBuild()Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
.end method

.method public build()Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;->autoBuild()Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;->getApkPath()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Output apk path is not set"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    return-object p0
.end method

.method public abstract setApkPath(Ljava/io/File;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .param p1    # Ljava/io/File;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
.end method

.method public abstract setBuiltBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract setCreatedBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract setIncremental(Z)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
.end method

.method public abstract setNativeLibrariesPackagingMode(Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
.end method

.method public abstract setNoCompressPredicate(Lcom/google/common/base/Predicate;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;"
        }
    .end annotation
.end method

.method public abstract setSigningOptions(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .param p1    # Lcom/android/tools/build/apkzlib/sign/SigningOptions;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
.end method
