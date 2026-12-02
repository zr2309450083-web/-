.class public Lcom/android/tools/build/apkzlib/utils/CachedFileContents;
.super Ljava/lang/Object;
.source "CachedFileContents.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private cache:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final file:Ljava/io/File;

.field private hash:Lcom/google/common/hash/HashCode;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private lastClosed:J

.field private size:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    return-void
.end method

.method private hashFile()Lcom/google/common/hash/HashCode;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 146
    :try_start_0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-static {p0}, Lcom/google/common/io/Files;->asByteSource(Ljava/io/File;)Lcom/google/common/io/ByteSource;

    move-result-object p0

    invoke-static {}, Lcom/google/common/hash/Hashing;->crc32()Lcom/google/common/hash/HashFunction;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/common/io/ByteSource;->hash(Lcom/google/common/hash/HashFunction;)Lcom/google/common/hash/HashCode;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public closed(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->cache:Ljava/lang/Object;

    .line 88
    iget-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->lastClosed:J

    .line 89
    iget-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->size:J

    .line 90
    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->hashFile()Lcom/google/common/hash/HashCode;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->hash:Lcom/google/common/hash/HashCode;

    return-void
.end method

.method public getCache()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 135
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->cache:Ljava/lang/Object;

    return-object p0
.end method

.method public getFile()Ljava/io/File;
    .locals 0

    .line 158
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    return-object p0
.end method

.method public isValid()Z
    .locals 6

    .line 103
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 107
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->lastClosed:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    if-eqz v0, :cond_1

    .line 111
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->size:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    move v0, v1

    :cond_1
    if-eqz v0, :cond_2

    .line 115
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->hash:Lcom/google/common/hash/HashCode;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->hashFile()Lcom/google/common/hash/HashCode;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move v1, v0

    :goto_0
    if-nez v1, :cond_3

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lcom/android/tools/build/apkzlib/utils/CachedFileContents;->cache:Ljava/lang/Object;

    :cond_3
    return v1
.end method
