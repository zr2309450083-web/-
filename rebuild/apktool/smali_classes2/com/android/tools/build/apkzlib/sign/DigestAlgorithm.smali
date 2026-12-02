.class public final enum Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;
.super Ljava/lang/Enum;
.source "DigestAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

.field public static final API_SHA_256_ALL_ALGORITHMS:I = 0x15

.field public static final API_SHA_256_RSA_AND_ECDSA:I = 0x12

.field public static final enum SHA1:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

.field public static final enum SHA256:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;


# instance fields
.field public final entryAttributeName:Ljava/lang/String;

.field public final manifestAttributeName:Ljava/lang/String;

.field public final messageDigestName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;
    .locals 2

    .line 21
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->SHA1:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->SHA256:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    filled-new-array {v0, v1}, [Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 31
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    const/4 v1, 0x0

    const-string v2, "SHA-1"

    const-string v3, "SHA1"

    invoke-direct {v0, v3, v1, v3, v2}, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->SHA1:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    .line 34
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    const/4 v1, 0x1

    const-string v2, "SHA-256"

    const-string v3, "SHA256"

    invoke-direct {v0, v3, v1, v2, v2}, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->SHA256:Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    .line 21
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->$values()[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0
        }
        names = {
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
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 64
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 65
    iput-object p4, p0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->messageDigestName:Ljava/lang/String;

    .line 66
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-Digest"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->entryAttributeName:Ljava/lang/String;

    .line 67
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-Digest-Manifest"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->manifestAttributeName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    const-class v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;
    .locals 1

    .line 21
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/sign/DigestAlgorithm;

    return-object v0
.end method
