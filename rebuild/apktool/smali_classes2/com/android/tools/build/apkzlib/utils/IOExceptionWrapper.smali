.class public Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;
.super Ljava/lang/RuntimeException;
.source "IOExceptionWrapper.java"


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public getCause()Ljava/io/IOException;
    .locals 0

    .line 38
    invoke-super {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Ljava/io/IOException;

    return-object p0
.end method

.method public bridge synthetic getCause()Ljava/lang/Throwable;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;->getCause()Ljava/io/IOException;

    move-result-object p0

    return-object p0
.end method
