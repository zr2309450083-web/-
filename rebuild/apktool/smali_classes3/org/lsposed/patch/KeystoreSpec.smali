.class public final Lorg/lsposed/patch/KeystoreSpec;
.super Ljava/lang/Object;
.source "KeystoreSpec.java"


# instance fields
.field private final alias:Ljava/lang/String;

.field private final aliasPassword:Ljava/lang/String;

.field private final file:Ljava/io/File;

.field private final password:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lorg/lsposed/patch/KeystoreSpec;->file:Ljava/io/File;

    .line 21
    iput-object p2, p0, Lorg/lsposed/patch/KeystoreSpec;->password:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lorg/lsposed/patch/KeystoreSpec;->alias:Ljava/lang/String;

    .line 23
    iput-object p4, p0, Lorg/lsposed/patch/KeystoreSpec;->aliasPassword:Ljava/lang/String;

    return-void
.end method

.method public static builtIn()Lorg/lsposed/patch/KeystoreSpec;
    .locals 4

    .line 27
    new-instance v0, Lorg/lsposed/patch/KeystoreSpec;

    const-string v1, "123456"

    const-string v2, "key0"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v1}, Lorg/lsposed/patch/KeystoreSpec;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static of(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/lsposed/patch/KeystoreSpec;
    .locals 1

    if-nez p0, :cond_0

    .line 31
    invoke-static {}, Lorg/lsposed/patch/KeystoreSpec;->builtIn()Lorg/lsposed/patch/KeystoreSpec;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/lsposed/patch/KeystoreSpec;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/lsposed/patch/KeystoreSpec;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public alias()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->alias:Ljava/lang/String;

    return-object p0
.end method

.method public aliasPassword()Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->aliasPassword:Ljava/lang/String;

    return-object p0
.end method

.method public isBuiltIn()Z
    .locals 0

    .line 34
    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->file:Ljava/io/File;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method load(Ljava/lang/ClassLoader;)Ljava/security/KeyStore;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    :try_start_0
    const-string v0, "PKCS12"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    .line 48
    invoke-virtual {p0, p1}, Lorg/lsposed/patch/KeystoreSpec;->open(Ljava/lang/ClassLoader;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    :try_start_1
    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->password:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 50
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_1

    .line 48
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 55
    new-instance p1, Lorg/lsposed/patch/PatchException;

    const-string v0, "Failed to load the signing keystore"

    invoke-direct {p1, v0, p0}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 53
    throw p0
.end method

.method open(Ljava/lang/ClassLoader;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lorg/lsposed/patch/KeystoreSpec;->file:Ljava/io/File;

    if-eqz v0, :cond_0

    new-instance p1, Ljava/io/FileInputStream;

    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->file:Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object p1

    .line 40
    :cond_0
    const-string p0, "assets/lspatch-signing.p12"

    invoke-virtual {p1, p0}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    .line 41
    :cond_1
    new-instance p0, Lorg/lsposed/patch/PatchException;

    const-string p1, "The LSPatch signing key is missing"

    invoke-direct {p0, p1}, Lorg/lsposed/patch/PatchException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lorg/lsposed/patch/KeystoreSpec;->isBuiltIn()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "built-in keystore"

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lorg/lsposed/patch/KeystoreSpec;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
