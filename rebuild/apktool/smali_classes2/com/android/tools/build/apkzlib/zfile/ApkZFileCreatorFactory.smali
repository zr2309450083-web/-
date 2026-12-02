.class public Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreatorFactory;
.super Ljava/lang/Object;
.source "ApkZFileCreatorFactory.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory;


# instance fields
.field private final options:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;


# direct methods
.method public constructor <init>(Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreatorFactory;->options:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    return-void
.end method


# virtual methods
.method public make(Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;)Lcom/android/tools/build/apkzlib/zfile/ApkCreator;
    .locals 1

    .line 41
    :try_start_0
    new-instance v0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreatorFactory;->options:Lcom/android/tools/build/apkzlib/zip/ZFileOptions;

    invoke-direct {v0, p1, p0}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;-><init>(Lcom/android/tools/build/apkzlib/zfile/ApkCreatorFactory$CreationData;Lcom/android/tools/build/apkzlib/zip/ZFileOptions;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 43
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw p1
.end method
