.class public Lcom/android/tools/build/apkzlib/zip/NestedZip;
.super Lcom/android/tools/build/apkzlib/zip/ZFile;
.source "NestedZip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;
    }
.end annotation


# instance fields
.field final entry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

.field final target:Lcom/android/tools/build/apkzlib/zip/ZFile;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;Lcom/android/tools/build/apkzlib/zip/ZFile;Ljava/io/File;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/ZFileOptions;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, p3, v0, v1}, Lcom/android/tools/build/apkzlib/zip/ZFile;-><init>(Ljava/io/File;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;Z)V

    .line 18
    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->target:Lcom/android/tools/build/apkzlib/zip/ZFile;

    .line 19
    invoke-interface {p1, p0}, Lcom/android/tools/build/apkzlib/zip/NestedZip$NameCallback;->getName(Lcom/android/tools/build/apkzlib/zip/ZFile;)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->directSize()J

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->directOpen(JJ)Ljava/io/InputStream;

    move-result-object p3

    invoke-virtual {p2, p1, p3, p4}, Lcom/android/tools/build/apkzlib/zip/ZFile;->add(Ljava/lang/String;Ljava/io/InputStream;Z)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void
.end method


# virtual methods
.method public addFileLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 28
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object v0

    .line 29
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getLocalHeaderSize()I

    move-result v3

    int-to-long v3, v3

    add-long v9, v1, v3

    .line 30
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 31
    iget-object v2, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->target:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-object v3, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getOffset()J

    move-result-wide v6

    const/4 v8, 0x1

    move-object v4, p2

    move-object v5, p1

    invoke-virtual/range {v2 .. v8}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addNestedLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    return v1

    :cond_0
    const-wide/16 v2, 0x7fff

    cmp-long v0, v9, v2

    if-gez v0, :cond_1

    .line 34
    iget-object v5, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->target:Lcom/android/tools/build/apkzlib/zip/ZFile;

    iget-object v6, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    const/4 v11, 0x0

    move-object v7, p2

    move-object v8, p1

    invoke-virtual/range {v5 .. v11}, Lcom/android/tools/build/apkzlib/zip/ZFile;->addNestedLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;Lcom/android/tools/build/apkzlib/zip/StoredEntry;JZ)V

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0

    .line 27
    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Entry "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " does not exist in nested zip"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addFileLink(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->get(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    move-result-object p1

    .line 41
    invoke-virtual {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/NestedZip;->addFileLink(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getEntry()Lcom/android/tools/build/apkzlib/zip/StoredEntry;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->entry:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-object p0
.end method

.method public getTarget()Lcom/android/tools/build/apkzlib/zip/ZFile;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/NestedZip;->target:Lcom/android/tools/build/apkzlib/zip/ZFile;

    return-object p0
.end method
