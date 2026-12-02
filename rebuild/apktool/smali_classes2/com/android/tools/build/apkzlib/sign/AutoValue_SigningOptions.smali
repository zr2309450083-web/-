.class final Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;
.super Lcom/android/tools/build/apkzlib/sign/SigningOptions;
.source "AutoValue_SigningOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;
    }
.end annotation


# instance fields
.field private final certificates:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private final executor:Lcom/android/apksig/util/RunnablesExecutor;

.field private final key:Ljava/security/PrivateKey;

.field private final minSdkVersion:I

.field private final sdkDependencyData:[B

.field private final v1SigningEnabled:Z

.field private final v2SigningEnabled:Z

.field private final validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;


# direct methods
.method private constructor <init>(Ljava/security/PrivateKey;Lcom/google/common/collect/ImmutableList;ZZILcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;Lcom/android/apksig/util/RunnablesExecutor;[B)V
    .locals 0
    .param p7    # Lcom/android/apksig/util/RunnablesExecutor;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .param p8    # [B
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/PrivateKey;",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;ZZI",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;",
            "Lcom/android/apksig/util/RunnablesExecutor;",
            "[B)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->key:Ljava/security/PrivateKey;

    .line 40
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->certificates:Lcom/google/common/collect/ImmutableList;

    .line 41
    iput-boolean p3, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v1SigningEnabled:Z

    .line 42
    iput-boolean p4, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v2SigningEnabled:Z

    .line 43
    iput p5, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->minSdkVersion:I

    .line 44
    iput-object p6, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 45
    iput-object p7, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    .line 46
    iput-object p8, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    return-void
.end method

.method synthetic constructor <init>(Ljava/security/PrivateKey;Lcom/google/common/collect/ImmutableList;ZZILcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;Lcom/android/apksig/util/RunnablesExecutor;[BLcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;-><init>(Ljava/security/PrivateKey;Lcom/google/common/collect/ImmutableList;ZZILcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;Lcom/android/apksig/util/RunnablesExecutor;[B)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 111
    :cond_0
    instance-of v1, p1, Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 112
    check-cast p1, Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    .line 113
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->key:Ljava/security/PrivateKey;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getKey()Ljava/security/PrivateKey;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->certificates:Lcom/google/common/collect/ImmutableList;

    .line 114
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getCertificates()Lcom/google/common/collect/ImmutableList;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/common/collect/ImmutableList;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v1SigningEnabled:Z

    .line 115
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV1SigningEnabled()Z

    move-result v3

    if-ne v1, v3, :cond_3

    iget-boolean v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v2SigningEnabled:Z

    .line 116
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV2SigningEnabled()Z

    move-result v3

    if-ne v1, v3, :cond_3

    iget v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->minSdkVersion:I

    .line 117
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getMinSdkVersion()I

    move-result v3

    if-ne v1, v3, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 118
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getValidation()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    if-nez v1, :cond_1

    .line 119
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getExecutor()Lcom/android/apksig/util/RunnablesExecutor;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getExecutor()Lcom/android/apksig/util/RunnablesExecutor;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :goto_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    .line 120
    instance-of v1, p1, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;

    if-eqz v1, :cond_2

    check-cast p1, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;

    iget-object p1, p1, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->getSdkDependencyData()[B

    move-result-object p1

    :goto_1
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    return v0

    :cond_4
    return v2
.end method

.method public getCertificates()Lcom/google/common/collect/ImmutableList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->certificates:Lcom/google/common/collect/ImmutableList;

    return-object p0
.end method

.method public getExecutor()Lcom/android/apksig/util/RunnablesExecutor;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 82
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    return-object p0
.end method

.method public getKey()Ljava/security/PrivateKey;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->key:Ljava/security/PrivateKey;

    return-object p0
.end method

.method public getMinSdkVersion()I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->minSdkVersion:I

    return p0
.end method

.method public getSdkDependencyData()[B
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 89
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    return-object p0
.end method

.method public getValidation()Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    return-object p0
.end method

.method public hashCode()I
    .locals 5

    .line 129
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->key:Ljava/security/PrivateKey;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 131
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->certificates:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 133
    iget-boolean v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v1SigningEnabled:Z

    const/16 v3, 0x4cf

    const/16 v4, 0x4d5

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 135
    iget-boolean v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v2SigningEnabled:Z

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    xor-int/2addr v0, v3

    mul-int/2addr v0, v1

    .line 137
    iget v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->minSdkVersion:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 139
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-virtual {v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 141
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 143
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isV1SigningEnabled()Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v1SigningEnabled:Z

    return p0
.end method

.method public isV2SigningEnabled()Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v2SigningEnabled:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    .line 94
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->key:Ljava/security/PrivateKey;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->certificates:Lcom/google/common/collect/ImmutableList;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v1SigningEnabled:Z

    iget-boolean v3, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->v2SigningEnabled:Z

    iget v4, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->minSdkVersion:I

    iget-object v5, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;->sdkDependencyData:[B

    .line 102
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "SigningOptions{key="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", certificates="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", v1SigningEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", v2SigningEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", validation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", executor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sdkDependencyData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
