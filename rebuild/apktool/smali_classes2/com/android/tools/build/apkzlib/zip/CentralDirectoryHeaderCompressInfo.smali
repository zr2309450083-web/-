.class public Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;
.super Ljava/lang/Object;
.source "CentralDirectoryHeaderCompressInfo.java"


# static fields
.field public static final VERSION_WITH_CENTRAL_FILE_ENCRYPTION:J = 0x3eL

.field public static final VERSION_WITH_DIRECTORIES_AND_DEFLATE:J = 0x14L

.field public static final VERSION_WITH_STORE_FILES_ONLY:J = 0xaL

.field public static final VERSION_WITH_ZIP64_EXTENSIONS:J = 0x2dL


# instance fields
.field private final compressedSize:J

.field private final method:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

.field private final versionExtract:J


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;Lcom/android/tools/build/apkzlib/zip/CompressionMethod;J)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->method:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 72
    iput-wide p3, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->compressedSize:J

    .line 74
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "/"

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/android/tools/build/apkzlib/zip/CompressionMethod;->DEFLATE:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    if-ne p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0xa

    .line 80
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->versionExtract:J

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 p1, 0x14

    .line 78
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->versionExtract:J

    :goto_1
    return-void
.end method

.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/CompressionMethod;JJ)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->method:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    .line 58
    iput-wide p2, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->compressedSize:J

    .line 59
    iput-wide p4, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->versionExtract:J

    return-void
.end method


# virtual methods
.method public getCompressedSize()J
    .locals 2

    .line 90
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->compressedSize:J

    return-wide v0
.end method

.method public getMethod()Lcom/android/tools/build/apkzlib/zip/CompressionMethod;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->method:Lcom/android/tools/build/apkzlib/zip/CompressionMethod;

    return-object p0
.end method

.method getVersionExtract()J
    .locals 2

    .line 108
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeaderCompressInfo;->versionExtract:J

    return-wide v0
.end method
