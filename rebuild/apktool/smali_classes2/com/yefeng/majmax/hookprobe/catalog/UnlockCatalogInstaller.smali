.class public final Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogInstaller;
.super Ljava/lang/Object;
.source "UnlockCatalogInstaller.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    const-string v0, "sha256"

    const-string v1, "version"

    new-instance v2, Ljava/io/File;

    const-string v3, "max_data.yaml"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 13
    new-instance v3, Landroid/util/AtomicFile;

    new-instance v4, Ljava/io/File;

    const-string v5, ".unlock-catalog.json"

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 15
    const-string p0, ""

    const-wide/16 v4, 0x0

    .line 16
    :try_start_0
    invoke-virtual {v3}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 17
    :try_start_1
    new-instance v7, Lorg/json/JSONObject;

    const/16 v8, 0x800

    invoke-static {v6, v8}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object v8

    invoke-static {v8}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->utf8([B)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 18
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 19
    :try_start_2
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long v10, v8, v4

    if-lez v10, :cond_1

    .line 20
    :try_start_3
    const-string v10, "[a-f0-9]{64}"

    invoke-virtual {v7, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v10, :cond_0

    goto :goto_0

    :cond_0
    move-wide v4, v8

    goto :goto_1

    :catchall_0
    move-exception v4

    goto :goto_3

    :cond_1
    :goto_0
    move-object v7, p0

    :goto_1
    if-eqz v6, :cond_3

    .line 21
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catchall_1
    move-exception v4

    goto :goto_2

    :catchall_2
    move-exception v7

    move-wide v8, v4

    move-object v4, v7

    :goto_2
    move-object v7, p0

    :goto_3
    if-eqz v6, :cond_2

    .line 16
    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v5

    :try_start_6
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_4
    throw v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-wide v4, v8

    goto :goto_5

    :catch_1
    move-object v7, p0

    .line 23
    :catch_2
    :cond_3
    :goto_5
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_4

    :try_start_7
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    const/high16 v8, 0x80000

    .line 24
    :try_start_8
    invoke-static {v6, v8}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object v8

    invoke-static {v8}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 25
    :try_start_9
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_7

    :catchall_4
    move-exception v8

    .line 23
    :try_start_a
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v6

    :try_start_b
    invoke-virtual {v8, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v8
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    .line 26
    :catch_3
    :cond_4
    :goto_7
    iget-wide v8, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v6, v4, v8

    const/4 v8, 0x0

    if-lez v6, :cond_5

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    return v8

    .line 27
    :cond_5
    iget-wide v9, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v4, v4, v9

    if-nez v4, :cond_6

    iget-object v4, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    return v8

    .line 28
    :cond_6
    new-instance p0, Landroid/util/AtomicFile;

    invoke-direct {p0, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    iget-object v2, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yaml:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogInstaller;->write(Landroid/util/AtomicFile;Ljava/lang/String;)V

    .line 29
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    iget-wide v4, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogInstaller;->write(Landroid/util/AtomicFile;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static write(Landroid/util/AtomicFile;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v0

    .line 36
    :try_start_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 37
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 39
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 40
    throw p1
.end method
