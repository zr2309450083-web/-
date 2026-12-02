.class public abstract Lcom/android/tools/build/apkzlib/zip/ZFileExtension;
.super Ljava/lang/Object;
.source "ZFileExtension.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public added(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .param p2    # Lcom/android/tools/build/apkzlib/zip/StoredEntry;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public beforeUpdate()Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public closed()V
    .locals 0

    return-void
.end method

.method public entriesWritten()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public open()Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public removed(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public updated()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
