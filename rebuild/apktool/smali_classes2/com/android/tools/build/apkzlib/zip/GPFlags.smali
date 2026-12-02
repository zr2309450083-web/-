.class Lcom/android/tools/build/apkzlib/zip/GPFlags;
.super Ljava/lang/Object;
.source "GPFlags.java"


# static fields
.field private static final BIT_DEFERRED_CRC:I = 0x8

.field private static final BIT_EFS:I = 0x800

.field private static final BIT_ENCRYPTION:I = 0x1

.field private static final BIT_ENHANCED_DEFLATING:I = 0x10

.field private static final BIT_PATCHED_DATA:I = 0x20

.field private static final BIT_STRONG_ENCRYPTION:I = 0x2040

.field private static final BIT_UNUSED:I = 0xc780


# instance fields
.field private deferredCrc:Z

.field private utf8FileName:Z

.field private final value:J


# direct methods
.method private constructor <init>(J)V
    .locals 7

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->value:J

    const-wide/16 v0, 0x8

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v4

    .line 76
    :goto_0
    iput-boolean v0, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->deferredCrc:Z

    const-wide/16 v5, 0x800

    and-long/2addr p1, v5

    cmp-long p1, p1, v2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v4

    .line 77
    :goto_1
    iput-boolean v1, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->utf8FileName:Z

    return-void
.end method

.method static from(J)Lcom/android/tools/build/apkzlib/zip/GPFlags;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x1

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_5

    const-wide/16 v0, 0x10

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_4

    const-wide/16 v0, 0x20

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    const-wide/16 v0, 0x2040

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    const-wide/32 v0, 0xc780

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    const-wide v0, -0x100000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 157
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/GPFlags;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/GPFlags;-><init>(J)V

    return-object v0

    .line 154
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unsupported bits after 32."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 149
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unused bits set in directory entry. Weird. I don\'t know what\'s going on."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 145
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Strong encryption not supported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 141
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Compressed patched data not supported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 137
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Enhanced deflating not supported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 133
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Zip files with encrypted of entries not supported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static make(Z)Lcom/android/tools/build/apkzlib/zip/GPFlags;
    .locals 2

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x800

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 120
    :goto_0
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;

    invoke-direct {p0, v0, v1}, Lcom/android/tools/build/apkzlib/zip/GPFlags;-><init>(J)V

    return-object p0
.end method


# virtual methods
.method public getValue()J
    .locals 2

    .line 86
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->value:J

    return-wide v0
.end method

.method public isDeferredCrc()Z
    .locals 0

    .line 95
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->deferredCrc:Z

    return p0
.end method

.method public isUtf8FileName()Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/android/tools/build/apkzlib/zip/GPFlags;->utf8FileName:Z

    return p0
.end method
