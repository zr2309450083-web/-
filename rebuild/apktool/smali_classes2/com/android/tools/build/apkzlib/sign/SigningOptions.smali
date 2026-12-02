.class public abstract Lcom/android/tools/build/apkzlib/sign/SigningOptions;
.super Ljava/lang/Object;
.source "SigningOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;,
        Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 2

    .line 58
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;-><init>()V

    const/4 v1, 0x0

    .line 59
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->setV1SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v0

    .line 60
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setV2SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v0

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ALWAYS_VALIDATE:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 61
    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;->setValidation(Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract getCertificates()Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getExecutor()Lcom/android/apksig/util/RunnablesExecutor;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end method

.method public abstract getKey()Ljava/security/PrivateKey;
.end method

.method public abstract getMinSdkVersion()I
.end method

.method public abstract getSdkDependencyData()[B
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end method

.method public abstract getValidation()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
.end method

.method public abstract isV1SigningEnabled()Z
.end method

.method public abstract isV2SigningEnabled()Z
.end method
