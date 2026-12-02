.class public abstract Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;
.super Ljava/lang/Object;
.source "ApkCreatorFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CreationData"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;
    .locals 2

    .line 73
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;-><init>()V

    const/4 v1, 0x0

    .line 74
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zfile/AutoValue_ApkCreatorFactory_CreationData$Builder;->setBuiltBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;->setCreatedBy(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$$ExternalSyntheticLambda0;-><init>()V

    .line 76
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;->setNoCompressPredicate(Lcom/google/common/base/Predicate;)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 77
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;->setIncremental(Z)Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData$Builder;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$builder$0(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public abstract getApkPath()Ljava/io/File;
.end method

.method public abstract getBuiltBy()Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end method

.method public abstract getCreatedBy()Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end method

.method public abstract getNativeLibrariesPackagingMode()Lcom/android/tools/build/apkzlib/zfile/NativeLibrariesPackagingMode;
.end method

.method public abstract getNoCompressPredicate()Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSigningOptions()Lcom/google/common/base/Optional;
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
.end method

.method public abstract isIncremental()Z
.end method
