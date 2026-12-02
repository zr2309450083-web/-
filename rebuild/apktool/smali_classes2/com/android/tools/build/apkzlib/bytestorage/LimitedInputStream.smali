.class Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;
.super Ljava/io/InputStream;
.source "LimitedInputStream.java"


# instance fields
.field private eofDetected:Z

.field private final input:Ljava/io/InputStream;

.field private remaining:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;J)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->input:Ljava/io/InputStream;

    .line 47
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    const/4 p1, 0x0

    .line 48
    iput-boolean p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->eofDetected:Z

    return-void
.end method


# virtual methods
.method isInputFinished()Z
    .locals 0

    .line 86
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->eofDetected:Z

    return p0
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->input:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_1

    .line 59
    iget-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 61
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->eofDetected:Z

    :goto_0
    return v0
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    int-to-long v2, p3

    .line 73
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    .line 74
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->input:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ltz p1, :cond_1

    .line 76
    iget-wide p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->remaining:J

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    .line 78
    iput-boolean p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/LimitedInputStream;->eofDetected:Z

    :goto_0
    return p1
.end method
