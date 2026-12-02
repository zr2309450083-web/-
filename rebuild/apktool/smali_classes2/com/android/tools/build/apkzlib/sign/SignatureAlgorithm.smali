.class public final enum Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;
.super Ljava/lang/Enum;
.source "SignatureAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

.field public static final enum DSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

.field public static final enum ECDSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

.field public static final enum RSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;


# instance fields
.field public final keyAlgorithm:Ljava/lang/String;

.field public final minSdkVersion:I

.field public final signatureAlgorithmSuffix:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;
    .locals 3

    .line 22
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->RSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->ECDSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    sget-object v2, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->DSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    filled-new-array {v0, v1, v2}, [Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 24
    new-instance v6, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    const/4 v4, 0x1

    const-string v5, "withRSA"

    const-string v1, "RSA"

    const/4 v2, 0x0

    const-string v3, "RSA"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->RSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    .line 27
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    const/16 v11, 0x12

    const-string v12, "withECDSA"

    const-string v8, "ECDSA"

    const/4 v9, 0x1

    const-string v10, "EC"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->ECDSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    .line 30
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    const/4 v5, 0x1

    const-string v6, "withDSA"

    const-string v2, "DSA"

    const/4 v3, 0x2

    const-string v4, "DSA"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->DSA:Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    .line 22
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->$values()[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 49
    iput-object p3, p0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    .line 50
    iput p4, p0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->minSdkVersion:I

    .line 51
    iput-object p5, p0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->signatureAlgorithmSuffix:Ljava/lang/String;

    return-void
.end method

.method public static fromKeyAlgorithm(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 66
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->values()[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 67
    iget-object v4, v3, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 68
    iget v0, v3, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->minSdkVersion:I

    if-gt v0, p1, :cond_0

    return-object v3

    .line 69
    :cond_0
    new-instance v0, Ljava/security/NoSuchAlgorithmException;

    iget v1, v3, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->minSdkVersion:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Signatures with "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " keys are not supported on minSdkVersion "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ". They are supported only for minSdkVersion >= "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    :cond_2
    new-instance p1, Ljava/security/NoSuchAlgorithmException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Signing with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " keys is not supported"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 22
    const-class v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;
    .locals 1

    .line 22
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;

    return-object v0
.end method


# virtual methods
.method public signatureAlgorithmName(Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;)Ljava/lang/String;
    .locals 2

    .line 92
    iget-object p1, p1, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->messageDigestName:Ljava/lang/String;

    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SignatureAlgorithm;->signatureAlgorithmSuffix:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
