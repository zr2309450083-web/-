.class final Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;
.super Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
.source "AutoValue_SigningOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private certificates:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private executor:Lcom/android/apksig/util/RunnablesExecutor;

.field private key:Ljava/security/PrivateKey;

.field private minSdkVersion:I

.field private sdkDependencyData:[B

.field private set$0:B

.field private v1SigningEnabled:Z

.field private v2SigningEnabled:Z

.field private validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 157
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method autoBuild()Lcom/android/tools/build/apkzlib/sign/SigningOptions;
    .locals 11

    .line 218
    iget-byte v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->key:Ljava/security/PrivateKey;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->certificates:Lcom/google/common/collect/ImmutableList;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    if-nez v0, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;

    iget-object v2, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->key:Ljava/security/PrivateKey;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->certificates:Lcom/google/common/collect/ImmutableList;

    iget-boolean v4, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->v1SigningEnabled:Z

    iget-boolean v5, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->v2SigningEnabled:Z

    iget v6, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->minSdkVersion:I

    iget-object v7, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    iget-object v8, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    iget-object v9, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->sdkDependencyData:[B

    const/4 v10, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions;-><init>(Ljava/security/PrivateKey;Lcom/google/common/collect/ImmutableList;ZZILcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;Lcom/android/apksig/util/RunnablesExecutor;[BLcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions-IA;)V

    return-object v0

    .line 222
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->key:Ljava/security/PrivateKey;

    if-nez v1, :cond_2

    .line 224
    const-string v1, " key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :cond_2
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->certificates:Lcom/google/common/collect/ImmutableList;

    if-nez v1, :cond_3

    .line 227
    const-string v1, " certificates"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    :cond_3
    iget-byte v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_4

    .line 230
    const-string v1, " v1SigningEnabled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    :cond_4
    iget-byte v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_5

    .line 233
    const-string v1, " v2SigningEnabled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    :cond_5
    iget-byte v1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_6

    .line 236
    const-string v1, " minSdkVersion"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    :cond_6
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    if-nez p0, :cond_7

    .line 239
    const-string p0, " validation"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    :cond_7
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

.method public setCertificates(Lcom/google/common/collect/ImmutableList;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/security/cert/X509Certificate;",
            ">;)",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 172
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->certificates:Lcom/google/common/collect/ImmutableList;

    return-object p0

    .line 170
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null certificates"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public varargs setCertificates([Ljava/security/cert/X509Certificate;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    .line 177
    invoke-static {p1}, Lcom/google/common/collect/ImmutableList;->copyOf([Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->certificates:Lcom/google/common/collect/ImmutableList;

    return-object p0
.end method

.method public setExecutor(Lcom/android/apksig/util/RunnablesExecutor;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0
    .param p1    # Lcom/android/apksig/util/RunnablesExecutor;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 208
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->executor:Lcom/android/apksig/util/RunnablesExecutor;

    return-object p0
.end method

.method public setKey(Ljava/security/PrivateKey;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 164
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->key:Ljava/security/PrivateKey;

    return-object p0

    .line 162
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null key"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setMinSdkVersion(I)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    .line 194
    iput p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->minSdkVersion:I

    .line 195
    iget-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    return-object p0
.end method

.method public setSdkDependencyData([B)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0
    .param p1    # [B
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 213
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->sdkDependencyData:[B

    return-object p0
.end method

.method public setV1SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    .line 182
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->v1SigningEnabled:Z

    .line 183
    iget-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    return-object p0
.end method

.method public setV2SigningEnabled(Z)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    .line 188
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->v2SigningEnabled:Z

    .line 189
    iget-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->set$0:B

    return-object p0
.end method

.method public setValidation(Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Builder;
    .locals 0

    if-eqz p1, :cond_0

    .line 203
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/AutoValue_SigningOptions$Builder;->validation:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    return-object p0

    .line 201
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null validation"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
