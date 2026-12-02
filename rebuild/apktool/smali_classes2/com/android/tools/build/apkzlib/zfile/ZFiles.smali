.class public Lcom/android/tools/build/apkzlib/zfile/ZFiles;
.super Ljava/lang/Object;
.source "ZFiles.java"


# static fields
.field private static final APK_DEFAULT_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

.field private static final DEFAULT_BUILD_BY:Ljava/lang/String; = "Generated-by-ADT"

.field private static final DEFAULT_CREATED_BY:Ljava/lang/String; = "Generated-by-ADT"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 37
    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->constant(I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/zfile/ZFiles;->APK_DEFAULT_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 56
    new-array v0, v0, [Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getAlignmentRule()Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/android/tools/build/apkzlib/zfile/ZFiles;->APK_DEFAULT_RULE:Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->setAlignmentRule(Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    .line 57
    invoke-static {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->openReadWrite(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    return-object p0
.end method

.method public static apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 6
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
            "Lcom/android/tools/build/apkzlib/zip/ZFileOptions;",
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;->getAlwaysGenerateJarManifest()Z

    move-result v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 80
    invoke-static/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/zfile/ZFiles;->apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    return-object p0
.end method

.method public static apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Lcom/google/common/base/Optional;Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/tools/build/apkzlib/zip/ZFile;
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
            "Lcom/android/tools/build/apkzlib/zip/ZFileOptions;",
            "Lcom/google/common/base/Optional<",
            "Lcom/android/tools/build/apkzlib/sign/SigningOptions;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/android/tools/build/apkzlib/zip/ZFile;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 111
    invoke-static {p0, p1}, Lcom/android/tools/build/apkzlib/zfile/ZFiles;->apk(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)Lcom/android/tools/build/apkzlib/zip/ZFile;

    move-result-object p0

    .line 113
    invoke-virtual {p2}, Lcom/google/common/base/Optional;->isPresent()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcom/google/common/base/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions;->isV1SigningEnabled()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    if-eqz p5, :cond_4

    .line 115
    :cond_1
    const-string p1, "Generated-by-ADT"

    if-nez p3, :cond_2

    move-object p3, p1

    :cond_2
    if-nez p4, :cond_3

    move-object p4, p1

    .line 122
    :cond_3
    new-instance p1, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;

    invoke-direct {p1, p3, p4}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    invoke-virtual {p1, p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V

    .line 126
    :cond_4
    invoke-virtual {p2}, Lcom/google/common/base/Optional;->isPresent()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 127
    invoke-virtual {p2}, Lcom/google/common/base/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/build/apkzlib/sign/SigningOptions;

    .line 129
    :try_start_0
    new-instance p2, Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-direct {p2, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningOptions;)V

    invoke-virtual {p2, p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 131
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Failed to create signature extensions"

    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_5
    :goto_0
    return-object p0
.end method
