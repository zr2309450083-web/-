.class public Lcom/wind/meditor/core/FileProcesser;
.super Ljava/lang/Object;
.source "FileProcesser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static processApkFile(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V
    .locals 13

    .line 23
    const-string v0, " ms"

    const-string v1, " processApkFile time --> "

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    .line 30
    :try_start_0
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 31
    :try_start_1
    new-instance p1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {p1, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 34
    :try_start_2
    new-instance v6, Ljava/util/zip/ZipFile;

    const-string v7, "gbk"

    invoke-static {v7}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v7

    invoke-direct {v6, p0, v7}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 36
    :catchall_0
    :try_start_3
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 39
    :goto_0
    :try_start_4
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 40
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 41
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    .line 46
    invoke-static {v8}, Lcom/wind/meditor/utils/FileTypeUtils;->isSignatureFile(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 47
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ignore signature file: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    .line 53
    :cond_0
    :try_start_5
    invoke-virtual {v6, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 55
    :try_start_6
    new-instance v10, Ljava/util/zip/ZipEntry;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getComment()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/zip/ZipEntry;->setComment(Ljava/lang/String;)V

    .line 57
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getExtra()[B

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/zip/ZipEntry;->setExtra([B)V

    .line 58
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 59
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v11

    if-nez v11, :cond_1

    .line 60
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 61
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 62
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 65
    :cond_1
    invoke-virtual {p1, v10}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 66
    const-string v10, "AndroidManifest.xml"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 68
    new-instance v7, Lcom/wind/meditor/core/ManifestEditor;

    invoke-direct {v7, v9, p1, p2}, Lcom/wind/meditor/core/ManifestEditor;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/wind/meditor/property/ModificationProperty;)V

    invoke-virtual {v7}, Lcom/wind/meditor/core/ManifestEditor;->processManifest()V

    goto :goto_2

    .line 69
    :cond_2
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_3

    .line 70
    invoke-static {v9, p1}, Lcom/wind/meditor/utils/Utils;->copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 75
    :cond_3
    :goto_2
    :try_start_7
    invoke-static {v9}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_1
    move-exception p0

    move-object v4, v9

    goto :goto_5

    :catch_0
    move-exception v7

    goto :goto_3

    :catchall_2
    move-exception p0

    goto :goto_5

    :catch_1
    move-exception v7

    move-object v9, v4

    .line 73
    :goto_3
    :try_start_8
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_2

    .line 77
    :goto_4
    :try_start_9
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    goto/16 :goto_1

    .line 75
    :goto_5
    invoke-static {v4}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 76
    throw p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 82
    :cond_4
    invoke-static {p1}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 83
    invoke-static {v5}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 84
    invoke-static {v6}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, v2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_9

    :catchall_3
    move-exception p0

    goto :goto_6

    :catch_2
    move-exception p0

    goto :goto_7

    :catchall_4
    move-exception p0

    move-object v6, v4

    :goto_6
    move-object v4, p1

    goto :goto_a

    :catch_3
    move-exception p0

    move-object v6, v4

    :goto_7
    move-object v4, p1

    goto :goto_8

    :catchall_5
    move-exception p0

    move-object v6, v4

    goto :goto_a

    :catch_4
    move-exception p0

    move-object v6, v4

    goto :goto_8

    :catchall_6
    move-exception p0

    move-object v5, v4

    move-object v6, v5

    goto :goto_a

    :catch_5
    move-exception p0

    move-object v5, v4

    move-object v6, v5

    .line 80
    :goto_8
    :try_start_a
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 82
    invoke-static {v4}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 83
    invoke-static {v5}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 84
    invoke-static {v6}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, v2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_9
    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    return-void

    :catchall_7
    move-exception p0

    .line 82
    :goto_a
    invoke-static {v4}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 83
    invoke-static {v5}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 84
    invoke-static {v6}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    .line 87
    throw p0
.end method

.method public static processManifestFile(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V
    .locals 1

    .line 91
    new-instance v0, Lcom/wind/meditor/core/ManifestEditor;

    invoke-direct {v0, p0, p1, p2}, Lcom/wind/meditor/core/ManifestEditor;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V

    invoke-virtual {v0}, Lcom/wind/meditor/core/ManifestEditor;->processManifest()V

    return-void
.end method
