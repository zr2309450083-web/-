.class public Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;
.super Ljava/lang/Object;
.source "ManifestGenerationExtension.java"


# static fields
.field static final MANIFEST_NAME:Ljava/lang/String; = "META-INF/MANIFEST.MF"

.field private static final META_INF_DIR:Ljava/lang/String; = "META-INF"


# instance fields
.field private final builtBy:Ljava/lang/String;

.field private final createdBy:Ljava/lang/String;

.field private dirty:Z

.field private extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final manifest:Ljava/util/jar/Manifest;

.field private final manifestBytes:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/build/apkzlib/utils/CachedSupplier<",
            "[B>;"
        }
    .end annotation
.end field

.field private zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$rsfarEHPuuV4EI8bfCdc4nKQMHk(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)[B
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->lambda$new$0()[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateManifest(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->updateManifest()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->builtBy:Ljava/lang/String;

    .line 106
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->createdBy:Ljava/lang/String;

    .line 107
    new-instance p1, Ljava/util/jar/Manifest;

    invoke-direct {p1}, Ljava/util/jar/Manifest;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->dirty:Z

    .line 109
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    new-instance p2, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V

    invoke-direct {p1, p2}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;-><init>(Lcom/google/common/base/Supplier;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifestBytes:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    return-void
.end method

.method private synthetic lambda$new$0()[B
    .locals 1

    .line 112
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 114
    :try_start_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    invoke-virtual {p0, v0}, Ljava/util/jar/Manifest;->write(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 116
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method private markDirty()V
    .locals 1

    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->dirty:Z

    .line 129
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifestBytes:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->reset()V

    return-void
.end method

.method private rebuildManifest()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "zFile == null"

    invoke-static {v0, v2, v1}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const-string v1, "META-INF/MANIFEST.MF"

    invoke-virtual {v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    invoke-virtual {v1}, Ljava/util/jar/Manifest;->clear()V

    .line 169
    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->read()[B

    move-result-object v0

    .line 170
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/util/jar/Manifest;->read(Ljava/io/InputStream;)V

    .line 171
    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifestBytes:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {v1, v0}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->precomputed(Ljava/lang/Object;)V

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    invoke-virtual {v0}, Ljava/util/jar/Manifest;->getMainAttributes()Ljava/util/jar/Attributes;

    move-result-object v0

    .line 175
    const-string v1, "Manifest-Version"

    invoke-virtual {v0, v1}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 176
    const-string v2, "1.0"

    if-nez v0, :cond_1

    .line 177
    invoke-direct {p0, v1, v2}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->setMainAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 180
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 188
    :goto_0
    const-string v0, "Built-By"

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->builtBy:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->setMainAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    const-string v0, "Created-By"

    iget-object v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->createdBy:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->setMainAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 181
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported manifest version: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private setMainAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifest:Ljava/util/jar/Manifest;

    invoke-virtual {v0}, Ljava/util/jar/Manifest;->getMainAttributes()Ljava/util/jar/Attributes;

    move-result-object v0

    .line 200
    invoke-virtual {v0, p1}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 202
    invoke-virtual {v0, p1, p2}, Ljava/util/jar/Attributes;->putValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 203
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->markDirty()V

    :cond_0
    return-void
.end method

.method private updateManifest()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "zFile == null"

    invoke-static {v0, v3, v2}, Lcom/google/common/base/Verify;->verifyNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    iget-boolean v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->dirty:Z

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->manifestBytes:Lcom/android/tools/build/apkzlib/utils/CachedSupplier;

    invoke-virtual {v3}, Lcom/android/tools/build/apkzlib/utils/CachedSupplier;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v3, "META-INF/MANIFEST.MF"

    invoke-virtual {v0, v3, v2}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;)V

    .line 220
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->dirty:Z

    return-void
.end method


# virtual methods
.method public register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "register() has already been invoked."

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 140
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 142
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->rebuildManifest()V

    .line 144
    new-instance p1, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1;-><init>(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->extension:Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    .line 153
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->zFile:Lcom/android/tools/build/apkzlib/zip/ZFile;

    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addZFileExtension(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)V

    return-void
.end method
