.class Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;
.super Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;
.source "TemporaryDirectoryStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->makeBuilder()Lcom/android/tools/build/apkzlib/bytestorage/CloseableByteSourceFromOutputStreamBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final output:Ljava/io/FileOutputStream;

.field final synthetic this$0:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

.field final synthetic val$temporaryFile:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$rLFdjpgXGIx5m2u97hVE8UUTgTY(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->lambda$doBuild$0(J)V

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->val$temporaryFile:Ljava/io/File;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/AbstractCloseableByteSourceFromOutputStreamBuilder;-><init>()V

    .line 56
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->output:Ljava/io/FileOutputStream;

    return-void
.end method

.method private synthetic lambda$doBuild$0(J)V
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    neg-long p1, p1

    invoke-static {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->-$$Nest$mincrementBytesUsed(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;J)V

    return-void
.end method


# virtual methods
.method protected doBuild()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->output:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 67
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->val$temporaryFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 68
    new-instance v2, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->val$temporaryFile:Ljava/io/File;

    new-instance v4, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, v1}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;J)V

    invoke-direct {v2, v3, v4}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryFileCloseableByteSource;-><init>(Ljava/io/File;Ljava/lang/Runnable;)V

    return-object v2
.end method

.method protected doWrite([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->output:Ljava/io/FileOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 61
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage$1;->this$0:Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;

    int-to-long p1, p3

    invoke-static {p0, p1, p2}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;->-$$Nest$mincrementBytesUsed(Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryStorage;J)V

    return-void
.end method
