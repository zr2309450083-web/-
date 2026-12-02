.class public abstract Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.super Ljava/lang/Object;
.source "SigningOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/sign/SigningOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract autoBuild()Lcom/android/tools/build/apkzlib/sign/SigningOptions;
.end method

.method public build()Lcom/android/tools/build/apkzlib/sign/SigningOptions;
    .locals 3

    .line 48
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->autoBuild()Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getMinSdkVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v2, "minSdkVersion < 0"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 51
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getCertificates()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v1

    const-string v1, "There should be at least one certificate in SigningOptions"

    .line 50
    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    return-object p0
.end method

.method public abstract setCertificates(Lcom/google/common/collect/ImmutableList;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .param p1    # Lcom/google/common/collect/ImmutableList;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;)",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;"
        }
    .end annotation
.end method

.method public varargs abstract setCertificates([Ljava/security/cert/X509Certificate;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.end method

.method public abstract setExecutor(Lcom/android/apksig/util/RunnablesExecutor;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .param p1    # Lcom/android/apksig/util/RunnablesExecutor;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract setKey(Ljava/security/PrivateKey;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .param p1    # Ljava/security/PrivateKey;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
.end method

.method public abstract setMinSdkVersion(I)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.end method

.method public abstract setSdkDependencyData([B)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .param p1    # [B
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract setV1SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.end method

.method public abstract setV2SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.end method

.method public abstract setValidation(Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .param p1    # Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
.end method
