.class public Lorg/lsposed/patch/util/ManifestParser;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lsposed/patch/util/ManifestParser$Pair;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseManifestFile(Ljava/io/InputStream;)Lorg/lsposed/patch/util/ManifestParser$Pair;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    new-instance v0, Lpxb/android/axml/AxmlParser;

    invoke-static {p0}, Lcom/wind/meditor/utils/Utils;->getBytesFromInputStream(Ljava/io/InputStream;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lpxb/android/axml/AxmlParser;-><init>([B)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    move-object v2, p0

    move-object v3, v2

    move v4, v1

    .line 25
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lpxb/android/axml/AxmlParser;->next()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x7

    if-ne v5, v6, :cond_1

    .line 68
    new-instance p0, Lorg/lsposed/patch/util/ManifestParser$Pair;

    invoke-direct {p0, v2, v3, v4}, Lorg/lsposed/patch/util/ManifestParser$Pair;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object p0

    :cond_1
    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    .line 30
    :try_start_1
    invoke-virtual {v0}, Lpxb/android/axml/AxmlParser;->getAttributeCount()I

    move-result v5

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_0

    .line 32
    invoke-virtual {v0, v6}, Lpxb/android/axml/AxmlParser;->getAttrName(I)Ljava/lang/String;

    move-result-object v7

    .line 33
    invoke-virtual {v0, v6}, Lpxb/android/axml/AxmlParser;->getAttrResId(I)I

    move-result v8

    .line 35
    invoke-virtual {v0}, Lpxb/android/axml/AxmlParser;->getName()Ljava/lang/String;

    move-result-object v9

    .line 37
    const-string v10, "manifest"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 38
    const-string v10, "package"

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 39
    invoke-virtual {v0, v6}, Lpxb/android/axml/AxmlParser;->getAttrValue(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 43
    :cond_2
    const-string v10, "uses-sdk"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 44
    const-string v9, "minSdkVersion"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 45
    invoke-virtual {v0, v6}, Lpxb/android/axml/AxmlParser;->getAttrValue(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 49
    :cond_3
    const-string v9, "appComponentFactory"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    const v7, 0x101057a

    if-ne v8, v7, :cond_5

    .line 50
    :cond_4
    invoke-virtual {v0, v6}, Lpxb/android/axml/AxmlParser;->getAttrValue(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_5
    if-eqz v2, :cond_6

    .line 53
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_6

    if-eqz v3, :cond_6

    .line 54
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_6

    if-lez v4, :cond_6

    .line 57
    new-instance v0, Lorg/lsposed/patch/util/ManifestParser$Pair;

    invoke-direct {v0, v2, v3, v4}, Lorg/lsposed/patch/util/ManifestParser$Pair;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catch_0
    return-object p0
.end method

.method public static parseManifestFile(Ljava/lang/String;)Lorg/lsposed/patch/util/ManifestParser$Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 76
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 77
    :try_start_0
    invoke-static {p0}, Lorg/lsposed/patch/util/ManifestParser;->parseManifestFile(Ljava/io/InputStream;)Lorg/lsposed/patch/util/ManifestParser$Pair;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    .line 76
    :try_start_1
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
.end method
